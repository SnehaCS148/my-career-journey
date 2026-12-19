# 🧪 Chapter 13 — Testing, Code Quality, Static Analysis & Software Verification

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 13  
**Level:** Beginner → Intermediate → Professional Engineering Practice  
**Career Connection:** C/C++, Python, Android, Linux, AOSP, Open Source & GSoC

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- 🧠 Understand software testing and its importance.
- 🔍 Differentiate verification and validation.
- 🧪 Understand unit, integration, system and acceptance testing.
- ⚙️ Understand manual and automated testing.
- 🧩 Write and execute test cases.
- 💻 Understand assertions and test frameworks.
- 🔬 Perform testing in C/C++.
- 🐍 Understand Python testing using pytest.
- 📜 Understand JavaScript testing concepts.
- ☕ Understand Java testing with JUnit.
- 📱 Understand Android testing strategies.
- 🛡️ Understand static and dynamic analysis.
- 🚨 Identify bugs, defects, errors and failures.
- 📊 Understand code coverage.
- 🧹 Understand linting and formatting.
- 🔐 Understand basic security testing.
- 🔄 Understand regression testing.
- 🚀 Integrate testing into CI/CD pipelines.
- 🏗️ Develop a professional testing workflow.

---

# 🧠 2. Why Do We Need Software Testing?

Imagine developing a calculator application.

You implement:

```cpp
int divide(int a, int b) {
    return a / b;
}
```

It works for:

```cpp
divide(10, 2);
```

Output:

```text
5
```

But what happens when:

```cpp
divide(10, 0);
```

In C++, integer division by zero causes undefined behavior.

Your function works for one input but is not safe for every valid input situation.

This is why software must be tested.

## 2.1 Definition

**Software testing** is the process of evaluating software to identify defects and determine whether it behaves according to specified requirements.

Testing helps answer questions such as:

- Does the program produce correct output?
- Does it handle invalid input?
- Does it behave correctly at boundary conditions?
- Does it crash unexpectedly?
- Does a new feature break an existing feature?
- Does it meet performance requirements?
- Does it behave securely?

## 2.2 What Happens Without Testing?

Consider a banking application.

A developer changes a function responsible for transferring money.

The change accidentally causes an incorrect balance calculation.

Without proper testing, this defect could reach production.

Potential consequences:

- Incorrect transactions.
- Financial losses.
- Customer complaints.
- Security and compliance problems.
- Damage to the organization's reputation.

Testing reduces these risks, although no testing strategy can guarantee that all defects will be discovered.

## 2.3 Testing Is Not Just Finding Bugs

Testing also helps establish confidence in:

- Functional correctness.
- Reliability.
- Compatibility.
- Maintainability.
- Performance.
- Security.

### 💡 Engineering Principle

**Code that compiles successfully is not necessarily correct code.**

Compilation checks whether the source satisfies the compiler's requirements. Testing examines whether the software behaves as expected.

---

# 🔬 3. Error, Defect, Bug and Failure

These terms are related but have different meanings.

## 3.1 Error

An error is a human mistake.

Example:

A developer misunderstands a requirement and writes an incorrect formula.

## 3.2 Defect

A defect is a flaw in software or its implementation.

Example:

```cpp
int calculateArea(int length, int width) {
    return length + width;
}
```

The developer used addition instead of multiplication.

## 3.3 Bug

A bug is an informal term commonly used for a software defect.

## 3.4 Failure

A failure occurs when software behaves incorrectly during execution.

For example:

Expected:

```text
Area: 50
```

Actual:

```text
Area: 15
```

### Relationship

```text
       Human Error
            |
            v
      Software Defect
            |
            v
      Defect Executed
            |
            v
      Observable Failure
```

A defect does not necessarily cause a visible failure every time. The execution conditions may determine whether it becomes observable.

---

# ⚖️ 4. Verification vs Validation

These are two important software quality concepts.

## 4.1 Verification

Verification checks whether software is being developed according to its specifications and design.

A common question:

**Are we building the product correctly?**

Examples:

- Reviewing source code.
- Checking requirements against implementation.
- Reviewing architecture.
- Checking coding standards.
- Inspecting design documents.

## 4.2 Validation

Validation checks whether the resulting software satisfies user needs and intended use.

A common question:

**Are we building the correct product?**

Examples:

- User acceptance testing.
- Testing real-world workflows.
- Evaluating application behavior.
- Checking whether implemented features solve the intended problem.

## 4.3 Comparison

| Verification | Validation |
|---|---|
| Checks conformance to specifications | Checks fitness for intended use |
| Often includes reviews and inspections | Often includes execution-based testing |
| Focuses on correctness of development artifacts | Focuses on usefulness of the resulting product |
| Can identify issues before execution | Often evaluates working software |

### Example

Suppose you are developing a login application.

**Verification:**

- Does the password validation code follow the specification?
- Does the implementation enforce the required password rules?

**Validation:**

- Can the actual user log in successfully?
- Does the login workflow meet the user's needs?

---

# 🧪 5. Types of Software Testing

Software testing can be divided into several levels and categories.

## 5.1 Unit Testing

Unit testing checks a small, isolated component of software.

A unit could be:

- A function.
- A method.
- A class.
- A small module.

Example:

```cpp
int add(int a, int b) {
    return a + b;
}
```

Possible test:

```cpp
assert(add(10, 5) == 15);
```

The test checks the behavior of the `add()` function.

### Advantages

- Detects defects early.
- Makes debugging easier.
- Provides confidence in individual components.
- Helps prevent regressions.

