# 🧪 Chapter 17 — Testing Fundamentals, Unit Testing, Integration Testing & Test Automation

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 17  
**Level:** Beginner → Intermediate → Advanced Engineering Practice  
**Career Connection:** C/C++, Python, Linux, Android, AOSP, Open Source & GSoC

---

# 🎯 1. Learning Objectives

By completing this chapter, you should be able to:

- 🧠 Understand software testing and its importance.
- 🔍 Differentiate verification and validation.
- ⚙️ Understand different levels of software testing.
- 🧪 Write and execute unit tests.
- 🔗 Understand integration testing.
- 🌐 Understand system and end-to-end testing.
- 📊 Understand functional and non-functional testing.
- 🛠️ Work with assertions and test cases.
- 🐍 Write tests using Python and pytest.
- 💻 Understand C++ testing using GoogleTest.
- 🌐 Understand JavaScript testing using Vitest.
- ☕ Understand Java testing using JUnit.
- 📱 Understand Android testing fundamentals.
- 🔄 Automate test execution.
- 🐛 Debug failing tests.
- 📈 Understand test coverage and its limitations.
- 🚀 Integrate automated testing into CI/CD workflows.
- 🏗️ Build a small automated testing project.

---

# 🧠 2. What Is Software Testing?

Imagine you write a calculator program.

```python
def add(a, b):
    return a + b

print(add(10, 20))
```

Output:

```text
30
```

It works for this particular example.

But does that mean the function is correct?

What happens when:

```python
add(-10, 20)
add(0, 0)
add(999999, 999999)
add(10.5, 20.5)
```

What happens if someone accidentally changes the implementation?

You need a systematic way to check whether the software behaves as expected.

That process is called **software testing**.

### Definition

Software testing is the process of evaluating software to identify defects and determine whether its behavior satisfies specified requirements.

Testing helps establish confidence in software quality, but it cannot prove that a program is completely free of defects.

## 2.1 Why Is Testing Necessary?

Testing helps identify:

- Incorrect calculations.
- Unexpected application behavior.
- Invalid input handling.
- Integration failures.
- Performance problems.
- Security weaknesses.
- Regressions introduced by code changes.
- Compatibility issues.

### Example

Suppose an online banking application calculates account balances.

A calculation error could cause an incorrect displayed balance.

Testing important financial operations helps identify such defects before software is released.

## 2.2 Software Testing Lifecycle

A simplified testing workflow:

```text
          Requirements
               |
               v
          Test Planning
               |
               v
          Test Design
               |
               v
          Test Implementation
               |
               v
          Test Execution
               |
               v
          Result Analysis
               |
        +------+------+
        |             |
        v             v
      Passed        Failed
        |             |
        v             v
     Report       Debugging
                      |
                      v
                 Fix Defect
                      |
                      v
                 Retest
```

Testing is not necessarily a single final activity. It is performed throughout software development.

---

# 🔬 3. Verification vs Validation

These are two important software quality concepts.

## 3.1 Verification

Verification checks whether software is being developed according to its specified requirements and design.

A common way to remember it:

**Are we building the product correctly?**

Examples:

- Reviewing source code.
- Checking design documents.
- Inspecting requirements.
- Performing static analysis.
- Checking implementation against specifications.

## 3.2 Validation

Validation checks whether the developed software satisfies user needs.

A common way to remember it:

**Are we building the correct product?**

Examples:

- Testing application workflows.
- User acceptance testing.
- Checking real-world behavior.
- Evaluating whether the application solves the intended problem.

## 3.3 Comparison

| Verification | Validation |
|---|---|
| Checks conformance to specifications | Checks satisfaction of user needs |
| Focuses on correctness against design | Focuses on suitability of the product |
| Includes reviews and inspections | Includes execution-based evaluation |
| Can occur without executing software | Commonly involves running software |
| Are we building it correctly? | Are we building the correct thing? |

### Example

Suppose a requirement says:

> A calculator must multiply two numbers.

Verification checks whether the implementation follows the specified multiplication design.

Validation checks whether users can actually enter numbers and obtain the expected multiplication result through the application.

---

# 🧩 4. Important Testing Terminology

Before writing tests, understand these terms.

| Term | Meaning |
|---|---|
| Test Case | A defined input, execution condition and expected result |
| Test Suite | A collection of related test cases |
| Test Scenario | A situation or behavior to be tested |
| Test Data | Inputs used during testing |
| Expected Result | The correct anticipated output |
| Actual Result | The observed output |
| Assertion | A check that a condition is true |
| Test Fixture | Prepared state or resources for a test |
| Test Runner | Tool that discovers and executes tests |
| Test Report | Summary of test execution results |
| Defect | A problem in a software artifact |
| Failure | Observable behavior that does not meet expectations |
| Regression | A previously working behavior breaks after a change |
| Mock | A test double that can provide controlled behavior and expectations |
| Stub | A test double that supplies predefined responses |

## 4.1 Anatomy of a Test Case

Example:

| Field | Value |
|---|---|
| Test ID | TC-001 |
| Feature | Addition |
| Input | 10, 20 |
| Expected Result | 30 |
| Actual Result | 30 |
| Status | Passed |

A good test case should clearly describe what is being tested and what result is expected.

---

# ⚙️ 5. Testing Levels

Software testing is commonly organized into different levels.

The four widely discussed levels are:

1. Unit Testing.
2. Integration Testing.
3. System Testing.
4. Acceptance Testing.

## 5.1 Unit Testing

Unit testing verifies a small, isolated part of a software system.

A unit may be:

- A function.
- A method.
- A class.
- A small module.

Example:

```python
def multiply(a, b):
    return a * b
```

A unit test checks the behavior of `multiply()` independently.

## 5.2 Integration Testing

Integration testing verifies whether multiple components work correctly together.

Example:

```text
Login Component
       |
       v
Authentication Service
       |
       v
Database
```

A test can verify that the login component correctly communicates with the authentication service and database.

## 5.3 System Testing

System testing evaluates the complete integrated application.

Example:

Testing an entire shopping application:

- Registration.
- Login.
- Product search.
- Cart management.
- Checkout.
- Order confirmation.

## 5.4 Acceptance Testing

Acceptance testing evaluates whether the system satisfies business or user requirements.

It is often performed with involvement from customers, users or business representatives.

Example:

A university checks whether its examination portal correctly supports:

- Student registration.
- Admit-card generation.
- Examination scheduling.
- Result publication.

## 5.5 Testing Levels Diagram

```text
        Acceptance Testing
                |
                v
          System Testing
                |
                v
        Integration Testing
                |
                v
           Unit Testing
```

This is a conceptual hierarchy, not a mandatory chronological execution order.

### Comparison

| Level | Focus | Example |
|---|---|---|
| Unit | Individual component | Test addition function |
| Integration | Component interaction | Test API and database |
| System | Complete application | Test shopping application |
| Acceptance | User requirements | Verify business workflow |

---

# 🧪 6. Unit Testing — Deep Dive

Unit testing is one of the most important practices in professional software engineering.

It checks small components independently.

## 6.1 Why Unit Testing?

Consider:

```cpp
int divide(int a, int b) {
    return a / b;
}
```

Potential problems:

- Division by zero.
- Incorrect input assumptions.
- Unexpected integer truncation.
- Incorrect boundary handling.

A single successful execution cannot establish correctness for all supported cases.

Unit testing allows developers to check different inputs systematically.

## 6.2 Arrange, Act, Assert

A common structure for unit tests is AAA:

**Arrange → Act → Assert**

### Arrange

Prepare test data and the required environment.

### Act

Execute the function being tested.

### Assert

Compare the actual result with the expected result.

Example:

```python
def add(a, b):
    return a + b


def test_add():
    # Arrange
    a = 10
    b = 20

    # Act
    result = add(a, b)

    # Assert
    assert result == 30
```

## 6.3 Why AAA Is Useful

It separates the test into three understandable sections.

This makes tests easier to:

- Read.
- Debug.
- Maintain.
- Review.
- Extend.

---

# 🐍 7. Python Unit Testing with pytest

`pytest` is a popular Python testing framework.

It supports test discovery, assertions, fixtures, parametrization and plugins.

## 7.1 Installation

Inside your Python virtual environment:

```bash
python -m pip install pytest
```

Verify:

```bash
pytest --version
```

## 7.2 Project Structure

```text
python-testing/
│
├── calculator.py
│
└── tests/
    └── test_calculator.py
```

## 7.3 Create calculator.py

```python
def add(a, b):
    return a + b


def subtract(a, b):
    return a - b


def multiply(a, b):
    return a * b


def divide(a, b):
    if b == 0:
        raise ValueError("Cannot divide by zero")

    return a / b
```

## 7.4 Create test_calculator.py

```python
import pytest

from calculator import add, subtract, multiply, divide


def test_add():
    assert add(10, 20) == 30


def test_subtract():
    assert subtract(20, 10) == 10


def test_multiply():
    assert multiply(5, 4) == 20


def test_divide():
    assert divide(20, 5) == 4


def test_divide_by_zero():
    with pytest.raises(ValueError):
        divide(10, 0)
```

## 7.5 Execute Tests

From the project root:

```bash
python -m pytest
```

Expected summary:

```text
5 passed
```

The exact output also includes collection and execution details.

## 7.6 Test Discovery

Pytest commonly discovers files matching:

```text
test_*.py
*_test.py
```

Test functions commonly begin with:

```python
test_
```

Example:

```python
def test_user_login():
    pass
```

## 7.7 Verbose Output

```bash
python -m pytest -v
```

This provides more information about individual tests.

## 7.8 Run a Specific Test

```bash
python -m pytest tests/test_calculator.py
```

Run a single test:

```bash
python -m pytest tests/test_calculator.py::test_add
```

## 7.9 Parametrized Testing

Suppose you want to test addition with several inputs.

Instead of creating multiple nearly identical test functions:

```python
import pytest

from calculator import add


@pytest.mark.parametrize(
    "a,b,expected",
    [
        (1, 2, 3),
        (0, 0, 0),
        (-1, 1, 0),
        (10, 20, 30),
    ],
)
def test_add(a, b, expected):
    assert add(a, b) == expected
```

This executes the same test logic using different data.

### Why Is Parametrization Useful?

- Reduces duplicated test code.
- Makes boundary testing easier.
- Improves readability.
- Allows broader input coverage.

---

# 💻 8. C++ Unit Testing with GoogleTest

C++ projects commonly use dedicated testing frameworks.

One widely used framework is GoogleTest.

It provides:

- Test cases.
- Assertions.
- Test fixtures.
- Test suites.
- Parameterized tests.

