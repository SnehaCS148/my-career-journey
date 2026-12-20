# 🔐 Module 31 — PostgreSQL Encryption, Credential Security and Database Auditing

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `31-postgresql-encryption-credential-security-and-database-auditing.md`

---

# 🎯 1. Mission Brief — Protect the Data, Not Just the Database

Imagine DHritii has become a popular learning platform. 🚀

Its PostgreSQL database stores:

- Student profiles.
- Email addresses.
- Learning history.
- Private notes.
- Organisation records.
- Payment references.
- Authentication-related information.
- Administrative activity.

Now imagine someone steals a copy of the database backup. 😨

Or an attacker intercepts an unencrypted network connection. 😨

Or a developer accidentally publishes database credentials on GitHub. 😭

Or an administrator accesses sensitive student information without authorisation. 👀

These are different security problems, and each needs a different protection mechanism.

## 🧠 Our mission

By the end of this module, you should be able to:

- Understand database security fundamentals.
- Understand encryption at rest and in transit.
- Configure PostgreSQL TLS connections.
- Understand PostgreSQL authentication.
- Understand SCRAM-SHA-256.
- Understand password hashing and salting.
- Manage database credentials safely.
- Understand encryption keys and key management.
- Use PostgreSQL `pgcrypto`.
- Protect sensitive application data.
- Configure PostgreSQL logging.
- Understand database auditing.
- Monitor database activity.
- Investigate suspicious access.
- Build a DHritii database security architecture.

---

# 🏰 2. First Understand — The Three Security Goals

Before learning encryption, understand the three major goals of information security.

They are commonly called the **CIA Triad**.

CIA here does not mean the intelligence agency. 😂

It means:

1. Confidentiality.
2. Integrity.
3. Availability.

## 2.1 Confidentiality 🔒

Confidentiality means that information should be accessible only to authorised people or systems.

Example:

Aman should not be able to read another student's private notes.

Encryption, access control and authentication help protect confidentiality.

## 2.2 Integrity 🧱

Integrity means that information should not be changed in an unauthorised or undetected manner.

Example:

A student should not be able to modify their examination result directly.

Constraints, permissions, transaction controls, cryptographic integrity mechanisms and auditing can help protect integrity.

## 2.3 Availability ⚡

Availability means that authorised users should be able to access the system when required.

Example:

DHritii should remain available even when a database server fails.

Backups, replication, disaster recovery, monitoring and capacity planning support availability.

### Visualisation — CIA Security Shield

```text
                  🛡️ SECURITY
                       |
           ┌───────────┼───────────┐
           |           |           |
           v           v           v
      CONFIDENTIALITY INTEGRITY AVAILABILITY
           |           |           |
           v           v           v
        Protect     Prevent       Keep
        secrets     tampering     services
           |           |           |
           v           v           v
       Encryption   Constraints   Backups
       Access       Auditing      Replication
       Control      Validation    Monitoring
```

### Engineering lesson

A system can have excellent encryption and still be unavailable.

It can have perfect backups and still leak private information.

Security requires multiple complementary controls.

---

# 🔐 3. What Is Encryption?

Imagine you write an important message:

```text
My password is not your business.
```

If someone steals the paper, they can read it.

Now imagine you transform the message into an unreadable form using a cryptographic algorithm and a secret key.

The result is called ciphertext.

### Basic terminology

| Term | Meaning |
|---|---|
| Plaintext | Original readable information |
| Ciphertext | Encrypted information |
| Encryption | Transforming plaintext into ciphertext |
| Decryption | Recovering plaintext from ciphertext |
| Algorithm | Mathematical procedure used for encryption |
| Key | Secret or controlled cryptographic value |
| Key management | Creating, storing, rotating and protecting keys |

### Visualisation — Encryption machine

```text
       ORIGINAL MESSAGE
              |
              v
       ┌──────────────┐
       │ ENCRYPTION   │
       │ ALGORITHM    │
       └──────┬───────┘
              ^
              |
          SECRET KEY
              |
              v
       ENCRYPTED DATA
              |
              v
        🔒 CIPHERTEXT
              |
              v
       ┌──────────────┐
       │ DECRYPTION   │
       │ ALGORITHM    │
       └──────┬───────┘
              ^
              |
          SECRET KEY
              |
              v
       ORIGINAL MESSAGE
```

The encryption algorithm can be publicly known.

Security should depend on protecting the cryptographic key, not hiding the algorithm.

This is an important principle of modern cryptography.

---

# 🧩 4. Encryption at Rest vs Encryption in Transit

These are two different security requirements.

## 4.1 Encryption at Rest

Encryption at rest protects stored data.

Examples:

- Database storage files.
- Database backups.
- Storage volumes.
- Exported database dumps.
- Archived data.

Imagine someone steals a physical storage device.

If the data is properly encrypted and the attacker does not possess the necessary keys, reading the information becomes substantially harder.

### Visualisation

```text
             APPLICATION
                  |
                  v
             POSTGRESQL
                  |
                  v
          DATABASE STORAGE
                  |
                  v
          ENCRYPTED STORAGE
                  |
                  v
          🔒 PROTECTED DISK
```

Encryption at rest can be implemented through:

- Full-disk encryption.
- Encrypted storage volumes.
- Filesystem-level encryption.
- Database-aware encryption solutions.
- Application-level encryption.

### Important PostgreSQL detail

PostgreSQL does not provide transparent, built-in whole-cluster encryption at rest as a universal default feature.

Encryption at rest is commonly implemented using operating-system or storage-layer encryption, or through application-level cryptography.

## 4.2 Encryption in Transit

Encryption in transit protects data while moving across a network.

Example:

```text
       USER APPLICATION
              |
              |
       NETWORK CONNECTION
              |
              |
         POSTGRESQL
```

Without transport encryption, network traffic may be exposed to interception or manipulation, depending on the network environment.

TLS protects the communication channel.

### Visualisation

```text
       APPLICATION
            |
            v
      ┌───────────┐
      │ TLS LAYER │
      └─────┬─────┘
            |
            v
      ENCRYPTED NETWORK
            |
            v
      ┌───────────┐
      │ TLS LAYER │
      └─────┬─────┘
            |
            v
        POSTGRESQL
```

### Compare them

| Property | Encryption at rest | Encryption in transit |
|---|---|---|
| Protects | Stored information | Network communication |
| Example | Encrypted disk | TLS connection |
| Main threat | Storage theft | Network interception |
| Common implementation | Storage encryption | TLS |
| Protects data after authorised decryption? | Not automatically | Not automatically |

### Golden rule

Use both where the data and threat model require them.

TLS does not automatically encrypt database files on disk.

Disk encryption does not automatically protect network communication.

---