## 5.2 Integration Testing

Integration testing checks whether multiple components work correctly together.

Suppose an application contains:

```text
User Interface
      |
      v
Authentication Service
      |
      v
Database
```

Unit tests may verify each component independently.

Integration tests verify that the components communicate correctly.

Example problems:

- API sends incorrect data to the database.
- Authentication service cannot access user records.
- Database returns an unexpected data format.

## 5.3 System Testing

System testing evaluates the complete integrated application.

Example:

For an online shopping application:

1. Open the application.
2. Log in.
3. Search for a product.
4. Add it to the cart.
5. Complete the checkout workflow.
6. Verify the order.

This tests the application as a complete system.

## 5.4 Acceptance Testing

Acceptance testing evaluates whether the software satisfies acceptance criteria and business or user requirements.

Example:

A client requires:

- Users can register.
- Users can log in.
- Users can reset passwords.
- Administrators can manage accounts.

Acceptance testing verifies these requirements.

## 5.5 Testing Pyramid

A commonly used testing strategy is the testing pyramid.

```text
             /\
            /  \
           / UI \
          /------\
         /  API   \
        /----------\
       /   UNIT     \
      /--------------\
```

The pyramid suggests:

- Many unit tests.
- A smaller number of integration tests.
- Fewer expensive end-to-end or UI tests.

This is a guideline, not a universal requirement. The appropriate balance depends on the application.

### Comparison

| Testing Level | Main Focus | Example |
|---|---|---|
| Unit | Individual component | Test `add()` |
| Integration | Component interaction | API + database |
| System | Complete application | Full application workflow |
| Acceptance | User requirements | Client acceptance criteria |

---

# ⚙️ 6. Manual Testing vs Automated Testing

## 6.1 Manual Testing

Manual testing means a human tester executes test scenarios and observes the results.

Example:

A tester opens a login page and manually checks:

- Valid username and password.
- Invalid password.
- Empty username.
- Empty password.
- Password visibility toggle.

### Advantages

- Useful for exploratory testing.
- Helps evaluate usability.
- Useful for discovering unexpected behavior.
- Requires little automation infrastructure.

### Disadvantages

- Repetitive.
- Time-consuming.
- Human mistakes are possible.
- Difficult to repeat consistently at scale.

## 6.2 Automated Testing

Automated testing uses scripts or testing tools to execute tests and compare actual results against expected results.

Example:

```python
def add(a, b):
    return a + b

assert add(10, 5) == 15
```

The assertion automatically checks the expected result.

### Advantages

- Repeatable.
- Fast for large test suites.
- Useful in CI/CD.
- Helps prevent regressions.

### Disadvantages

- Requires initial implementation effort.
- Tests need maintenance.
- Poorly designed tests may provide misleading confidence.
- Automation does not replace every form of human evaluation.

## 6.3 Comparison

| Manual Testing | Automated Testing |
|---|---|
| Human executes scenarios | Scripts execute scenarios |
| Useful for exploration | Useful for repeatable checks |
| Often slower for repetition | Often faster for repetition |
| Can evaluate usability directly | Usually requires separate usability evaluation |
| Less automation infrastructure | Requires test tooling and maintenance |

### 🧠 Practical Rule

Use automation for repeatable checks and manual testing for exploration, usability and scenarios requiring human judgment.

---

# 📝 7. Understanding Test Cases

A test case describes a particular scenario used to verify software behavior.

A good test case contains:

1. Test case ID.
2. Test objective.
3. Preconditions.
4. Input.
5. Execution steps.
6. Expected result.
7. Actual result.
8. Pass or fail status.

## 7.1 Example — Calculator Application

| Field | Value |
|---|---|
| Test ID | TC-001 |
| Feature | Addition |
| Objective | Verify addition |
| Input | 10, 5 |
| Expected Result | 15 |
| Actual Result | 15 |
| Status | PASS |

Another test:

| Field | Value |
|---|---|
| Test ID | TC-002 |
| Feature | Division |
| Objective | Prevent division by zero |
| Input | 10, 0 |
| Expected Result | Controlled error |
| Actual Result | Controlled error |
| Status | PASS |

## 7.2 Positive Testing

Positive testing checks whether valid inputs produce expected results.

Example:

```text
Username: aman
Password: ValidPassword123
```

Expected:

```text
Login successful
```

## 7.3 Negative Testing

Negative testing checks how software handles invalid or unexpected inputs.

Example:

```text
Username: empty
Password: empty
```

Expected:

```text
Please enter your credentials.
```

## 7.4 Boundary Value Testing

Boundary value testing focuses on values near the limits of an allowed range.

Suppose an application accepts ages from 18 to 60.

Useful test values:

| Input | Expected |
|---:|---|
| 17 | Invalid |
| 18 | Valid |
| 19 | Valid |
| 59 | Valid |
| 60 | Valid |
| 61 | Invalid |

Boundary conditions frequently reveal defects.

## 7.5 Equivalence Partitioning

Equivalence partitioning divides inputs into groups expected to behave similarly.

For an age field:

- Below 18: Invalid.
- 18–60: Valid.
- Above 60: Invalid.

Instead of testing every possible integer, select representative values from each group.

---

# 💻 8. Assertions — Checking Expected Behavior

An assertion checks whether a condition is true.

Assertions are useful for testing assumptions and program behavior.

## 8.1 C Assertions

C provides the `assert()` macro through:

```c
#include <assert.h>
```

Example:

```c
#include <assert.h>

int add(int a, int b) {
    return a + b;
}

int main(void) {
    assert(add(10, 5) == 15);
    assert(add(2, 3) == 5);

    return 0;
}
```

Compile:

```bash
gcc -Wall -Wextra -std=c11 main.c -o app
```

Execute:

```bash
./app
```

If an assertion fails, the program reports the failure and terminates.

⚠️ Assertions may be disabled when `NDEBUG` is defined. Do not use assertions as the only validation for untrusted runtime input.

## 8.2 C++ Assertions

```cpp
#include <cassert>

int multiply(int a, int b) {
    return a * b;
}

int main() {
    assert(multiply(5, 4) == 20);
    return 0;
}
```

## 8.3 Python Assertions

```python
def multiply(a, b):
    return a * b

assert multiply(5, 4) == 20
```

## 8.4 Important Distinction

Assertions are useful for checking conditions, but a dedicated testing framework provides additional capabilities:

- Test discovery.
- Test grouping.
- Better reporting.
- Fixtures.
- Setup and teardown.
- Parameterized tests.
- Test filtering.

---

# 🧪 9. C/C++ Testing with a Test Framework

For larger C/C++ projects, manually writing assertions inside `main()` becomes difficult to maintain.

Testing frameworks provide structured testing.

Popular options include:

- GoogleTest.
- Catch2.
- doctest.
- CTest as a test-running interface integrated with CMake.

## 9.1 GoogleTest Concept

GoogleTest is a C++ testing framework.

Example:

```cpp
#include <gtest/gtest.h>

int add(int a, int b) {
    return a + b;
}

TEST(CalculatorTest, AdditionWorks) {
    EXPECT_EQ(add(10, 5), 15);
}
```

Here:

- `TEST` declares a test.
- `EXPECT_EQ` checks equality.
- A failed expectation is reported by the framework.

## 9.2 EXPECT vs ASSERT

GoogleTest provides multiple assertion types.

| Assertion | Behavior |
|---|---|
| `EXPECT_EQ` | Reports failure and continues the test |
| `ASSERT_EQ` | Reports failure and aborts the current test |
| `EXPECT_TRUE` | Checks whether a condition is true |
| `EXPECT_FALSE` | Checks whether a condition is false |
| `EXPECT_NE` | Checks whether two values differ |

## 9.3 CTest vs GoogleTest

These tools serve different purposes.

- GoogleTest provides the testing framework and assertion mechanisms.
- CTest runs and organizes registered tests, including test executables.

They can be used together.

---

# 🐍 10. Python Testing with pytest

Python projects frequently use pytest for automated testing.

## 10.1 Install pytest

Inside your virtual environment:

```bash
python -m pip install pytest
```

## 10.2 Project Structure

```text
testing-lab/
├── calculator.py
└── test_calculator.py
```

`calculator.py`:

```python
def add(a, b):
    return a + b

def subtract(a, b):
    return a - b

def multiply(a, b):
    return a * b
```

`test_calculator.py`:

```python
from calculator import add, subtract, multiply

def test_add():
    assert add(10, 5) == 15

def test_subtract():
    assert subtract(10, 5) == 5

def test_multiply():
    assert multiply(10, 5) == 50
```

## 10.3 Execute Tests

```bash
python -m pytest
```

Expected summary:

```text
3 passed
```

Exact formatting depends on pytest configuration and version.

## 10.4 Test Failure Example

Modify:

```python
def add(a, b):
    return a - b
```

Run:

```bash
python -m pytest
```

The addition test fails.

pytest reports:

- Which test failed.
- The assertion that failed.
- Expected and actual values.
- The relevant source location.

This makes debugging easier.

## 10.5 Parameterized Testing

Instead of writing multiple similar tests:

```python
import pytest
from calculator import add

@pytest.mark.parametrize(
    "a,b,expected",
    [
        (1, 2, 3),
        (10, 5, 15),
        (-1, 1, 0),
        (0, 0, 0),
    ],
)
def test_add(a, b, expected):
    assert add(a, b) == expected
```

This executes the same test logic with multiple input combinations.

---

# 📜 11. JavaScript Testing Concepts

JavaScript applications need tests just like C++ and Python applications.

Common testing frameworks include:

- Vitest.
- Jest.
- Mocha.
- Playwright.
- Cypress.

## 11.1 Example Function

`calculator.js`:

```javascript
export function add(a, b) {
    return a + b;
}
```

A Vitest test:

`calculator.test.js`:

```javascript
import { describe, it, expect } from "vitest";
import { add } from "./calculator.js";

describe("Calculator", () => {
    it("adds two numbers", () => {
        expect(add(10, 5)).toBe(15);
    });
});
```

## 11.2 Example package.json

```json
{
  "scripts": {
    "test": "vitest",
    "test:run": "vitest run"
  }
}
```

Execute:

```bash
pnpm test
```

Run once without watch mode:

```bash
pnpm test:run
```

The exact commands depend on how Vitest is configured.

## 11.3 Testing Categories in Web Applications

| Test Type | Example |
|---|---|
| Unit | Test a utility function |
| Component | Test a React component |
| Integration | Test component interaction with an API |
| End-to-end | Test the complete login workflow |

---

# ☕ 12. Java Testing with JUnit

JUnit is a widely used testing framework for Java.

## 12.1 Example Java Class

`Calculator.java`:

```java
public class Calculator {

    public int add(int a, int b) {
        return a + b;
    }

    public int multiply(int a, int b) {
        return a * b;
    }
}
```

## 12.2 JUnit Test

