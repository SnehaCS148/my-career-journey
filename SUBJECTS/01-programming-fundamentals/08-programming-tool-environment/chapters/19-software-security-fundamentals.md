# 🔐 Chapter 19 — Software Security Fundamentals, Secure Coding Practices & Vulnerability Awareness

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 19  
**Level:** Beginner → Intermediate → Advanced Engineering Practice  
**Career Connection:** C/C++, Python, Linux, Android, AOSP, Open Source & GSoC

---

# 🎯 1. Learning Objectives

By completing this chapter, you should be able to:

- 🧠 Understand software security fundamentals.
- 🔍 Understand common security vulnerabilities.
- 🔐 Differentiate authentication and authorization.
- 🛡️ Understand the CIA security triad.
- ⚙️ Understand secure coding principles.
- 🚨 Identify common programming security mistakes.
- 🔑 Understand password hashing and encryption.
- 🌐 Understand HTTPS and TLS fundamentals.
- 🗄️ Prevent SQL injection.
- 🧩 Understand cross-site scripting (XSS).
- 📁 Understand path traversal vulnerabilities.
- 💻 Apply secure C/C++ programming practices.
- 🐍 Write safer Python applications.
- 🌐 Understand JavaScript and web security.
- 📱 Understand Android application security.
- 🐧 Understand Linux permissions and privilege management.
- 📦 Understand dependency and supply-chain security.
- 🔬 Understand vulnerability assessment.
- 🧪 Integrate security checks into development workflows.
- 🚀 Develop a security-conscious engineering mindset.

---

# 🧠 2. What Is Software Security?

Imagine you develop an application that stores:

- Usernames.
- Passwords.
- Personal information.
- Messages.
- Authentication tokens.
- Financial records.

The application works correctly.

Users can register, log in and use its features.

But suppose someone can access another user's account without permission.

The application is functionally working, but its security has failed.

This illustrates an important distinction:

**Software correctness and software security are related, but they are not the same thing.**

### Definition

Software security is the discipline of designing, developing, testing and maintaining software to protect its data, functionality and resources against unauthorized access, misuse, modification and disruption.

Security must be considered throughout the software development lifecycle.

## 2.1 Why Is Software Security Important?

Security problems can cause:

- Unauthorized access.
- Data theft.
- Account compromise.
- Financial losses.
- Service disruption.
- Privacy violations.
- System manipulation.
- Loss of user trust.

### Example

Suppose a messaging application stores authentication tokens insecurely.

If an attacker obtains a valid token, they may be able to impersonate its owner.

The problem may not be in the messaging feature itself. It may be in the application's authentication and credential-storage design.

## 2.2 Security Is Not Just a Final Testing Step

A common beginner mistake is to develop the entire application and think about security only before deployment.

A better approach:

```text
          Requirements
               |
               v
         Security Design
               |
               v
        Secure Development
               |
               v
          Security Testing
               |
               v
          Code Review
               |
               v
           Deployment
               |
               v
       Continuous Monitoring
               |
               v
       Security Maintenance
```

Security is a continuous engineering responsibility.

---

# 🛡️ 3. The CIA Security Triad

The CIA triad is a fundamental information-security model.

It consists of:

1. Confidentiality.
2. Integrity.
3. Availability.

## 3.1 Confidentiality

Confidentiality ensures that information is accessible only to authorized individuals or systems.

Example:

A student should not be able to view another student's private examination records without permission.

Common controls:

- Authentication.
- Access control.
- Encryption.
- Secure communication.
- Data classification.

## 3.2 Integrity

Integrity ensures that information remains accurate and is not modified without authorization.

Example:

A banking application should prevent unauthorized modification of account balances.

Common controls:

- Access permissions.
- Cryptographic hashes.
- Digital signatures.
- Database constraints.
- Audit logs.

## 3.3 Availability

Availability ensures that authorized users can access services and information when required.

Example:

A university examination portal should remain accessible during result publication.

Common controls:

- Backups.
- Redundancy.
- Monitoring.
- Disaster recovery.
- Capacity planning.
- DDoS mitigation.

## 3.4 CIA Triad Diagram

```text
                 SECURITY
                    |
          +---------+---------+
          |         |         |
          v         v         v
    Confidentiality Integrity Availability
          |         |         |
          v         v         v
       Privacy    Accuracy   Access
```

## 3.5 Comparison

| Principle | Main Objective | Example |
|---|---|---|
| Confidentiality | Prevent unauthorized disclosure | Encrypt private messages |
| Integrity | Prevent unauthorized modification | Verify signed updates |
| Availability | Keep services accessible | Maintain service redundancy |

---

# 🔍 4. Important Security Terminology

Before learning vulnerabilities, understand these concepts.

| Term | Meaning |
|---|---|
| Asset | Something valuable that needs protection |
| Threat | Potential cause of harm |
| Vulnerability | Weakness that may be exploited |
| Exploit | A method or action that takes advantage of a vulnerability |
| Risk | Potential impact and likelihood of a security event |
| Attack Surface | Points where a system may be exposed to threats |
| Authentication | Verifying identity |
| Authorization | Determining permitted actions |
| Encryption | Transforming data to protect confidentiality |
| Decryption | Recovering encrypted data |
| Hashing | Producing a fixed-size digest from input data |
| Salt | Additional random data used in password hashing |
| Patch | Update that fixes a defect or vulnerability |
| CVE | Common Vulnerabilities and Exposures identifier |
| CVSS | Common Vulnerability Scoring System |
| Security Audit | Examination of security controls and practices |
| Least Privilege | Giving only the permissions required |
| Attack Vector | A route or method through which an attack may occur |

## 4.1 Threat vs Vulnerability vs Risk

These concepts are different.

Example:

- **Threat:** An unauthorized person attempts to access a database.
- **Vulnerability:** The database has weak access controls.
- **Risk:** Sensitive information may be exposed because the weakness could be exploited.

Understanding these distinctions helps engineers reason about security problems accurately.

---

# 🔐 5. Authentication vs Authorization

These are two of the most important concepts in application security.

## 5.1 Authentication