# 🔑 5. Symmetric vs Asymmetric Encryption

There are two important cryptographic approaches.

## 5.1 Symmetric Encryption

Symmetric encryption uses the same secret key for encryption and decryption.

Imagine you and your friend share one locked box key.

You lock the message using that key.

Your friend uses the same key to unlock it.

### Visualisation

```text
        PLAINTEXT
            |
            v
      ENCRYPTION
            |
       SECRET KEY
            |
            v
        CIPHERTEXT
            |
            v
      DECRYPTION
            |
       SAME KEY
            |
            v
        PLAINTEXT
```

Examples include:

- AES.
- ChaCha20.

### Advantages

- Efficient for large amounts of data.
- Commonly used for storage encryption.
- Suitable for bulk data encryption.

### Challenges

- Securely sharing the secret key.
- Protecting the key from theft.
- Managing key rotation.
- Managing access across multiple services.

## 5.2 Asymmetric Cryptography

Asymmetric cryptography uses a related key pair:

- Public key.
- Private key.

The public key can be shared.

The private key must be protected.

### Visualisation

```text
           KEY PAIR
               |
        ┌──────┴──────┐
        |             |
        v             v
    PUBLIC KEY    PRIVATE KEY
        |             |
        v             v
    Can share      Must protect
```

Asymmetric cryptography supports different operations, including:

- Digital signatures.
- Key establishment.
- Public-key encryption in suitable schemes.

Examples include RSA and elliptic-curve cryptography.

### Important distinction

A digital signature and encryption are not the same thing.

A digital signature helps verify authenticity and integrity.

Encryption protects confidentiality.

A system may use both.

## 5.3 Hybrid Cryptography

Modern secure communication commonly combines symmetric and asymmetric cryptography.

For example, TLS uses authenticated key exchange and symmetric session encryption.

```text
       CLIENT
          |
          v
   SECURE HANDSHAKE
          |
          v
   ESTABLISH SESSION KEYS
          |
          v
   SYMMETRIC ENCRYPTION
          |
          v
   PROTECTED COMMUNICATION
```

This gives us efficient communication without requiring the same long-term secret key to be manually shared by every client.

---

# 🐘 6. PostgreSQL Authentication Fundamentals

Before a user can query PostgreSQL, the server must authenticate the connection.

Authentication answers:

> Is this connection allowed to claim the identity it is presenting?

PostgreSQL authentication is configured through `pg_hba.conf`.

HBA stands for Host-Based Authentication.

A typical rule has this structure:

```text
TYPE DATABASE USER ADDRESS METHOD
```

Example:

```text
hostssl dhritii_data_lab dhritii_runtime 192.0.2.0/24 scram-sha-256
```

This illustrative rule means:

- `hostssl`: TCP connections using SSL/TLS.
- `dhritii_data_lab`: Target database.
- `dhritii_runtime`: Database role.
- `192.0.2.0/24`: Permitted client network.
- `scram-sha-256`: Authentication method.

### Important

`pg_hba.conf` rules are checked in order.

The first matching rule is used.

PostgreSQL does not continue searching for another rule if authentication under the first matching rule fails.

### Inspect the HBA file

```sql
SHOW hba_file;
```

### Inspect active connection information

```sql
SELECT
    usename,
    datname,
    client_addr,
    application_name,
    state
FROM pg_stat_activity;
```

The visibility of some session information depends on the querying role's privileges.

---

# 🔐 7. SCRAM-SHA-256 — PostgreSQL Password Authentication

PostgreSQL supports SCRAM-SHA-256 authentication.

SCRAM means:

**Salted Challenge Response Authentication Mechanism.**

It is a password-authentication protocol that avoids simply sending the plaintext password over the network during the authentication exchange.

### Why is this important?

Imagine a client logs in using:

```text
username = aman
password = secret
```

A weak authentication design might send the password directly.

SCRAM instead uses a challenge-response process based on derived password material.

### Simplified visualisation

```text
           CLIENT
              |
              | Authentication request
              v
          POSTGRESQL
              |
              | Challenge
              v
           CLIENT
              |
              | Proof response
              v
          POSTGRESQL
              |
              | Verification
              v
         AUTHENTICATED
```

This is a simplified conceptual diagram, not the complete SCRAM protocol.

SCRAM includes carefully defined cryptographic calculations, nonces, salts and server verification.

### Configure SCRAM password encryption

Inspect the setting:

```sql
SHOW password_encryption;
```

For new password assignments, configure:

```sql
ALTER SYSTEM
SET password_encryption = 'scram-sha-256';
```

Reload configuration:

```sql
SELECT pg_reload_conf();
```

Then set a new password:

```sql
ALTER ROLE dhritii_runtime
PASSWORD 'replace_with_secure_secret';
```

### Important caveats

- `password_encryption` affects how newly assigned passwords are stored.
- Changing the setting does not automatically convert every existing stored password.
- Existing MD5-stored passwords may need to be reset.
- The client must support SCRAM-SHA-256.
- `pg_hba.conf` must request the intended authentication method.

### Verify the stored password format

An administrator can inspect password metadata through `pg_authid`, but this catalogue is highly sensitive.

Do not expose password verifiers to ordinary application roles or logs.

---

# 🧠 8. Password Hashing vs Encryption

This distinction is extremely important.

Suppose DHritii stores student passwords.

Should it encrypt passwords so that they can later be decrypted?

No.

Normally, passwords should be stored using a suitable password-hashing scheme.

### Encryption

Encryption is designed to be reversible when the correct decryption key is available.

### Hashing

Hashing transforms input into a digest.

A secure password-storage system uses a password-hashing scheme designed to make guessing expensive.

Examples include:

- Argon2id.
- bcrypt.
- scrypt.
- PBKDF2 with appropriate parameters.

### Visualisation

```text
         PASSWORD
             |
             v
      PASSWORD HASHING
             |
             v
      STORED VERIFIER
             |
             v
       USER LOGS IN
             |
             v
       HASH CANDIDATE
             |
             v
        VERIFY MATCH
```

The server verifies the submitted password against the stored verifier.

It does not need to decrypt the original password.

### Why use a salt?

A salt is a random value used as part of password hashing.

It helps ensure that identical passwords do not produce identical stored hashes when independently salted.

### Password-storage requirements

- Use a dedicated password-hashing algorithm.
- Use a unique salt for each password.
- Use suitable work factors.
- Upgrade parameters as hardware and threat models evolve.
- Never log plaintext passwords.
- Never store plaintext passwords.
- Avoid designing your own password-hashing algorithm.

### Important PostgreSQL distinction

PostgreSQL SCRAM-SHA-256 is used for database-role authentication.

It is not automatically a replacement for the password-hashing system of your application's student accounts.