```java
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class CalculatorTest {

    @Test
    void additionWorks() {
        Calculator calculator = new Calculator();

        assertEquals(15, calculator.add(10, 5));
    }
}
```

Important concepts:

- `@Test` identifies a test method.
- `assertEquals()` checks expected equality.
- JUnit discovers and executes test methods.

## 12.3 Maven Test Command

```bash
mvn test
```

## 12.4 Gradle Test Command

```bash
./gradlew test
```

---

# 📱 13. Android Testing Strategy

Android applications contain multiple layers.

A typical application may include:

- User interface.
- Business logic.
- Data repositories.
- Database.
- Network communication.
- Android framework interactions.

Testing should cover these layers.

## 13.1 Local Unit Testing

Local unit tests execute on the development machine's JVM.

Typical location:

```text
app/src/test/
```

Example use cases:

- Validate a calculator function.
- Test business rules.
- Test input validation.
- Test data transformation.

## 13.2 Instrumented Testing

Instrumented tests execute on an Android device or emulator.

Typical location:

```text
app/src/androidTest/
```

They can interact with Android framework components.

Example:

- Test an Activity.
- Test UI navigation.
- Test Android-specific functionality.
- Verify interactions with device APIs.

## 13.3 UI Testing

Common Android UI testing tools include:

- Espresso.
- UI Automator.

These tools help verify application interactions.

## 13.4 Android Testing Commands

Run local unit tests:

```bash
./gradlew test
```

Run instrumented tests:

```bash
./gradlew connectedAndroidTest
```

Run a specific module's unit tests:

```bash
./gradlew :app:testDebugUnitTest
```

The task names depend on the project and its configured build variants.

## 13.5 Android Testing Architecture

```text
          Android App
               |
      +--------+--------+
      |                 |
      v                 v
  Unit Tests       Instrumented Tests
      |                 |
      v                 v
  JVM Testing      Android Runtime
      |                 |
      +--------+--------+
               |
               v
          Test Reports
```

### 🚀 Career Connection

For Android platform or application development, understanding both JVM unit tests and device-based tests is important.

---

# 🔍 14. Static Analysis

Static analysis examines source code or related program representations without executing the application in the usual way.

It helps detect potential problems before runtime.

## 14.1 What Can Static Analysis Detect?

- Syntax and semantic issues.
- Suspicious code patterns.
- Unused variables.
- Potential null-pointer dereferences.
- Memory-related defects.
- Security weaknesses.
- Coding-standard violations.
- Unreachable code.

## 14.2 C/C++ Static Analysis Tools

Popular tools:

- GCC warnings.
- Clang Static Analyzer.
- clang-tidy.
- Cppcheck.
- Include-what-you-use.

### GCC Warnings

Compile:

```bash
gcc -Wall -Wextra -Wpedantic main.c -o app
```

These options enable additional compiler diagnostics.

Warnings are not necessarily errors, but they can reveal defects or questionable code.

### Cppcheck

Cppcheck is a static analysis tool for C and C++.

A typical command:

```bash
cppcheck --enable=warning,style,performance,portability .
```

The exact available checks depend on the installed version and configuration.

### clang-tidy

Example:

```bash
clang-tidy main.cpp -- -std=c++17
```

It can identify potential problems and recommend improvements.

## 14.3 Python Static Analysis

Common tools:

- Ruff.
- mypy.
- Pyright.
- Bandit.

Example:

```bash
ruff check .
```

Type checking:

```bash
mypy .
```

Security-oriented analysis:

```bash
bandit -r .
```

These tools serve different purposes; they are not interchangeable.

## 14.4 JavaScript Static Analysis

Common tools:

- ESLint.
- TypeScript compiler.
- Biome.

Examples:

```bash
pnpm exec eslint .
```

```bash
pnpm exec tsc --noEmit
```

The commands depend on project dependencies and configuration.

---

# ⚡ 15. Dynamic Analysis

Dynamic analysis examines program behavior while the software executes.

Unlike static analysis, it requires execution.

It can help identify:

- Runtime errors.
- Memory leaks.
- Invalid memory access.
- Race conditions.
- Performance bottlenecks.
- Unexpected behavior.

## 15.1 AddressSanitizer

AddressSanitizer is a compiler-based runtime memory error detector.

Compile:

```bash
gcc -g -O1 -fsanitize=address -fno-omit-frame-pointer main.c -o app
```

Execute:

```bash
./app
```

It can detect problems such as:

- Heap buffer overflows.
- Stack buffer overflows.
- Use-after-free.
- Some memory access errors.

## 15.2 UndefinedBehaviorSanitizer

Compile:

```bash
gcc -g -O1 -fsanitize=undefined main.c -o app
```

This can help detect certain forms of undefined behavior.

## 15.3 Valgrind

Valgrind provides dynamic analysis tools, including Memcheck.

Example:

```bash
valgrind --leak-check=full ./app
```

It can help detect:

- Memory leaks.
- Invalid memory reads.
- Invalid memory writes.
- Uninitialized memory usage.

Valgrind and sanitizers have different strengths and runtime characteristics.

---

# 🧹 16. Code Quality: Linting and Formatting

Code quality is not only about whether the program executes correctly.

Code should also be readable, consistent and maintainable.

## 16.1 What Is Linting?

Linting examines code for suspicious patterns, style violations and potential problems.

Examples:

- Unused variables.
- Unnecessary imports.
- Inconsistent naming.
- Potential logic mistakes.
- Problematic syntax patterns.

## 16.2 What Is Formatting?

Formatting automatically applies consistent code layout.

Examples:

- Indentation.
- Spaces.
- Line breaks.
- Braces.
- Import organization.

## 16.3 Popular Formatters

| Language | Tool |
|---|---|
| C/C++ | clang-format |
| Python | Ruff formatter, Black |
| JavaScript | Prettier, Biome |
| Java | google-java-format |

## 16.4 Example clang-format

Create:

`.clang-format`

```yaml
BasedOnStyle: LLVM
IndentWidth: 4
ColumnLimit: 100
```

Format:

```bash
clang-format -i main.cpp
```

Inspect formatting without modifying files:

```bash
clang-format --dry-run --Werror main.cpp
```

## 16.5 Example Python Formatting

```bash
ruff format .
```

## 16.6 Example JavaScript Formatting

```bash
pnpm exec prettier --write .
```

### Important Distinction

- Linting detects potential problems and style violations.
- Formatting standardizes code layout.
- Testing checks runtime or specified behavior.

Formatting code does not automatically make it correct.

---

# 📊 17. Code Coverage

Code coverage measures how much of the code is exercised by tests.

It helps identify areas that may not be tested.

## 17.1 Common Coverage Metrics

### Statement Coverage

Measures which executable statements were executed.

### Branch Coverage

Measures whether different decision outcomes were exercised.

### Function Coverage

Measures which functions were called.

### Line Coverage

Measures which source lines were executed.

## 17.2 Example

```cpp
int checkAge(int age) {
    if (age >= 18) {
        return 1;
    }

    return 0;
}
```

Suppose your only test is:

```cpp
checkAge(20);
```

The test exercises the true branch.

But the false branch remains untested.

Add:

```cpp
checkAge(15);
```

Now both branches have been exercised.

## 17.3 Coverage Is Not Proof of Correctness

A project may report 100% line coverage while still containing logical defects.

Coverage tells you what was executed, not whether the tests were sufficiently meaningful.

### Example

```python
def add(a, b):
    return a - b
```

A test could execute this function and achieve coverage while still expecting the wrong behavior.

**High coverage does not automatically mean high-quality tests.**

---

# 🔐 18. Security Testing Fundamentals

Security testing examines whether software protects data and behaves safely under potentially malicious conditions.

Common areas include:

- Authentication.
- Authorization.
- Input validation.
- Data protection.
- Session management.
- API security.
- Dependency vulnerabilities.

## 18.1 Input Validation

Never assume user input is valid.

Example:

```python
def calculate_age(value):
    if not isinstance(value, int):
        raise TypeError("Age must be an integer")

    if value < 0 or value > 120:
        raise ValueError("Age is outside the accepted range")

    return value
```

## 18.2 Authentication Testing

Questions to consider:

- Are incorrect passwords rejected?
- Are authentication errors handled safely?
- Are passwords stored securely?
- Are sessions invalidated correctly?
- Are rate limits applied where appropriate?

## 18.3 Authorization Testing

Authentication determines identity.

Authorization determines what an identity is allowed to do.

A user who can log in should not automatically gain administrator privileges.

## 18.4 Dependency Security

Dependencies can introduce vulnerabilities.

Useful practices:

- Audit dependencies.
- Review security advisories.
- Update vulnerable packages.
- Avoid untrusted package sources.
- Review transitive dependencies.
- Use lockfiles.

Examples:

```bash
pnpm audit
```

```bash
pip-audit
```

Security tools provide useful findings but do not replace manual security review.

---

# 🔄 19. Regression Testing

Regression testing checks whether previously working functionality remains correct after changes.

Imagine your calculator initially supports:

- Addition.
- Subtraction.
- Multiplication.

You introduce division.

The division implementation works, but accidentally breaks multiplication.

Regression testing helps detect this.

## 19.1 Example

Before modification:

```python
def multiply(a, b):
    return a * b
```

After a change, the developer accidentally writes:

```python
def multiply(a, b):
    return a + b
```

An existing multiplication test catches the regression.

## 19.2 Why Regression Testing Matters

It is particularly important when:

- Fixing bugs.
- Refactoring code.
- Updating dependencies.
- Changing architecture.
- Adding features.
- Modifying APIs.

## 19.3 Regression Testing Workflow

```text
          Existing Tests
                |
                v
          Modify Source
                |
                v
          Run Test Suite
                |
          +-----+-----+
          |           |
          v           v
        Passed      Failed
          |           |
          v           v
       Continue    Investigate
          |
          v
       Integrate
```

---

# 🧰 20. Practical Lab — Create a Testing Workflow for C++

Now combine CMake, testing, compiler diagnostics and sanitizers.

## Step 1 — Create Project

```text
quality-lab/
├── CMakeLists.txt
├── include/
│   └── calculator.hpp
├── src/
│   └── calculator.cpp
└── tests/
    └── calculator_test.cpp
```

## Step 2 — calculator.hpp

```cpp
#ifndef CALCULATOR_HPP
#define CALCULATOR_HPP

int add(int a, int b);
int divide(int a, int b);

#endif
```

## Step 3 — calculator.cpp

```cpp
#include "calculator.hpp"
#include <stdexcept>

int add(int a, int b) {
    return a + b;
}

int divide(int a, int b) {
    if (b == 0) {
        throw std::invalid_argument("Division by zero");
    }

    return a / b;
}
```

## Step 4 — calculator_test.cpp

```cpp
#include "calculator.hpp"

#include <cassert>
#include <stdexcept>

int main() {
    assert(add(10, 5) == 15);

    assert(divide(10, 2) == 5);

    bool exceptionThrown = false;

    try {
        divide(10, 0);
    } catch (const std::invalid_argument&) {
        exceptionThrown = true;
    }

    assert(exceptionThrown);

    return 0;
}
```

