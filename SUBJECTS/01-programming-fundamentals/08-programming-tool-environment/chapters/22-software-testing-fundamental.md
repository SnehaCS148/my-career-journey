# 🧪 Chapter 22 — Software Testing Fundamentals, Test Automation, Test-Driven Development (TDD) & Quality Engineering

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 22  
**Level:** Beginner → Intermediate → Advanced Engineering Practice  
**Career Connection:** Software Testing, Automation Engineering, Android Development, C/C++, Linux & Open Source

---

# 🎯 1. Learning Objectives

After completing this chapter, you should be able to:

- 🧠 Understand software testing and its importance.
- 🔍 Differentiate errors, defects and failures.
- 📋 Understand software testing principles.
- 🧪 Understand different testing levels.
- ⚙️ Design effective test cases.
- 📊 Understand black-box and white-box testing.
- 🔄 Understand regression testing.
- 🤖 Automate tests using appropriate frameworks.
- 🐍 Write Python tests using pytest.
- 💻 Understand testing in C and C++.
- 🌐 Understand JavaScript testing fundamentals.
- 📱 Understand Android testing fundamentals.
- 🔴 Understand Test-Driven Development (TDD).
- 🟢 Apply the Red-Green-Refactor cycle.
- 📈 Understand test coverage.
- 🔧 Integrate automated testing into CI.
- 🛡️ Understand quality assurance and quality control.
- 🏗️ Build a practical automated testing workflow.

---

# 🧠 2. What Is Software Testing?

Imagine you develop a calculator application.

You implement addition:

```python
def add(a, b):
    return a + b
```

You test:

```python
print(add(5, 3))
```

Output:

```text
8
```

It works.

But is the function correct for every possible input?

What happens with:

```python
add(-5, 3)
add(0, 0)
add(1000000, 2000000)
add(2.5, 3.5)
```

What if the input is a string?

```python
add("5", 3)
```

Should the function accept it, reject it or convert it?

You need a systematic way to verify the expected behavior.

That is software testing.

### Definition

Software testing is the process of evaluating software to identify defects and verify whether it satisfies specified requirements.

In simple words:

**Software testing checks whether software behaves as expected under defined conditions.**

## 2.1 Why Is Testing Necessary?

Testing helps identify:

- Incorrect calculations.
- Unexpected application crashes.
- Security weaknesses.
- Invalid input handling.
- Performance problems.
- Integration failures.
- Compatibility issues.
- Regression defects.

Consider an Android banking application.

A defect in the balance calculation could have serious consequences.

Testing helps reduce the risk of such failures.

## 2.2 Testing Is Not Just Finding Bugs

Software testing has several objectives:

1. Verify functionality.
2. Validate user requirements.
3. Identify defects.
4. Evaluate reliability.
5. Check compatibility.
6. Verify security requirements.
7. Support release decisions.
8. Prevent regressions.

---

# 🐛 3. Error, Defect, Bug and Failure

These terms are related but have different meanings.

## 3.1 Error

An error is a human mistake.

Example:

A developer misunderstands a requirement and writes an incorrect formula.

## 3.2 Defect

A defect is a flaw in a software artifact.

Example:

The source code contains an incorrect calculation.

## 3.3 Bug

Bug is a commonly used term for a software defect.

## 3.4 Failure

A failure occurs when software does not behave as expected during execution.

Example:

The application displays an incorrect attendance percentage.

## 3.5 Relationship

```text id="4s7d2a"
       Human Error
            |
            v
      Software Defect
            |
            v
      Executed Software
            |
            v
          Failure
```

A defect does not always produce a visible failure.

It may remain hidden until a particular execution path or input triggers it.

### Example

```python
def divide(a, b):
    return a / b
```

Human oversight:

The developer does not consider division by zero.

Defect:

The function has no explicit handling for a zero denominator.

Failure:

Calling:

```python
divide(10, 0)
```

raises `ZeroDivisionError`.

---

# 📐 4. Fundamental Principles of Software Testing

Testing follows several important principles.

## 4.1 Testing Shows the Presence of Defects

Testing can reveal defects.

However, successful tests cannot prove that software has absolutely no defects.

## 4.2 Exhaustive Testing Is Impossible

It is usually impractical to test every possible input, execution path and environment.

Example:

An integer input can have an enormous range of possible values.

Testing every combination may be impossible.

Instead, engineers choose representative and high-risk test cases.

## 4.3 Early Testing Saves Cost

Defects discovered during requirements or design reviews are generally less expensive to correct than defects discovered after production deployment.

## 4.4 Defect Clustering

A relatively small number of modules may contain a large proportion of discovered defects.

This observation helps teams prioritize testing.

## 4.5 Pesticide Paradox

Repeatedly executing the same tests may eventually stop revealing new defects.

Test suites need to evolve as the system changes.

## 4.6 Testing Is Context-Dependent

Testing requirements depend on the application.

A calculator, operating-system kernel and banking application have different risk profiles.

## 4.7 Absence-of-Errors Fallacy

Software with few technical defects can still fail if it does not solve the user's actual problem.

Correct implementation of the wrong requirements is not successful software.

---

# 🧪 5. Testing Levels

Testing is commonly organized into different levels.

The four widely discussed levels are:

1. Unit Testing.
2. Integration Testing.
3. System Testing.
4. Acceptance Testing.

## 5.1 Unit Testing

Unit testing checks individual software units in isolation.

A unit may be:

- Function.
- Method.
- Class.
- Small module.

Example:

```python
def calculate_total(price, quantity):
    return price * quantity
```

Test:

```python
def test_calculate_total():
    assert calculate_total(100, 3) == 300
```

The test checks whether the function produces the expected result.

### Advantages

- Fast execution.
- Easy defect localization.
- Supports refactoring.
- Encourages modular design.

## 5.2 Integration Testing

Integration testing checks interactions between multiple components.

Example:

An application has:

```text id="z8s5x1"
       User Service
            |
            v
       Repository
            |
            v
        Database
```

