# SQLite L5 — Operate 🔐
## Module 02 — Security Hardening, Access Control and Data Protection 🛡️

**Suggested filename:** `02-security-hardening-access-control-and-data-protection.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L5 — Operate ⚙️  
**Technology:** SQLite 🗄️

---

# 1. Welcome to Database Security! 🔐

Imagine that you developed a learning application. 🎓

Your database contains:

- Student names.
- Email addresses.
- Learning progress.
- Examination results.
- Personal notes.
- Application preferences.

Everything works perfectly. 😎

But one day, someone obtains access to the database file.

They open it using a SQLite database viewer and start reading its contents. 😨

Your application login screen does not automatically protect a database file from someone who can access that file directly.

**This is the fundamental security challenge of embedded databases.** 🧠

## 1.1 What Is Database Security? 🛡️

Database security is the collection of mechanisms, policies and engineering practices used to protect stored information against:

1. Unauthorized access.
2. Unauthorized modification.
3. Data theft.
4. Accidental deletion.
5. Data corruption.
6. Information leakage.
7. Malicious queries.
8. Security misconfiguration.

## 1.2 The CIA Security Triad

A foundational security model is the CIA triad.

| Principle | Meaning | Database example |
|---|---|---|
| Confidentiality | Only authorised parties can access information | Protect personal records |
| Integrity | Information remains accurate and trustworthy | Prevent unauthorised modifications |
| Availability | Information remains accessible when required | Recover from failures |

Visualise it as a three-legged stool. 🪑

```text
              SECURITY
                 |
       +---------+---------+
       |         |         |
       v         v         v
 CONFIDENTIALITY INTEGRITY AVAILABILITY
       |         |         |
       v         v         v
   No leaks   No tampering  Reliable access
```

If one leg fails, the security posture becomes weaker.

---

# 2. Understanding SQLite's Security Architecture 🧩

Before implementing security, understand where SQLite's security boundaries exist.

## 2.1 Traditional Database Security

In a traditional client-server database, a database server can manage database identities and permissions.

Conceptually:

```text
             APPLICATION
                  |
                  v
             DB SERVER
                  |
         +--------+--------+
         |        |        |
         v        v        v
       USER A   USER B   USER C
         |        |        |
         v        v        v
      PERMISSIONS AND ROLES
                  |
                  v
              DATABASE
```

Database users may receive different permissions.

For example:

- Read-only access.
- Read/write access.
- Administrative access.

## 2.2 SQLite Security Architecture

SQLite works differently.

```text
             APPLICATION
                  |
                  v
           SQLITE LIBRARY
                  |
                  v
             DATABASE FILE
                  |
                  v
          OPERATING SYSTEM
                  |
                  v
          FILE PERMISSIONS
```

SQLite does not normally provide a built-in database account system comparable to PostgreSQL or MySQL.

There is no standard SQLite command like:

```sql
CREATE USER aman;
GRANT SELECT ON students TO aman;
```

Those are not native SQLite database-account operations.

Instead, SQLite security depends heavily on:

- Application authentication.
- Application authorisation.
- Operating-system permissions.
- File-system isolation.
- Secure application design.
- Encryption where required.

## 2.3 The Important Security Boundary

Imagine this situation:

```text
USER
 |
 v
APPLICATION LOGIN
 |
 v
APPLICATION AUTHORISATION
 |
 v
DATABASE ACCESS
 |
 v