## 8.1 Example C++ Function

Create:

```text
calculator.h
```

```cpp
#ifndef CALCULATOR_H
#define CALCULATOR_H

int add(int a, int b);
int multiply(int a, int b);

#endif
```

Create:

```text
calculator.cpp
```

```cpp
#include "calculator.h"

int add(int a, int b) {
    return a + b;
}

int multiply(int a, int b) {
    return a * b;
}
```

## 8.2 Create a Test File

```text
calculator_test.cpp
```

```cpp
#include <gtest/gtest.h>

#include "calculator.h"

TEST(CalculatorTest, Addition) {
    EXPECT_EQ(add(10, 20), 30);
}

TEST(CalculatorTest, Multiplication) {
    EXPECT_EQ(multiply(5, 4), 20);
}
```

## 8.3 Important GoogleTest Assertions

| Assertion | Purpose |
|---|---|
| `EXPECT_EQ(a,b)` | Checks equality and continues the test |
| `ASSERT_EQ(a,b)` | Checks equality and aborts the current test on failure |
| `EXPECT_NE(a,b)` | Checks inequality |
| `EXPECT_TRUE(x)` | Checks whether condition is true |
| `EXPECT_FALSE(x)` | Checks whether condition is false |
| `EXPECT_LT(a,b)` | Checks whether a is less than b |
| `EXPECT_GT(a,b)` | Checks whether a is greater than b |

### EXPECT vs ASSERT

`EXPECT_*` records a failure but generally continues the current test.

`ASSERT_*` records a failure and stops the current test function.

Use `ASSERT_*` when continuing would make subsequent operations unsafe or meaningless.

## 8.4 Example CMake Configuration

A simplified configuration:

```cmake
cmake_minimum_required(VERSION 3.20)

project(CalculatorTesting LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

include(CTest)

find_package(GTest REQUIRED)

add_library(calculator calculator.cpp)

add_executable(calculator_tests calculator_test.cpp)

target_link_libraries(
    calculator_tests
    PRIVATE
    calculator
    GTest::gtest_main
)

include(GoogleTest)

gtest_discover_tests(calculator_tests)
```

This example assumes GoogleTest is installed and discoverable through CMake's package configuration.

## 8.5 Build and Execute

```bash
cmake -S . -B build
cmake --build build
ctest --test-dir build --output-on-failure
```

CMake and CTest make it possible to integrate C++ tests into larger build workflows.

---

# 🌐 9. JavaScript Testing with Vitest

JavaScript applications also require automated testing.

Vitest is a testing framework commonly used with Vite-based projects.

It supports:

- Test discovery.
- Assertions.
- Mocking.
- Test lifecycle hooks.
- Coverage integration.

## 9.1 Installation

Inside a JavaScript project:

```bash
pnpm add -D vitest
```

## 9.2 Example Function

Create:

```text
src/calculator.js
```

```javascript
export function add(a, b) {
    return a + b;
}

export function multiply(a, b) {
    return a * b;
}
```

## 9.3 Test File

Create:

```text
src/calculator.test.js
```

```javascript
import { describe, it, expect } from "vitest";

import { add, multiply } from "./calculator.js";

describe("Calculator", () => {
    it("adds two numbers", () => {
        expect(add(10, 20)).toBe(30);
    });

    it("multiplies two numbers", () => {
        expect(multiply(5, 4)).toBe(20);
    });
});
```

## 9.4 Configure package.json

Add:

```json
{
    "scripts": {
        "test": "vitest run",
        "test:watch": "vitest"
    }
}
```

Merge these scripts into your existing `package.json`; do not replace existing project configuration.

## 9.5 Execute Tests

```bash
pnpm test
```

For interactive watch mode:

```bash
pnpm test:watch
```

## 9.6 Why Watch Mode?

Watch mode can rerun relevant tests when source files change.

It improves the development feedback loop.

---

# ☕ 10. Java Testing with JUnit

JUnit is a widely used testing framework for Java.

## 10.1 Example Java Class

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

## 10.2 Test Class

JUnit 5 example:

```java
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class CalculatorTest {

    @Test
    void additionTest() {
        Calculator calculator = new Calculator();

        assertEquals(30, calculator.add(10, 20));
    }

    @Test
    void multiplicationTest() {
        Calculator calculator = new Calculator();

        assertEquals(20, calculator.multiply(5, 4));
    }
}
```

## 10.3 Important JUnit Concepts

| Annotation | Purpose |
|---|---|
| `@Test` | Marks a test method |
| `@BeforeEach` | Runs before each test method |
| `@AfterEach` | Runs after each test method |
| `@BeforeAll` | Runs once before the test class's tests |
| `@AfterAll` | Runs once after the test class's tests |
| `@Disabled` | Disables a test |

JUnit 5 uses the Jupiter programming model.

---

# 🔗 11. Integration Testing

Unit testing checks individual components.

But real applications contain multiple connected components.

Integration testing checks their interactions.

## 11.1 Example: Authentication System

Consider:

```text
         User Interface
                |
                v
       Authentication API
                |
                v
       Authentication Service
                |
                v
             Database
```

Each component might pass its individual unit tests.

However, the complete workflow may still fail.

Possible causes:

- API sends an incorrect request.
- Service expects a different data structure.
- Database schema is incompatible.
- Authentication response is incorrectly interpreted.

Integration testing helps detect these problems.