Integration testing verifies that these components communicate correctly.

Potential problems:

- Incorrect database queries.
- Serialization errors.
- Incorrect API responses.
- Transaction failures.
- Configuration mismatches.

## 5.3 System Testing

System testing evaluates the complete integrated application.

Example:

For an attendance application:

1. Log in.
2. Open attendance.
3. Retrieve subject information.
4. Calculate attendance.
5. Display the result.

The complete workflow is tested.

## 5.4 Acceptance Testing

Acceptance testing evaluates whether the software satisfies user or stakeholder requirements.

Example:

A teacher verifies that the attendance application supports the required attendance workflow.

Acceptance testing can include:

- User Acceptance Testing (UAT).
- Operational Acceptance Testing.
- Contractual acceptance checks.

## 5.5 Testing Levels Comparison

| Level | Focus | Example |
|---|---|---|
| Unit | Individual component | Test attendance calculation |
| Integration | Component interactions | Test API with database |
| System | Complete application | Test complete attendance workflow |
| Acceptance | Stakeholder requirements | Teacher verifies the application |

---

# 🧩 6. Functional and Non-Functional Testing

Testing can also be classified according to what is being evaluated.

## 6.1 Functional Testing

Functional testing verifies that software features behave according to requirements.

Examples:

- Login works correctly.
- Registration stores valid information.
- Password reset works.
- Message sending works.
- Attendance is calculated correctly.

## 6.2 Non-Functional Testing

Non-functional testing evaluates system qualities and constraints.

Examples:

- Performance.
- Security.
- Reliability.
- Usability.
- Compatibility.
- Scalability.

## 6.3 Performance Testing

Evaluates application behavior under different workloads.

Common types:

### Load Testing

Checks performance under expected workload.

### Stress Testing

Pushes the system beyond normal operating conditions to understand its behavior and limits.

### Spike Testing

Evaluates response to sudden workload increases.

### Endurance Testing

Checks behavior under sustained workload over time.

## 6.4 Security Testing

Evaluates security controls and identifies vulnerabilities.

Examples:

- Authentication testing.
- Authorization testing.
- Session-management testing.
- Input-validation testing.
- Access-control testing.

## 6.5 Compatibility Testing

Checks whether software works across supported environments.

Example:

Testing an Android application across supported:

- Android versions.
- Screen sizes.
- Device configurations.
- Hardware capabilities.

## 6.6 Usability Testing

Evaluates how effectively users can interact with the application.

---

# 🕵️ 7. Black-Box and White-Box Testing

These are two important approaches to testing.

## 7.1 Black-Box Testing

Black-box testing evaluates software behavior without relying on knowledge of its internal implementation.

The tester provides inputs and checks outputs.

Example:

```text id="c8a2mp"
Input: 10, 20

       Calculator

Output: 30
```

The tester focuses on expected behavior.

### Common Techniques

- Equivalence partitioning.
- Boundary value analysis.
- Decision table testing.
- State transition testing.
- Use-case testing.

## 7.2 White-Box Testing

White-box testing uses knowledge of internal code structure.

The tester examines:

- Branches.
- Conditions.
- Execution paths.
- Loops.
- Statements.

Example:

```python
def check_age(age):
    if age >= 18:
        return "Adult"
    else:
        return "Minor"
```

White-box testing should exercise both branches.

## 7.3 Grey-Box Testing

Grey-box testing combines partial knowledge of internal implementation with external behavior testing.

Example:

A tester knows the application's database structure but tests its APIs through external requests.

## 7.4 Comparison

| Black-Box | White-Box |
|---|---|
| Focuses on external behavior | Focuses on internal implementation |
| Does not require source-code knowledge | Uses source-code knowledge |
| Tests requirements and outputs | Tests statements, branches and paths |
| Useful for functional testing | Useful for structural testing |

---

# 📋 8. Test Case Design

A test case defines the conditions, inputs and expected outcomes used to verify software behavior.

## 8.1 Test Case Structure

A test case commonly includes:

- Test Case ID.
- Test Scenario.
- Preconditions.
- Input Data.
- Execution Steps.
- Expected Result.
- Actual Result.
- Status.

## 8.2 Example

Suppose we are testing login functionality.

| Field | Value |
|---|---|
| Test ID | LOGIN-001 |
| Scenario | Valid login |
| Preconditions | User account exists |
| Input | Correct credentials |
| Expected Result | Login succeeds |
| Actual Result | Login succeeds |
| Status | Pass |

Another case:

| Field | Value |
|---|---|
| Test ID | LOGIN-002 |
| Scenario | Invalid password |
| Preconditions | User account exists |
| Input | Incorrect password |
| Expected Result | Login rejected |
| Actual Result | Login rejected |
| Status | Pass |

## 8.3 Equivalence Partitioning

Equivalence partitioning divides inputs into groups expected to behave similarly.

Example:

An application accepts ages from 18 to 60.

Possible partitions:

| Partition | Input Range | Expected Result |
|---|---|---|
| Invalid | Below 18 | Reject |
| Valid | 18–60 | Accept |
| Invalid | Above 60 | Reject |

Instead of testing every possible age, select representative values from each partition.

## 8.4 Boundary Value Analysis

Boundary value analysis focuses on values at or near input boundaries.

For the age example:

Test:

```text id="j6kwq3"
17
18
19
59
60
61
```

Boundary testing is important because defects often occur around limits.

## 8.5 Decision Table Testing

Useful when output depends on multiple conditions.

Example:

A user can access a protected resource only when:

- The user is authenticated.
- The user has permission.

| Authenticated | Authorized | Expected Result |
|---|---|---|
| No | No | Deny |
| No | Yes | Deny |
| Yes | No | Deny |
| Yes | Yes | Allow |

This helps verify access-control logic.

---

# 🔄 9. Regression Testing

Regression testing checks whether changes have broken existing functionality.

Imagine you modify the login module.

After the change, you should verify that:

- Login still works.
- Logout still works.
- Session handling still works.
- Protected APIs still work.
- Existing user data remains accessible.

A new feature can introduce defects into previously working functionality.

## 9.1 Example

Before modification:

```python
def calculate_discount(price):
    return price * 0.10
```

After modification:

```python
def calculate_discount(price):
    return price * 0.15
```

Suppose the new requirement is a 15% discount.

You should test:

- New discount calculation.
- Existing price calculations.
- Total payable amount.
- Any features depending on the discount function.

## 9.2 Regression Testing Benefits

- Protects existing functionality.
- Supports safe refactoring.
- Helps detect unintended side effects.
- Increases release confidence.

---

# 🤖 10. Test Automation

Manual testing requires a person to execute test steps.

Automated testing uses software tools to execute predefined tests and evaluate results.

## 10.1 Manual Testing

A person:

1. Opens the application.
2. Enters input.
3. Performs an operation.
4. Checks the output.
5. Records the result.

## 10.2 Automated Testing

A test framework:

1. Loads test cases.
2. Executes code.
3. Checks assertions.
4. Records results.
5. Reports failures.

## 10.3 Why Automate?

Automation is useful when tests need to be:

- Repeated frequently.
- Executed across many inputs.
- Integrated into CI.
- Performed across multiple configurations.
- Run after every code change.

## 10.4 What Should Not Be Automated Blindly?

Not every testing activity benefits equally from automation.

Examples:

- Exploratory testing.
- Subjective usability evaluation.
- Some visual assessments.
- User interviews.

A strong quality strategy combines manual and automated techniques.

---

# 🐍 11. Python Testing with pytest

`pytest` is a widely used Python testing framework.

It supports:

- Test discovery.
- Assertions.
- Fixtures.
- Parameterization.
- Test markers.
- Detailed failure reporting.

## 11.1 Installation

```bash
python -m pip install pytest
```

## 11.2 Create a Project

```text id="2f7g1c"
testing-project/
│
├── calculator.py
│
└── tests/
    └── test_calculator.py
```

## 11.3 Create calculator.py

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

## 11.4 Create test_calculator.py

```python
import pytest

from calculator import add, subtract, multiply, divide


def test_add():
    assert add(10, 5) == 15


def test_subtract():
    assert subtract(10, 5) == 5


def test_multiply():
    assert multiply(10, 5) == 50


def test_divide():
    assert divide(10, 5) == 2


def test_divide_by_zero():
    with pytest.raises(ValueError):
        divide(10, 0)
```

## 11.5 Run Tests

```bash
python -m pytest -v
```

Expected result:

```text id="k2f8ab"
============================= test session =============================

tests/test_calculator.py::test_add PASSED
tests/test_calculator.py::test_subtract PASSED
tests/test_calculator.py::test_multiply PASSED
tests/test_calculator.py::test_divide PASSED
tests/test_calculator.py::test_divide_by_zero PASSED

============================= 5 passed ================================
```

The exact output depends on your installed pytest version and configuration.

## 11.6 Parameterized Testing

Instead of writing many similar test functions, use parameterization.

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
    ]
)
def test_add_cases(a, b, expected):
    assert add(a, b) == expected
```

One test function now checks multiple cases.

## 11.7 Fixtures

Fixtures provide reusable test setup.

```python
import pytest


@pytest.fixture
def sample_users():
    return [
        {"username": "aman"},
        {"username": "student"}
    ]


def test_user_count(sample_users):
    assert len(sample_users) == 2
```

## 11.8 Useful pytest Commands

```bash
# Run all tests
pytest

# Verbose output
pytest -v

# Stop after first failure
pytest -x

# Show print output
pytest -s

# Run a specific file
pytest tests/test_calculator.py

# Run a specific test
pytest tests/test_calculator.py::test_add

# Generate coverage report
pytest --cov=.
```

Coverage requires the `pytest-cov` plugin:

```bash
python -m pip install pytest-cov
```

---

# 💻 12. Testing C and C++ Applications

Testing native applications is especially important because C and C++ programs can encounter:

- Memory corruption.
- Undefined behavior.
- Buffer overflows.
- Invalid pointer access.
- Resource leaks.
- Concurrency defects.

## 12.1 Unit Testing in C++

Popular testing frameworks include:

- GoogleTest.
- Catch2.
- doctest.

## 12.2 Example Using GoogleTest

Suppose you have:

```cpp
int add(int a, int b) {
    return a + b;
}
```

A test can be written as:

```cpp
#include <gtest/gtest.h>

int add(int a, int b);

TEST(CalculatorTest, AddsTwoNumbers) {
    EXPECT_EQ(add(10, 20), 30);
}
```

The testing framework executes the test and reports whether the expectation is satisfied.

## 12.3 Assertions

Common GoogleTest assertions include:

```cpp
EXPECT_EQ(a, b);
EXPECT_NE(a, b);
EXPECT_TRUE(condition);
EXPECT_FALSE(condition);

ASSERT_EQ(a, b);
ASSERT_TRUE(condition);
```

`EXPECT_*` generally continues evaluating the current test after a failed assertion.

`ASSERT_*` aborts the current test function after a failed assertion.

## 12.4 CMake and CTest

CTest is CMake's testing tool.

Example:

```cmake
enable_testing()

add_executable(calculator_tests
    calculator.cpp
    calculator_test.cpp
)

add_test(
    NAME CalculatorTests
    COMMAND calculator_tests
)
```

Run:

```bash
cmake -S . -B build
cmake --build build
ctest --test-dir build --output-on-failure
```

This is a simplified example. The GoogleTest dependency and test executable must be configured appropriately for the project.

## 12.5 Memory Testing

Native software should also use memory-analysis tools.

Examples:

- AddressSanitizer.
- UndefinedBehaviorSanitizer.
- Valgrind.

Example GCC/Clang compilation:

```bash
g++ -g -O1 \
    -fsanitize=address,undefined \
    main.cpp \
    -o app