## Step 5 — CMakeLists.txt

```cmake
cmake_minimum_required(VERSION 3.20)

project(QualityLab LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(calculator
    src/calculator.cpp
)

target_include_directories(calculator
    PUBLIC
        ${PROJECT_SOURCE_DIR}/include
)

add_executable(calculator_test
    tests/calculator_test.cpp
)

target_link_libraries(calculator_test
    PRIVATE calculator
)

enable_testing()

add_test(
    NAME CalculatorTests
    COMMAND calculator_test
)
```

## Step 6 — Configure and Build

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug
```

```bash
cmake --build build --parallel
```

## Step 7 — Run Tests

```bash
ctest --test-dir build --output-on-failure
```

Expected:

```text
100% tests passed
```

## Step 8 — Introduce a Defect

Change:

```cpp
return a + b;
```

to:

```cpp
return a - b;
```

Build again:

```bash
cmake --build build
```

Run tests:

```bash
ctest --test-dir build --output-on-failure
```

The test should fail.

## Step 9 — Fix the Defect

Restore:

```cpp
return a + b;
```

Rebuild and test again.

## Step 10 — Inspect the Result

Record:

- Number of tests.
- Number of passed tests.
- Number of failed tests.
- Defect introduced.
- Test that detected the defect.
- Fix applied.

You have now performed a basic regression-testing workflow.

---

# 🏢 21. Hypothetical Industry Reality Check

## Scenario: An Android Update Introduces a Login Regression

**Context:** A development team maintains an Android application with authentication and profile management.

The team introduces a new authentication module.

The new login screen works, but an existing profile-related workflow stops functioning.

A user reports:

> "I can log in, but my profile no longer loads." 😟

## 🔍 Step 1 — Identify the Failure

The developer checks application logs and discovers that the profile repository receives an unexpected authentication state.

## 🧠 Step 2 — Investigate the Root Cause

The authentication module was refactored.

The old implementation returned a valid session token after login.

The new implementation updates the UI before the session state is fully available to the profile repository.

This creates an integration problem.

## 🧪 Step 3 — Identify Missing Tests

The team had:

- Unit tests for login validation.
- Unit tests for profile formatting.
- No integration test for login followed by profile retrieval.

The individual components passed their tests, but their interaction was not verified.

## ⚙️ Step 4 — Improve the Testing Strategy

The team adds:

1. Unit tests for authentication state.
2. Repository tests for profile retrieval.
3. Integration tests for login and profile loading.
4. UI tests for the complete user workflow.

## 🔧 Step 5 — Correct the Implementation

The authentication flow is modified so the profile repository receives the correct authenticated session state.

The team avoids relying on UI timing as the source of truth.

## 🔄 Step 6 — Run Regression Tests

The complete test suite is executed.

The team verifies:

- Login.
- Logout.
- Session restoration.
- Profile retrieval.
- Invalid credentials.
- Expired session handling.

## 🛡️ Step 7 — Add CI Protection

The new tests are integrated into the CI pipeline.

Future pull requests must pass the relevant tests before being approved.

## ⚖️ Step 8 — Engineering Trade-offs

| Approach | Advantage | Limitation |
|---|---|---|
| Unit testing | Fast component checks | Cannot prove complete integration |
| Integration testing | Detects interaction defects | Requires more setup |
| UI testing | Verifies user workflows | Often slower and more fragile |
| CI testing | Repeats checks automatically | Requires pipeline maintenance |

## 🚀 Career Connection

This scenario is relevant to:

- Android application development.
- Authentication systems.
- API integrations.
- Open-source Android projects.
- System service development.
- Large software repositories.

**Engineering lesson:** A feature working independently does not guarantee that it works correctly when integrated with the rest of the system.

---

# 🔄 22. Integrating Quality Checks into CI/CD

Professional development workflows should automatically validate code changes.

A CI pipeline may perform:

1. Source checkout.
2. Dependency installation.
3. Formatting checks.
4. Linting.
5. Compilation.
6. Unit tests.
7. Integration tests.
8. Static analysis.
9. Security checks.
10. Artifact generation.

## 22.1 Example GitHub Actions Workflow

Create:

```text
.github/workflows/quality.yml
```

Example for a CMake project:

```yaml
name: Code Quality

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  quality:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Install tools
        run: |
          sudo apt-get update
          sudo apt-get install -y cmake g++ clang-format

      - name: Check formatting
        run: |
          clang-format --dry-run --Werror src/*.cpp tests/*.cpp

      - name: Configure
        run: cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug

      - name: Build
        run: cmake --build build --parallel 2

      - name: Run tests
        run: ctest --test-dir build --output-on-failure
```

This is a basic example. Real projects should adapt the formatting paths, tool versions, test setup and dependency installation to their repository.

## 22.2 Why CI Quality Checks Matter

Without automated checks:

- A developer may forget to run tests.
- Formatting can become inconsistent.
- Regressions can reach the main branch.
- Different contributors may use different workflows.

CI provides repeatable quality gates.

### 🔐 Security Consideration

A CI workflow should not expose secrets to untrusted code.

Third-party actions should be reviewed and pinned to trusted versions or commit SHAs where appropriate.

---

# 📊 23. Test Reports and Quality Metrics

Testing produces information that helps teams understand software quality.

Common metrics include:

| Metric | Meaning |
|---|---|
| Test Pass Rate | Percentage of tests that pass |
| Test Failure Count | Number of failing tests |
| Code Coverage | Portion of code exercised by tests |
| Defect Density | Defects relative to software size |
| Mean Time to Detect | Average time required to detect an issue |
| Mean Time to Repair | Average time required to resolve an issue |

## 23.1 Test Pass Rate

Formula:

\[
\text{Pass Rate} =
\frac{\text{Passed Tests}}{\text{Total Executed Tests}}
\times 100
\]

Example:

- Total tests: 100.
- Passed: 95.
- Failed: 5.

\[
\text{Pass Rate} = \frac{95}{100}\times100=95\%
\]

## 23.2 Important Warning

A 100% test pass rate does not prove that the software has no defects.

It only means that the executed tests passed under the tested conditions.

Metrics should support engineering judgment, not replace it.

---

# ⚖️ 24. Testing Best Practices

## 24.1 Write Tests Early

Consider writing tests while implementing features rather than waiting until the end.

## 24.2 Keep Tests Independent

One test should not depend unnecessarily on another test's execution order.

## 24.3 Use Meaningful Names

Prefer:

```python
def test_division_by_zero_raises_error():
    ...
```

Instead of:

```python
def test_1():
    ...
```

## 24.4 Test Edge Cases

Test:

- Empty input.
- Invalid input.
- Minimum values.
- Maximum values.
- Duplicate data.
- Missing resources.
- Unexpected responses.

## 24.5 Avoid Testing Only Happy Paths

A program should be evaluated under both expected and unexpected conditions.

## 24.6 Keep Tests Maintainable

Tests are software too.

They should be readable, understandable and updated when legitimate requirements change.

## 24.7 Do Not Over-Mock

Mocks are useful for isolating components, but excessive mocking can hide real integration problems.

Use real integration tests where appropriate.

## 24.8 Run Tests Before Committing

A practical local workflow:

```bash
git status
```

```bash
cmake --build build
```

```bash
ctest --test-dir build --output-on-failure
```

```bash
git diff
```

Then commit the verified changes.

---

# 📝 25. AKTU Examination Preparation

## Important Short Questions

**Q1. Define software testing.**

Software testing is the process of evaluating software to identify defects and verify whether it satisfies specified requirements.

**Q2. What is unit testing?**

Unit testing checks individual software components independently.

**Q3. What is integration testing?**

Integration testing verifies the interaction between multiple software components.

**Q4. Define regression testing.**

Regression testing checks whether existing functionality continues to work after software changes.

**Q5. What is static analysis?**

Static analysis examines source code or program representations without normal program execution to identify potential problems.

**Q6. What is dynamic analysis?**

Dynamic analysis evaluates software behavior while the program executes.

**Q7. What is code coverage?**

Code coverage measures how much of the program is exercised by a test suite.

**Q8. What is an assertion?**

An assertion checks whether a specified condition is true.

**Q9. Differentiate linting and formatting.**

Linting identifies potential problems and coding-standard violations, whereas formatting standardizes source-code layout.

**Q10. What is acceptance testing?**

Acceptance testing evaluates whether software satisfies defined user or business acceptance criteria.

## Important Long-Answer Questions

1. Explain different levels of software testing with examples.
2. Differentiate verification and validation.
3. Explain unit, integration, system and acceptance testing.
4. Explain manual and automated testing.
5. Describe the structure of a test case.
6. Explain static and dynamic analysis.
7. Discuss the importance of regression testing.
8. Explain code coverage and its different types.
9. Describe the role of assertions in software testing.
10. Explain testing in Android applications.
11. Discuss the role of CI/CD in software quality.
12. Explain security testing fundamentals.

## Interview Questions

1. What is the difference between a bug and a failure?
2. Why is unit testing important?
3. What is the difference between unit and integration testing?
4. What is the testing pyramid?
5. What is the difference between static and dynamic analysis?
6. Can 100% code coverage guarantee bug-free software?
7. What is regression testing?
8. What is the purpose of an assertion?
9. What is a mock object?
10. What is the difference between a linter and a formatter?
11. What is AddressSanitizer?
12. How would you test a function that handles invalid input?
13. How would you investigate a test that passes locally but fails in CI?
14. Why are integration tests important in Android development?

---

# 🧩 26. Engineering Challenges

## Challenge 1 — C++ Unit Testing

Create a C++ calculator.

Requirements:

- Addition.
- Subtraction.
- Multiplication.
- Division.
- Invalid division handling.

Write tests for each operation.

## Challenge 2 — Boundary Testing

Create an age-validation function.

Rules:

- Minimum age: 18.
- Maximum age: 60.

Test:

- 17.
- 18.
- 19.
- 59.
- 60.
- 61.

Explain which values are valid.

## Challenge 3 — Python Testing

Create a student-result calculator.

Requirements:

- Accept marks for five subjects.
- Calculate total.
- Calculate percentage.
- Reject marks outside the allowed range.
- Write pytest test cases.

## Challenge 4 — Static Analysis

Take an existing C++ project.

Run:

```bash
g++ -Wall -Wextra -Wpedantic
```

Then run an available static analyzer.

Document:

- Warnings.
- Potential defects.
- Unused variables.
- Suggested improvements.

## Challenge 5 — Regression Testing

Create a project with five working features.

Modify one feature intentionally so that another feature breaks.

Write a regression test that identifies the defect.

## Challenge 6 — CI Quality Pipeline

Create a GitHub Actions workflow that:

- Checks formatting.
- Compiles the project.
- Runs unit tests.
- Reports test failures.

---

# 🎯 27. Interactive Knowledge Check

Try to answer before checking your notes. 😄

### Challenge 1 🧠

Which testing level checks an individual function?

A. System testing  
B. Unit testing  
C. Acceptance testing  
D. Performance testing

### Challenge 2 🔍

What does static analysis primarily examine?

A. Program behavior during normal execution  
B. Source code without normal program execution  
C. User interface appearance only  
D. Network speed only

### Challenge 3 ⚙️

Which tool is commonly used for Python testing?

A. pytest  
B. CMake  
C. Ninja  
D. Gradle

### Challenge 4 🧪

What is regression testing?

A. Testing only a new feature  
B. Checking whether previous functionality still works after changes  
C. Formatting source code  
D. Installing dependencies

### Challenge 5 📊

Does 100% code coverage guarantee defect-free software?

A. Yes  
B. No

### Challenge 6 🛡️

Which tool can detect certain memory access errors in C/C++?

A. AddressSanitizer  
B. Prettier  
C. npm  
D. Git

### Challenge 7 🔄

What is the main purpose of integration testing?

A. Check individual variable names  
B. Check interactions between components  
C. Format code  
D. Generate documentation

### Challenge 8 📱

Where are Android local unit tests commonly located?

A. `app/src/main/`  
B. `app/src/test/`  
C. `app/build/`  
D. `gradle/wrapper/`

---

# 📚 28. Important Terminology

| Term | Meaning |
|---|---|
| Software Testing | Evaluating software behavior |
| Verification | Checking conformance to specifications |
| Validation | Checking fitness for intended use |
| Error | Human mistake |
| Defect | Flaw in software |
| Bug | Informal term for a defect |
| Failure | Incorrect observable behavior |
| Unit Testing | Testing individual components |
| Integration Testing | Testing component interactions |
| System Testing | Testing the complete integrated system |
| Acceptance Testing | Testing against acceptance criteria |
| Regression Testing | Checking existing functionality after changes |
| Test Case | Description of a testing scenario |
| Assertion | Check of an expected condition |
| Static Analysis | Analysis without normal program execution |
| Dynamic Analysis | Analysis during program execution |
| Linting | Detecting potential code problems |
| Formatting | Standardizing code layout |
| Code Coverage | Measurement of code exercised by tests |
| Mock | Test substitute for a dependency |
| CI | Continuous Integration |
| Test Suite | Collection of tests |
| Boundary Testing | Testing values near input limits |

---

# 🛤️ 29. Career Connection — Android & Systems Engineering

### 🐧 Linux Development

You will use compiler warnings, sanitizers, static analyzers and test suites to maintain reliable native software.

### ⚙️ C/C++ Engineering

Memory safety, undefined behavior, boundary conditions and regression testing are essential concepts when developing low-level components.

### 📱 Android Development

You will need to test:

- Application logic.
- Android framework interactions.
- UI workflows.
- Network communication.
- Authentication.
- Database operations.

### 🏗️ AOSP Development

Large Android platform projects require extensive testing and validation.

A change to one system component may affect several other components.

Understanding unit and integration testing helps you investigate these effects.

### 🌍 Open-Source Development

Before submitting a pull request, contributors should:

- Understand existing tests.
- Reproduce reported defects.
- Add tests for fixes.
- Run relevant test suites.
- Check static-analysis results.
- Verify CI.

### 🎓 GSoC Preparation

When contributing to an unfamiliar repository, the ability to understand and execute its testing workflow is a practical engineering skill.

A good contributor does not merely submit code that appears to work.

A good contributor provides evidence that the change behaves correctly and does not break existing functionality.

---

# 🏁 30. Chapter Completion Checklist

Before moving forward, verify that you can:

- [ ] Explain software testing.
- [ ] Differentiate error, defect, bug and failure.
- [ ] Explain verification and validation.
- [ ] Differentiate unit and integration testing.
- [ ] Explain system and acceptance testing.
- [ ] Differentiate manual and automated testing.
- [ ] Design a test case.
- [ ] Perform positive and negative testing.
- [ ] Apply boundary value analysis.
- [ ] Explain equivalence partitioning.
- [ ] Use assertions.
- [ ] Write C/C++ tests.
- [ ] Use pytest.
- [ ] Understand JavaScript testing.
- [ ] Understand JUnit.
- [ ] Understand Android unit and instrumented tests.
- [ ] Explain static analysis.
- [ ] Explain dynamic analysis.
- [ ] Use compiler warnings.
- [ ] Understand sanitizers.
- [ ] Explain linting and formatting.
- [ ] Understand code coverage.
- [ ] Explain regression testing.
- [ ] Understand basic security testing.
- [ ] Integrate tests into CI/CD.
- [ ] Investigate a failing test.

---

# 🎓 Final Engineering Takeaway

A beginner writes code and checks whether it runs.

A developing engineer writes code and tests whether it behaves correctly.

An advanced engineer builds automated quality systems that continuously detect defects, prevent regressions and provide evidence of software reliability.

Remember these distinctions:

```text
       Compilation
            |
            v
      Does it compile?
            |
            v
        Testing
            |
            v
      Does it behave correctly
      under tested conditions?
            |
            v
     Static Analysis
            |
            v
      Are there suspicious
      code patterns?
            |
            v
     Security Analysis
            |
            v
      Are there security risks?
            |
            v
      CI/CD Validation
            |
            v
      Can changes pass the
      automated quality gates?
```

**Writing code is only one part of engineering. Proving that your code behaves correctly is another.** 🧪🚀