Application users and PostgreSQL database roles are separate identity systems.

---

# 🔑 9. Credential Management — Never Hardcode Secrets

Imagine your Python application contains:

```python
DATABASE_URL = (
    "postgresql://admin:MyPassword123"
    "@production-server:5432/dhritii"
)
```

Now someone pushes the code to a public GitHub repository.

Congratulations. 😭

You may have exposed database credentials.

This is called secret leakage.

### What counts as a secret?

- Database passwords.
- API tokens.
- Private keys.
- Encryption keys.
- Cloud credentials.
- Signing keys.
- Session secrets.
- Recovery credentials.

### Bad practice

```python
DATABASE_PASSWORD = "super_secret_password"
```

### Better development pattern

Read credentials from environment variables:

```python
import os

database_url = os.environ["DATABASE_URL"]
```

Example environment variable:

```text
DATABASE_URL=postgresql+psycopg://dhritii_runtime:SECRET@localhost:5432/dhritii
```

Do not commit real `.env` files containing secrets.

Example `.gitignore`:

```gitignore
.env
.env.*
!.env.example
```

Example `.env.example`:

```text
DATABASE_URL=postgresql+psycopg://USER:PASSWORD@HOST:PORT/DATABASE
```

The example file documents the required variable without publishing real credentials.

### Important warning

`.gitignore` prevents certain untracked files from being added.

It does not remove a secret that has already been committed.

If a secret leaks:

1. Revoke or rotate it.
2. Investigate possible use.
3. Review access logs.
4. Replace affected credentials.
5. Remove exposed copies where appropriate.
6. Check whether the secret exists in repository history, forks or caches.

Simply deleting the visible line is not enough.

---

# 🗝️ 10. Encryption Key Management

Encryption is only as strong as its key-management process.

Imagine you encrypt a database backup with AES.

Then you store the encryption key in the same folder as the backup.

An attacker steals both.

Your encryption may provide little practical protection.

### Key-management lifecycle

```text
          KEY LIFECYCLE
                |
        ┌───────┴────────┐
        |                |
        v                v
      CREATE           STORE
        |                |
        v                v
      USE  ----------> ROTATE
        |                |
        v                v
      AUDIT ----------> REVOKE
        |
        v
      DESTROY
```

### Important key-management activities

- Secure key generation.
- Protected storage.
- Access control.
- Key rotation.
- Key backup and recovery.
- Key revocation.
- Key destruction.
- Audit of key usage.

### Key separation

Do not use one key for every purpose.

A system may have separate keys for:

- Database backup encryption.
- Application field encryption.
- Token signing.
- Session protection.
- Data-integrity verification.

This reduces the consequences of a single key compromise.

### Common key-management solutions

- Cloud Key Management Services.
- Hardware Security Modules.
- Secrets-management systems.
- Dedicated key-management infrastructure.

### Important principle

Store encryption keys separately from the encrypted data they protect.

For high-value systems, prefer managed key-management infrastructure rather than manually managing long-lived keys in application configuration.

---

# 🔒 11. TLS Configuration in PostgreSQL

Now let's secure PostgreSQL network communication.

PostgreSQL supports TLS for TCP connections.

The server needs an appropriate certificate and private key.

### Common server settings

```conf
ssl = on

ssl_cert_file = 'server.crt'

ssl_key_file = 'server.key'
```

The actual file paths and permissions depend on the operating system and PostgreSQL installation.

### Important private-key requirement

The server private key must be protected from unauthorised access.

On Unix-like systems, PostgreSQL commonly requires restrictive file permissions for the private key.

Follow the requirements of your PostgreSQL version and installation.

### Require encrypted connections

A `pg_hba.conf` rule can require SSL:

```conf
hostssl dhritii_data_lab dhritii_runtime 192.0.2.0/24 scram-sha-256
```

You may also add a suitable rejection rule for unencrypted connections from the relevant network.

For example:

```conf
hostnossl dhritii_data_lab dhritii_runtime 192.0.2.0/24 reject
```

Place the rules carefully because the first matching rule wins.

### Client connection

A client can request TLS using:

```text
sslmode=require
```

However, `require` encrypts the connection without providing the same certificate identity verification guarantees as `verify-full`.

For a production client connecting to a known server, a stronger configuration is generally preferable:

```text
sslmode=verify-full
```

This requires the appropriate trusted CA certificate and hostname verification.

### Compare SSL modes

| Mode | Behaviour |
|---|---|
| disable | No TLS |
| allow | Try non-TLS first, then TLS |
| prefer | Try TLS first, then non-TLS |
| require | Require TLS encryption |
| verify-ca | Require TLS and verify certificate chain |
| verify-full | Require TLS, verify certificate chain and server hostname |

### Verify a connection

```sql
SELECT
    ssl,
    version,
    cipher,
    bits
FROM pg_stat_ssl
WHERE pid = pg_backend_pid();
```

If the connection uses TLS, the `ssl` field should be true.

### Important lesson

Encryption without correct server identity verification can leave room for man-in-the-middle attacks.

---

# 🧩 12. What Is pgcrypto?

PostgreSQL offers an extension called `pgcrypto`.

It provides cryptographic functions such as:

- Hashing.
- Message authentication.
- Encryption and decryption.
- Random-byte generation.
- Password-verification helpers.

First, check whether it is available:

```sql
SELECT *
FROM pg_available_extensions
WHERE name = 'pgcrypto';
```

If the required package is installed and the role has permission:

```sql
CREATE EXTENSION pgcrypto;
```

### Important distinction

Installing the PostgreSQL extension package at the operating-system level and enabling the extension in a database are separate steps.

The extension must be available to the server installation before `CREATE EXTENSION` can succeed.

### Inspect installed extensions

```sql
SELECT
    extname,
    extversion
FROM pg_extension;
```

---

# 🔐 13. Hashing with pgcrypto

Let's create a hash.

```sql
SELECT digest(
    'DHritii Database Security',
    'sha256'
);
```

The result is a binary digest.

To display it in hexadecimal:

```sql
SELECT encode(
    digest(
        'DHritii Database Security',
        'sha256'
    ),
    'hex'
);
```

### What does SHA-256 do?

SHA-256 produces a fixed-length 256-bit digest.

Different input messages generally produce different outputs, although cryptographic hash collisions are mathematically possible.

A cryptographic hash is designed to make finding such collisions computationally difficult.

### Important warning

A fast general-purpose hash such as SHA-256 is not sufficient by itself for storing human passwords.

Human passwords have limited entropy and can be guessed.

Use an appropriate password-hashing algorithm such as Argon2id, bcrypt or scrypt for application passwords.

### Hashing use cases

- Data fingerprints.
- Integrity checking.
- File verification.
- Cryptographic protocol components.
- Content identification.