```

Run:

```bash
./app
```

Sanitizers can detect several classes of memory and undefined-behavior problems during execution.

---

# 🌐 13. JavaScript Testing Fundamentals

JavaScript projects commonly use automated test frameworks.

Popular tools include:

- Vitest.
- Jest.
- Node.js built-in test runner.
- Playwright.
- Cypress.

## 13.1 Example Using Vitest

Install:

```bash
pnpm add -D vitest
```

Create:

```javascript
export function add(a, b) {
    return a + b;
}
```

Test:

```javascript
import { describe, it, expect } from "vitest";
import { add } from "./calculator.js";

describe("Calculator", () => {
    it("adds two numbers", () => {
        expect(add(10, 20)).toBe(30);
    });
});
```

Run:

```bash
pnpm exec vitest run
```

## 13.2 Testing React Components

React applications can use:

- React Testing Library.
- Vitest or Jest.
- Playwright for browser-based end-to-end tests.

Example testing concerns:

- Component rendering.
- User interactions.
- Form validation.
- Loading states.
- Error states.
- Navigation.

Tests should focus on observable user behavior rather than unnecessarily depending on implementation details.

---

# 📱 14. Android Testing Fundamentals

Android applications require testing across multiple layers.

## 14.1 Local Unit Tests

Test application logic on the local development machine.

Examples:

- Validation.
- Data transformations.
- Business rules.
- ViewModel logic.

Common tools:

- JUnit.
- MockK.
- Mockito.

## 14.2 Instrumented Tests

Instrumented tests run on an Android device or emulator.

They can test functionality that requires Android framework components.

## 14.3 UI Testing

UI tests verify user interactions and visible application behavior.

Example:

- Open login screen.
- Enter credentials.
- Tap Login.
- Verify expected navigation.

A common framework is Espresso.

Compose applications can use Compose UI testing APIs.

## 14.4 Android Testing Layers

```text id="9s6d2f"
             Android Application
                      |
          +-----------+-----------+
          |                       |
          v                       v
       Unit Tests              UI Tests
          |                       |
          v                       v
     Business Logic          User Interaction
          |                       |
          +-----------+-----------+
                      |
                      v
              Instrumentation
                      |
                      v
                 Device/Emulator
```

## 14.5 Android Testing Tools

| Tool | Purpose |
|---|---|
| JUnit | Unit testing |
| Mockito | Mocking dependencies |
| MockK | Mocking in Kotlin |
| Espresso | Android UI testing |
| Compose UI Test | Jetpack Compose testing |
| Robolectric | JVM-based Android framework simulation |
| Android Emulator | Device environment testing |
| ADB | Android device communication |

## 14.6 Important Android Testing Scenarios

- Application launch.
- Login and logout.
- Rotation and configuration changes.
- Process recreation.
- Network interruption.
- Offline behavior.
- Database migration.
- Permission handling.
- Background execution.
- Device compatibility.

---

# 🔴 15. Test-Driven Development (TDD)

Test-Driven Development is a software development approach in which tests are written before the corresponding implementation.

Instead of writing code first and testing afterward, the developer first defines the expected behavior through a test.

## 15.1 TDD Cycle

TDD follows three well-known steps:

1. Red.
2. Green.
3. Refactor.

```text id="r8k4ps"
          🔴 RED
       Write a test
            |
            v
       Test fails
            |
            v
          🟢 GREEN
       Write minimal code
            |
            v
       Test passes
            |
            v
       🔵 REFACTOR
       Improve the code
            |
            v
       Tests still pass
            |
            +------> Repeat
```

## 15.2 Step 1 — Red

Write a test for functionality that does not yet exist.

Example:

```python
def test_add():
    assert add(2, 3) == 5
```

Running the test fails because `add()` has not been implemented.

This is expected.

## 15.3 Step 2 — Green

Implement the minimum code required to pass the test.

```python
def add(a, b):
    return a + b
```

Run the test again.

It should pass.

## 15.4 Step 3 — Refactor

Improve the implementation without changing its externally observable behavior.

For example:

- Improve naming.
- Remove duplication.
- Simplify logic.
- Improve structure.

Run the tests again to ensure the behavior remains correct.

## 15.5 Benefits of TDD

- Encourages testable design.
- Clarifies expected behavior.
- Provides rapid feedback.
- Supports safer refactoring.
- Helps expose missing requirements.

## 15.6 Limitations

- Requires practice.
- Initial implementation may take longer.
- Poorly designed tests can create maintenance problems.
- Not every problem is easy to test before implementation.

TDD is a development technique, not a guarantee of defect-free software.

---

# 🟢 16. Practical TDD Exercise — Attendance Calculator

We will implement an attendance calculator using TDD.

### Requirement

The application should calculate attendance percentage.

Formula:

\[
Attendance\ Percentage =
\frac{Classes\ Attended}{Total\ Classes}
\times 100
\]

## Step 1 — Write the Test

Create:

```text id="8t3jv1"
test_attendance.py
```

Write:

```python
import pytest

from attendance import calculate_attendance


def test_attendance_percentage():
    assert calculate_attendance(8, 10) == 80


def test_full_attendance():
    assert calculate_attendance(10, 10) == 100


def test_zero_attendance():
    assert calculate_attendance(0, 10) == 0


def test_zero_total_classes():
    with pytest.raises(ValueError):
        calculate_attendance(0, 0)
```

## Step 2 — Run the Test

At this stage, the test should fail because the implementation does not exist.

## Step 3 — Implement the Function

Create `attendance.py`:

```python
def calculate_attendance(attended, total):
    if total <= 0:
        raise ValueError("Total classes must be positive")

    if attended < 0 or attended > total:
        raise ValueError("Invalid attendance count")

    return attended / total * 100