SQLITE FILE
```

Your application may prevent an unauthorised user from accessing a record.

However, a person with unrestricted access to the database file may bypass the application's login interface.

Therefore:

**Application authentication does not automatically protect the underlying SQLite file.** 🚨

---

# 3. Authentication vs Authorisation 🔑

These two terms sound similar but solve different problems.

## 3.1 Authentication

Authentication answers:

> Who are you?

Examples:

- Username and password.
- Passkeys.
- Biometric verification.
- Secure tokens.
- Multi-factor authentication.

## 3.2 Authorisation

Authorisation answers:

> What are you allowed to do?

Imagine three users.

| User | Read notes | Edit notes | Delete notes |
|---|---|---|---|
| Student | Yes | Own notes | Own notes |
| Teacher | Yes | Assigned students | Restricted |
| Administrator | Yes | Yes | Yes, subject to policy |

The application should enforce these permissions.

## 3.3 Role-Based Access Control

Role-Based Access Control, or RBAC, assigns permissions through roles.

```text
                 USER
                   |
                   v
                  ROLE
                   |
          +--------+--------+
          |        |        |
          v        v        v
         READ    WRITE    DELETE
```

SQLite does not automatically enforce this server-style role model.

Your application can implement it.

Example:

```python
ROLE_PERMISSIONS = {
    "student": {
        "read_own_notes",
        "write_own_notes"
    },

    "teacher": {
        "read_assigned_notes"
    },

    "admin": {
        "read_all_notes",
        "write_all_notes",
        "delete_notes"
    }
}


def has_permission(role, permission):
    return permission in ROLE_PERMISSIONS.get(role, set())
```

This is an application-level authorisation example.

It is not a substitute for authentication or file-system protection.

## 3.4 The Ownership Check

Suppose Student A requests access to Student B's notes.

A weak implementation:

```python
def get_note(note_id):
    return database.execute(
        "SELECT * FROM notes WHERE id = ?",
        (note_id,)
    ).fetchone()
```

The query checks the note ID but not its owner.

A safer approach:

```python
def get_student_note(connection, note_id, student_id):
    return connection.execute(
        """
        SELECT id, title, content
        FROM notes
        WHERE id = ?
          AND student_id = ?
        """,
        (note_id, student_id)
    ).fetchone()
```

The database query now includes the ownership boundary.

The authenticated student ID must come from trusted authentication context, not from an unverified request parameter.

---

# 4. Operating-System File Security 📁

Now let's move closer to the actual SQLite file.

Suppose your application stores:

```text
/var/lib/learnsphere/learnsphere.db
```

Anyone who can read this file may potentially inspect its contents if it is not encrypted.

Anyone who can modify it may potentially change or damage its contents.

## 4.1 File Permissions

On Linux, permissions commonly include:

- Read.
- Write.
- Execute.

Inspect:

```bash
ls -l /var/lib/learnsphere/learnsphere.db
```

Example:

```text
-rw------- 1 appuser appgroup learnsphere.db
```

This example indicates that only the owner has read and write permissions.

The appropriate ownership and permissions depend on the application process and deployment design.

## 4.2 Directory Permissions Matter Too

SQLite may need to create sidecar files.

For example, WAL mode can use:

```text
learnsphere.db
learnsphere.db-wal
learnsphere.db-shm
```

The containing directory must allow the required operations.

Protecting only the main database file may not be sufficient.

## 4.3 Least Privilege Principle

The least privilege principle says:

> Give each user or process only the permissions necessary to perform its job.

Example:

```text
APPLICATION PROCESS
        |
        +-- Read application files
        |
        +-- Read/write its database directory
        |
        +-- Write approved logs
        |
        X-- No unrestricted system access
```

Avoid running the application as root without a compelling operational reason.

## 4.4 File Permission Lab

Run:

```bash
mkdir -p ~/sqlite-security-lab
touch ~/sqlite-security-lab/app.db

chmod 700 ~/sqlite-security-lab
chmod 600 ~/sqlite-security-lab/app.db

ls -ld ~/sqlite-security-lab
ls -l ~/sqlite-security-lab/app.db
```

Observe the permissions.

Remember that these commands are examples for a Linux environment.

---

# 5. SQL Injection — One of the Most Important Threats 🚨

Now comes a very important security topic.

Imagine your application has a login form.

The user enters:

```text
Username: aman
Password: secret123
```

Your application creates an SQL query.

A dangerous implementation might look like:

```python
username = input("Username: ")
password = input("Password: ")