Do not confuse a checksum, a cryptographic hash and a digital signature.

They solve different security problems.

---

# 🔏 14. HMAC — Message Authentication Codes

A hash alone does not prove that a trusted party created the message.

Imagine an attacker changes a message and calculates a new SHA-256 hash.

The attacker can provide both the modified message and its new hash.

A plain hash does not establish who created the value.

HMAC solves a different problem.

HMAC uses a secret key with a cryptographic hash function to produce a message authentication code.

Example:

```sql
SELECT encode(
    hmac(
        'DHritii Transaction 1001',
        'replace_with_secure_key',
        'sha256'
    ),
    'hex'
);
```

### Visualisation

```text
          MESSAGE
             |
             v
       HMAC ALGORITHM
             ^
             |
         SECRET KEY
             |
             v
       AUTHENTICATION
            TAG
```

A verifier with the correct key can independently calculate and verify the tag.

### HMAC can help provide

- Message integrity.
- Authentication of message origin among parties sharing the secret.

### HMAC does not provide

- Confidentiality.
- Non-repudiation.
- Protection if the secret key is compromised.

### Example use cases

- Signed internal messages.
- Webhook verification.
- Integrity protection for application data.
- Cryptographic protocol components.

For application protocols, use established libraries and standards rather than inventing your own message-signing format.

---

# 🔐 15. Encryption and Decryption with pgcrypto

`pgcrypto` provides functions for symmetric encryption and decryption.

One commonly discussed function is `pgp_sym_encrypt`.

Example:

```sql
SELECT pgp_sym_encrypt(
    'Sensitive student information',
    'replace_with_secure_encryption_key'
);
```

The result is encrypted binary data.

To decrypt:

```sql
SELECT pgp_sym_decrypt(
    encrypted_column,
    'replace_with_secure_encryption_key'
);
```

### Important security warning

The example key is only a demonstration.

Never hardcode a real encryption key in application SQL, source code or migration files.

Also, do not store the encryption key alongside the ciphertext in the same database table.

### Example encrypted-data table

```sql
CREATE TABLE protected_student_data (
    record_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    student_id BIGINT NOT NULL,

    encrypted_information BYTEA NOT NULL,

    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

The application can encrypt the sensitive value before inserting it, or use carefully designed database-side cryptographic operations.

### Important trade-offs

Application-side encryption can reduce exposure of plaintext to database administrators and database logs, depending on the architecture.

Database-side encryption may simplify SQL workflows but means the database execution environment handles the key and plaintext.

Choose the design based on the threat model.

---

# 🧠 16. Encryption Design — Where Should Encryption Happen?

There are several possible layers.

## Option A — Storage encryption

Encrypt the underlying storage volume.

```text
APPLICATION
     |
     v
POSTGRESQL
     |
     v
ENCRYPTED VOLUME
     |
     v
PHYSICAL STORAGE
```

Useful when protecting against storage-device theft or certain infrastructure-level exposures.

It does not protect plaintext from an authorised database session.

## Option B — Database-side encryption

The database performs cryptographic operations using extensions or other database-side mechanisms.

```text
APPLICATION
     |
     v
POSTGRESQL
     |
     v
CRYPTographic FUNCTION
     |
     v
ENCRYPTED COLUMN
```

This can protect stored field contents from some forms of direct data inspection, but database execution and key access must be carefully controlled.

## Option C — Application-side encryption

The application encrypts sensitive data before sending it to PostgreSQL.

```text
       APPLICATION
            |
            v
       ENCRYPTION
            |
            v
       CIPHERTEXT
            |
            v
       POSTGRESQL
            |
            v
       STORED DATA
```

This can reduce the database's access to plaintext.

However, the application and key-management infrastructure become responsible for cryptographic correctness and key availability.

### Comparison

| Approach | Main protection | Important limitation |
|---|---|---|
| Storage encryption | Stored media | Database can still access plaintext |
| Database-side encryption | Selected stored fields | Database execution environment handles keys |
| Application-side encryption | Selected application data | Application must manage encryption and decryption |
| TLS | Network communication | Does not protect stored data |

### Important design principle

Encryption is not a substitute for access control.

A user who is legitimately authorised to retrieve and decrypt a record may still expose it through application bugs.

---

# 🗃️ 17. Sensitive Data Classification

Not every database column needs the same security treatment.

Consider this example:

| Data | Example | Possible protection |
|---|---|---|
| Public course title | SQL Fundamentals | Ordinary access controls |
| Student email | aman@example.com | Access controls and appropriate privacy protection |
| Student address | Personal address | Restricted access and possibly field encryption |
| Password | Password verifier | Dedicated password hashing |
| API secret | Service credential | Secrets manager |
| Payment token | Provider reference | Restricted access and provider-specific protection |
| Encryption key | Cryptographic key | Dedicated key-management system |

### Data classification levels

A simple classification system:

```text
PUBLIC
  |
  v
INTERNAL
  |
  v
CONFIDENTIAL
  |
  v
RESTRICTED
```

Each classification can have different:

- Access rules.
- Retention rules.
- Encryption requirements.
- Audit requirements.
- Backup requirements.
- Incident-response procedures.

### Engineering lesson

Do not encrypt everything blindly.

First identify what is sensitive, why it is sensitive, who needs it and how it will be used.

Encryption can affect indexing, search, performance and application functionality.

---

# 📜 18. Database Auditing — Who Did What and When?

Imagine a student reports:

> My learning progress changed from 90% to 20%, but I never changed it.

What do we investigate?

We need evidence.

Questions include:

- Which database operation occurred?
- When did it occur?
- Which database role executed it?
- Which application service was involved?
- What changed?
- Was the operation authorised?
- Was the change part of a transaction that committed?

This is where auditing becomes important.

### Technical definition

**Database auditing is the systematic recording and examination of database activity to support accountability, security monitoring, compliance and incident investigation.**

### Visualisation — Database event recorder

```text
       DATABASE ACTIVITY
              |
       ┌──────┼──────┐
       |      |      |
       v      v      v
     SELECT INSERT UPDATE
       |      |      |
       └──────┼──────┘
              |
              v
        AUDIT SYSTEM
              |
              v
        AUDIT RECORDS
              |
              v
       SECURITY ANALYSIS
              |
              v
       INCIDENT INVESTIGATION
```

---

# 🧩 19. PostgreSQL Logging Fundamentals

PostgreSQL has built-in logging capabilities.

Inspect important settings:

```sql
SHOW logging_collector;

SHOW log_destination;

SHOW log_directory;

SHOW log_filename;

SHOW log_statement;