```

## Step 4 — Run the Test Again

```bash
pytest -v
```

Expected:

```text id="p7gh6q"
4 passed
```

## Step 5 — Refactor and Expand Tests

Add tests for:

- Negative attendance.
- Attendance greater than total.
- Decimal values, if supported by the requirements.
- Invalid input types.
- Very large input values.

This demonstrates the Red-Green-Refactor cycle.

---

# 📈 17. Code Coverage

Code coverage measures how much of the code is exercised by a test suite.

It is useful for identifying untested code.

However, high coverage does not guarantee that tests are meaningful.

## 17.1 Statement Coverage

Measures whether executable statements were executed.

## 17.2 Branch Coverage

Measures whether decision outcomes were exercised.

Example:

```python
def check_age(age):
    if age >= 18:
        return "Adult"

    return "Minor"
```

Tests should execute both branches.

## 17.3 Function Coverage

Measures whether functions were called during testing.

## 17.4 Line Coverage

Measures which source-code lines were executed.

## 17.5 Coverage Example

Suppose a module has 100 executable statements.

If tests execute 80 statements:

\[
Statement\ Coverage =
\frac{80}{100}\times100 = 80\%
\]

## 17.6 Coverage Limitations

A test may execute a statement without checking whether its result is correct.

Therefore:

**Coverage measures execution, not correctness.**

## 17.7 Useful Coverage Targets

Coverage requirements should depend on project risk and criticality.

For example:

- Critical financial calculations may require stronger testing.
- Simple generated code may need a different strategy.
- Security-sensitive components need careful behavior and abuse-case testing.

Do not blindly optimize for a single percentage.

---

# 🛡️ 18. Quality Assurance vs Quality Control

These concepts are related but different.

## 18.1 Quality Assurance (QA)

Quality Assurance focuses on improving the processes used to produce software.

Examples:

- Development standards.
- Review procedures.
- Testing strategies.
- CI policies.
- Engineering guidelines.

QA is generally process-oriented.

## 18.2 Quality Control (QC)

Quality Control focuses on evaluating the actual product to identify defects.

Examples:

- Running tests.
- Inspecting outputs.
- Verifying features.
- Checking release builds.

QC is generally product-oriented.

## 18.3 Comparison

| Quality Assurance | Quality Control |
|---|---|
| Process-oriented | Product-oriented |
| Prevents defects through better processes | Identifies defects in the product |
| Establishes standards | Evaluates implementation |
| Continuous process improvement | Testing and inspection |

## 18.4 Software Quality Attributes

Important quality attributes include:

- Correctness.
- Reliability.
- Security.
- Performance.
- Maintainability.
- Usability.
- Compatibility.
- Portability.
- Availability.
- Testability.

---

# 🔧 19. Integrating Tests into CI

Automated testing becomes more powerful when integrated into a CI pipeline.

Consider a developer submitting a Pull Request.

The CI system can automatically:

1. Install dependencies.
2. Run formatting checks.
3. Run static analysis.
4. Execute unit tests.
5. Execute integration tests.
6. Build the application.
7. Publish test results.

## 19.1 Example GitHub Actions Workflow

Create:

```text id="v7x0em"
.github/workflows/test.yml
```

Example:

```yaml
name: Python Test Pipeline

on:
  push:
    branches: [main]

  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Setup Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          pip install pytest pytest-cov

      - name: Run tests
        run: |
          python -m pytest -v --cov=. --cov-report=term-missing
```

This is a learning example. Production workflows should use maintained and appropriately pinned actions and reproducible dependency installation.

## 19.2 What Happens When Tests Fail?

A failing test should:

- Produce a clear failure report.
- Cause the relevant CI job to fail.
- Prevent normal merging when required branch protections enforce successful checks.
- Help developers locate the problem.

A failed test should not simply be ignored to make the pipeline green.

## 19.3 Testing Workflow

```text id="w3j2xa"
        Developer Changes Code
                  |
                  v
             Git Commit
                  |
                  v
              Pull Request
                  |
                  v
              CI Pipeline
                  |
          +-------+-------+
          |               |
          v               v
        PASS            FAIL
          |               |
          v               v
      Review/Merge     Debug/Fix
                          |
                          v
                       Re-run
```

---

# 🔍 20. Mocking, Stubs and Test Doubles

Testing sometimes requires replacing external dependencies with controlled substitutes.

Examples of dependencies:

- Database.
- Network API.
- File system.
- Payment provider.
- Notification service.

## 20.1 Mock

A mock is a test double that can verify how it was interacted with.

Example:

Verify that an email service was called with the expected recipient.

## 20.2 Stub

A stub provides predefined responses.

Example:

A fake API returns a fixed user record.

## 20.3 Fake

A fake is a simplified working implementation.

Example:

An in-memory repository replacing a real database.

## 20.4 Spy

A spy records interactions while potentially delegating to real behavior.

## 20.5 Example

```python
class FakeRepository:
    def __init__(self):
        self.saved_users = []

    def save(self, user):
        self.saved_users.append(user)


class UserService:
    def __init__(self, repository):
        self.repository = repository

    def register(self, user):
        self.repository.save(user)


def test_user_registration():
    repository = FakeRepository()

    service = UserService(repository)

    service.register("aman")

    assert repository.saved_users == ["aman"]
```

The test does not require a real database.

---

# 🧱 21. Test Pyramid

The Test Pyramid is a conceptual model for organizing automated tests.

It commonly suggests having many fast, focused unit tests, fewer integration tests and a smaller number of broader end-to-end tests.

```text id="jv9y9d"
                 /\
                /  \
               / E2E\
              /------\
             /Integration\
            /------------\
           /   Unit Tests  \
          /________________\