query = (
    "SELECT * FROM users "
    f"WHERE username = '{username}' "
    f"AND password = '{password}'"
)

cursor.execute(query)
```

This is unsafe.

Why?

Because user input is being inserted directly into SQL text.

A malicious input can alter the structure or meaning of the query.

## 5.1 What Is SQL Injection?

SQL injection is a vulnerability in which untrusted input changes the intended structure or behaviour of an SQL statement.

Imagine that SQL is a sentence.

Your application wants the database to execute:

> Find the user whose username equals the supplied value.

But unsafe string construction allows user input to become part of the SQL grammar itself.

That is the problem.

## 5.2 Safe Parameterised Queries

Instead of constructing SQL using string concatenation, use parameter placeholders.

```python
import sqlite3

connection = sqlite3.connect("app.db")

username = input("Username: ")

result = connection.execute(
    """
    SELECT id, username
    FROM users
    WHERE username = ?
    """,
    (username,)
).fetchone()

print(result)
```

The `?` placeholder represents a value.

The database driver binds the supplied value separately from the SQL statement.

## 5.3 Visual Comparison

```text
UNSAFE APPROACH
---------------

User input
    |
    v
String concatenation
    |
    v
SQL statement changes
    |
    v
Potential SQL injection


SAFE APPROACH
-------------

SQL template
    |
    +---- Parameter value
    |
    v
Parameter binding
    |
    v
SQL structure remains separate
```

## 5.4 Can We Parameterise Table Names?

Consider:

```python
table_name = input("Table name: ")

connection.execute(
    "SELECT * FROM ?",
    (table_name,)
)
```

This does not work as intended.

SQL parameters represent values, not SQL identifiers such as:

- Table names.
- Column names.
- SQL keywords.
- Sort direction.

For dynamic identifiers, use a strict allowlist.

```python
ALLOWED_TABLES = {
    "students",
    "courses",
    "notes"
}


def get_table_records(connection, table_name):
    if table_name not in ALLOWED_TABLES:
        raise ValueError("Invalid table name")

    query = f"SELECT * FROM {table_name}"

    return connection.execute(query).fetchall()
```

The identifier is accepted only after validation against a fixed allowlist.

Never trust arbitrary user-supplied SQL identifiers.

---

# 6. Password Security 🔒

Suppose your application stores passwords like this:

```text
username       password
--------------------------------
aman           secret123
rahul          mypassword
```

This is extremely dangerous.

If someone obtains the database, the passwords are immediately exposed.

## 6.1 Never Store Plaintext Passwords

A password should not be stored directly.

Instead, use a dedicated password-hashing algorithm.

Examples include:

- Argon2id.
- bcrypt.
- scrypt.

Password hashing is different from ordinary fast hashing.

A password-hashing scheme is designed to make large-scale password guessing more expensive.

## 6.2 Hashing vs Encryption

| Property | Hashing | Encryption |
|---|---|---|
| Main purpose | One-way verification | Reversible protection |
| Reversibility | Designed to be one-way | Reversible with key |
| Password storage | Suitable with password KDF | Generally not preferred |
| Data recovery | Cannot recover original from hash | Possible with correct key |

## 6.3 Password Verification Flow

```text
USER ENTERS PASSWORD
         |
         v
PASSWORD HASHING FUNCTION
         |
         v
COMPARE WITH STORED HASH
         |
     +---+---+
     |       |
     v       v
   MATCH   NO MATCH
     |       |
     v       v
 AUTHENTICATE REJECT
```

Use a trusted password-hashing library.

Do not invent your own password-hashing algorithm.

---

# 7. Database Encryption 🔐

Now let's discuss encryption.

Imagine someone copies your database file.

Operating-system permissions may no longer protect the copied file.

Encryption can help protect its contents.

## 7.1 What Is Encryption?

Encryption transforms readable information into a protected representation using cryptographic keys.

```text
PLAINTEXT
    |
    v
ENCRYPTION + KEY
    |
    v