SHOW log_min_duration_statement;
```

### Important settings

| Setting | Purpose |
|---|---|
| `logging_collector` | Enables PostgreSQL's logging collector process |
| `log_destination` | Selects log output destinations |
| `log_directory` | Configures the log directory when applicable |
| `log_filename` | Defines log filename pattern |
| `log_statement` | Controls statement logging categories |
| `log_min_duration_statement` | Logs statements exceeding a duration threshold |
| `log_connections` | Logs connection attempts and authentication-related events |
| `log_disconnections` | Logs session disconnections |

### Example configuration

```conf
logging_collector = on

log_destination = 'stderr'

log_statement = 'ddl'

log_min_duration_statement = '1000ms'

log_connections = on

log_disconnections = on
```

This is an illustrative configuration.

Actual values should be selected according to the deployment environment, logging infrastructure and privacy requirements.

### Important warning

Logging every SQL statement can create:

- Large log volumes.
- Performance overhead.
- Sensitive-data exposure.
- Additional storage requirements.

SQL statements may contain personal information or secrets.

Avoid logging passwords, access tokens or other sensitive values.

---

# 🔍 20. Slow Query Logging

Imagine a DHritii dashboard takes 12 seconds to load.

We need to identify the slow query.

PostgreSQL can log statements exceeding a configured duration.

Example:

```conf
log_min_duration_statement = '1000ms'
```

This means statements taking at least the configured duration are logged.

A value of `-1` disables duration-based statement logging.

A value of `0` logs all completed statements, which can generate substantial output.

### Example investigation workflow

```text
      USER REPORTS SLOW PAGE
                |
                v
         IDENTIFY API REQUEST
                |
                v
         CORRELATE DB ACTIVITY
                |
                v
          INSPECT SLOW LOGS
                |
                v
          FIND SLOW QUERY
                |
                v
          EXPLAIN ANALYZE
                |
                v
         OPTIMISE AND VERIFY