## 11.2 Unit vs Integration Testing

| Unit Testing | Integration Testing |
|---|---|
| Tests individual components | Tests component interactions |
| Usually isolates dependencies | Uses connected components or controlled substitutes |
| Often executes quickly | May require more setup |
| Finds local logic defects | Finds interface and communication defects |
| Example: Test password validator | Example: Test login service with database |

## 11.3 Example Python Integration Test

Imagine an application stores users in a database.

A simplified service:

```python
class UserRepository:

    def __init__(self):
        self.users = {}

    def save(self, username, email):
        self.users[username] = email

    def find(self, username):
        return self.users.get(username)
```

Integration-style test:

```python
def test_save_and_find_user():
    repository = UserRepository()

    repository.save(
        "aman",
        "aman@example.com"
    )

    result = repository.find("aman")

    assert result == "aman@example.com"
```

This example checks two operations working together.

It is an in-memory example, not a test of a real database integration.

A real integration test should exercise the actual database interface, often using a dedicated test database.

---

# 🌐 12. System and End-to-End Testing

System testing evaluates the integrated application as a whole.

End-to-end testing evaluates complete user workflows across application boundaries.

## 12.1 Example: Shopping Application

A complete workflow:

```text
Open Application
       |
       v
Login
       |
       v
Search Product
       |
       v
Add to Cart
       |
       v
Checkout
       |
       v
Payment
       |
       v
Order Confirmation
```

An end-to-end test may verify the entire sequence.

## 12.2 Why End-to-End Tests Matter

A unit test can verify that a checkout function calculates totals correctly.

But it cannot establish that:

- The UI button works.
- The API is reachable.
- The payment service responds.
- The order is stored.
- The confirmation appears.

End-to-end tests help evaluate these complete workflows.

## 12.3 Challenges

End-to-end tests may be:

- Slower.
- More expensive to maintain.
- Sensitive to environment differences.
- Affected by external services.
- More difficult to debug.

A balanced testing strategy uses different levels of testing rather than relying exclusively on end-to-end tests.

---

# 📊 13. Functional and Non-Functional Testing

Testing can also be categorized by what it evaluates.

## 13.1 Functional Testing

Functional testing checks whether software performs its intended functions.

Examples:

- Login.
- Registration.
- File upload.
- Search.
- Payment calculation.
- Data storage.

Question:

**Does the application perform the required operation correctly?**

## 13.2 Non-Functional Testing

Non-functional testing evaluates quality attributes and operational characteristics.

Examples:

- Performance.
- Security.
- Reliability.
- Usability.
- Compatibility.
- Scalability.

Question:

**How well does the application operate?**

## 13.3 Comparison

| Functional Testing | Non-Functional Testing |
|---|---|
| Evaluates features | Evaluates quality attributes |
| Checks expected behavior | Checks operational characteristics |
| Example: Login works | Example: Login responds quickly |
| Example: File uploads | Example: Upload handles large files reliably |

## 13.4 Important Non-Functional Testing Types

| Testing Type | Purpose |
|---|---|
| Performance Testing | Measures system performance |
| Load Testing | Evaluates behavior under expected workload |
| Stress Testing | Evaluates behavior beyond normal operating conditions |
| Security Testing | Identifies security weaknesses |
| Usability Testing | Evaluates user experience |
| Compatibility Testing | Checks behavior across environments |
| Reliability Testing | Evaluates consistent operation over time |

---

# 🧠 14. Test-Driven Development (TDD)

Test-Driven Development is a development approach in which tests are written before the implementation.

It follows a cycle:

```text
        Write a Test
              |
              v
         Test Fails
              |
              v
      Implement Minimum Code
              |
              v
          Test Passes
              |
              v
          Refactor
              |
              v
         Repeat Cycle
```

This is commonly known as:

**Red → Green → Refactor**

## 14.1 Red Phase 🔴

Write a test for behavior that has not yet been implemented.

The test fails.

## 14.2 Green Phase 🟢

Write the minimum implementation required to make the test pass.

## 14.3 Refactor Phase 🔵

Improve the implementation while preserving passing behavior.

## 14.4 Example

Requirement:

> Create a function that determines whether a number is even.

First write the test:

```python
from number_utils import is_even


def test_even_number():
    assert is_even(4) is True


def test_odd_number():
    assert is_even(5) is False
```

The test initially fails because the function does not exist.

Now implement:

```python
def is_even(number):
    return number % 2 == 0
```

Execute the tests again.

After they pass, improve the implementation if necessary without changing the intended behavior.

### Why TDD?

- Encourages clear requirements.
- Provides fast feedback.
- Helps identify edge cases.
- Supports refactoring.
- Encourages testable designs.

TDD is a development technique, not a guarantee of defect-free software.

---

# 🧰 15. Test Fixtures, Mocks and Stubs

Real applications often depend on external components.

Examples:

- Databases.
- APIs.
- File systems.
- Payment gateways.
- Authentication services.

Testing every dependency directly can be slow, expensive or unreliable.

Test doubles help control these dependencies.

## 15.1 Test Fixture

A fixture prepares the environment required by a test.

Example using pytest:

```python
import pytest


@pytest.fixture
def sample_user():
    return {
        "username": "aman",
        "email": "aman@example.com"
    }


def test_user_email(sample_user):
    assert sample_user["email"] == "aman@example.com"
```