Authentication verifies the identity of a user or system.

It answers:

**Who are you?**

Examples:

- Username and password.
- One-time password.
- Security key.
- Biometric verification.
- Digital certificates.

## 5.2 Authorization

Authorization determines what an authenticated identity is allowed to do.

It answers:

**What are you allowed to access?**

Examples:

- Read a document.
- Edit a profile.
- Delete a record.
- Access administrative settings.
- Manage other users.

## 5.3 Example

Imagine a university portal.

```text
             User
               |
               v
         Authentication
               |
               v
         Identity Verified
               |
               v
          Authorization
               |
        +------+------+
        |             |
        v             v
      Student       Admin
        |             |
        v             v
   View Results   Manage Records
```

A student may be authenticated successfully but still not have permission to modify examination records.

## 5.4 Comparison

| Authentication | Authorization |
|---|---|
| Verifies identity | Determines permissions |
| Happens before protected access decisions | Uses authenticated identity and policy |
| Answers who you are | Answers what you can do |
| Example: Login | Example: Admin-only access |

### ⚠️ Important Engineering Rule

Never assume that hiding a button in the frontend provides security.

The backend must independently enforce authorization.

---

# 🧱 6. Security Principles

Secure software development follows established principles.

## 6.1 Principle of Least Privilege

A user or process should receive only the permissions necessary to perform its task.

Example:

A text editor does not need unrestricted administrator privileges to edit an ordinary document.

## 6.2 Defense in Depth

Use multiple independent security controls.

Example:

```text
         Application
              |
              v
       Authentication
              |
              v
       Authorization
              |
              v
       Input Validation
              |
              v
        Database Access
              |
              v
         Encryption
```

If one control fails, other controls may reduce the impact.

## 6.3 Secure by Default

Default configurations should favor security.

Examples:

- Private resources should not be publicly accessible by default.
- Administrative functions should require explicit permission.
- Debug mode should not be enabled in production.
- Unnecessary network services should be disabled.

## 6.4 Fail Securely

When a security check fails, the system should not grant access accidentally.

Example:

If authorization verification cannot complete, the application should deny the protected operation rather than assume permission.

## 6.5 Minimize Attack Surface

Reduce unnecessary entry points and exposed functionality.

Examples:

- Remove unused services.
- Restrict administrative endpoints.
- Minimize permissions.
- Avoid exposing debugging interfaces.
- Keep dependencies updated.

## 6.6 Never Trust Input

Input received from external sources must be treated as untrusted.

External input includes:

- Form submissions.
- API requests.
- Uploaded files.
- URL parameters.
- Database content from untrusted sources.
- Inter-process messages.

Validation and context-appropriate handling are essential.

---

# 🚨 7. Common Software Security Vulnerabilities

Several classes of vulnerabilities repeatedly appear in software systems.

## 7.1 SQL Injection

SQL injection occurs when untrusted input is incorporated into SQL commands in an unsafe manner.

Conceptual example of unsafe code:

```python
query = (
    "SELECT * FROM users WHERE username = '"
    + username
    + "'"
)
```

The problem is that user-controlled data becomes part of the SQL command structure.

### Prevention

Use parameterized queries.

```python
cursor.execute(
    "SELECT * FROM users WHERE username = ?",
    (username,)
)
```

The placeholder syntax depends on the database driver.

### Engineering Lesson

Do not construct SQL commands by concatenating untrusted user input.

## 7.2 Cross-Site Scripting (XSS)

XSS occurs when untrusted content is interpreted as executable script in a user's browser.

Example of unsafe JavaScript:

```javascript
element.innerHTML = userInput;
```

If the input contains markup or script-capable content, it may create a security problem.

### Prevention

For ordinary text:

```javascript
element.textContent = userInput;
```

Other controls include:

- Context-aware output encoding.
- Safe templating.
- Input validation.
- Content Security Policy.
- Avoiding unsafe HTML insertion.

Remember that input validation alone is not a complete XSS defense. Output handling must match the context.

## 7.3 Path Traversal

Path traversal occurs when untrusted input allows access to files outside an intended directory.

Example:

An application allows users to download files using a filename supplied in a request.

If the application does not validate and constrain the resolved path, it may access unintended files.

### Prevention

- Resolve paths using safe filesystem APIs.
- Restrict file access to an approved directory.
- Validate user-controlled filenames.
- Avoid directly trusting path strings.
- Apply operating-system permissions.

## 7.4 Command Injection

Command injection occurs when untrusted input is passed unsafely to a system command interpreter.

Unsafe pattern:

```python
import os

os.system("process-file " + user_input)
```

### Safer Approach

Use argument arrays instead of constructing shell command strings.

```python
import subprocess

subprocess.run(
    ["process-file", user_input],
    check=True
)
```

This avoids shell interpretation in the normal case because `shell=True` is not used.

The program should still validate the argument according to the command's expected input.

## 7.5 Insecure Direct Object Reference (IDOR)

IDOR occurs when an application allows access to a resource based on a user-controlled identifier without correctly checking authorization.

Example:

A user changes a document identifier in a request and accesses another user's document.

### Prevention

Every protected resource request must enforce authorization on the server.

Knowing a resource ID must not be sufficient to access it.

## 7.6 Buffer Overflow

A buffer overflow occurs when a program writes beyond the allocated bounds of a buffer.

This is especially relevant in C and C++.

Example:

```cpp
char buffer[8];
```

Writing more data than the buffer can hold may cause memory corruption.

### Prevention

- Check buffer sizes.
- Prefer safer abstractions.
- Avoid unsafe memory operations.
- Validate lengths.
- Use sanitizers.
- Apply compiler security features where appropriate.

## 7.7 Insecure Deserialization

Deserialization converts stored or transmitted data into program objects.

Unsafe deserialization of untrusted content can cause serious security problems.

### Prevention

- Avoid deserializing untrusted native object formats.
- Use well-defined data formats.
- Validate schemas.
- Restrict object types.
- Apply appropriate resource limits.

## 7.8 Security Misconfiguration

Examples:

- Debug mode enabled in production.
- Public database access.
- Unnecessary administrative interfaces.
- Default credentials.
- Overly broad permissions.
- Missing security headers.

Configuration is part of the security boundary.

---

# 🔑 8. Password Security

Passwords are sensitive authentication credentials.

Applications must never store passwords as ordinary plaintext.

## 8.1 Why Plaintext Password Storage Is Dangerous

Suppose a database contains:

```text
username: aman
password: mypassword123
```

If an unauthorized person obtains the database, the original passwords are immediately exposed.

## 8.2 Password Hashing

Instead of storing the original password, systems store a derived password hash.

Conceptually:

```text
User Password
      |
      v
Password Hashing Algorithm
      |
      v
Stored Password Hash
```

During login:

```text
Submitted Password
       |
       v
Password Verification
       |
       v
Stored Password Hash
       |
       v
Match / No Match
```

## 8.3 Hashing vs Encryption

| Hashing | Encryption |
|---|---|
| Generally one-way | Reversible with the appropriate key |
| Produces a digest | Produces ciphertext |
| Used for password verification | Used for confidentiality |
| Does not require decryption | Requires decryption for recovery |

### Important

Ordinary fast hashes such as SHA-256 are not appropriate by themselves for password storage.

Password storage should use a dedicated password-hashing algorithm.

Common choices include:

- Argon2id.
- scrypt.
- bcrypt.
- PBKDF2.

Selection depends on platform support and security requirements.

## 8.4 Salting

A salt is a unique random value added to each password-hashing operation.

Why?

If two users choose the same password, their stored password hashes should not simply be identical because of a shared deterministic hashing operation.

Modern password-hashing libraries normally handle salt generation and storage.

## 8.5 Python Password Hashing Example

Using Argon2:

Install:

```bash
python -m pip install argon2-cffi
```

Example:

```python
from argon2 import PasswordHasher

password_hasher = PasswordHasher()

password = "example-password"

stored_hash = password_hasher.hash(password)

print("Password hash created")

try:
    password_hasher.verify(stored_hash, password)
    print("Password verified")
except Exception:
    print("Password verification failed")
```

For real applications:

- Use a strong password policy appropriate to the threat model.
- Handle verification exceptions carefully.
- Never log submitted passwords.
- Protect password-reset flows.
- Use secure session management.
- Consider rate limiting.

---

# 🔒 9. Encryption Fundamentals

Encryption protects information by transforming readable data into ciphertext.

## 9.1 Plaintext

Original readable information.

Example:

```text
Hello Aman
```

## 9.2 Ciphertext

Encrypted information that is not directly readable without the appropriate decryption capability.

Conceptually:

```text
Plaintext
    |
    v
Encryption Algorithm
    |
    v
Ciphertext
```

## 9.3 Decryption

The process of recovering plaintext from ciphertext using the appropriate cryptographic key.

```text
Ciphertext
    |
    v
Decryption Algorithm
    |
    v
Plaintext
```

## 9.4 Symmetric Encryption

Symmetric encryption uses the same secret key for encryption and decryption.

Example:

- AES.

Advantages:

- Efficient.
- Suitable for large amounts of data.

Challenge:

- Securely sharing and managing the secret key.

## 9.5 Asymmetric Encryption

Asymmetric cryptography uses a key pair:

- Public key.
- Private key.

The keys have related mathematical properties but serve different roles.

Common algorithms include:

- RSA.
- Elliptic-curve cryptography.

Applications include:

- Digital signatures.
- Key establishment.
- Secure communication protocols.

## 9.6 Comparison

| Symmetric Encryption | Asymmetric Cryptography |
|---|---|
| Uses a shared secret key | Uses a public/private key pair |
| Generally efficient for bulk encryption | Generally more computationally expensive |
| Key distribution is a challenge | Supports public-key distribution models |
| Example: AES | Examples: RSA, elliptic-curve algorithms |

Modern secure communication protocols often combine cryptographic techniques.

---

# 🌐 10. HTTPS and TLS

When you access a secure website, you may see:

```text
https://example.com
```

HTTPS uses HTTP over TLS.

TLS provides important security properties for communication.

These include:

- Confidentiality.
- Integrity.
- Server authentication.

Depending on configuration, TLS can also support client authentication.

## 10.1 Why HTTPS?

Without secure transport, network communication may be exposed to interception or modification.

TLS protects communication between the client and server.

## 10.2 Simplified TLS Communication

```text
          Client
             |
             v
       TLS Handshake
             |
             v
     Server Authentication
             |
             v
       Key Establishment
             |
             v
     Protected Communication
             |
             v
           Server
```

The actual TLS handshake is more detailed and depends on the protocol version and configuration.

## 10.3 Important Security Rule

Do not disable certificate validation merely to make an HTTPS request succeed.

Certificate validation helps establish that the client is communicating with the intended server.

---

# 🧩 11. Input Validation and Data Handling

Applications receive data from external sources.

Input validation checks whether the received data satisfies expected requirements.

## 11.1 Example

Suppose a registration system requires an age between 18 and 100.

Python:

```python
def validate_age(age):
    if not isinstance(age, int):
        return False

    if age < 18 or age > 100:
        return False

    return True
```

## 11.2 Validate Different Input Properties

| Property | Example |
|---|---|
| Type | Integer, string, boolean |
| Length | Username length |
| Range | Age between allowed limits |
| Format | Email address structure |
| Allowed Values | Role must be student or admin |
| Size | Uploaded file size |
| Encoding | Expected text encoding |

## 11.3 Client-Side vs Server-Side Validation

Client-side validation improves user experience.

Server-side validation enforces application security.

Never rely exclusively on client-side validation because clients can be modified or bypassed.

## 11.4 Allowlist Validation

An allowlist specifies permitted values or formats.

Example:

```python
allowed_roles = {"student", "teacher", "admin"}

def validate_role(role):
    return role in allowed_roles
```

This is generally easier to reason about than attempting to block every possible unwanted value.

---

# 🐧 12. Linux Security Fundamentals

Linux provides multiple mechanisms for protecting system resources.

Important areas:

- Users.
- Groups.
- File permissions.
- Process permissions.
- Privileges.
- Service isolation.
- Access control.

## 12.1 File Permissions

Example:

```bash
ls -l file.txt
```

Possible output:

```text
-rw-r--r-- 1 user group 1200 file.txt
```

Permission categories:

- Owner.
- Group.
- Others.

Permission types:

- Read.
- Write.
- Execute.

## 12.2 Least Privilege with sudo

`sudo` allows authorized users to execute commands with elevated privileges.

Example:

```bash
sudo pacman -S package-name
```

Avoid using elevated privileges for ordinary development tasks.

## 12.3 Dangerous Permission Mistake

Avoid using:

```bash
chmod -R 777 /
```

This would dangerously weaken permissions across the filesystem.

Never apply broad permission changes without understanding their impact.

## 12.4 Process Isolation

Linux uses processes as execution and resource-management units.

Security mechanisms can restrict:

- Filesystem access.
- Process capabilities.
- Network access.
- System calls.
- Resource usage.

Examples of technologies include:

- Namespaces.
- cgroups.
- seccomp.
- Linux capabilities.

These mechanisms are important in containers and service isolation.

---

# 💻 13. Secure C/C++ Programming

C and C++ provide powerful low-level capabilities.

However, manual memory management and unrestricted memory access can introduce security problems.

## 13.1 Avoid Unchecked Buffer Operations

Risky:

```cpp
char buffer[10];
```

The buffer has a fixed capacity.

Writing beyond its bounds can corrupt memory.

Prefer higher-level abstractions where suitable:

```cpp
#include <string>

std::string username = "developer";
```

## 13.2 Avoid Uninitialized Variables

Risky:

```cpp
int value;

return value;
```

The variable has not been initialized.

Better:

```cpp
int value = 0;

return value;
```

## 13.3 Prefer RAII

RAII stands for Resource Acquisition Is Initialization.

It ties resource lifetime to object lifetime.

Example:

```cpp
#include <fstream>

int main() {
    std::ifstream file("data.txt");

    if (!file) {
        return 1;
    }

    // Work with the file.

    return 0;
}
```

The stream manages its resource lifetime automatically.

## 13.4 Prefer Smart Pointers

Instead of manually managing many dynamic allocations, use suitable smart pointers.

Example:

```cpp
#include <memory>

class User {
};

int main() {
    auto user = std::make_unique<User>();

    return 0;
}
```

`std::unique_ptr` provides exclusive ownership and automatic cleanup.

## 13.5 Compiler Security Features

Modern compilers and toolchains provide useful security-related options.

Examples include:

- Stack protection.
- Position-independent executables.
- Control-flow protection where supported.
- Fortified library functions.
- AddressSanitizer.
- UndefinedBehaviorSanitizer.

Example development build:

```bash
g++ -std=c++17 \
    -Wall -Wextra -Wpedantic \
    -fsanitize=address,undefined \
    -g main.cpp -o app
```

These options help detect certain problems during development.

They do not replace secure design or a complete security assessment.

---

# 🐍 14. Secure Python Development

Python applications also require security-conscious design.

## 14.1 Avoid eval() on Untrusted Input

Risky:

```python
result = eval(user_input)
```

`eval()` interprets Python expressions.

Passing untrusted content can execute unintended code.

Use explicit parsing and validation instead.

## 14.2 Avoid Unsafe Shell Execution

Risky:

```python
import os

os.system("some-command " + user_input)
```

Safer approach:

```python
import subprocess

subprocess.run(
    ["some-command", user_input],
    check=True
)
```

## 14.3 Protect Configuration

Use environment-based configuration or an appropriate secret manager.

Example:

```python
import os

database_url = os.getenv("DATABASE_URL")

if not database_url:
    raise RuntimeError("DATABASE_URL is missing")
```

Do not print sensitive values in logs.

## 14.4 Keep Dependencies Updated

Check installed dependencies:

```bash
python -m pip list
```

Inspect outdated packages:

```bash
python -m pip list --outdated
```

For security auditing, tools such as `pip-audit` can help identify known vulnerabilities in dependencies.

---

# 🌐 15. Secure JavaScript Development

JavaScript applications frequently interact with browsers, servers and external APIs.

## 15.1 Avoid Unsafe DOM Manipulation

Risky when content is untrusted:

```javascript
element.innerHTML = userInput;
```

For plain text:

```javascript
element.textContent = userInput;
```

## 15.2 Protect Authentication Tokens

Avoid storing sensitive credentials in locations that are easily accessible to injected scripts.

Browser storage choices involve trade-offs.

For web applications, secure session design often includes:

- HttpOnly cookies where appropriate.
- Secure cookie attributes.
- SameSite policies.
- CSRF protection.
- Short-lived access tokens.
- Proper session invalidation.

The correct approach depends on the application's architecture.

## 15.3 Avoid Exposing Secrets in Frontend Code

Anything bundled into browser-delivered JavaScript should be treated as publicly accessible.

Never place private API keys or server credentials inside frontend source code.

## 15.4 Dependency Security

Inspect dependencies:

```bash
pnpm list
```

Audit supported dependency advisories:

```bash
pnpm audit
```

Review the advisory, affected dependency, available fix and compatibility impact before updating.

---

# 📱 16. Android Application Security

Android applications operate in an environment involving:

- Application sandboxing.
- Permissions.
- Components.
- Intents.
- Content providers.
- Network communication.
- Local storage.
- Cryptographic operations.

## 16.1 Application Sandbox

Android isolates applications using operating-system security mechanisms.

Applications generally run under distinct application identities.

This helps restrict access to another application's private data.

## 16.2 Android Permissions

Applications must declare and request certain permissions.

Examples:

- Camera.
- Microphone.
- Location.
- Contacts.

Request only permissions necessary for the feature.

Explain why a permission is required.

## 16.3 Secure Data Storage

Avoid storing sensitive information in ordinary unprotected files.

Android provides security-related facilities such as:

- Android Keystore.
- Encrypted storage libraries.
- Hardware-backed key protection where supported.

Android Keystore can protect cryptographic keys and restrict their use.

