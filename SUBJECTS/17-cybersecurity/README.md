# Cybersecurity Fundamentals

> **Think like a defender. Assume inputs are untrusted and logs are your
> friends. 🔐**

## 🌷 What is this subject, and why should I care?

Cybersecurity protects systems, data and users against misuse,
compromise and disruption. The goal is to understand risks and build
safer systems, not to attack systems without permission.

## 🧭 Prerequisites

Networking, OS, programming and basic web/backend concepts.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Security foundations

Study confidentiality, integrity and availability; assets, threats,
vulnerabilities, risk, trust boundaries and defence in depth.

### 2. Identity and access control

Understand authentication, authorisation, least privilege, sessions,
MFA, roles, access-control models and secure account recovery.

### 3. Cryptography concepts

Learn hashing, salts, symmetric and asymmetric encryption, digital
signatures, key exchange, certificates and secure key management. Use
established libraries rather than inventing cryptography.

### 4. Secure software development

Study input validation, output encoding, parameterised queries,
dependency management, secrets handling, secure defaults and threat
modelling.

### 5. Web security

Understand common vulnerability classes such as injection, broken access
control, cross-site scripting, request forgery and insecure session
handling, using controlled labs.

### 6. System and network defence

Learn patching, hardening, firewall principles, logging, endpoint
protection, backups and incident response.

### 7. Security testing and governance

Study authorised testing scopes, vulnerability disclosure, risk
assessment, audit trails, privacy principles and security policies.

### 8. Incident response

Practise preparation, detection, containment, eradication, recovery and
lessons learned. Preserve evidence and communicate impact clearly.

## 👀 Concept visualisation

``` text
Asset --> Threat --> Vulnerability --> Risk
  |                                  |
  +---- Controls / monitoring <-----+
                 |
                 v
          Reduce likelihood and impact
```

## 🏙️ Practical applications

-   Protect user accounts and sessions.
-   Secure APIs and database access.
-   Manage software dependencies and secrets.
-   Detect and respond to suspicious activity.

## 🧪 Practical labs

-   [ ] Threat-model a simple login flow.
-   [ ] Fix SQL injection in a deliberately vulnerable local lab.
-   [ ] Configure least-privilege access for a test service.
-   [ ] Create an incident response checklist for a compromised test
    account.

## 🧩 Problems and exercises

-   [ ] Identify trust boundaries in a web application.
-   [ ] Choose safe password storage practices.
-   [ ] Explain authentication versus authorisation.
-   [ ] Prioritise vulnerabilities by impact and exploitability.

## 🧠 Engineering case study

A user reports that they can view another user's invoice by changing an
ID in the URL. Investigate object-level authorisation, reproduce only in
an authorised test environment, fix the access check and add regression
tests.

### Case-study method

1.  Define the problem and the user/system affected.
2.  List constraints, assumptions and available evidence.
3.  Draw the system or trace the relevant data/control flow.
4.  Compare at least two approaches and explain trade-offs.
5.  Implement or simulate a small solution.
6.  Test normal cases, edge cases and failure cases.
7.  Write down what you learned and what remains uncertain.

## ✅ Mastery checklist

-   [ ] I can explain the core ideas without reading notes.
-   [ ] I can solve representative problems independently.
-   [ ] I can implement the important concepts.
-   [ ] I can debug a failure and explain its cause.
-   [ ] I can apply the subject to a realistic case.
-   [ ] I can explain trade-offs and limitations.

## 📎 Learning resources

-   https://owasp.org/www-project-top-ten/
-   https://owasp.org/www-project-web-security-testing-guide/
-   https://www.nist.gov/cyberframework

## 📝 Learning log

  -----------------------------------------------------------------------
  Date              Concept / lab     Evidence (commit, Confidence (1--5)
                                      notes, test)      
  ----------------- ----------------- ----------------- -----------------
  YYYY-MM-DD                                            

  -----------------------------------------------------------------------

## 🌱 Final reminder

Do not mark this subject complete because you watched a playlist. Mark
progress when you can explain, implement, test and apply the ideas. Tiny
consistent commits beat heroic plans that never leave the README. 💗