The fixture supplies reusable test data.

## 15.2 Mock

A mock is a test double that can simulate a dependency and verify expected interactions.

Example:

```python
from unittest.mock import Mock


def send_notification(service, message):
    service.send(message)


def test_notification():
    service = Mock()

    send_notification(service, "Hello")

    service.send.assert_called_once_with("Hello")
```

This checks whether the expected method was called with the correct argument.

## 15.3 Stub

A stub supplies predetermined responses.

Example:

```python
class WeatherStub:

    def get_temperature(self):
        return 25
```

A test can use the stub instead of contacting an actual weather service.

## 15.4 Why Use Test Doubles?

They help:

- Isolate components.
- Control test inputs.
- Avoid unnecessary network requests.
- Reduce test execution time.
- Simulate failure conditions.
- Verify interactions.

### ⚠️ Important Limitation

Excessive mocking can hide integration problems.

If every dependency is mocked, you may never discover that the real components cannot communicate correctly.

Use test doubles where appropriate and retain meaningful integration tests.

---

# 📈 16. Code Coverage

Code coverage measures how much of a program's code is exercised by tests.

It can help identify untested areas.

## 16.1 Line Coverage

Measures the proportion of executable lines executed by tests.

Example:

```python
def calculate_total(price, quantity):
    total = price * quantity
    return total
```

If both executable lines are exercised, line coverage may be 100% for this small function.

## 16.2 Branch Coverage

Measures whether different decision outcomes have been exercised.

Example:

```python
def check_age(age):
    if age >= 18:
        return "Adult"

    return "Minor"
```

Testing only:

```python
check_age(20)
```

does not exercise the other branch.

You should also test:

```python
check_age(15)
```

## 16.3 Function Coverage

Measures whether functions have been executed by tests.

## 16.4 Coverage Is Not Correctness

Suppose a test executes every line but never checks the returned value.

The code may have high coverage while still producing incorrect results.

Therefore:

**High coverage does not automatically mean high software quality.**

Coverage is a measurement tool, not proof of correctness.

## 16.5 Python Coverage Example

Install:

```bash
python -m pip install pytest-cov
```

Execute:

```bash
python -m pytest --cov=. --cov-report=term-missing
```

This generates a coverage summary and identifies missing executable lines.

---

# 🐛 17. Debugging Failed Tests

A failed test does not automatically mean the test framework is broken.

It may indicate:

- Incorrect implementation.
- Incorrect expected result.
- Invalid test data.
- Missing dependencies.
- Environment configuration problems.
- Race conditions.
- Database state problems.
- Incompatible package versions.

## 17.1 Example Failure

Implementation:

```python
def add(a, b):
    return a - b
```

Test:

```python
def test_add():
    assert add(10, 20) == 30
```

Failure:

```text
Expected: 30
Actual: -10
```

## 17.2 Debugging Workflow

1. Reproduce the failure.
2. Read the complete error message.
3. Identify the failing assertion.
4. Inspect the input data.
5. Inspect the actual output.
6. Examine the implementation.
7. Identify the root cause.
8. Correct the implementation or test.
9. Rerun the failing test.
10. Rerun the relevant test suite.

## 17.3 Avoid Blind Fixes

Do not modify expected values merely to make tests pass.

First determine whether the expected behavior or the implementation is wrong.

Tests should represent actual requirements.

---

# 🔄 18. Regression Testing

Regression testing checks whether previously working behavior still works after software changes.

Imagine a developer updates a login function.

The new login functionality works, but password reset suddenly fails.

This is a regression.

## 18.1 Why Regression Testing?

Software changes can affect existing functionality.

Regression testing helps detect unintended side effects.

## 18.2 Example

Before a code change:

```text
Login Test       PASS
Logout Test      PASS
Password Reset   PASS
```

After a code change:

```text
Login Test       PASS
Logout Test      PASS
Password Reset   FAIL
```

The test suite reveals that existing behavior has been broken.

## 18.3 Regression Testing in Open Source

Suppose you contribute a new feature to a repository.

Your implementation may work locally.

However, an existing feature may break because of your changes.

Running the project's existing test suite helps detect such problems before merging a pull request.

---

# 📱 19. Android Testing Fundamentals

Android applications require multiple testing approaches.

Android development commonly distinguishes between:

- Local unit tests.
- Instrumented tests.
- UI tests.

## 19.1 Local Unit Tests

These usually execute on the development machine's JVM.

They test isolated application logic.

Examples:

- Input validation.
- Data transformation.
- Business rules.
- Utility functions.

Typical test source directory:

```text
app/src/test/
```

## 19.2 Instrumented Tests

These execute on an Android device or emulator.

They can interact with Android framework components.

Typical test source directory:

```text
app/src/androidTest/
```

Examples:

- Database integration.
- Android framework behavior.
- Activity lifecycle interactions.
- Device-dependent functionality.

## 19.3 UI Testing

UI tests verify how users interact with the application.

They may check:

- Button behavior.
- Navigation.
- Text input.
- Screen transitions.
- Displayed results.

Android projects commonly use Espresso for UI testing.

## 19.4 Example Android Test Structure

```text
app/
└── src/
    ├── main/
    │   └── java/
    │
    ├── test/
    │   └── java/
    │
    └── androidTest/
        └── java/
```

## 19.5 Android Testing Tools