## 16.4 Secure Communication

Android applications should use secure network communication.

Avoid:

- Disabling TLS certificate validation.
- Trusting arbitrary certificates.
- Sending credentials over insecure channels.
- Exposing sensitive information in logs.

## 16.5 Deep Links and Intents

Applications should validate externally supplied intent data.

Do not trust incoming intent parameters merely because they originate from another application.

## 16.6 WebView Security

WebViews can introduce additional risks.

Important practices include:

- Avoid enabling unnecessary JavaScript interfaces.
- Restrict content sources.
- Validate navigation.
- Avoid loading untrusted content into privileged application contexts.
- Keep WebView components updated.

---

# 📦 17. Dependency and Software Supply-Chain Security

Modern applications rely on external dependencies.

Example:

```text
Your Application
       |
       v
    Library A
       |
       v
    Library B
       |
       v
    Library C
```

A vulnerability in a transitive dependency may affect your application even if you did not directly install that library.

## 17.1 What Is Supply-Chain Security?

Software supply-chain security protects the components and processes involved in creating, distributing and maintaining software.

It includes:

- Dependencies.
- Build systems.
- Package registries.
- Source repositories.
- CI workflows.
- Release artifacts.
- Signing credentials.

## 17.2 Common Risks

- Compromised packages.
- Malicious dependencies.
- Vulnerable library versions.
- Typosquatting.
- Compromised build workflows.
- Exposed signing keys.
- Unverified release artifacts.

## 17.3 Dependency Lockfiles

Lockfiles record resolved dependency versions.

Examples:

```text
package-lock.json
pnpm-lock.yaml
poetry.lock
Cargo.lock
```

They improve reproducibility.

However, a lockfile does not guarantee that every dependency is safe.

## 17.4 Software Bill of Materials

An SBOM describes software components and dependencies included in a software product.

It helps teams understand what their software contains.

This becomes particularly useful when a new vulnerability is publicly disclosed.

## 17.5 Dependency Security Workflow

```text
       Project Dependencies
               |
               v
        Dependency Audit
               |
               v
       Identify Vulnerability
               |
               v
        Review Advisory
               |
               v
       Update or Mitigate
               |
               v
         Run Test Suite
               |
               v
         Verify Build
               |
               v
         Review Changes
```

---

# 🔬 18. Vulnerability Awareness and Risk Assessment

Developers should understand how to identify and prioritize security weaknesses.

## 18.1 CVE

CVE stands for Common Vulnerabilities and Exposures.

It provides identifiers for publicly disclosed cybersecurity vulnerabilities.

A CVE identifier typically looks like:

```text
CVE-YEAR-NUMBER
```

It helps security teams refer to the same vulnerability consistently.

## 18.2 CVSS

CVSS stands for Common Vulnerability Scoring System.

It provides a standardized way to communicate vulnerability severity.

It considers factors such as:

- Attack vector.
- Attack complexity.
- Required privileges.
- User interaction.
- Scope.
- Confidentiality impact.
- Integrity impact.
- Availability impact.

## 18.3 Severity Is Not the Same as Risk

A vulnerability's practical risk depends on the affected system and its environment.

For example, a severe vulnerability in a component that is not reachable in your deployment may present a different practical risk than the same vulnerability in an exposed production service.

## 18.4 Threat Modeling

Threat modeling is a structured process for identifying possible threats and security requirements.

A simplified process:

1. Identify assets.
2. Identify system components.
3. Identify trust boundaries.
4. Identify threats.
5. Evaluate risks.
6. Define mitigations.
7. Review the design.

## 18.5 STRIDE Model

STRIDE is a threat-modeling framework.

| Category | Meaning |
|---|---|
| S — Spoofing | Pretending to be another identity |
| T — Tampering | Unauthorized modification |
| R — Repudiation | Denying an action without sufficient evidence |
| I — Information Disclosure | Exposing protected information |
| D — Denial of Service | Disrupting availability |
| E — Elevation of Privilege | Obtaining higher permissions |

### Example: Messaging Application

| Threat | Example |
|---|---|
| Spoofing | Impersonating another user |
| Tampering | Modifying a message |
| Repudiation | Denying a sensitive account action |
| Information Disclosure | Exposing private conversations |
| Denial of Service | Making the service unavailable |
| Elevation of Privilege | Ordinary user gaining administrative access |

---

# 🧪 19. Security Testing

Security testing evaluates whether an application protects its data, functions and resources.

Different techniques serve different purposes.

## 19.1 Static Application Security Testing (SAST)

SAST analyzes source code or related artifacts without executing the application.

Examples of tools:

- Semgrep.
- CodeQL.
- Bandit for Python.
- Compiler and static-analysis diagnostics.

## 19.2 Dynamic Application Security Testing (DAST)

DAST evaluates an application while it is running.

It examines externally observable behavior.

It is commonly used to identify issues in running web applications and services.

## 19.3 Software Composition Analysis (SCA)

SCA examines third-party dependencies for known vulnerabilities and licensing or component-management concerns.

Examples include dependency auditing tools and repository security scanners.

## 19.4 Comparison

| Technique | Focus |
|---|---|
| SAST | Source code and related artifacts |
| DAST | Running application behavior |
| SCA | Third-party dependencies |
| Manual Review | Design, implementation and context |
| Penetration Testing | Controlled assessment of security defenses |

These techniques complement each other.

---

# 🛠️ 20. Practical Security Tools

Different security tools are useful for different tasks.

| Tool | Purpose |
|---|---|
| Bandit | Python security-oriented static analysis |
| Semgrep | Pattern-based static analysis |
| CodeQL | Semantic code analysis |
| OWASP ZAP | Web application security testing |
| Trivy | Vulnerability scanning for images, filesystems and related artifacts |
| pip-audit | Python dependency vulnerability auditing |
| npm audit / pnpm audit | JavaScript dependency auditing |
| Gitleaks | Detecting exposed secrets in repositories |
| GitHub Dependabot | Dependency update and security alerts |
| OpenSSL | Cryptographic and TLS utilities |

Tool selection should match the project and assessment scope.