CIPHERTEXT
```

Decryption reverses this process when the correct key is available.

## 7.2 Does Standard SQLite Automatically Encrypt Database Files?

No.

Standard SQLite does not provide built-in transparent database-file encryption by default.

There are separate encryption solutions, including:

- SQLite Encryption Extension (SEE).
- SQLCipher.

These are separate products or extensions, not features automatically enabled in every SQLite installation.

## 7.3 SQLCipher

SQLCipher is an encryption-enhanced SQLite implementation.

It provides encrypted database storage and associated cryptographic mechanisms.

Its use requires compatible libraries and correct key management.

Official project: [SQLCipher](https://www.zetetic.net/sqlcipher/?utm_source=chatgpt.com)

## 7.4 SQLite Encryption Extension

SQLite's official commercial encryption extension is SEE.

Official information: [SQLite Encryption Extension](https://sqlite.org/com/see.html?utm_source=chatgpt.com)

## 7.5 Encryption at Rest vs Encryption in Transit

These are different security problems.

| Type | Protects |
|---|---|
| Encryption at rest | Stored information |
| Encryption in transit | Information moving between systems |

Because SQLite is embedded, it does not inherently establish a network connection to a remote database server.

If your application synchronises data through an API, protect that network communication separately, typically using TLS.

## 7.6 Key Management

Encryption is only as secure as its key-management design.

Bad design:

```text
APPLICATION SOURCE CODE
        |
        v
DATABASE ENCRYPTION KEY
```

If the key is hard-coded into a publicly distributed application, an attacker may extract it.

Better approaches depend on the platform:

- Operating-system secure storage.
- Hardware-backed keystores.
- Protected secrets services.
- Carefully managed user-derived keys.
- Key rotation and recovery procedures.

For Android, hardware-backed key storage may be available through Android Keystore, depending on device capabilities.

---

# 8. Protecting Sensitive Data 🧠

Not all information has the same sensitivity.

Consider:

| Data | Sensitivity |
|---|---|
| Public course title | Low |
| Student email | Personal |
| Password hash | Highly sensitive |
| Private notes | Sensitive |
| Authentication tokens | Highly sensitive |
| Encryption keys | Critical |

A production application should classify its data.

## 8.1 Data Minimisation

Data minimisation means collecting and storing only information that is actually required.

Ask:

- Do we need to store this field?
- How long should it be retained?
- Can it be anonymised?
- Can it be deleted?
- Does it require encryption?
- Who needs access?

The safest unnecessary data is data you never collect.

## 8.2 Avoid Logging Sensitive Information

Bad:

```python
print("User password:", password)
```

Better:

```python
print("Authentication attempt received")
```

Never casually log:

- Passwords.
- Encryption keys.
- Access tokens.
- Session secrets.
- Private user content.

Logs themselves need appropriate access controls and retention policies.

---

# 9. SQLite Extension Security 🧩

SQLite supports extensions that can add additional functionality.

Examples include specialised functions and virtual-table implementations.

However, loading an untrusted extension can introduce serious security risks.

## 9.1 Why Extension Loading Matters

An extension may execute native code inside the application process.

Therefore, a malicious extension can potentially compromise the application process and access its resources.

## 9.2 Safe Practices

- Load only trusted extensions.
- Verify the extension's origin.
- Keep dependencies updated.
- Restrict extension-loading capabilities.
- Avoid loading arbitrary user-provided libraries.

Python example:

```python
import sqlite3

connection = sqlite3.connect("app.db")

connection.enable_load_extension(False)
```

Extension loading should remain disabled unless a specific trusted requirement exists.

---

# 10. Database Access Through Application Boundaries 🧱

A common mistake is allowing every application component to access the database however it wants.

Consider:

```text
ROUTES
  |
  +---- Direct SQL
  |
SERVICES
  |
  +---- Direct SQL
  |
UTILITIES
  |
  +---- Direct SQL