| Tool | Purpose |
|---|---|
| JUnit | Unit testing |
| Mockito | Mocking dependencies |
| Espresso | Android UI testing |
| AndroidX Test | Android testing infrastructure |
| Robolectric | JVM-based Android framework simulation |
| Gradle | Build and test task execution |
| ADB | Device communication and debugging |

Tool selection depends on the type of test and project architecture.

## 19.6 Execute Android Tests

For a Gradle Android project, common commands include:

```bash
./gradlew test
```

For instrumented tests:

```bash
./gradlew connectedAndroidTest
```

The instrumented command requires a suitable connected device or emulator.

---

# 🤖 20. Automating Tests with CI/CD

Testing manually after every change is repetitive.

Continuous Integration systems automate test execution.

A CI workflow can run tests whenever code is pushed or a pull request is created.

## 20.1 Basic CI Workflow

```text
        Developer Push
              |
              v
       GitHub Repository
              |
              v
        GitHub Actions
              |
              v
       Install Dependencies
              |
              v
          Run Tests
              |
        +-----+-----+
        |           |
        v           v
      PASS        FAIL
        |           |
        v           v
     Continue    Investigate
```

## 20.2 Example Python GitHub Actions Workflow

Create:

```text
.github/workflows/python-tests.yml
```

```yaml
name: Python Tests

on:
  push:
  pull_request:

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          python -m pip install pytest

      - name: Run tests
        run: |
          python -m pytest -v
```

This is an illustrative workflow. For a production repository, review action versions, permissions, dependency pinning and project-specific setup.

## 20.3 Benefits

- Automatic test execution.
- Early defect detection.
- Consistent verification.
- Better pull request quality.
- Reduced manual effort.
- More confidence during releases.

## 20.4 CI vs CD

| CI | CD |
|---|---|
| Continuous Integration | Continuous Delivery or Deployment |
| Frequently integrates code changes | Automates release preparation or deployment |
| Commonly runs builds and tests | Commonly packages and deploys software |
| Detects integration problems early | Improves release consistency |

---

# 🏢 21. Hypothetical Industry Reality Check

## Scenario: A New Feature Breaks an Existing Authentication Workflow

**Context:** A development team maintains an Android application with a backend authentication service.

A developer adds a new login feature.

The new feature works during manual testing.

However, an existing password-reset workflow stops working after the change. 😟

## 🔍 Step 1 — Identify the Failure

The CI pipeline reports:

```text
FAILED: PasswordResetIntegrationTest

Expected HTTP status: 200
Actual HTTP status: 401
```

The team knows that the failure concerns authentication.

## 🧠 Step 2 — Investigate the Root Cause

The developer examines:

- Recent source changes.
- Authentication service behavior.
- API request headers.
- Token validation.
- Existing integration tests.

The investigation reveals that the new authentication implementation changed token-handling behavior.

The password-reset component still expects the previous token format.

## ⚙️ Step 3 — Fix the Implementation

The team updates the authentication interface and ensures that both login and password-reset workflows use the correct token-handling contract.

## 🧪 Step 4 — Add Regression Tests

The team adds tests for:

```text
Login
Password Reset
Token Validation
Invalid Token
Expired Token
```

The goal is to ensure that future changes do not silently break these workflows.

## 🔄 Step 5 — Execute the Test Suite

The CI pipeline executes:

1. Unit tests.
2. Authentication integration tests.
3. API tests.
4. Relevant Android tests.

## 📊 Step 6 — Verify Results

The team confirms:

```text
Authentication Unit Tests       PASS
Login Integration Tests         PASS
Password Reset Integration      PASS
Invalid Token Tests             PASS
Android UI Tests                PASS
```

Only after the relevant checks pass does the team consider the change ready for review.

## ⚖️ Step 7 — Engineering Trade-offs

| Approach | Benefit | Limitation |
|---|---|---|
| Unit tests | Fast and focused | Cannot verify complete integration |
| Integration tests | Check component interaction | Require controlled dependencies |
| UI tests | Verify user workflows | Can be slower and more fragile |
| CI automation | Repeatable verification | Requires pipeline maintenance |

## 🚀 Career Connection

This scenario reflects real engineering responsibilities in:

- Android application development.
- Backend engineering.
- Authentication systems.
- Open-source maintenance.
- CI/CD infrastructure.

**Engineering lesson:** A feature is not reliable merely because the new code works. Existing behavior must continue working after the change.

---

# 🧪 22. Practical Lab — Create a Python Testing Project

Now build a small project and create an automated test suite.

## Step 1 — Create the Project

```bash
mkdir testing-lab
cd testing-lab
```

## Step 2 — Create a Virtual Environment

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

## Step 3 — Install pytest

```bash
python -m pip install pytest pytest-cov
```

## Step 4 — Project Structure

```text
testing-lab/
│
├── calculator.py
│
├── user.py
│
├── tests/
│   ├── test_calculator.py
│   └── test_user.py
│
├── .gitignore
└── requirements.txt
```

## Step 5 — Create calculator.py

```python
def add(a, b):
    return a + b


def subtract(a, b):
    return a - b


def multiply(a, b):
    return a * b


def divide(a, b):
    if b == 0:
        raise ValueError("Division by zero is not allowed")

    return a / b
```

## Step 6 — Create user.py

```python
def validate_username(username):
    if not username:
        return False

    if len(username) < 3:
        return False

    return True
```

## Step 7 — Create test_calculator.py