## 20.1 Bandit Example

Install:

```bash
python -m pip install bandit
```

Scan a Python project:

```bash
bandit -r .
```

Bandit reports selected security-related patterns.

Its findings require review because not every warning necessarily represents an exploitable vulnerability.

## 20.2 Gitleaks Example

Gitleaks can scan repositories for patterns that resemble exposed credentials.

Example:

```bash
gitleaks detect --source .
```

A clean scan does not prove that a repository contains no secrets.

## 20.3 Important Security Testing Rule

Only test systems you own or have explicit authorization to assess.

Security testing should have a defined scope, controlled environment and appropriate approval.

---

# 🏢 21. Hypothetical Industry Reality Check

## Scenario: A Developer Accidentally Exposes a Production API Credential

**Context:** A developer maintains a web application.

During development, they place a private API credential directly inside a source file.

Example:

```python
API_KEY = "example-secret-value"
```

The application works.

The developer commits the code and pushes it to a public repository.

The repository now contains a credential that should have remained private. 😟

## 🔍 Step 1 — Identify the Security Problem

The team identifies that a private credential has entered version control.

Potential consequences include:

- Unauthorized API usage.
- Unexpected billing.
- Access to protected services.
- Further compromise if the credential has broad permissions.

## 🧠 Step 2 — Understand the Root Cause

The root cause is insecure secret management.

The developer treated a private credential as ordinary application source code.

A missing review or automated secret scan allowed it to reach the repository.

## ⚙️ Step 3 — Contain the Exposure

The team should:

1. Revoke or rotate the exposed credential.
2. Review available provider audit logs.
3. Investigate possible unauthorized use.
4. Remove the secret from active source code.
5. Restrict the replacement credential's permissions.

**Important:** Deleting the secret from the latest commit does not invalidate a credential that may already have been exposed.

## 🔐 Step 4 — Improve Configuration

The application reads the credential from its environment:

```python
import os

api_key = os.getenv("API_KEY")

if not api_key:
    raise RuntimeError("API_KEY is not configured")
```

Production credentials are supplied through an appropriate secrets-management mechanism.

## 🧪 Step 5 — Add Preventive Checks

The team introduces:

- Repository secret scanning.
- Pre-commit checks.
- CI security scanning.
- Pull request review.
- Credential rotation procedures.

## 📊 Step 6 — Verify the Fix

The team confirms:

- The old credential has been revoked.
- The replacement credential is restricted.
- The application can authenticate correctly.
- No active source file contains the credential.
- CI security checks are working.

## ⚖️ Step 7 — Engineering Trade-offs

| Approach | Benefit | Limitation |
|---|---|---|
| Environment variables | Keeps configuration outside source code | Not a complete secret-management system |
| Secret manager | Centralized credential control | Additional infrastructure |
| Secret scanning | Detects suspicious committed values | Can produce false positives and miss some secrets |
| Credential rotation | Invalidates exposed credentials | Requires operational coordination |
| Least privilege | Limits possible damage | Requires careful permission design |

### 🚀 Career Connection

This situation is relevant to:

- Backend engineering.
- Android application development.
- Cloud infrastructure.
- Open-source contributions.
- CI/CD engineering.
- Production security operations.

**Engineering lesson:** Preventing credential exposure is important, but once a secret has been exposed, immediate revocation or rotation is more important than merely deleting the source-code line.

---

# 🧪 22. Practical Lab — Build a Secure Python Application

Now create a small application that demonstrates secure configuration, validation and password handling.

## Step 1 — Create Project

```bash
mkdir secure-development-lab
cd secure-development-lab
```

## Step 2 — Create Virtual Environment

Linux:

```bash
python -m venv .venv
source .venv/bin/activate
```

Windows PowerShell:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

## Step 3 — Install Dependencies

```bash
python -m pip install argon2-cffi pytest bandit
```

## Step 4 — Create Project Structure

```text
secure-development-lab/
│
├── app/
│   ├── config.py
│   ├── security.py
│   └── validation.py
│
├── tests/
│   ├── test_security.py
│   └── test_validation.py
│
├── .env.example
├── .gitignore
└── requirements.txt
```

## Step 5 — Create config.py

```python
import os


def load_config():
    app_environment = os.getenv(
        "APP_ENV",
        "development"
    )

    database_url = os.getenv("DATABASE_URL")

    if not database_url:
        raise RuntimeError(
            "DATABASE_URL is not configured"
        )

    return {
        "environment": app_environment,
        "database_url": database_url
    }
```

## Step 6 — Create validation.py

```python
def validate_username(username: str) -> bool:
    if not isinstance(username, str):
        return False

    if not username:
        return False

    if len(username) < 3:
        return False

    return True
```

## Step 7 — Create security.py

```python
from argon2 import PasswordHasher
from argon2.exceptions import VerificationError

password_hasher = PasswordHasher()


def hash_password(password: str) -> str:
    if not password:
        raise ValueError("Password cannot be empty")

    return password_hasher.hash(password)


def verify_password(
    stored_hash: str,
    submitted_password: str
) -> bool:
    try:
        return password_hasher.verify(
            stored_hash,
            submitted_password
        )

    except VerificationError:
        return False
```

## Step 8 — Create test_security.py

```python
from app.security import hash_password, verify_password


def test_password_hashing():
    password = "example-password"

    stored_hash = hash_password(password)

    assert stored_hash != password

    assert verify_password(
        stored_hash,
        password
    ) is True


def test_wrong_password():
    stored_hash = hash_password("correct-password")

    assert verify_password(
        stored_hash,
        "incorrect-password"
    ) is False
```

## Step 9 — Create test_validation.py

```python
from app.validation import validate_username


def test_valid_username():
    assert validate_username("aman") is True


def test_short_username():
    assert validate_username("ab") is False


def test_empty_username():
    assert validate_username("") is False


def test_invalid_type():
    assert validate_username(123) is False
```

## Step 10 — Create .env.example

```text
APP_ENV=development
DATABASE_URL=replace-with-local-database-url
```

This file contains placeholders, not real credentials.

## Step 11 — Create .gitignore