```

This becomes difficult to secure and maintain.

A better structure:

```text
             APPLICATION
                  |
                  v
          AUTHENTICATION
                  |
                  v
          AUTHORISATION
                  |
                  v
            SERVICE LAYER
                  |
                  v
           REPOSITORY LAYER
                  |
                  v
             SQLITE
```

Each layer has a responsibility.

| Layer | Responsibility |
|---|---|
| Authentication | Identify the user |
| Authorisation | Verify permissions |
| Service | Apply business rules |
| Repository | Perform database operations |
| SQLite | Store and retrieve information |

This structure does not automatically guarantee security.

It makes security rules easier to centralise and test.

---

# 11. Preventing Database File Leakage 📦

Imagine your application repository is public.

A developer accidentally commits:

```text
application/
├── app.py
├── database.py
└── production.db
```

The production database may now be publicly accessible through version control.

This is a serious data exposure incident.

## 11.1 Use `.gitignore`

Example:

```gitignore
*.db
*.sqlite
*.sqlite3

*.db-wal
*.db-shm

.env
.env.*
```

These patterns help prevent accidental tracking of database and environment files.

However, `.gitignore` does not remove files that are already tracked.

Verify your Git index.

```bash
git status
git ls-files
```

If sensitive information was already committed, deleting the local file is insufficient.

You may need repository-history remediation, credential rotation and an incident response process.

## 11.2 Protect Backup Files Too

Database backups may contain the same sensitive information as the original database.

Therefore:

- Protect backup directories.
- Encrypt backups where required.
- Restrict access.
- Define retention periods.
- Test restoration.
- Securely dispose of obsolete copies.

---

# 12. Preventing Accidental Data Modification 🛡️

A user should not be able to delete information simply by supplying an arbitrary identifier.

Consider:

```python
def delete_note(connection, note_id):
    connection.execute(
        "DELETE FROM notes WHERE id = ?",
        (note_id,)
    )
```

The query is parameterised, but parameterisation alone does not enforce ownership or business authorisation.

A safer service must verify the caller's permissions.

```python
def delete_own_note(connection, note_id, student_id):
    cursor = connection.execute(
        """
        DELETE FROM notes
        WHERE id = ?
          AND student_id = ?
        """,
        (note_id, student_id)
    )

    return cursor.rowcount == 1
```

This is an ownership-aware database operation.

The application must still verify that the authenticated user is actually permitted to delete that record.

## 12.1 Defence in Depth

Never rely on one security mechanism.

```text
             SECURITY
                 |
       +---------+---------+
       |         |         |
       v         v         v
 APPLICATION  OPERATING   ENCRYPTION
   RULES        SYSTEM
       |         |         |
       +---------+---------+
                 |
                 v
          BACKUP SECURITY
                 |
                 v
          MONITORING
```

If one layer fails, other layers may still reduce the damage.

---

# 13. Database Security Configuration Checklist ⚙️

Important connection configuration:

```python
import sqlite3


def open_secure_connection(database_path):
    connection = sqlite3.connect(
        database_path,
        timeout=5
    )

    connection.execute(
        "PRAGMA foreign_keys = ON"
    )

    connection.execute(
        "PRAGMA busy_timeout = 5000"
    )

    connection.enable_load_extension(False)

    return connection