```

## 21.1 Unit Tests

- Fast.
- Focused.
- Easier to diagnose.
- Usually numerous.

## 21.2 Integration Tests

- Verify component interactions.
- Often slower than unit tests.
- Require more setup.

## 21.3 End-to-End Tests

- Verify complete user workflows.
- Can be expensive to execute.
- May be more sensitive to environment changes.

## 21.4 Why Use the Pyramid?

A balanced test suite gives broad confidence without making every code change dependent on slow, fragile end-to-end tests.

The exact distribution depends on the application.

---

# ⚠️ 22. Common Testing Mistakes

## 22.1 Testing Only the Happy Path

A developer tests only valid inputs.

Problem:

Invalid and unexpected inputs remain untested.

Solution:

Include negative tests and boundary cases.

## 22.2 Testing Implementation Details

Tests depend on private methods or internal structures unnecessarily.

Problem:

Simple refactoring breaks tests even when behavior remains correct.

Solution:

Prefer testing observable behavior unless internal testing is justified.

## 22.3 Excessive Mocking

Replacing every dependency with mocks can make tests unrealistic.

Solution:

Use mocks selectively and retain meaningful integration tests.

## 22.4 Ignoring Flaky Tests

A flaky test passes and fails unpredictably without relevant code changes.

Possible causes:

- Race conditions.
- Timing assumptions.
- Shared test data.
- Network dependencies.
- Uncontrolled environment state.

Investigate flaky tests rather than repeatedly rerunning them until they pass.

## 22.5 Overfitting to Coverage

Adding meaningless assertions just to increase coverage does not improve quality.

## 22.6 Testing Only Before Release

Late testing allows defects to accumulate.

Integrate testing into everyday development.

## 22.7 Ignoring Production Behavior

Passing local tests does not guarantee production reliability.

Production-like environments, monitoring and realistic integration checks are important.

---

# 🏢 23. Hypothetical Industry Reality Check

## Scenario: An Android Messaging Application Releases a Broken Update

**Context:** A development team maintains an Android messaging application.

The team releases an update that introduces a change to message synchronization.

After deployment, some users report:

- Messages appearing twice.
- Delayed synchronization.
- Incorrect conversation ordering.
- Increased battery consumption.

The previous release worked correctly.

😟 The team must investigate.

## 🔍 Step 1 — Identify the Symptoms

The reported issues suggest that the synchronization change may have affected several existing behaviors.

The team collects:

- Application logs.
- Reproduction steps.
- Device information.
- Server-side request logs.
- Version information.

## 🧠 Step 2 — Root Cause Investigation

The team discovers that the synchronization logic can process the same message more than once when a retry occurs.

This causes duplicate entries in some situations.

The defect was not caught because the test suite only checked successful single-request synchronization.

## 🧪 Step 3 — Expand Test Coverage

The team introduces tests for:

- Repeated requests.
- Network interruptions.
- Retry behavior.
- Duplicate message handling.
- Message ordering.
- Database consistency.

## 🔴 Step 4 — Apply TDD

The developers first create a failing test that reproduces duplicate message insertion.

They then implement the minimum required correction.

Finally, they refactor the synchronization logic while keeping tests passing.

## 🔧 Step 5 — Add Integration Tests

The team tests the interaction between:

```text id="6zv3dm"
        Android Client
              |
              v
       Synchronization API
              |
              v
        Backend Service
              |
              v
           Database
```

The tests verify the complete synchronization workflow.

## 🚀 Step 6 — Add CI Protection

The updated test suite becomes part of the required CI checks.

Changes that break duplicate-handling tests cannot pass the normal protected merge workflow.

## 📊 Step 7 — Release Verification

Before releasing the fix, the team:

- Executes automated tests.
- Performs targeted manual verification.
- Checks supported Android versions.
- Reviews logs.
- Tests network interruption scenarios.
- Prepares a rollback plan.

## ⚖️ Engineering Trade-offs

| Decision | Benefit | Cost |
|---|---|---|
| Additional unit tests | Faster defect detection | Test maintenance |
| Integration testing | Verifies real component interactions | More infrastructure |
| Retry testing | Better reliability | More complex test scenarios |
| CI enforcement | Prevents known regressions from merging | Pipeline maintenance |
| Release monitoring | Detects production problems | Operational overhead |

### 🚀 Engineering Lesson

A successful test suite must represent realistic system behavior, not just the easiest execution path.

For systems involving networking, databases and synchronization, failure scenarios are especially important.

---

# 🧪 24. Practical Lab — Build an Automated Testing Project

Now build a small project using Python and pytest.

## Step 1 — Create the Project

```bash
mkdir testing-lab
cd testing-lab
```

## Step 2 — Create the Structure

```text id="w6t3na"
testing-lab/
│
├── calculator.py
│
├── attendance.py
│
├── tests/
│   ├── test_calculator.py
│   └── test_attendance.py
│
└── requirements.txt
```

## Step 3 — Add Dependencies

`requirements.txt`:

```text
pytest
pytest-cov
```

Install:

```bash
python -m pip install -r requirements.txt
```

## Step 4 — Implement Calculator

`calculator.py`:

```python
def add(a, b):
    return a + b


def divide(a, b):
    if b == 0:
        raise ValueError("Division by zero is not allowed")

    return a / b
```

## Step 5 — Write Calculator Tests

`tests/test_calculator.py`:

```python
import pytest

from calculator import add, divide


def test_add():
    assert add(5, 5) == 10


def test_add_negative_numbers():
    assert add(-5, -5) == -10


def test_divide():
    assert divide(10, 2) == 5


def test_divide_by_zero():
    with pytest.raises(ValueError):
        divide(10, 0)
```

## Step 6 — Implement Attendance

`attendance.py`:

```python
def calculate_attendance(attended, total):
    if total <= 0:
        raise ValueError("Total must be positive")

    if attended < 0 or attended > total:
        raise ValueError("Invalid attendance")

    return attended / total * 100
```

## Step 7 — Write Attendance Tests

`tests/test_attendance.py`:

```python
import pytest

from attendance import calculate_attendance


def test_normal_attendance():
    assert calculate_attendance(8, 10) == 80


def test_full_attendance():
    assert calculate_attendance(10, 10) == 100


def test_zero_attendance():
    assert calculate_attendance(0, 10) == 0


def test_negative_attendance():
    with pytest.raises(ValueError):
        calculate_attendance(-1, 10)


def test_attendance_exceeds_total():
    with pytest.raises(ValueError):
        calculate_attendance(11, 10)