```gitignore
.venv/
__pycache__/
.pytest_cache/

.env
.env.*
!.env.example

*.pyc
```

## Step 12 — Create requirements.txt

```text
argon2-cffi
pytest
bandit
```

For a reproducible production environment, use an appropriate dependency-locking strategy.

## Step 13 — Execute Tests

```bash
python -m pytest -v
```

## Step 14 — Run Security Analysis

```bash
bandit -r app/
```

Review the results.

## Step 15 — Verify Secret Handling

Check that:

- No real password is hardcoded.
- No private credential is committed.
- Password hashes are used instead of plaintext password storage.
- Required configuration is validated.
- Tests cover successful and unsuccessful password verification.

### Lab Completion Criteria

- [ ] Create a Python virtual environment.
- [ ] Install security dependencies.
- [ ] Read configuration from environment variables.
- [ ] Validate user input.
- [ ] Hash passwords using a dedicated password-hashing algorithm.
- [ ] Verify passwords.
- [ ] Add tests.
- [ ] Run Bandit.
- [ ] Protect local configuration files.
- [ ] Document the security assumptions.

---

# 🧩 23. Engineering Challenge — Threat Model a Messaging Application

Imagine you are designing a messaging application.

The system contains:

```text
             Mobile Client
                  |
                  v
             Backend API
                  |
          +-------+-------+
          |               |
          v               v
    Authentication     Message Service
          |               |
          v               v
       User Store      Message Store
```

### Your Task

Identify security threats using STRIDE.

Complete the following analysis:

| STRIDE Category | Possible Threat | Suggested Protection |
|---|---|---|
| Spoofing | Unauthorized identity impersonation | Strong authentication |
| Tampering | Unauthorized message modification | Integrity protection |
| Repudiation | User denies a sensitive action | Appropriate audit records |
| Information Disclosure | Private message exposure | Access controls and encryption |
| Denial of Service | Service becomes unavailable | Rate limiting and resilience |
| Elevation of Privilege | Ordinary user gains admin access | Server-side authorization |

### Advanced Questions

1. Where should authentication occur?
2. How should access to messages be authorized?
3. How should session tokens be protected?
4. How should cryptographic keys be stored?
5. What information should application logs avoid recording?
6. How should account recovery be secured?
7. How should the application handle expired credentials?
8. How should security-sensitive changes be tested?

### Important

Do not assume that HTTPS alone provides end-to-end encryption.

Transport encryption protects communication between endpoints, while end-to-end encryption has a different trust model and requires appropriate cryptographic design.

---

# 📝 24. AKTU Examination Preparation

## Important Short Questions

**Q1. Define software security.**

Software security is the discipline of protecting software, data and resources against unauthorized access, modification, disclosure and disruption.

**Q2. What is the CIA triad?**

The CIA triad consists of confidentiality, integrity and availability.

**Q3. Differentiate authentication and authorization.**

Authentication verifies identity, whereas authorization determines the actions that an authenticated identity is permitted to perform.

**Q4. What is SQL injection?**

SQL injection is a vulnerability caused by unsafe handling of untrusted input in SQL statements.

**Q5. Define encryption.**

Encryption transforms readable information into ciphertext using a cryptographic algorithm and key.

**Q6. What is hashing?**

Hashing transforms input data into a fixed-size digest using a hash function.

**Q7. What is a salt?**

A salt is unique random data used in password hashing to make identical passwords produce different stored hashes.

**Q8. What is HTTPS?**

HTTPS is HTTP communication protected using TLS.

**Q9. What is least privilege?**

Least privilege means providing only the permissions required to perform a specific task.

**Q10. What is CVE?**

CVE is a system of identifiers for publicly disclosed cybersecurity vulnerabilities.

**Q11. What is static application security testing?**

SAST analyzes source code or related artifacts without executing the target application.

**Q12. What is an SBOM?**

A Software Bill of Materials is an inventory of software components and dependencies included in a product.

## Important Long-Answer Questions

1. Explain software security and its importance.
2. Discuss the CIA security triad.
3. Differentiate authentication and authorization.
4. Explain the principle of least privilege.
5. Discuss common software vulnerabilities.
6. Explain SQL injection and its prevention.
7. Describe cross-site scripting and secure output handling.
8. Explain password hashing and salting.
9. Differentiate hashing and encryption.
10. Explain symmetric and asymmetric cryptography.
11. Discuss HTTPS and TLS.
12. Explain Linux security fundamentals.
13. Discuss secure C/C++ programming practices.
14. Explain Android application security.
15. Discuss dependency and supply-chain security.
16. Explain threat modeling using STRIDE.
17. Discuss SAST, DAST and SCA.
18. Explain secure software development practices.

## Interview Questions

1. What is the difference between a threat and a vulnerability?
2. Why should passwords not be stored in plaintext?
3. Why is SHA-256 alone unsuitable for password storage?
4. What is the purpose of a salt?
5. What is the difference between encryption and hashing?
6. Why should authorization be enforced on the backend?
7. How does parameterized SQL prevent injection?
8. Why is `innerHTML` risky with untrusted input?
9. What is the principle of least privilege?
10. What is the purpose of TLS?
11. What is a software supply-chain attack?
12. How would you handle an accidentally exposed API key?
13. What is threat modeling?
14. Why should security testing be part of CI/CD?

---

# 🧠 25. Interactive Knowledge Check

Try answering without referring to the previous sections. 😄

### Challenge 1 🔐

What does confidentiality protect?

A. Information against unauthorized disclosure.  
B. CPU performance.  
C. Source-code formatting.  
D. Application installation speed.

### Challenge 2 🛡️

Which security principle provides only necessary permissions?

A. Defense in depth.  
B. Least privilege.  
C. Code duplication.  
D. Refactoring.

### Challenge 3 🔍

Authentication answers:

A. What are you allowed to do?  
B. Who are you?  
C. Where is the database?  
D. Which compiler is installed?

### Challenge 4 🗄️

Which technique helps prevent SQL injection?

A. String concatenation.  
B. Parameterized queries.  
C. Disabling validation.  
D. Printing database queries.