```

### Important distinction

A slow SQL statement does not necessarily mean PostgreSQL is the only source of application latency.

Network delays, application processing, connection-pool waits and external services may also contribute.

---

# 🧾 21. Audit Table — Build a Simple Audit System

PostgreSQL triggers can capture selected row changes.

Let's create an audit table.

```sql
CREATE TABLE student_progress_audit (
    audit_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    student_id BIGINT NOT NULL,

    operation TEXT NOT NULL,

    old_progress NUMERIC(5, 2),

    new_progress NUMERIC(5, 2),

    database_user TEXT NOT NULL,

    changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```

Now create a trigger function:

```sql
CREATE OR REPLACE FUNCTION audit_student_progress()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    INSERT INTO student_progress_audit (
        student_id,
        operation,
        old_progress,
        new_progress,
        database_user
    )
    VALUES (
        NEW.student_id,
        TG_OP,
        OLD.completion_percentage,
        NEW.completion_percentage,
        session_user
    );

    RETURN NEW;

END;
$$;
```

Create the trigger:

```sql
CREATE TRIGGER student_progress_audit_trigger
AFTER UPDATE OF completion_percentage
ON student_learning_history
FOR EACH ROW
WHEN (
    OLD.completion_percentage
    IS DISTINCT FROM
    NEW.completion_percentage
)
EXECUTE FUNCTION audit_student_progress();
```

### What happens?

When a student's completion percentage changes:

1. PostgreSQL processes the UPDATE.
2. The AFTER trigger executes.
3. The trigger function inserts an audit record.
4. The audit row participates in the same transaction.

### Important caveat

If the original transaction rolls back, the audit insert performed by this trigger also rolls back.

Therefore, this trigger records committed database changes when the surrounding transaction commits.

It does not independently record every attempted or failed operation.

### Important identity caveat

`session_user` identifies the authenticated database session user.

If all application users share one database role, `session_user` identifies the shared application role, not the individual student.

For individual-user attribution, the application needs a trustworthy identity-propagation and audit design.

---

# 🧠 22. Audit Logs vs Application Logs

These are related but different.

| Audit logs | Application logs |
|---|---|
| Record database activity | Record application events |
| May record database role | May record application user |
| Capture database-side changes | Capture business workflow |
| Useful for database investigation | Useful for application investigation |
| Can include SQL activity | Can include request context |

Example:

A student updates their profile.

Application log:

```text
User 101 updated profile through /api/profile
```

Database audit log:

```text
UPDATE students
student_id = 101
database_role = dhritii_runtime
```

Together, they provide better investigative context.

### Important warning

Do not assume that one log source provides a complete audit trail.

For reliable investigation, use correlated events with:

- Request IDs.
- Trace IDs.
- Authenticated application identities.
- Database session information.
- Timestamps.
- Transaction outcomes.

---

# 🛡️ 23. pgAudit — Advanced PostgreSQL Auditing

PostgreSQL has an ecosystem extension called `pgAudit`.

It provides detailed session and object audit logging.

It can help record selected database activity for audit and compliance requirements.

### Typical audit categories

- READ.
- WRITE.
- FUNCTION.
- ROLE.
- DDL.
- MISC.
- MISC_SET.

The exact configuration options depend on the installed pgAudit version and PostgreSQL compatibility.

### Basic installation workflow

First verify availability:

```sql
SELECT *
FROM pg_available_extensions
WHERE name = 'pgaudit';
```

If the package is installed and the extension is available, pgAudit commonly requires shared-library preload configuration.

For example:

```conf
shared_preload_libraries = 'pgaudit'
```

This setting requires a PostgreSQL restart.

Then, in the target database:

```sql
CREATE EXTENSION pgaudit;
```

Configure the appropriate audit settings according to the installed extension version.

### Important caveats

- pgAudit is an extension, not a built-in default auditing system.
- It must be installed for the relevant PostgreSQL server build.
- Preload configuration requires a restart.
- Audit settings should be tested before production use.
- Excessive auditing can generate very large logs.
- Audit logs must be protected against unauthorised modification and deletion.
- Audit logs may themselves contain sensitive information.

### Engineering lesson

Audit logging must be designed around the questions investigators and compliance teams actually need to answer.

Logging everything without a retention, access and storage strategy can create another security problem.

---

# 🔎 24. Monitor Database Sessions

PostgreSQL exposes runtime activity through system views.

One important view is:

```sql
pg_stat_activity
```

Example:

```sql
SELECT
    pid,
    usename,
    datname,
    application_name,
    client_addr,
    state,
    query_start,
    state_change
FROM pg_stat_activity
ORDER BY query_start NULLS LAST;
```

This helps inspect active sessions.

### Find long-running queries

```sql
SELECT
    pid,
    usename,
    application_name,
    now() - query_start AS query_duration,
    state,
    query
FROM pg_stat_activity
WHERE state = 'active'
  AND query_start IS NOT NULL
ORDER BY query_duration DESC;
```

### Find idle-in-transaction sessions

```sql
SELECT
    pid,
    usename,
    application_name,
    now() - state_change AS idle_duration
FROM pg_stat_activity
WHERE state = 'idle in transaction'
ORDER BY idle_duration DESC;
```

### Why does this matter?

Long-running transactions can:

- Hold locks.
- Retain old MVCC snapshots.
- Delay vacuum cleanup.
- Increase resource consumption.
- Contribute to performance problems.

### Important security detail

Access to query text and session details may be restricted.

Do not assume every database role can inspect every session.

---

# 🚨 25. Incident Investigation — Suspicious Database Access

Imagine DHritii monitoring detects a database connection from an unexpected client address.

What should we do?

Do not immediately start deleting logs or killing random processes. 😅

Follow a controlled incident-response workflow.

### Incident-response pipeline

```text
        SECURITY ALERT
              |
              v
        VERIFY THE EVENT
              |
              v
        IDENTIFY THE ROLE
              |
              v
        INSPECT CONNECTION
              |
              v
        CORRELATE LOGS
              |
              v
       ASSESS DATA EXPOSURE
              |
              v
        CONTAIN THE THREAT
              |
              v
        ROTATE CREDENTIALS
              |
              v
        RESTORE TRUST
              |
              v
        DOCUMENT INCIDENT
```

### Investigation questions

- Which role connected?
- Which database was accessed?
- Which client address was used?
- Was TLS enabled?
- Was authentication successful?
- Which queries were executed?
- Were sensitive tables accessed?
- Did data change?
- Were credentials exposed?
- Did the attacker obtain access to encryption keys?

### Possible containment actions

Depending on the incident:

- Disable or rotate compromised credentials.
- Restrict network access.
- Revoke unnecessary privileges.
- Terminate confirmed malicious sessions.
- Isolate affected services.
- Preserve relevant logs.
- Validate database integrity.

### Important warning

Do not terminate sessions blindly.

A legitimate migration, backup or replication operation may be active.

Investigate before disruptive actions unless an urgent containment decision is justified.

---

# 🗄️ 26. Backup Encryption

Remember Module 20?

We learned logical and physical PostgreSQL backups.

Now let's connect backup engineering with encryption.

A backup may contain almost the entire database.

If it is stolen, it can expose:

- Student information.
- Emails.
- Learning history.
- Organisation records.
- Internal application data.

Therefore, backup protection is essential.

### Backup protection architecture

```text
        POSTGRESQL
             |
             v
       BACKUP PROCESS
             |
             v
       BACKUP ARTIFACT
             |
             v
       ENCRYPTION
             |
             v
       ENCRYPTED BACKUP
             |
             v
       SEPARATE STORAGE
             |
             v
       PROTECTED KEY STORE
```

### Example using GPG

A logical backup can be encrypted using an established encryption tool.

First create the backup:

```bash
pg_dump -Fc -d dhritii_data_lab -f dhritii.dump
```

Then encrypt it using a public-key recipient:

```bash
gpg --encrypt \
    --recipient backup-security@example.com \
    --output dhritii.dump.gpg \
    dhritii.dump
```

The recipient's private key is needed for decryption.

### Important precautions

- Protect private keys separately.
- Restrict backup storage permissions.
- Use secure transport.
- Verify encrypted backups.
- Test decryption and restoration.
- Maintain independent key-recovery procedures.
- Do not delete the original backup until the encrypted copy is verified and retention rules permit it.

### Critical lesson

An encrypted backup that cannot be decrypted during disaster recovery is not a useful backup.

Key recovery must be tested as part of disaster-recovery exercises.

---

# 🔄 27. Key Rotation and Credential Rotation

Keys and passwords should not be assumed to remain safe forever.

A key may need rotation because:

- It reaches its planned lifecycle limit.
- An employee leaves.
- A credential is exposed.
- A security policy changes.
- Cryptographic parameters become outdated.

### Example credential rotation

```text
      OLD CREDENTIAL
             |
             v
       CREATE NEW
       CREDENTIAL
             |
             v
       UPDATE SERVICE
       CONFIGURATION
             |
             v
       VERIFY NEW LOGIN
             |
             v
       REVOKE OLD
       CREDENTIAL
             |
             v
       MONITOR SYSTEM
```

### Zero-downtime rotation considerations

For production systems, rotation may require an overlap period in which both old and new credentials are temporarily supported.

This depends on the authentication architecture.

After all clients have switched successfully, revoke the old credential.

### Important distinction

Password rotation, encryption-key rotation and TLS certificate rotation are different operational processes.

They have different dependencies and failure modes.

---

# 🧪 28. Complete Practical Lab — DHritii Security Foundation

Use a disposable development database.

Do not use real student information or production secrets.

## Step 1 — Inspect password encryption configuration

```sql
SHOW password_encryption;
```

## Step 2 — Configure SCRAM for new passwords

```sql
ALTER SYSTEM
SET password_encryption = 'scram-sha-256';
```

Reload:

```sql
SELECT pg_reload_conf();
```

## Step 3 — Set a test role password

```sql
ALTER ROLE dhritii_runtime
PASSWORD 'replace_with_local_secret';
```

## Step 4 — Inspect TLS status

```sql
SELECT
    ssl,
    version,
    cipher
FROM pg_stat_ssl
WHERE pid = pg_backend_pid();
```

## Step 5 — Inspect logging configuration

```sql
SHOW logging_collector;

SHOW log_destination;

SHOW log_statement;

SHOW log_min_duration_statement;
```

## Step 6 — Inspect database activity

```sql
SELECT
    pid,
    usename,
    application_name,
    client_addr,
    state
FROM pg_stat_activity;
```

## Step 7 — Create an audit table

```sql
CREATE TABLE security_audit_demo (
    audit_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    event_name TEXT NOT NULL,

    database_role TEXT NOT NULL,

    event_time TIMESTAMPTZ DEFAULT NOW()
);
```

## Step 8 — Create an audit trigger

```sql
CREATE OR REPLACE FUNCTION audit_demo_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    INSERT INTO security_audit_demo (
        event_name,
        database_role
    )
    VALUES (
        'STUDENT_RECORD_INSERT',
        session_user
    );

    RETURN NEW;

END;
$$;
```

Attach it:

```sql
CREATE TRIGGER audit_demo_insert_trigger
AFTER INSERT
ON students
FOR EACH ROW
EXECUTE FUNCTION audit_demo_insert();
```

## Step 9 — Test the audit record

Insert a test student using the appropriate organisation ID:

```sql
INSERT INTO students (
    organisation_id,
    student_name,
    email
)
VALUES (
    10,
    'Security Test Student',
    'security-test@example.com'
);
```

Inspect the audit table:

```sql
SELECT *
FROM security_audit_demo
ORDER BY audit_id DESC;
```

## Step 10 — Verify backup protection

Create a disposable logical backup, encrypt it and verify that the authorised key can decrypt it.

Then restore it into a separate disposable database.

Do not treat encryption verification as a substitute for restore testing.

---

# ⚠️ 29. Common Security Mistakes

| Mistake | Risk | Better approach |
|---|---|---|
| Storing plaintext passwords | Credential exposure | Dedicated password hashing |
| Hardcoding database credentials | Secret leakage | Environment or secret management |
| Using TLS without hostname verification | Server impersonation risk | Appropriate certificate verification |
| Storing encryption keys with ciphertext | Both can be stolen together | Separate key management |
| Using one key for everything | Larger compromise impact | Separate keys by purpose |
| Logging passwords | Sensitive-data exposure | Redact secrets |
| Logging every query blindly | Huge logs and privacy risks | Targeted logging |
| Assuming hashes are encryption | Incorrect security design | Understand cryptographic purpose |
| Assuming disk encryption protects active sessions | Plaintext may still be accessible | Layered security |
| Ignoring backup encryption | Backup data exposure | Encrypt and test backups |
| Keeping old credentials after rotation | Continued access risk | Revoke old credentials |
| Using weak database roles | Privilege escalation | Least privilege |
| Treating audit tables as tamper-proof | Audit manipulation | Restrict access and protect external logs |

---

# 🏭 30. Industry Case Study — DHritii Security Architecture

Let's combine everything into a practical architecture.

DHritii has:

- A React frontend.
- A Python backend.
- PostgreSQL.
- Background workers.
- Backup infrastructure.
- External integrations.

### Security architecture

```text
                USER DEVICE
                     |
                     v
              HTTPS / TLS
                     |
                     v
              REACT FRONTEND
                     |
                     v
              BACKEND API
                     |
          ┌──────────┴──────────┐
          |                     |
          v                     v
    AUTHENTICATION         AUTHORISATION
          |                     |
          └──────────┬──────────┘
                     |
                     v
              DATABASE SERVICE
                     |
                     v
              TLS CONNECTION
                     |
                     v
                POSTGRESQL
                     |
         ┌───────────┼───────────┐
         |           |           |
         v           v           v
       RLS       ENCRYPTION    AUDITING
         |           |           |
         └───────────┼───────────┘
                     |
                     v
               PROTECTED DATA
                     |
          ┌──────────┴──────────┐
          |                     |
          v                     v
       BACKUPS              MONITORING
          |                     |
          v                     v
     ENCRYPTED              ALERTS
      STORAGE
```

### Recommended security responsibilities

| Component | Responsibility |
|---|---|
| Frontend | Secure interaction, no database secrets |
| Backend | Authentication and business authorisation |
| PostgreSQL | Data integrity, privileges and RLS |
| TLS | Protect network communication |
| Key management | Protect encryption keys |
| Audit system | Record important activity |
| Monitoring | Detect unusual behaviour |
| Backup system | Recover data safely |
| Incident response | Contain and investigate compromise |

### Important architecture principle

No single security feature protects the entire system.

Security comes from layered controls, correct configuration and continuous verification.

---

# 📝 31. AKTU Examination Preparation

## Important theory questions

**Q1. Define encryption.**

Encryption is the process of transforming readable plaintext into ciphertext using a cryptographic algorithm and key.

**Q2. What is encryption at rest?**

It protects stored information using mechanisms such as encrypted disks, storage volumes or application-level encryption.

**Q3. What is encryption in transit?**

It protects information while moving across a network, commonly using TLS.

**Q4. Differentiate symmetric and asymmetric encryption.**

Symmetric encryption uses the same secret key for encryption and decryption, while asymmetric cryptography uses a related public/private key pair for supported cryptographic operations.

**Q5. What is SCRAM-SHA-256?**

It is a challenge-response password-authentication mechanism supported by PostgreSQL.

**Q6. Differentiate hashing and encryption.**

Encryption is designed to be reversible with the correct key, while cryptographic hashing produces a digest that is not intended to be reversed.

**Q7. What is a salt?**

A salt is a random value used with password hashing to make independently stored password verifiers distinct.

**Q8. What is HMAC?**

HMAC is a keyed message-authentication construction that provides integrity and authentication among parties sharing a secret key.

**Q9. What is database auditing?**

Database auditing records and examines database activity for accountability, security and investigation.

**Q10. What is key management?**

Key management includes generating, storing, controlling, rotating, revoking and destroying cryptographic keys.

**Q11. What is TLS?**

Transport Layer Security is a cryptographic protocol that protects communication between network endpoints.

**Q12. What is pgcrypto?**

`pgcrypto` is a PostgreSQL extension providing cryptographic functions such as hashing, message authentication and encryption.

**Q13. What is pgAudit?**

pgAudit is an extension that provides detailed PostgreSQL audit logging.

**Q14. Why should database backups be encrypted?**

Because backups may contain sensitive information and can be exposed independently of the running database.

---

# 🧠 32. GATE-Style Conceptual Questions

**Q1.** Which encryption method uses one shared secret key?

Answer: Symmetric encryption.

**Q2.** Which cryptographic approach uses public/private key pairs?

Answer: Asymmetric cryptography.

**Q3.** Does SHA-256 encryption provide reversible confidentiality?

Answer: No. SHA-256 is a hash function.

**Q4.** What is the primary purpose of a salt in password storage?

Answer: To make independently stored password hashes distinct and frustrate precomputed attacks.

**Q5.** Which PostgreSQL authentication mechanism uses challenge-response authentication with SHA-256?

Answer: SCRAM-SHA-256.

**Q6.** Which PostgreSQL file configures host-based authentication rules?

Answer: `pg_hba.conf`.

**Q7.** Does `sslmode=require` provide the same hostname verification as `verify-full`?

Answer: No.

**Q8.** What does HMAC provide?

Answer: Message integrity and authentication using a shared secret.

**Q9.** Does encryption at rest automatically protect data returned by an authorised database query?

Answer: No.

**Q10.** What is the purpose of a database audit log?

Answer: Recording activity for accountability and investigation.

**Q11.** Why must encryption keys be stored separately from encrypted backups?

Answer: To reduce the risk of an attacker obtaining both the protected data and its decryption key.

**Q12.** Does a trigger-based audit insert survive if its surrounding transaction rolls back?

Answer: No. It participates in the same transaction.

---

# 🧪 33. Knowledge Check

### Question 1

Which security property protects information from unauthorised reading?

A. Availability  
B. Confidentiality  
C. Replication  
D. Normalisation

### Question 2

Which mechanism protects data travelling across a network?

A. TLS  
B. VACUUM  
C. B-tree  
D. WAL

### Question 3

Which PostgreSQL authentication mechanism uses SCRAM-SHA-256?

A. Password challenge-response authentication  
B. Table partitioning  
C. Query planning  
D. Logical replication

### Question 4

Which is designed to be reversible using a key?

A. Hashing  
B. Encryption  
C. Normalisation  
D. Indexing

### Question 5

Which is suitable for password storage?

A. Plaintext  
B. Reversible encryption alone  
C. Dedicated password hashing  
D. Base64 encoding

### Question 6

What does HMAC provide?

A. Confidentiality only  
B. Integrity and authentication using a secret key  
C. Database replication  
D. Data compression

### Question 7

Which PostgreSQL extension provides cryptographic functions?

A. pgcrypto  
B. pg_trgm  
C. PostGIS  
D. btree_gin

### Question 8

What is the purpose of database auditing?

A. Increase table size  
B. Record and investigate database activity  
C. Replace authentication  
D. Remove constraints

### Question 9

What should be stored separately from encrypted backups?

A. SQL table names  
B. Encryption keys  
C. Database column aliases  
D. Query comments

### Question 10

Does `sslmode=require` guarantee hostname verification?

A. Yes  
B. No

**Answer key:** 1-B, 2-A, 3-A, 4-B, 5-C, 6-B, 7-A, 8-B, 9-B, 10-B.

---

# 🏆 34. Independent Engineering Challenges

## Beginner Challenges

1. Explain the CIA triad.
2. Differentiate encryption and hashing.
3. Explain encryption at rest.
4. Explain encryption in transit.
5. Inspect PostgreSQL password-encryption settings.
6. Inspect `pg_hba.conf`.
7. Inspect TLS status using `pg_stat_ssl`.
8. Configure a local test role.
9. Inspect PostgreSQL logging settings.
10. Create a simple audit table.

## Intermediate Challenges

11. Configure SCRAM-SHA-256 authentication.
12. Establish a TLS-protected PostgreSQL connection.
13. Verify certificate validation.
14. Install and enable `pgcrypto`.
15. Calculate SHA-256 digests.
16. Generate HMAC values.
17. Encrypt and decrypt test information.
18. Create an audit trigger.
19. Inspect database sessions.
20. Encrypt a logical backup.

## Advanced Challenges

21. Design an encryption-key lifecycle.
22. Implement a credential-rotation procedure.
23. Design an application-side encryption workflow.
24. Design secure TLS certificate renewal.
25. Integrate database and application audit events.
26. Investigate simulated suspicious database access.
27. Implement encrypted backup recovery.
28. Design audit-log retention.
29. Build a database security monitoring dashboard.
30. Document a complete security incident runbook.

## Professional Challenge — DHritii Database Security System

Build a practical database security architecture for DHritii.

### Required features

- SCRAM-SHA-256 authentication.
- TLS-protected database connections.
- Secure credential configuration.
- Encryption strategy for sensitive information.
- Separate key-management design.
- `pgcrypto` laboratory.
- Database activity monitoring.
- Audit logging.
- Backup encryption.
- Credential-rotation procedure.
- Security incident runbook.
- Security documentation.

### Required evidence

- PostgreSQL authentication configuration.
- TLS connection verification.
- Database role design.
- Secret-management configuration.
- Encryption architecture.
- Key-management documentation.
- Audit table and trigger.
- Logging configuration.
- Monitoring queries.
- Encrypted backup.
- Successful restore test.
- Incident-response checklist.
- Security testing report.

---

# 📋 35. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| CIA triad | Explain confidentiality, integrity and availability |
| Encryption | Explain plaintext, ciphertext and keys |
| Encryption at rest | Design storage protection |
| Encryption in transit | Configure TLS |
| Symmetric encryption | Explain shared-key encryption |
| Asymmetric cryptography | Explain public/private keys |
| SCRAM | Configure PostgreSQL password authentication |
| Password hashing | Explain salt and password verifiers |
| Credential security | Remove hardcoded secrets |
| Key management | Design rotation and recovery |
| pgcrypto | Perform cryptographic laboratory exercises |
| HMAC | Generate and verify message authentication codes |
| Database logging | Configure useful PostgreSQL logs |
| Auditing | Record selected database activity |
| Monitoring | Inspect database sessions |
| Backup encryption | Encrypt and restore backups |
| Incident response | Investigate suspicious access |

### L2 completion standard

You should be able to implement a layered PostgreSQL security foundation that protects credentials, network communication, sensitive stored information and important database activity.

---

# 🔗 36. Knowledge Bridge — Module 32

Congratulations! 🎉

You now understand how encryption, authentication, key management, auditing and monitoring work together to protect a database. 🛡️

But there is one more important question.

Imagine DHritii is receiving thousands of requests every second.

How do we know whether the database is healthy?

How do we detect:

- CPU saturation?
- Memory pressure?
- Slow queries?
- Connection exhaustion?
- Replication lag?
- Lock contention?
- Storage growth?
- Autovacuum problems?

We need to observe the database continuously instead of waiting for users to report that something is broken. 😅

## 🚀 Next Module 32 — PostgreSQL Monitoring, Observability and Operational Diagnostics

We will explore:

- Monitoring versus observability.
- PostgreSQL statistics views.
- `pg_stat_activity`.
- `pg_stat_database`.
- `pg_stat_user_tables`.
- `pg_stat_user_indexes`.
- `pg_stat_statements`.
- Connection monitoring.
- Lock monitoring.
- Buffer-cache observations.
- WAL monitoring.
- Replication monitoring.
- Autovacuum monitoring.
- Disk and storage monitoring.
- Logging and alerting.
- Performance dashboards.
- Incident diagnosis.
- Practical DHritii PostgreSQL observability lab.

---

# ❤️ Final Engineering Reminder

Database security is not a single SQL command. 🔐

Remember these principles:

1. **Confidentiality protects secrets.** 🔒
2. **Integrity protects correctness.** 🧱
3. **Availability keeps services usable.** ⚡
4. **Encryption at rest protects stored information.** 💾
5. **TLS protects network communication.** 🌐
6. **SCRAM-SHA-256 protects database password authentication.** 🔑
7. **Password hashing is different from encryption.** 🧠
8. **Encryption keys need independent protection.** 🗝️
9. **Secrets should never be hardcoded into source code.** 🚫
10. **Auditing helps establish accountability.** 📜
11. **Monitoring helps detect operational and security problems.** 👀
12. **Encrypted backups must be tested through actual recovery.** 🧪

The real engineering milestone is not simply making data unreadable. 😎

It is ensuring that the right people and services can use the right information, while unauthorised access is prevented, detected and investigated. ❤️