```

This is a configuration starting point, not a complete security framework.

A production system should also consider:

- File-system permissions.
- Authentication.
- Authorisation.
- Data encryption.
- Secure key management.
- Parameterised queries.
- Backup security.
- Error handling.
- Dependency updates.

---

# 14. Common Security Mistakes 🚨

| Mistake | Why it is dangerous | Better approach |
|---|---|---|
| Plaintext passwords | Credentials exposed | Password hashing |
| SQL string concatenation | SQL injection | Parameter binding |
| Public database file | Data exposure | Restrict access |
| Hard-coded encryption keys | Key extraction | Secure key management |
| Unrestricted extension loading | Native-code execution risk | Trusted extensions only |
| Logging tokens | Secret leakage | Redacted logging |
| No authorisation checks | Unauthorised data access | Enforce permissions |
| Public backup directory | Backup exposure | Restrict and encrypt |
| Running as root | Excessive privileges | Dedicated application identity |
| Ignoring dependency updates | Known vulnerabilities remain | Dependency maintenance |

---

# 15. Security Incident Investigation 🔍

Imagine that your monitoring system detects unusual database access.

What should you do?

Do not immediately delete files or start changing everything.

Follow a structured response.

## 15.1 Incident Response Flow

```text
          SECURITY ALERT
                 |
                 v
          IDENTIFY INCIDENT
                 |
                 v
          CONTAIN THE THREAT
                 |
                 v
          PRESERVE EVIDENCE
                 |
                 v
          INVESTIGATE IMPACT
                 |
                 v
          RECOVER SECURELY
                 |
                 v
          VERIFY THE SYSTEM
                 |
                 v
          DOCUMENT LESSONS
```

## 15.2 Important Investigation Questions

1. Was the database file accessed?
2. Was data copied?
3. Were records modified?
4. Were credentials exposed?
5. Were encryption keys compromised?
6. Were backups accessed?
7. Did an application vulnerability enable the incident?
8. Which users or systems were affected?

## 15.3 Evidence Preservation

Do not casually modify the original database during an investigation.

Preserve relevant:

- Application logs.
- System logs.
- File metadata.
- Database copies.
- Deployment records.
- Access records.

If the database is actively running, coordinate evidence collection carefully.

Never manually delete active WAL, SHM or journal files as a security-response shortcut.

---

# 16. Security Testing Laboratory 🧪

Build a small application and test its security boundaries.

## Lab A — SQL Injection Prevention

Create a users table:

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    username TEXT NOT NULL UNIQUE
);
```

Insert a sample user.

Then test a parameterised lookup.

```python
username = input("Username: ")

user = connection.execute(
    "SELECT * FROM users WHERE username = ?",
    (username,)
).fetchone()
```

Verify that input is treated as data rather than executable SQL syntax.

## Lab B — Authorisation

Create:

```sql
CREATE TABLE notes (
    id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    title TEXT NOT NULL
);
```

Implement a function that returns only notes belonging to the authenticated student.

Test access attempts involving another student's record.

## Lab C — File Permissions

1. Create a database.
2. Inspect file permissions.
3. Inspect directory permissions.
4. Change permissions in a controlled test environment.
5. Verify how application access changes.

## Lab D — Sensitive Logging

1. Identify sensitive application fields.
2. Inspect logging statements.
3. Remove passwords and tokens from logs.
4. Verify that useful diagnostic information remains.

## Lab E — Backup Protection

1. Create a backup.
2. Inspect its permissions.
3. Verify whether it contains sensitive information.
4. Define an appropriate protection and retention policy.
5. Restore it in an isolated test environment.

---

# 17. DHritii Companion OS — Security Architecture Case Study 🧠

Consider a proposed local-first DHritii architecture.

The local application stores:

- Learning progress.
- Private notes.
- Local preferences.
- Pending offline changes.
- Device-specific state.

SQLite is responsible for local persistence.

## 17.1 Proposed Security Architecture

```text
                 USER
                  |
                  v
           AUTHENTICATION
                  |
                  v
           AUTHORISATION
                  |
                  v
            LOCAL SERVICES
                  |
                  v
           DATABASE ACCESS
                  |
                  v
          SQLITE DATABASE
                  |
        +---------+---------+
        |                   |
        v                   v
  FILE PROTECTION       ENCRYPTION
        |                   |
        +---------+---------+
                  |
                  v
             LOCAL DEVICE
```

## 17.2 Security Engineering Questions

| Problem | Engineering direction |
|---|---|
| Device stolen | Evaluate encrypted local storage |
| Application directory exposed | Separate and protect data directory |
| Private notes accessed by another user | Enforce ownership checks |
| Token leaked in logs | Redact sensitive logging |
| Database copied | Evaluate encryption at rest |
| Backup stolen | Protect and encrypt backups |
| Offline changes modified | Validate synchronisation data |
| Encryption key lost | Design recovery and key lifecycle |