```

## Step 8 — Execute the Test Suite

```bash
python -m pytest -v
```

## Step 9 — Generate Coverage

```bash
python -m pytest --cov=. --cov-report=term-missing
```

## Step 10 — Analyze Results

Ask yourself:

1. Which functions are tested?
2. Which branches are exercised?
3. Are invalid inputs covered?
4. Are there missing edge cases?
5. Do the tests verify actual behavior?
6. Would these tests detect a regression?

### Lab Completion Criteria

- [ ] Create the project.
- [ ] Install pytest.
- [ ] Implement calculator functions.
- [ ] Implement attendance calculation.
- [ ] Write unit tests.
- [ ] Add negative test cases.
- [ ] Execute the test suite.
- [ ] Generate coverage.
- [ ] Identify untested branches.
- [ ] Integrate tests into GitHub Actions.

---

# 🧩 25. Engineering Challenge — Design a Test Strategy for an Android App

You are developing a messaging application.

Features:

- Authentication.
- Text messaging.
- File sharing.
- Message synchronization.
- Notifications.
- Offline access.

Design a testing strategy.

## Challenge A — Unit Tests

Identify functions and components that should be tested independently.

Examples:

- Message validation.
- Timestamp conversion.
- Attachment metadata validation.
- Permission checks.
- Retry calculations.

## Challenge B — Integration Tests

Identify component interactions that need verification.

Examples:

- Repository with database.
- API client with backend.
- Authentication with protected APIs.
- Synchronization service with local storage.

## Challenge C — UI Tests

Design tests for:

- Login.
- Sending messages.
- Opening conversations.
- Uploading files.
- Handling network errors.

## Challenge D — Security Tests

Test:

- Unauthorized access.
- Session expiration.
- Invalid input.
- Insecure file access.
- Permission enforcement.

## Challenge E — Regression Tests

Identify important existing behavior that must remain functional after a new release.

## Challenge F — CI Pipeline

Design an automated pipeline that runs:

```text id="v1z9yp"
        Pull Request
             |
             v
       Static Analysis
             |
             v
         Unit Tests
             |
             v
      Integration Tests
             |
             v
         Build Check
             |
             v
         Report Result