```python
import pytest

from calculator import add, subtract, multiply, divide


def test_add():
    assert add(5, 5) == 10


def test_subtract():
    assert subtract(10, 5) == 5


def test_multiply():
    assert multiply(4, 5) == 20


def test_divide():
    assert divide(20, 4) == 5


def test_division_by_zero():
    with pytest.raises(ValueError):
        divide(10, 0)
```

## Step 8 — Create test_user.py

```python
from user import validate_username


def test_valid_username():
    assert validate_username("aman") is True


def test_empty_username():
    assert validate_username("") is False


def test_short_username():
    assert validate_username("ab") is False
```

## Step 9 — Execute Tests

```bash
python -m pytest -v
```

Expected:

```text
8 passed
```

## Step 10 — Generate Coverage Report

```bash
python -m pytest --cov=. --cov-report=term-missing
```

Inspect the report.

## Step 11 — Introduce a Deliberate Bug

Temporarily modify:

```python
def add(a, b):
    return a - b
```

Run:

```bash
python -m pytest
```

Observe the failure.

## Step 12 — Debug and Fix

Restore:

```python
def add(a, b):
    return a + b
```

Run the tests again.

## Step 13 — Add More Test Cases

Test:

- Negative values.
- Zero.
- Large numbers.
- Decimal values.
- Invalid usernames.
- Boundary-length usernames.

### Lab Completion Criteria

You should be able to:

- Create a Python virtual environment.
- Install pytest.
- Write test cases.
- Execute test suites.
- Use assertions.
- Test exception behavior.
- Use parametrization.
- Generate coverage reports.
- Debug failing tests.
- Correct implementation defects.

---

# 🧩 23. Practical Engineering Challenge — Test a Realistic Component

Now move beyond a calculator.

Imagine you are developing a user-registration module.

Requirements:

1. Username must not be empty.
2. Username must contain at least three characters.
3. Email must contain `@`.
4. Password must contain at least eight characters.

Implement:

```python
def register_user(username, email, password):
    if not username or len(username) < 3:
        return False

    if "@" not in email:
        return False

    if len(password) < 8:
        return False

    return True
```

Create tests for:

| Username | Email | Password | Expected |
|---|---|---|---|
| aman | aman@example.com | password123 | True |
| ab | aman@example.com | password123 | False |
| aman | invalid-email | password123 | False |
| aman | aman@example.com | short | False |
| Empty | aman@example.com | password123 | False |

### Your Task

Write the test suite yourself.

Then introduce at least two bugs into the implementation and confirm that your tests detect them.

### Engineering Extension

Consider whether checking only for `@` is sufficient for production email validation.

Think about:

- Input normalization.
- Whitespace.
- Email standards.
- Password security.
- Server-side validation.
- Rate limiting.

A passing test suite only verifies the behaviors covered by its test cases.

---

# 📝 24. AKTU Examination Preparation

## Important Short Questions

**Q1. Define software testing.**

Software testing is the process of evaluating software to identify defects and verify whether it satisfies specified requirements.

**Q2. What is unit testing?**

Unit testing verifies individual software components independently.

**Q3. What is integration testing?**

Integration testing checks whether multiple software components interact correctly.

**Q4. Define regression testing.**

Regression testing checks whether existing functionality continues working after software modifications.

**Q5. What is an assertion?**

An assertion is a statement used to verify that a specified condition is true.

**Q6. What is test coverage?**

Test coverage measures how much of a software program is exercised by a test suite.

**Q7. What is a test case?**

A test case defines inputs, execution conditions and expected results for a particular test.

**Q8. What is TDD?**

Test-Driven Development is an approach in which tests are written before the corresponding implementation.

**Q9. What is a mock object?**

A mock object is a test double used to simulate a dependency and optionally verify interactions.

**Q10. What is CI?**

Continuous Integration is a development practice in which code changes are frequently integrated and automatically verified.

## Important Long-Answer Questions

1. Explain the software testing process.
2. Differentiate verification and validation.
3. Explain different levels of software testing.
4. Describe unit testing with an example.
5. Explain integration testing with a suitable diagram.
6. Differentiate unit testing and integration testing.
7. Explain system testing and acceptance testing.
8. Discuss functional and non-functional testing.
9. Explain Test-Driven Development.
10. Describe regression testing.
11. Explain test fixtures, mocks and stubs.
12. Discuss code coverage and its limitations.
13. Explain automated testing using CI/CD.
14. Discuss testing in Android application development.

## Interview Questions

1. Why is testing important in software engineering?
2. What makes a good unit test?
3. What is the difference between a unit test and an integration test?
4. Explain Arrange-Act-Assert.
5. What is the difference between a mock and a stub?
6. Can 100% code coverage guarantee correctness?
7. What is regression testing?
8. What is Test-Driven Development?
9. Why should tests be automated?
10. How would you debug a failing test?
11. What is the difference between functional and non-functional testing?
12. How are tests integrated into CI pipelines?

---

# 🧠 25. Interactive Knowledge Check

Try answering without looking at the explanations. 😄

### Challenge 1 🔍

What is the main purpose of software testing?

A. Increase source-code length.  
B. Identify defects and evaluate software behavior.  
C. Replace documentation.  
D. Eliminate programming languages.

### Challenge 2 🧪

Which testing level focuses on individual components?

A. System testing.  
B. Acceptance testing.  
C. Unit testing.  
D. Load testing.