These are architectural recommendations for the proposed design, not claims that every mechanism is already implemented in DHritii.

## 17.3 Important Local-First Security Principle

A local database and a central cloud database have different security boundaries.

A secure cloud API does not automatically secure the local database.

Likewise, encrypting the local database does not automatically secure synchronisation traffic.

Each boundary must be evaluated separately.

---

# 18. Production Security Assignment 🏆

Build:

## SQLite Security and Protection Manager 🔐

### Required Features

**Feature 1 — File Security**

- Identify database location.
- Inspect file permissions.
- Inspect directory permissions.
- Report unsafe access configurations.

**Feature 2 — SQL Safety**

- Use parameterised queries.
- Prevent unsafe dynamic identifiers.
- Test SQL injection resistance.

**Feature 3 — Application Authorisation**

- Implement roles.
- Implement permission checks.
- Enforce record ownership.

**Feature 4 — Secret Protection**

- Avoid plaintext password storage.
- Redact sensitive logs.
- Avoid hard-coded secrets.

**Feature 5 — Backup Protection**

- Protect backup files.
- Restrict backup access.
- Test restoration.

**Feature 6 — Security Reporting**

Produce a report:

```text
SQLITE SECURITY REPORT

Database:
Application:

File permissions:
SAFE / REVIEW REQUIRED

Directory permissions:
SAFE / REVIEW REQUIRED

SQL parameterisation:
PASS / FAIL

Authorisation:
PASS / FAIL

Sensitive logging:
PASS / FAIL

Extension loading:
DISABLED / ENABLED

Backup protection:
PASS / FAIL

Security assessment:
READY / NOT READY
```

### Acceptance Criteria

- [ ] File-system access is reviewed.
- [ ] Application authentication is understood.
- [ ] Application authorisation is implemented.
- [ ] SQL injection tests pass.
- [ ] Passwords are not stored in plaintext.
- [ ] Sensitive logs are redacted.
- [ ] Database backups are protected.
- [ ] Encryption requirements are documented.
- [ ] Security incident procedures are documented.

---

# 19. AKTU Examination Preparation 🎓

## Short Questions

1. Define database security.
2. Explain the CIA triad.
3. Differentiate authentication and authorisation.
4. What is SQL injection?
5. What is parameterised SQL?
6. Explain the least privilege principle.
7. What is password hashing?
8. Differentiate hashing and encryption.
9. What is encryption at rest?
10. What is encryption in transit?
11. Does standard SQLite provide built-in database users?
12. What is RBAC?
13. Why are database backups sensitive?
14. What is data minimisation?
15. Why should extension loading be restricted?

## Long Questions

### Q1. Explain the security architecture of SQLite.

Include:

- Embedded architecture.
- File-system security.
- Application authentication.
- Application authorisation.
- Encryption.

### Q2. Explain SQL injection and its prevention.

Include:

- Unsafe SQL construction.
- Parameter binding.
- Dynamic identifier validation.
- Security testing.

### Q3. Explain authentication and authorisation.

Include:

- Definitions.
- Differences.
- RBAC.
- Ownership checks.
- Application examples.

### Q4. Explain database encryption and key management.

Include:

- Encryption at rest.
- Encryption in transit.
- SQLCipher.
- SQLite SEE.
- Key storage.
- Key lifecycle.

### Q5. Explain security incident response.

Include:

- Identification.
- Containment.
- Evidence preservation.
- Investigation.
- Recovery.
- Verification.

---

# 20. GATE-Oriented Concept Checks 🧠

### Question 1

Which statement about standard SQLite is correct?

A. It requires a separate database-server process.  
B. It provides a native PostgreSQL-style role system.  
C. It is an embedded database engine.  
D. It automatically encrypts every database file.

**Answer: C.**

### Question 2