```

### Advanced Challenge

Explain how you would test message synchronization when:

- The network disconnects.
- The application is terminated.
- The user logs in on another device.
- The same message is received twice.
- The local database is temporarily unavailable.

Think about realistic failure conditions rather than only successful operations.

---

# 📝 26. AKTU Examination Preparation

## Important Short Questions

**Q1. Define software testing.**

Software testing is the process of evaluating software to identify defects and verify whether it satisfies specified requirements.

**Q2. What is unit testing?**

Unit testing verifies individual software components independently.

**Q3. What is integration testing?**

Integration testing verifies interactions between multiple software components.

**Q4. Define regression testing.**

Regression testing checks whether previously working functionality remains correct after software changes.

**Q5. What is black-box testing?**

Black-box testing evaluates software behavior without relying on internal implementation details.

**Q6. What is white-box testing?**

White-box testing evaluates internal code structures, execution paths and decision branches.

**Q7. What is TDD?**

Test-Driven Development is a development approach in which tests are written before the corresponding implementation.

**Q8. What is code coverage?**

Code coverage measures how much of the source code or specified behavior is exercised by tests.

**Q9. Define test case.**

A test case describes the inputs, conditions, execution steps and expected results used to verify a particular behavior.

**Q10. Differentiate QA and QC.**

QA focuses on improving development processes, whereas QC focuses on evaluating the actual software product.

## Important Long-Answer Questions

1. Explain software testing and its importance.
2. Describe the fundamental principles of software testing.
3. Explain unit, integration, system and acceptance testing.
4. Differentiate black-box and white-box testing.
5. Explain equivalence partitioning and boundary value analysis.
6. Discuss regression testing.
7. Explain test automation and its advantages.
8. Describe Test-Driven Development with the Red-Green-Refactor cycle.
9. Explain code coverage and its limitations.
10. Differentiate Quality Assurance and Quality Control.
11. Explain mocking, stubs and test doubles.
12. Discuss the Test Pyramid.
13. Explain the importance of testing in CI/CD.
14. Describe Android application testing techniques.

## Interview Questions

1. What is the difference between a defect and a failure?
2. Why is exhaustive testing impractical?
3. What is the difference between unit and integration testing?
4. What is a flaky test?
5. When should you use mocking?
6. What is the purpose of boundary value analysis?
7. Explain TDD.
8. Does 100% code coverage guarantee correctness?
9. What is regression testing?
10. How do you test a REST API?
11. How would you test a database-backed service?
12. What is the difference between a fake and a mock?
13. How would you test an Android application offline?
14. How should automated tests be integrated into CI?

---

# 🧠 27. Interactive Knowledge Check

Try answering without looking at the earlier explanations. 😄

### Challenge 1 🧪

What is software testing?

A. Writing source code only.  
B. Evaluating software to identify defects and verify requirements.  
C. Installing dependencies.  
D. Creating Git branches.

### Challenge 2 🐛

What is a failure?

A. A human mistake.  
B. A flaw in a source-code artifact.  
C. Software behavior that does not meet expectations during execution.  
D. A documentation file.

### Challenge 3 🧩

Which testing level checks individual functions or classes?

A. System testing.  
B. Unit testing.  
C. Acceptance testing.  
D. Deployment testing.

### Challenge 4 🔗

Which testing level verifies interactions between components?

A. Integration testing.  
B. Formatting.  
C. Code generation.  
D. Documentation review.

### Challenge 5 🕵️

Which testing approach examines internal source-code structure?

A. Black-box testing.  
B. White-box testing.  
C. Acceptance testing only.  
D. Usability testing.

### Challenge 6 🔄

What is the main purpose of regression testing?

A. Verify existing behavior after changes.  
B. Delete old tests.  
C. Replace source code.  
D. Increase application size.

### Challenge 7 🔴

What is the first step in the TDD cycle?

A. Refactor.  
B. Green.  
C. Red.  
D. Deploy.

### Challenge 8 🟢

What does the Green step represent?

A. Make the test pass.  
B. Delete the test.  
C. Change the requirements.  
D. Publish the application.

### Challenge 9 📈

What does code coverage measure?

A. The percentage of developers in a team.  
B. How much code or behavior is exercised by tests.  
C. Application download size.  
D. Number of GitHub Issues.

### Challenge 10 🤖

Why is test automation useful?

A. It eliminates all defects.  
B. It supports repeatable and automated verification.  
C. It removes the need for developers.  
D. It guarantees production success.

---

# 📚 28. Important Terminology

| Term | Meaning |
|---|---|
| Software Testing | Evaluating software behavior and requirements |
| Error | Human mistake |
| Defect | Flaw in a software artifact |
| Bug | Common term for a defect |
| Failure | Incorrect software behavior during execution |
| Unit Testing | Testing individual components |
| Integration Testing | Testing component interactions |
| System Testing | Testing the complete system |
| Acceptance Testing | Checking stakeholder requirements |
| Black-Box Testing | Testing external behavior |
| White-Box Testing | Testing internal code structure |
| Grey-Box Testing | Testing with partial internal knowledge |
| Regression Testing | Checking existing functionality after changes |
| Test Case | Defined test conditions and expected results |
| Test Suite | Collection of tests |
| Test Coverage | Measure of code or behavior exercised |
| TDD | Test-Driven Development |
| Mock | Test double used to verify interactions |
| Stub | Test double providing predefined responses |
| Fake | Simplified working implementation |
| QA | Quality Assurance |
| QC | Quality Control |
| Flaky Test | Test with inconsistent results |
| CI | Continuous Integration |
| E2E Testing | End-to-end testing |

---

# 🛤️ 29. Career Connection — Android, Linux & Open Source

## 🐧 Linux Systems Engineering

Testing is essential for systems-level software.

You should understand:

- Unit tests.
- Kernel testing.
- Memory sanitizers.
- Integration testing.
- Hardware compatibility.
- Regression testing.
- Performance testing.

## 💻 C/C++ Development

Testing native code requires special attention to:

- Memory safety.
- Pointer validity.
- Undefined behavior.
- Resource management.
- Concurrency.
- Compiler differences.

Become comfortable with GoogleTest, CTest, AddressSanitizer and related tooling.

## 📱 Android Development

Android engineers should understand:

- Local unit testing.
- Instrumented tests.
- UI testing.
- Lifecycle testing.
- Database testing.
- Offline testing.
- Device compatibility.

## 🌍 Open-Source Contribution

When contributing to an open-source repository:

1. Understand the existing tests.
2. Reproduce the reported defect.
3. Write a test that demonstrates the problem.
4. Implement the correction.
5. Run relevant tests.
6. Run the full test suite where practical.
7. Submit the Pull Request with test evidence.

A good contribution should not merely claim that a bug is fixed.

It should provide evidence that the behavior is now correct and that important existing behavior still works.

## 🎓 GSoC Preparation

Testing skills help demonstrate engineering maturity.

Open-source projects value contributors who:

- Understand existing test infrastructure.
- Add meaningful tests.
- Diagnose regressions.
- Maintain compatibility.
- Improve CI workflows.
- Verify changes before requesting review.

---

# 🏁 30. Chapter Completion Checklist

Before moving forward, verify that you can:

- [ ] Define software testing.
- [ ] Differentiate error, defect and failure.
- [ ] Explain testing principles.
- [ ] Explain unit testing.
- [ ] Explain integration testing.
- [ ] Explain system testing.
- [ ] Explain acceptance testing.
- [ ] Differentiate functional and non-functional testing.
- [ ] Explain black-box testing.
- [ ] Explain white-box testing.
- [ ] Apply equivalence partitioning.
- [ ] Apply boundary value analysis.
- [ ] Understand regression testing.
- [ ] Write Python tests using pytest.
- [ ] Understand C/C++ testing.
- [ ] Understand JavaScript testing.
- [ ] Understand Android testing.
- [ ] Explain TDD.
- [ ] Apply Red-Green-Refactor.
- [ ] Understand code coverage.
- [ ] Differentiate QA and QC.
- [ ] Understand mocking and test doubles.
- [ ] Explain the Test Pyramid.
- [ ] Integrate tests into CI.
- [ ] Design a testing strategy for a real application.

---

# 🎓 Final Engineering Takeaway

Writing code creates functionality.

Testing provides evidence about whether that functionality behaves as expected.

A professional engineer does not simply ask:

"Does my code run?"

They also ask:

- Does it work for valid inputs?
- Does it reject invalid inputs?
- Does it handle unexpected conditions?
- Does it work with other components?
- Does it remain correct after changes?
- Does it satisfy security and performance requirements?
- Can another developer reproduce and verify its behavior?

Remember:

```text id="k5b9pd"
              Software Code
                    |
                    v
                Test Cases
                    |
                    v
              Test Execution
                    |
                    v
             Defect Detection
                    |
                    v
              Code Correction
                    |
                    v
             Regression Testing
                    |
                    v
              Quality Evidence
                    |
                    v
             Reliable Software
```

**Testing is not the final activity performed after development. It is an engineering discipline that supports every stage of software development.** 🧪💻🚀

---

## 📌 Module 08 Progress

**Chapter 22 completed.**

You have covered:

- Software testing fundamentals.
- Testing principles.
- Testing levels.
- Functional and non-functional testing.
- Black-box and white-box testing.
- Test case design.
- Regression testing.
- Test automation.
- Python pytest.
- C/C++ testing.
- JavaScript testing.
- Android testing.
- Test-Driven Development.
- Code coverage.
- QA and QC.
- Mocking and test doubles.
- Test Pyramid.
- CI-integrated testing.

**Next Chapter: Chapter 23 — API Fundamentals, REST Architecture, HTTP, JSON, API Testing & Backend Integration.**