### Challenge 3 🔗

Which testing level focuses on interactions between components?

A. Integration testing.  
B. Unit testing.  
C. Static formatting.  
D. Code compilation only.

### Challenge 4 🐍

Which Python framework is used in this chapter for automated testing?

A. Flask.  
B. pytest.  
C. NumPy.  
D. Matplotlib.

### Challenge 5 ⚙️

What does an assertion check?

A. Whether a condition is satisfied.  
B. Whether a file is executable.  
C. Whether a branch exists.  
D. Whether an editor is installed.

### Challenge 6 🔄

What does regression testing detect?

A. New programming languages.  
B. Previously working functionality that breaks after changes.  
C. Missing comments only.  
D. Unused variables only.

### Challenge 7 📊

Does 100% line coverage guarantee bug-free software?

A. Yes.  
B. No.

### Challenge 8 🧰

What is the purpose of a test fixture?

A. Prepare reusable test data or environment.  
B. Compile the operating system.  
C. Create a Git repository.  
D. Format source files.

### Challenge 9 📱

Where are typical Android local unit tests located?

A. `src/main/`  
B. `src/test/`  
C. `src/androidTest/`  
D. `.git/`

### Challenge 10 🚀

Why is CI testing useful?

A. It prevents developers from writing code.  
B. It automatically verifies changes.  
C. It removes all dependencies.  
D. It replaces version control.

---

# 📚 26. Important Terminology

| Term | Meaning |
|---|---|
| Software Testing | Evaluating software behavior and quality |
| Verification | Checking conformance to specifications |
| Validation | Checking whether software meets user needs |
| Unit Test | Test of an isolated component |
| Integration Test | Test of component interactions |
| System Test | Test of an integrated application |
| Acceptance Test | Evaluation against user or business requirements |
| Functional Testing | Testing required software features |
| Non-Functional Testing | Testing quality attributes |
| Assertion | Condition check |
| Test Case | Defined test input and expected result |
| Test Suite | Collection of tests |
| Fixture | Prepared test environment |
| Mock | Test double for controlled interaction |
| Stub | Test double providing predefined responses |
| Regression Testing | Checking for unintended behavior changes |
| Code Coverage | Measurement of code exercised by tests |
| TDD | Test-Driven Development |
| CI | Continuous Integration |
| E2E Testing | End-to-End Testing |
| Test Runner | Tool that executes tests |

---

# 🛤️ 27. Career Connection — Android & Systems Engineering

## 🐧 Linux Systems Development

Testing is important when developing:

- System utilities.
- Libraries.
- Kernel-related components.
- Build tools.
- Command-line applications.

## 💻 C/C++ Engineering

C++ unit testing frameworks help verify:

- Algorithms.
- Data structures.
- Memory-management logic.
- Native libraries.
- System components.

## 📱 Android Engineering

Android testing helps verify:

- Application logic.
- UI workflows.
- Database integration.
- Network communication.
- Device-dependent functionality.

## 🌍 Open-Source Development

Before submitting a pull request, contributors commonly need to:

- Understand the existing tests.
- Run the relevant test suite.
- Add tests for new behavior.
- Fix regressions.
- Verify CI results.

## 🎓 GSoC Preparation

Being able to understand and extend an existing project's test suite is an important open-source engineering skill.

A contributor who can reproduce a bug, write a failing test, fix the implementation and verify the result demonstrates a strong engineering workflow.

---

# 🏁 28. Chapter Completion Checklist

Before proceeding, verify that you can:

- [ ] Define software testing.
- [ ] Explain verification and validation.
- [ ] Understand test cases and test suites.
- [ ] Explain unit testing.
- [ ] Explain integration testing.
- [ ] Explain system testing.
- [ ] Explain acceptance testing.
- [ ] Differentiate functional and non-functional testing.
- [ ] Understand Arrange-Act-Assert.
- [ ] Write Python tests using pytest.
- [ ] Use pytest fixtures.
- [ ] Use parametrized tests.
- [ ] Understand GoogleTest.
- [ ] Understand Vitest.
- [ ] Understand JUnit.
- [ ] Understand Android testing.
- [ ] Understand test doubles.
- [ ] Explain code coverage.
- [ ] Explain regression testing.
- [ ] Understand TDD.
- [ ] Debug failed tests.
- [ ] Automate tests using CI.
- [ ] Build a small testing project.

---

# 🎓 Final Engineering Takeaway

Writing code is only one part of software engineering.

A professional developer must also establish that the code behaves correctly, integrates with other components and continues working after future modifications.

Remember this workflow:

```text
          Requirement
               |
               v
          Write Code
               |
               v
          Write Tests
               |
               v
         Execute Tests
               |
        +------+------+
        |             |
        v             v
      Passed        Failed
        |             |
        v             v
    Integration    Debugging
        |             |
        v             v
     Regression     Fix Code
        |             |
        v             |
       CI <-----------+
        |
        v
   Verified Changes
        |
        v
   Release Readiness
```

**A good developer writes code that works. A reliable software engineer builds a process that continuously checks whether it still works.** 🧪💻🚀

---

## 📌 Module 08 Progress

You have now reached Chapter 17.

The next stage should expand your understanding of software quality and professional development workflows.

**Next Chapter: Chapter 18 — Code Quality, Static Analysis, Linting, Formatting & Software Maintainability.**