### Challenge 5 🔑

Which approach is suitable for password storage?

A. Plaintext.  
B. Reversible encryption alone.  
C. Dedicated password hashing.  
D. Ordinary Base64 encoding.

### Challenge 6 🌐

HTTPS uses which protocol to protect HTTP communication?

A. TLS.  
B. FTP.  
C. DNS.  
D. SMTP.

### Challenge 7 💻

Which C++ feature helps manage resource lifetime automatically?

A. RAII.  
B. SQL.  
C. HTML.  
D. CSS.

### Challenge 8 📱

Which Android facility supports cryptographic key protection?

A. Android Keystore.  
B. RecyclerView.  
C. TextView.  
D. ConstraintLayout.

### Challenge 9 📦

What does an SBOM describe?

A. Software components and dependencies.  
B. User interface colors.  
C. CPU clock speed.  
D. Git commit messages only.

### Challenge 10 🚀

What does STRIDE help with?

A. Threat modeling.  
B. Code formatting.  
C. Package installation.  
D. Database indexing.

---

# 📚 26. Important Terminology

| Term | Meaning |
|---|---|
| Software Security | Protection of software and its resources |
| CIA Triad | Confidentiality, Integrity and Availability |
| Authentication | Identity verification |
| Authorization | Permission verification |
| Threat | Potential cause of harm |
| Vulnerability | Security weakness |
| Exploit | Method that takes advantage of a weakness |
| Attack Surface | Exposed points through which a system may be attacked |
| Least Privilege | Minimum required permissions |
| Defense in Depth | Multiple layers of security controls |
| SQL Injection | Unsafe SQL query construction vulnerability |
| XSS | Cross-Site Scripting |
| Path Traversal | Unauthorized filesystem path access |
| Buffer Overflow | Writing beyond a buffer's bounds |
| Password Hashing | One-way password derivation |
| Salt | Random input used in password hashing |
| Encryption | Transformation to protect confidentiality |
| TLS | Transport Layer Security |
| HTTPS | HTTP protected by TLS |
| CVE | Common Vulnerabilities and Exposures |
| CVSS | Common Vulnerability Scoring System |
| STRIDE | Threat-modeling framework |
| SAST | Static Application Security Testing |
| DAST | Dynamic Application Security Testing |
| SCA | Software Composition Analysis |
| SBOM | Software Bill of Materials |
| Secret Management | Secure handling of credentials |

---

# 🛤️ 27. Career Connection — Android & Systems Engineering

## 🐧 Linux Systems Engineering

Linux security knowledge helps you understand:

- Process isolation.
- File permissions.
- Capabilities.
- Privilege management.
- System services.
- Kernel security mechanisms.

## 💻 C/C++ Engineering

Secure native programming requires understanding:

- Memory safety.
- Buffer boundaries.
- Resource ownership.
- Undefined behavior.
- Compiler hardening.
- Static analysis.

## 📱 Android Engineering

Android security involves:

- Application sandboxing.
- Permission management.
- Android Keystore.
- Secure IPC.
- Intent validation.
- Network security.
- Protected local storage.

## 🌍 Open-Source Development

Security-conscious contributors should:

- Avoid committing credentials.
- Review dependencies.
- Understand repository security policies.
- Follow responsible vulnerability disclosure practices.
- Add tests for security-sensitive changes.
- Avoid exposing private information in logs.

## 🎓 GSoC Preparation

Security awareness is valuable when contributing to operating systems, Android projects, developer tools and backend services.

You should be able to explain not only how your code works, but also what trust assumptions it makes and how it handles untrusted input.

---

# 🏁 28. Chapter Completion Checklist

Before proceeding, verify that you can:

- [ ] Define software security.
- [ ] Explain the CIA triad.
- [ ] Differentiate threats and vulnerabilities.
- [ ] Explain authentication and authorization.
- [ ] Understand least privilege.
- [ ] Explain defense in depth.
- [ ] Identify common security vulnerabilities.
- [ ] Explain SQL injection prevention.
- [ ] Explain XSS prevention.
- [ ] Understand path traversal.
- [ ] Explain command injection prevention.
- [ ] Understand buffer overflows.
- [ ] Differentiate hashing and encryption.
- [ ] Explain password hashing and salting.
- [ ] Understand HTTPS and TLS.
- [ ] Apply input validation.
- [ ] Understand Linux security fundamentals.
- [ ] Apply secure C/C++ practices.
- [ ] Understand secure Python development.
- [ ] Understand JavaScript security.
- [ ] Understand Android application security.
- [ ] Explain dependency security.
- [ ] Understand CVE and CVSS.
- [ ] Apply STRIDE threat modeling.
- [ ] Understand SAST, DAST and SCA.
- [ ] Build a small security-aware application.

---

# 🎓 Final Engineering Takeaway

A developer must think beyond whether software produces the correct output.

They must also consider:

- Who can access the system?
- What information can be exposed?
- Can input be trusted?
- Can data be modified without authorization?
- Are credentials protected?
- Can dependencies introduce vulnerabilities?
- Can a failure expose the system?
- How will security problems be detected and corrected?

Remember:

```text
              Secure Software
                    |
          +---------+---------+
          |         |         |
          v         v         v
      Identity    Data     Resources
      Security   Security  Protection
          |         |         |
          +---------+---------+
                    |
                    v
             Secure Design
                    |
                    v
            Secure Development
                    |
                    v
             Security Testing
                    |
                    v
           Continuous Maintenance
```

**A reliable engineer builds software that works. A security-conscious engineer also considers how that software could fail, be misused or be attacked—and designs appropriate protections before those problems occur.** 🔐🛡️🚀

---

## 📌 Module 08 Progress

**Chapter 19 completed.**

You have now covered:

- Software security fundamentals.
- Authentication and authorization.
- Common vulnerabilities.
- Secure coding.
- Password security.
- Cryptography fundamentals.
- Linux and Android security.
- Dependency security.
- Threat modeling.
- Security testing.

**Next Chapter: Chapter 20 — Software Architecture Fundamentals, Design Principles, Modularity & Separation of Concerns.**