Which approach is appropriate for preventing SQL injection in ordinary value-based queries?

A. String concatenation.  
B. Parameterised queries.  
C. Disabling foreign keys.  
D. Increasing cache size.

**Answer: B.**

### Question 3

Authentication primarily determines:

A. What a user can modify.  
B. Who the user is.  
C. Where the database is stored.  
D. Which journal mode is enabled.

**Answer: B.**

### Question 4

Which principle recommends granting only the permissions necessary for a task?

A. Availability.  
B. Least privilege.  
C. Denormalisation.  
D. Replication.

**Answer: B.**

### Question 5

Which statement about standard SQLite database encryption is correct?

A. All SQLite databases are encrypted by default.  
B. Standard SQLite has no default transparent database-file encryption.  
C. WAL automatically encrypts database pages.  
D. Foreign keys encrypt database records.

**Answer: B.**

---

# 21. Knowledge Check — Security Engineer Mode 🧩

Try explaining these concepts without looking at the module.

1. What is the CIA triad?
2. Why does application login not automatically protect a SQLite database file?
3. What is the difference between authentication and authorisation?
4. Explain application-level RBAC.
5. Why are operating-system permissions important?
6. What does least privilege mean?
7. How does SQL injection occur?
8. Why are parameterised queries safer?
9. Why can SQL identifiers not be treated like ordinary query parameters?
10. Why should passwords be hashed?
11. What is the difference between hashing and encryption?
12. Does standard SQLite encrypt database files automatically?
13. What is SQLCipher?
14. What is SQLite SEE?
15. Why is key management important?
16. What is data minimisation?
17. Why should sensitive information not be logged?
18. Why can untrusted SQLite extensions be dangerous?
19. Why must backup files be protected?
20. What should happen during a database security incident?

---

# 22. Module 02 Mastery Checklist 🏅

You should independently be able to:

- [ ] Explain SQLite's security architecture.
- [ ] Distinguish authentication from authorisation.
- [ ] Implement application-level permissions.
- [ ] Explain RBAC.
- [ ] Configure appropriate file permissions.
- [ ] Apply least privilege.
- [ ] Prevent SQL injection.
- [ ] Use parameterised queries.
- [ ] Validate dynamic SQL identifiers.
- [ ] Explain password hashing.
- [ ] Understand encryption at rest.
- [ ] Understand encryption in transit.
- [ ] Explain SQLCipher and SQLite SEE.
- [ ] Design secure key management.
- [ ] Protect sensitive logs.
- [ ] Restrict extension loading.
- [ ] Protect database backups.
- [ ] Investigate security incidents.

---

# 23. Knowledge Bridge — Module 03 Is Next 🌉

We have learned how to deploy SQLite and protect its information. 🛡️

But security alone cannot guarantee that information survives hardware failures, accidental deletion or catastrophic incidents.

Imagine your application stores years of learning progress.

Then the device's storage fails. 😭

What happens now?

Can you recover the database?

Can you restore the application to a known-good state?

How much data can you afford to lose?

These questions lead us to our next module.

## Module 03 — Backup, Recovery, Disaster Recovery and Business Continuity 💾

We will explore:

- SQLite backup mechanisms.
- Online Backup API.
- VACUUM INTO.
- WAL-aware backup operations.
- Backup integrity verification.
- Restore testing.
- Recovery Point Objective (RPO).
- Recovery Time Objective (RTO).
- Disaster recovery planning.
- Backup automation.
- Business continuity.

---

# FINAL MESSAGE ❤️

Bhai, ek important engineering lesson yaad rakhna. 🥹

**A login screen is not database security.** 🔐

Real security requires protecting the application, the database file, the operating system, the encryption keys and the backups together. 🛡️

Aur production mein password ko plaintext mein store karna matlab ghar ki chaabi darwaaze par chipka dena. 😂🔑

**Authenticate correctly → Authorise every operation → Protect stored data → Secure backups → Investigate continuously.** 🚀
