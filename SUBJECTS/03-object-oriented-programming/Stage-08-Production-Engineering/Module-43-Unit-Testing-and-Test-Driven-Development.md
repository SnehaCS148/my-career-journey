# Module 43 — Unit Testing and Test-Driven Development 🧪

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VIII:** Production Engineering 🏭  
> **Module:** 43 of 48 📚  
> **Technical Track:** Software testing, unit testing, test design and Test-Driven Development. ⚙️  
> **Professional Track:** Test planning, quality assurance, defect prevention and engineering validation. 🤝  
> **Training Progression:** L2 → L3 🚀

---

# 0. Welcome to the Software Testing Laboratory! 🧪

Imagine you are building a mobile application. 📱

You implement a login feature.

You enter the correct password.

It works! 🎉

You enter an incorrect password.

It also works correctly.

You leave the password field empty.

The application crashes. 💀

Congratulations! You discovered a bug.

Now imagine you have 200 features.

Do you manually open every screen, click every button and test every possible situation after each code change?

That would be exhausting. 😭

This is exactly why software testing exists.

Testing gives developers a systematic way to verify whether software behaves as expected.

And unit testing is one of the most important foundations of that process.

## 0.1 What will we learn?

By the end of this module, you should be able to:

1. Explain software testing from first principles.
2. Understand verification and validation.
3. Differentiate test cases, test scenarios and test suites.
4. Understand unit testing.
5. Write automated tests.
6. Understand assertions and test fixtures.
7. Test normal, boundary and exceptional conditions.
8. Understand test isolation.
9. Work with mocks, stubs, fakes, spies and dummies.
10. Understand parameterised testing.
11. Apply equivalence partitioning and boundary-value analysis.
12. Understand Test-Driven Development.
13. Apply the Red-Green-Refactor cycle.
14. Test object-oriented software.
15. Compare testing across C++, Java, Python, C#, JavaScript, TypeScript, Kotlin, Go and Rust.
16. Integrate testing into professional development workflows.

### Our central mission

**Never rely only on the assumption that software works; collect evidence that it behaves correctly.** 🏆

---

# PART I — UNDERSTANDING SOFTWARE TESTING

# 1. What Is Software Testing? 🔍

Let's start with a simple example.

Suppose you create this function:

```python
def add(a, b):
    return a + b
```

You believe it works.

But how can you prove it?

You can provide different inputs and inspect the outputs.

```python
print(add(2, 3))
print(add(10, 20))
print(add(-5, 5))
```

Expected results:

```text
5
30
0
```

This is a basic form of testing.

However, professional testing goes much further.

It involves:

- Defining expected behaviour.
- Selecting meaningful inputs.
- Executing the software.
- Comparing actual and expected results.
- Detecting failures.
- Investigating defects.
- Recording evidence.

## 1.1 Formal definition

Software testing is the process of evaluating software through static examination or execution to assess whether it satisfies specified requirements and behaves as expected.

Testing helps identify defects and reduce the risk of software failure.

## 1.2 Testing is not just finding bugs

Testing also provides confidence.

Imagine two applications.

**Application A:**
- Developers say it works.
- No automated tests exist.
- Every update requires manual checking.

**Application B:**
- Important behaviours have automated tests.
- Changes trigger test execution.
- Failures are reported immediately.

Which application gives you stronger evidence of correctness?

Application B. 😎

## 1.3 Testing mental model

```text
                 REQUIREMENT
                      |
                      v
                EXPECTED RESULT
                      |
                      v
                  TEST INPUT
                      |
                      v
                SOFTWARE EXECUTION
                      |
                      v
                 ACTUAL RESULT
                      |
                      v
                RESULT COMPARISON
                      |
             +--------+--------+
             |                 |
             v                 v
           PASS              FAIL
             |                 |
             v                 v
        EXPECTATION       INVESTIGATION
          MET                 |
                              v
                           DEFECT?
```

A passing test means the observed result matched the assertion for that particular test.

It does not prove that the entire application is defect-free.

---

# 2. Why Do We Need Software Testing? 🎯

Imagine you develop a banking application.

It supports:

- Account creation.
- Deposits.
- Withdrawals.
- Transfers.
- Balance checking.
- Transaction history.

What if the withdrawal function accidentally allows negative withdrawals?

What if transferring money deducts the sender's balance but fails to credit the receiver?

What if a small code change breaks account creation?

Testing helps detect such problems before they reach users.

## 2.1 Main objectives

| Objective | Explanation |
|---|---|
| Correctness | Verify expected functionality |
| Reliability | Reduce unexpected failures |
| Security | Detect certain security weaknesses |
| Compatibility | Verify supported environments |
| Performance | Evaluate response and resource behaviour |
| Maintainability | Detect regressions during changes |
| Quality | Provide evidence about software behaviour |

## 2.2 Cost of finding defects

A defect discovered during development is often easier and cheaper to investigate than the same defect discovered after deployment.

For example:

```text
       DEFECT INTRODUCED
              |
              v
       DETECTED BY UNIT TEST
              |
              v
       DEVELOPER FIXES IT
              |
              v
          BUILD PASSES
```

Compare that with:

```text
       DEFECT INTRODUCED
              |
              v
       NOT DETECTED
              |
              v
       SOFTWARE RELEASED
              |
              v
       USER ENCOUNTERS BUG
              |
              v
       SUPPORT + INVESTIGATION
              |
              v
       EMERGENCY PATCH
```

Automated testing helps shorten the distance between introducing a defect and discovering it.

---

# 3. Verification vs Validation ⚖️

These two terms sound similar but describe different questions.

## 3.1 Verification

Verification asks:

**Are we building the product correctly according to its specifications?**

Examples:

- Does the function satisfy its documented contract?
- Does the implementation follow the required algorithm?
- Does the application meet its defined constraints?

## 3.2 Validation

Validation asks:

**Are we building the right product for the actual user need?**

Examples:

- Does the university application solve the students' real problems?
- Is the registration workflow understandable?
- Does the feature satisfy the intended business requirement?

## 3.3 Comparison

| Verification | Validation |
|---|---|
| Checks conformance to specifications | Checks fitness for intended use |
| Focuses on correctness against defined requirements | Focuses on actual user and stakeholder needs |
| Can involve reviews, inspections and tests | Often involves acceptance testing and user evaluation |
| "Are we building it right?" | "Are we building the right thing?" |

Both are necessary for software quality.

---

# PART II — TESTING FUNDAMENTALS

# 4. Test Case, Test Scenario and Test Suite 📋

These terms are essential.

Let's understand them using a university login system.

## 4.1 Test Scenario

A test scenario describes a broad situation or behaviour that should be tested.

Example:

"Verify that students can log in successfully."

It describes what area needs testing.

## 4.2 Test Case

A test case defines a specific set of conditions, inputs, actions and expected results.

Example:

| Field | Value |
|---|---|
| Test ID | LOGIN-001 |
| Objective | Successful student login |
| Username | student@example.com |
| Password | Valid password |
| Expected Result | Login succeeds |
| Actual Result | To be recorded |
| Status | Pending |

## 4.3 Test Suite

A test suite is a collection of related test cases.

Example:

```text
LOGIN TEST SUITE
       |
       +-- Valid credentials
       |
       +-- Invalid password
       |
       +-- Unknown username
       |
       +-- Empty username
       |
       +-- Empty password
       |
       +-- Locked account
       |
       +-- Expired session
```

## 4.4 Test case anatomy

A useful test case contains:

1. Test identifier.
2. Purpose.
3. Preconditions.
4. Input data.
5. Execution steps.
6. Expected result.
7. Actual result.
8. Pass/fail status.

Professional teams may use additional metadata such as priority, environment, owner and requirement traceability.

---

# 5. The AAA Testing Pattern 🧩

One of the most useful ways to organise a unit test is the AAA pattern.

AAA means:

- Arrange.
- Act.
- Assert.

Imagine testing a calculator.

```python
def test_addition():

    # Arrange
    a = 10
    b = 20

    # Act
    result = add(a, b)

    # Assert
    assert result == 30
```

## 5.1 Arrange

Prepare everything required by the test.

Examples:

- Input values.
- Test objects.
- Dependencies.
- Initial state.

## 5.2 Act

Execute the behaviour being tested.

Usually, this is one primary operation.

## 5.3 Assert

Verify the outcome.

Examples:

- Returned value.
- Changed object state.
- Raised exception.
- Interaction with a dependency.

## 5.4 Visualisation

```text
       ARRANGE
           |
           v
     PREPARE INPUT
           |
           v
          ACT
           |
           v
     EXECUTE METHOD
           |
           v
         ASSERT
           |
           v
     CHECK EXPECTATION
```

AAA keeps tests understandable and focused.

---

# PART III — TYPES AND LEVELS OF TESTING

# 6. The Testing Pyramid 🏔️

Software can be tested at different levels.

A useful conceptual model is the testing pyramid.

```text
                    /\
                   /  \
                  / E2E\
                 /------\
                / INTEGR.\
               /  TESTS   \
              /------------\
             /  UNIT TESTS  \
            /________________\
```

The pyramid suggests having many focused unit tests, a smaller number of integration tests and fewer end-to-end tests.

This is a useful guideline, not a universal numerical rule.

## 6.1 Unit Testing

Unit testing checks a small, isolated unit of software.

Examples:

- A function.
- A method.
- A class behaviour.
- A small component.

Example:

```python
def calculate_square(number):
    return number * number
```

Test:

```python
def test_calculate_square():
    assert calculate_square(5) == 25
```

## 6.2 Integration Testing

Integration testing verifies that multiple components work together.

Example:

```text
Student Service
       |
       v
Student Repository
       |
       v
Database
```

An integration test might verify that registering a student correctly persists the record in a test database.

## 6.3 System Testing

System testing evaluates the complete integrated application against its requirements.

Examples:

- Complete student registration.
- Payment workflow.
- Course enrolment.
- Report generation.

## 6.4 End-to-End Testing

End-to-end testing verifies a workflow from the user's perspective through the relevant application layers.

Example:

```text
USER
  |
  v
OPEN APPLICATION
  |
  v
LOGIN
  |
  v
REGISTER COURSE
  |
  v
MAKE PAYMENT
  |
  v
RECEIVE CONFIRMATION
```

## 6.5 Comparison

| Level | Main Focus | Example |
|---|---|---|
| Unit | Small isolated behaviour | Calculate fee |
| Integration | Component interaction | Save student to database |
| System | Complete system requirements | University application workflow |
| End-to-End | User-facing workflow | Login and enrolment |

## 6.6 Other testing categories

Testing also includes:

- Acceptance testing.
- Regression testing.
- Smoke testing.
- Sanity testing.
- Performance testing.
- Load testing.
- Stress testing.
- Security testing.
- Compatibility testing.
- Usability testing.
- Accessibility testing.
- Exploratory testing.

These categories describe different purposes or approaches and can overlap with testing levels.

---

# PART IV — UNDERSTANDING UNIT TESTING

# 7. What Is a Unit Test? 🧪

A unit test verifies a small unit of software independently from unrelated system components.

A unit may be:

- A standalone function.
- An individual method.
- A class's behaviour.
- A small cohesive component.

The exact definition of a unit depends on the language, architecture and testing strategy.

## 7.1 Example

Suppose we have:

```python
def calculate_average(marks):

    if not marks:
        raise ValueError("Marks cannot be empty")

    return sum(marks) / len(marks)
```

We can test it.

```python
def test_calculate_average():

    marks = [80, 90, 100]

    result = calculate_average(marks)

    assert result == 90
```

Another test:

```python
def test_calculate_average_with_empty_list():

    try:
        calculate_average([])

    except ValueError:
        assert True

    else:
        assert False
```

With pytest, we can express the exception test more directly:

```python
import pytest


def test_empty_marks_raise_error():

    with pytest.raises(ValueError):
        calculate_average([])
```

## 7.2 Characteristics of good unit tests

A good unit test should generally be:

| Characteristic | Meaning |
|---|---|
| Focused | Tests one clear behaviour |
| Repeatable | Produces consistent results |
| Independent | Does not depend on unrelated test execution |
| Fast | Runs quickly |
| Understandable | Communicates expected behaviour |
| Deterministic | Avoids uncontrolled randomness or timing |
| Maintainable | Can evolve with the tested behaviour |

## 7.3 What should a unit test verify?

It may verify:

- Return values.
- Object state.
- Exceptions.
- State transitions.
- Important interactions.
- Business rules.

A unit test should verify observable behaviour, not blindly mirror every internal implementation detail.

---

# 8. Unit Testing an Object-Oriented Class 🏛️

Since this is an OOP subject, let's test a class.

Consider a bank account.

```python
class BankAccount:

    def __init__(self, balance=0):

        if balance < 0:
            raise ValueError("Initial balance cannot be negative")

        self.balance = balance

    def deposit(self, amount):

        if amount <= 0:
            raise ValueError("Deposit must be positive")

        self.balance += amount

    def withdraw(self, amount):

        if amount <= 0:
            raise ValueError("Withdrawal must be positive")

        if amount > self.balance:
            raise ValueError("Insufficient balance")

        self.balance -= amount

    def get_balance(self):
        return self.balance
```

Now write tests.

```python
def test_account_initial_balance():

    account = BankAccount(1000)

    assert account.get_balance() == 1000
```

Deposit test:

```python
def test_deposit():

    account = BankAccount(1000)

    account.deposit(500)

    assert account.get_balance() == 1500
```

Withdrawal test:

```python
def test_withdrawal():

    account = BankAccount(1000)

    account.withdraw(300)

    assert account.get_balance() == 700
```

Insufficient balance:

```python
import pytest


def test_insufficient_balance():

    account = BankAccount(100)

    with pytest.raises(ValueError):
        account.withdraw(200)

    assert account.get_balance() == 100
```

Notice something important.

We also checked that the balance remains unchanged after the failed withdrawal.

That verifies an important object invariant.

## 8.1 Testing encapsulation

A class may hide internal state.

That is fine.

Tests should normally verify behaviour through the public interface rather than depending on private implementation details.

For example:

```python
account.deposit(500)

assert account.get_balance() == 1500
```

This is generally more robust than inspecting private implementation fields.

However, white-box testing can be appropriate when internal algorithms or invariants require additional verification.

---

# PART V — ASSERTIONS

# 9. What Is an Assertion? ✅

An assertion is a statement that checks whether a condition is true.

Imagine a teacher checks whether your answer equals the expected answer.

That is what an assertion does.

Example:

```python
assert 10 + 20 == 30
```

If the condition is true, execution continues.

If the condition is false, the assertion fails.

## 9.1 Common assertions

| Assertion | Purpose |
|---|---|
| Equal | Verify two values match |
| Not Equal | Verify two values differ |
| True | Verify a condition is true |
| False | Verify a condition is false |
| None/Null | Verify absence of a value |
| Contains | Verify collection membership |
| Raises | Verify expected exception |
| Same Object | Verify object identity where relevant |

## 9.2 Assertions in pytest

```python
def test_student():

    student = {
        "name": "Aman",
        "active": True
    }

    assert student["name"] == "Aman"

    assert student["active"] is True

    assert "name" in student
```

## 9.3 Assertions in other languages

**C++ with GoogleTest:**

```cpp
EXPECT_EQ(add(2, 3), 5);
```

**Java with JUnit:**

```java
assertEquals(5, add(2, 3));
```

**C# with xUnit:**

```csharp
Assert.Equal(5, Add(2, 3));
```

**JavaScript with Node.js:**

```javascript
import assert from "node:assert/strict";

assert.equal(add(2, 3), 5);
```

## 9.4 Important distinction

A programming-language assertion statement and a testing-framework assertion are not necessarily interchangeable.

For example, Python's built-in `assert` can be disabled with optimised execution.

Testing frameworks provide dedicated assertion and reporting behaviour.

---

# PART VI — TEST INPUT DESIGN

# 10. Normal, Boundary and Exceptional Inputs 🎯

A beginner often tests only one normal input.

Professional testing considers different input categories.

Imagine a university allows students to register when their age is between 18 and 30 inclusive.

What should we test?

- Age 22.
- Age 18.
- Age 30.
- Age 17.
- Age 31.
- Invalid text.
- Missing age.

These inputs test different conditions.

## 10.1 Normal values

These are ordinary expected inputs.

Example:

```text
Age = 22
```

Expected: accepted.

## 10.2 Boundary values

These are values at or near the limits of an allowed range.

Example:

```text
Minimum age = 18
Maximum age = 30
```

Test:

```text
17, 18, 19, 29, 30, 31
```

## 10.3 Exceptional values

These are inputs that should trigger defined failure behaviour.

Examples:

- `None`.
- Empty string.
- Negative number.
- Invalid format.
- Missing parameter.
- Unsupported value.

## 10.4 Visualisation

```text
        INVALID       VALID RANGE       INVALID
     ------------|-------------------|------------
          17     18                  30     31
                 ^                   ^
             LOWER LIMIT         UPPER LIMIT
```

Testing boundaries is particularly important because off-by-one errors are common.

---

# 11. Equivalence Partitioning 📦

Equivalence partitioning divides input values into groups that are expected to behave similarly.

Suppose marks must be between 0 and 100.

We can create three partitions:

| Partition | Input Range | Expected Result |
|---|---|---|
| Invalid | Below 0 | Reject |
| Valid | 0–100 | Accept |
| Invalid | Above 100 | Reject |

Instead of testing every possible integer, select representative values from each partition.

Example:

```text
-10  → Invalid
 50  → Valid
120  → Invalid
```

This reduces the number of tests while providing useful coverage.

It does not guarantee that every defect will be found.

---

# 12. Boundary-Value Analysis 📏

Boundary-value analysis focuses on values near the edges of valid and invalid partitions.

Suppose a password must contain between 8 and 20 characters.

Useful test inputs:

| Length | Expected |
|---:|---|
| 7 | Reject |
| 8 | Accept |
| 9 | Accept |
| 19 | Accept |
| 20 | Accept |
| 21 | Reject |

The exact boundary values deserve special attention.

### Difference between the two techniques

- Equivalence partitioning selects representative values from groups.
- Boundary-value analysis focuses on the edges of those groups.

They are often used together.

---

# PART VII — TEST FIXTURES AND TEST ISOLATION

# 13. What Is a Test Fixture? 🧰

Imagine you repeatedly need a bank account with an initial balance of ₹1,000.

Writing the same setup code in every test becomes repetitive.

A test fixture provides reusable setup and cleanup.

In pytest:

```python
import pytest


@pytest.fixture
def account():

    return BankAccount(1000)


def test_deposit(account):

    account.deposit(500)

    assert account.get_balance() == 1500


def test_withdraw(account):

    account.withdraw(200)

    assert account.get_balance() == 800
```

Each test receives its own fixture instance under the default function scope.

## 13.1 Fixture lifecycle

```text
       TEST STARTS
            |
            v
       FIXTURE SETUP
            |
            v
       TEST EXECUTION
            |
            v
       CLEANUP
            |
            v
       TEST ENDS
```

Fixtures may provide:

- Temporary databases.
- Test objects.
- Configuration.
- Files.
- Network clients.
- Mock dependencies.

## 13.2 Setup and teardown

Some resources require cleanup.

Examples:

- Temporary files.
- Database connections.
- Test servers.
- Open file handles.

A fixture can use `yield`:

```python
@pytest.fixture
def temporary_file(tmp_path):

    file_path = tmp_path / "test.txt"

    file_path.write_text("Hello")

    yield file_path

    # Temporary directory cleanup is managed by pytest.
```

For external resources, cleanup must be designed explicitly.

---

# 14. Test Isolation 🧼

Imagine Test A changes a global variable.

Test B depends on that variable having its original value.

Now Test B may pass or fail depending on whether Test A ran first.

That is a test-isolation problem.

## 14.1 Definition

Test isolation means one test should not accidentally depend on the state or execution of another unrelated test.

## 14.2 Common isolation problems

- Shared mutable global variables.
- Reused database records.
- Shared files.
- Uncontrolled network services.
- Time-dependent logic.
- Random data without fixed seeds.
- Test-order dependencies.

## 14.3 Better approaches

- Create fresh objects.
- Use temporary databases.
- Reset test state.
- Inject dependencies.
- Use controlled clocks.
- Use deterministic test data.
- Clean up external resources.

A test suite should ideally produce the same results regardless of test execution order.

---

# PART VIII — TEST DOUBLES

# 15. What Are Test Doubles? 🎭

Imagine testing a notification service.

The service normally sends a real email.

But you do not want every unit test to send an actual email.

What can you do?

Replace the real email dependency with a controlled test object.

This is called a test double.

Test doubles are substitutes for real dependencies during testing.

## 15.1 The five important types

1. Dummy.
2. Stub.
3. Fake.
4. Mock.
5. Spy.

These terms have specific meanings, although some teams use them more loosely.

## 15.2 Dummy

A dummy object is passed into a component because an argument is required, but the test does not actually use it.

Example:

```python
class DummyLogger:
    pass
```

## 15.3 Stub

A stub returns predefined responses.

```python
class StubPaymentGateway:

    def charge(self, amount):
        return True
```

It allows the test to control the dependency's output.

## 15.4 Fake

A fake is a simplified working implementation.

Example:

```python
class FakeStudentRepository:

    def __init__(self):
        self.students = {}

    def save(self, student):
        self.students[student["id"]] = student

    def find(self, student_id):
        return self.students.get(student_id)
```

This behaves like a small in-memory repository.

## 15.5 Mock

A mock is configured with expected interactions and can verify whether those interactions occurred.

Example using `unittest.mock`:

```python
from unittest.mock import Mock


def test_notification():

    notifier = Mock()

    notifier.send("Welcome")

    notifier.send.assert_called_once_with("Welcome")
```

## 15.6 Spy

A spy records interactions while allowing the underlying implementation to execute, depending on the framework.

Example:

```python
from unittest.mock import Mock


def real_send(message):
    return f"Sent: {message}"


spy = Mock(wraps=real_send)

result = spy("Hello")

assert result == "Sent: Hello"

spy.assert_called_once_with("Hello")
```

## 15.7 Comparison

| Test Double | Main Purpose |
|---|---|
| Dummy | Fills a required argument |
| Stub | Returns controlled responses |
| Fake | Provides a simplified working implementation |
| Mock | Verifies expected interactions |
| Spy | Records interactions with an underlying implementation |

## 15.8 When should you use them?

Suppose your service depends on:

- Payment provider.
- Email service.
- Database.
- External API.

Unit tests should generally avoid calling real external systems.

Use suitable test doubles to control these dependencies.

However, real integration tests are still necessary to verify that actual components work together.

---

# PART IX — PARAMETERISED TESTING

# 16. What Is Parameterised Testing? 🔁

Suppose you want to test a function with ten different inputs.

Writing ten nearly identical tests can be repetitive.

Parameterised testing lets one test definition execute with multiple data sets.

In pytest:

```python
import pytest


@pytest.mark.parametrize(
    "a, b, expected",
    [
        (2, 3, 5),
        (10, 20, 30),
        (-5, 5, 0),
        (0, 0, 0)
    ]
)
def test_add(a, b, expected):

    assert add(a, b) == expected
```

The test runs separately for each parameter set.

## 16.1 Advantages

- Less duplication.
- More input coverage.
- Easier maintenance.
- Clear test data.
- Consistent test structure.

## 16.2 Avoid enormous parameter lists

A test with hundreds of unrelated cases can become difficult to understand.

Group cases by meaningful behaviour.

---

# PART X — TEST-DRIVEN DEVELOPMENT

# 17. What Is Test-Driven Development? 🔴🟢🔵

Now we reach one of the most important concepts in this module.

Most beginners follow this workflow:

```text
WRITE CODE
     |
     v
RUN PROGRAM
     |
     v
FIND BUGS
     |
     v
WRITE TESTS
```

Test-Driven Development reverses the order.

Instead of writing the implementation first, you begin by writing a test that describes the expected behaviour.

Then you implement enough code to make that test pass.

## 17.1 Definition

Test-Driven Development (TDD) is a software development approach in which tests are written before the corresponding implementation.

The developer uses repeated test execution to guide incremental development.

## 17.2 The famous Red-Green-Refactor cycle

```text
          🔴 RED
       WRITE A TEST
             |
             v
      TEST FAILS AS EXPECTED
             |
             v
          🟢 GREEN
      WRITE SIMPLE CODE
             |
             v
        TESTS PASS
             |
             v
          🔵 REFACTOR
       IMPROVE STRUCTURE
             |
             v
       RUN TESTS AGAIN
             |
             +----------+
             |          |
             +----------+
             BACK TO RED
```

Let's understand each phase.

## 17.3 Red phase 🔴

Write a test for a behaviour that does not exist yet.

The test should fail for the intended reason.

Example:

```python
def test_addition():

    assert add(2, 3) == 5
```

At this point, `add()` has not been implemented.

The test fails because the function is unavailable.

## 17.4 Green phase 🟢

Write the simplest implementation that satisfies the test.

```python
def add(a, b):
    return a + b
```

Run the test again.

It passes.

## 17.5 Refactor phase 🔵

Now improve the implementation while keeping all tests passing.

For a trivial addition function, there may be nothing worth changing.

For larger logic, you might:

- Extract methods.
- Improve naming.
- Remove duplication.
- Simplify conditions.
- Improve responsibilities.

Then run the tests again.

## 17.6 Why does TDD work?

TDD encourages:

- Clear requirements.
- Small development steps.
- Early defect detection.
- Testable design.
- Immediate feedback.
- Continuous validation.

It can also expose design problems before they become deeply embedded in the codebase.

## 17.7 TDD is not the same as testing everything first

TDD is an iterative development practice.

It does not mean writing every possible test for an entire application before implementation begins.

You work in small behaviour-focused cycles.

---

# 18. Complete TDD Example — Bank Account 💳

Let's build a small bank account using TDD.

### Requirement 1

A new account should have an initial balance of zero.

#### Red

```python
def test_new_account_has_zero_balance():

    account = BankAccount()

    assert account.get_balance() == 0
```

The test fails because `BankAccount` does not exist yet.

#### Green

```python
class BankAccount:

    def __init__(self):
        self.balance = 0

    def get_balance(self):
        return self.balance
```

Run the test.

It passes.

### Requirement 2

A deposit should increase the balance.

#### Red

```python
def test_deposit_increases_balance():

    account = BankAccount()

    account.deposit(500)

    assert account.get_balance() == 500
```

#### Green

```python
class BankAccount:

    def __init__(self):
        self.balance = 0

    def deposit(self, amount):
        self.balance += amount

    def get_balance(self):
        return self.balance
```

### Requirement 3

Negative deposits must be rejected.

#### Red

```python
import pytest


def test_negative_deposit_is_rejected():

    account = BankAccount()

    with pytest.raises(ValueError):
        account.deposit(-100)
```

#### Green

```python
class BankAccount:

    def __init__(self):
        self.balance = 0

    def deposit(self, amount):

        if amount <= 0:
            raise ValueError("Deposit must be positive")

        self.balance += amount

    def get_balance(self):
        return self.balance
```

### Refactor

Now we can improve the implementation, add withdrawal behaviour and preserve the tested contracts.

This is TDD in practice.

---

# PART XI — OTHER TEST DESIGN TECHNIQUES

# 19. Decision Table Testing 📊

Some business rules depend on several conditions.

Example: university examination eligibility.

Rules:

- Attendance must be at least 75%.
- Fees must be paid.
- Student registration must be active.

Decision table:

| Attendance | Fees Paid | Active | Eligible |
|---|---|---|---|
| Yes | Yes | Yes | Yes |
| Yes | Yes | No | No |
| Yes | No | Yes | No |
| No | Yes | Yes | No |
| No | No | No | No |

A decision table helps identify combinations of conditions and expected outcomes.

For larger systems, carefully select combinations rather than generating every possible combination without considering risk.

---

# 20. State Transition Testing 🔄

Some objects behave differently depending on their current state.

Example: an order.

```text
       CREATED
          |
          v
        PAID
          |
          v
       SHIPPED
          |
          v
       DELIVERED
```

Possible invalid transitions:

- Delivered → Created.
- Shipped → Paid.
- Cancelled → Shipped.

A state transition test verifies valid and invalid state changes.

Example:

```python
class Order:

    def __init__(self):
        self.status = "CREATED"

    def pay(self):

        if self.status != "CREATED":
            raise ValueError("Invalid transition")

        self.status = "PAID"
```

Tests should verify both successful and rejected transitions.

---

# 21. Property-Based Testing 🎲

Traditional testing uses selected examples.

Property-based testing generates many inputs and verifies general properties.

For example:

```text
For every integer x:
    x + 0 = x
```

Instead of writing only a few examples, a property-based testing framework generates many values.

Python example using Hypothesis:

```python
from hypothesis import given
from hypothesis import strategies as st


@given(st.integers())
def test_add_zero(value):

    assert add(value, 0) == value
```

## 21.1 Useful properties

- Sorting preserves the collection's elements.
- Reversing a sequence twice returns the original sequence.
- Adding zero preserves a numeric value.
- Encoding followed by decoding returns the original supported data.
- A valid balance never becomes negative under the defined account rules.

Property-based testing can discover unusual edge cases that manually selected examples may miss.

The generated input space is still bounded by the strategy, runtime and configuration.

---

# 22. Mutation Testing 🧬

Imagine all your tests pass.

But are they strong enough?

Mutation testing introduces small artificial changes into the program and checks whether tests detect them.

Example:

Original:

```python
def is_eligible(age):
    return age >= 18
```

Mutated:

```python
def is_eligible(age):
    return age > 18
```

If your tests do not detect this difference, you may be missing a boundary test for age 18.

Mutation testing evaluates the fault-detection ability of a test suite.

A surviving mutant indicates that the tests did not detect that particular mutation.

It does not automatically prove the tests are useless; some mutations are equivalent or irrelevant.

---

# PART XII — CODE COVERAGE

# 23. What Is Code Coverage? 📈

Code coverage measures which parts of a program were executed during testing.

Common forms include:

### Statement coverage

Measures whether executable statements were executed.

### Branch coverage

Measures whether decision outcomes were exercised.

### Function coverage

Measures whether functions were called.

### Line coverage

Measures which source lines were executed.

Example:

```python
def check_age(age):

    if age >= 18:
        return "Adult"

    return "Minor"
```

If your test only uses age 20, the adult branch executes.

The minor branch does not.

Branch coverage reveals this missing test path.

## 23.1 Coverage example

```text
TOTAL EXECUTABLE STATEMENTS: 10

EXECUTED: 8
NOT EXECUTED: 2

STATEMENT COVERAGE = 80%
```

## 23.2 Does 100% coverage mean bug-free software?

No.

Consider:

```python
def divide(a, b):
    return a / b
```

A test using:

```python
divide(10, 2)
```

may execute every line.

But it does not test division by zero.

Coverage tells us which code ran, not whether the tests checked every important requirement.

**High coverage is useful evidence, not proof of correctness.**

---

# PART XIII — ASYNCHRONOUS AND CONCURRENT TESTING

# 24. Testing Asynchronous Software ⏳

Modern applications often use:

- Async APIs.
- Background jobs.
- Network requests.
- Database operations.
- Event queues.
- Concurrent tasks.

Testing these systems requires special care.

Example using pytest and asyncio:

```python
import pytest


async def fetch_student():

    return {
        "id": 1,
        "name": "Aman"
    }


@pytest.mark.asyncio
async def test_fetch_student():

    student = await fetch_student()

    assert student["id"] == 1
```

The exact plugin and configuration depend on the pytest and asyncio setup.

## 24.1 Common asynchronous testing problems

- Race conditions.
- Timing assumptions.
- Unawaited coroutines.
- Background task failures.
- Shared mutable state.
- Resource cleanup.
- Nondeterministic execution.

## 24.2 Better approaches

- Await asynchronous operations explicitly.
- Coordinate tasks using events or synchronization primitives.
- Avoid arbitrary sleeps as synchronization.
- Control external dependencies.
- Test cancellation and timeout behaviour.
- Ensure background tasks are cleaned up.

Testing concurrent software is not simply running a function repeatedly.

It requires reasoning about ordering, shared state and synchronization.

---

# PART XIV — MULTI-LANGUAGE TESTING ECOSYSTEM

# 25. Testing Across Programming Languages 🌍

The testing concepts remain similar, but each language has its own ecosystem.

## 25.1 C++20/23 — GoogleTest

Popular tools:

- GoogleTest.
- GoogleMock.
- Catch2.
- CTest.

Example:

```cpp
#include <gtest/gtest.h>

int add(int a, int b) {
    return a + b;
}

TEST(MathTests, AdditionWorks) {

    EXPECT_EQ(add(2, 3), 5);
}
```

Useful concepts:

- Test fixtures.
- Assertions.
- Parameterised tests.
- Mock objects.
- CMake integration.

C++ testing must also consider:

- Object lifetime.
- Undefined behaviour.
- Resource management.
- Memory errors.
- Ownership.
- Exception safety.

## 25.2 Java — JUnit

Popular tools:

- JUnit 5.
- Mockito.
- AssertJ.
- Testcontainers.

Example:

```java
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class MathTest {

    @Test
    void additionWorks() {

        assertEquals(5, add(2, 3));
    }

    int add(int a, int b) {
        return a + b;
    }
}
```

Important concepts:

- `@Test`.
- Assertions.
- Lifecycle annotations.
- Parameterised tests.
- Mocking.
- Maven/Gradle integration.

## 25.3 Python — pytest and unittest

Popular tools:

- pytest.
- unittest.
- unittest.mock.
- Hypothesis.
- Coverage.py.

Example:

```python
def add(a, b):
    return a + b


def test_add():
    assert add(2, 3) == 5
```

Run:

```bash
pytest
```

Useful pytest features:

- Fixtures.
- Parameterisation.
- Exception assertions.
- Markers.
- Plugins.
- Test discovery.

## 25.4 C# — xUnit, NUnit and MSTest

Popular tools:

- xUnit.
- NUnit.
- MSTest.
- Moq.
- NSubstitute.

Example:

```csharp
using Xunit;

public class MathTests
{
    [Fact]
    public void AdditionWorks()
    {
        Assert.Equal(5, Add(2, 3));
    }

    private static int Add(int a, int b)
    {
        return a + b;
    }
}
```

## 25.5 JavaScript and TypeScript

Popular tools:

- Vitest.
- Jest.
- Node.js test runner.
- Testing Library.
- Playwright for end-to-end testing.

Example:

```typescript
import { describe, it, expect } from "vitest";

function add(a: number, b: number): number {
    return a + b;
}

describe("add", () => {

    it("adds two numbers", () => {

        expect(add(2, 3)).toBe(5);
    });
});
```

Testing TypeScript types and testing JavaScript runtime behaviour are different activities.

TypeScript compilation does not replace runtime validation of external data.

## 25.6 Kotlin

Popular tools:

- JUnit 5.
- Kotest.
- MockK.

Example:

```kotlin
import kotlin.test.Test
import kotlin.test.assertEquals

class MathTest {

    @Test
    fun additionWorks() {
        assertEquals(5, 2 + 3)
    }
}
```

## 25.7 Go

Go includes a built-in testing package.

Example:

```go
package mathutil

import "testing"

func Add(a, b int) int {
    return a + b
}

func TestAdd(t *testing.T) {

    result := Add(2, 3)

    if result != 5 {
        t.Fatalf("expected 5, got %d", result)
    }
}
```

Run:

```bash
go test ./...
```

Important features:

- Table-driven tests.
- Benchmarks.
- Fuzz testing.
- Subtests.

## 25.8 Rust

Rust provides built-in test support.

Example:

```rust
fn add(a: i32, b: i32) -> i32 {
    a + b
}

#[cfg(test)]
mod tests {

    use super::*;

    #[test]
    fn addition_works() {

        assert_eq!(add(2, 3), 5);
    }
}
```

Run:

```bash
cargo test
```

Useful features:

- Unit tests.
- Integration tests.
- Documentation tests.
- Property-based testing libraries.
- Benchmarking tools.

## 25.9 Ecosystem comparison

| Language | Main Testing Tools |
|---|---|
| C++ | GoogleTest, GoogleMock, Catch2 |
| Java | JUnit, Mockito |
| Python | pytest, unittest |
| C# | xUnit, NUnit, MSTest |
| JavaScript | Jest, Vitest |
| TypeScript | Vitest, Jest |
| Kotlin | JUnit, Kotest |
| Go | testing, testify |
| Rust | Built-in test framework, nextest |

The best framework depends on project requirements, language version and ecosystem conventions.

---

# PART XV — TESTING OBJECT-ORIENTED DESIGN

# 26. Testing Classes, Inheritance and Polymorphism 🎭

OOP introduces additional testing considerations.

Let's consider an interface for payment processing.

```python
from abc import ABC, abstractmethod


class PaymentProcessor(ABC):

    @abstractmethod
    def process(self, amount):
        pass


class UpiPayment(PaymentProcessor):

    def process(self, amount):
        return f"UPI payment: {amount}"


class CardPayment(PaymentProcessor):

    def process(self, amount):
        return f"Card payment: {amount}"
```

We can test each implementation.

```python
def test_upi_payment():

    processor = UpiPayment()

    result = processor.process(500)

    assert result == "UPI payment: 500"
```

```python
def test_card_payment():

    processor = CardPayment()

    result = processor.process(500)

    assert result == "Card payment: 500"
```

## 26.1 What should OOP tests verify?

- Constructor behaviour.
- Object invariants.
- Public method contracts.
- State transitions.
- Inheritance contracts.
- Polymorphic behaviour.
- Dependency interactions.
- Resource cleanup.
- Exception behaviour.

## 26.2 Avoid testing implementation details unnecessarily

Suppose a class internally uses a list.

You later replace it with a set.

If the public behaviour remains unchanged, most behavioural tests should continue passing.

Tests that depend on private data structures may break unnecessarily.

Prefer testing contracts and observable outcomes.

---

# PART XVI — TESTING AND PROFESSIONAL SOFTWARE QUALITY

# 27. Testing in the Software Development Lifecycle 🔄

Testing is not something that happens only at the end.

It is integrated throughout development.

```text
          REQUIREMENTS
               |
               v
            DESIGN
               |
               v
         IMPLEMENTATION
               |
               v
          UNIT TESTING
               |
               v
        INTEGRATION TESTING
               |
               v
          SYSTEM TESTING
               |
               v
        ACCEPTANCE TESTING
               |
               v
            RELEASE
               |
               v
           MONITORING
```

Testing can occur at every stage.

For example:

- Requirements reviews validate testability.
- Design reviews identify risky interfaces.
- Unit tests verify small behaviours.
- Integration tests verify connections.
- Acceptance tests verify stakeholder needs.
- Production monitoring detects unexpected behaviour.

---

# 28. Testing in Git and GitHub Workflows 🐙

Professional software teams often run automated tests when developers push changes or open pull requests.

A typical workflow:

```text
       DEVELOPER PUSHES CODE
                 |
                 v
          GITHUB WORKFLOW
                 |
          +------+------+
          |      |      |
          v      v      v
        BUILD  TESTS  LINT
          |      |      |
          +------+------+
                 |
                 v
          QUALITY RESULTS
                 |
          +------+------+
          |             |
          v             v
         PASS          FAIL
          |             |
          v             v
      REVIEWABLE      FIX CODE
       CHANGE            |
          |              |
          +--------------+
```

A simple GitHub Actions workflow for Python might look like:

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
          pip install pytest
          pip install -e .

      - name: Run tests
        run: pytest
```

This is a basic example.

A real project should pin or manage dependencies appropriately, use a supported Python version, and adapt installation commands to its packaging setup.

---

# PART XVII — TESTING STRATEGY AND QUALITY

# 29. How Many Tests Should We Write? 🤔

There is no universal number.

A small utility may need only a few tests.

A payment or authentication system may require extensive coverage of normal, invalid, security-sensitive and failure scenarios.

The important question is not:

"How many tests do we have?"

It is:

"Do our tests provide sufficient evidence for the risks and requirements of this system?"

## 29.1 Test prioritisation

Prioritise testing for:

- Financial calculations.
- Authentication.
- Authorisation.
- Data persistence.
- User-critical workflows.
- External integrations.
- Complex business rules.
- Security-sensitive operations.
- High-change components.

## 29.2 Risk-based testing

A simple conceptual model:

```text
TEST PRIORITY =
IMPACT OF FAILURE × LIKELIHOOD OF FAILURE
```

This is a prioritisation heuristic.

A high-impact authentication failure deserves more attention than a minor visual formatting issue.

## 29.3 Test pyramid versus test trophy

The testing pyramid is a useful model for understanding test levels.

Some development communities also use the testing trophy, which places emphasis on integration tests and static analysis.

These models are not contradictory laws.

They reflect different project architectures and testing strategies.

Choose a distribution based on the application's boundaries and risks.

---

# PART XVIII — PRACTICAL LABORATORY

# 30. Twelve Unit Testing Labs 🧪

Complete these exercises in increasing difficulty.

## Lab 01 — First Unit Test

**Objective:** Understand the testing framework.

Tasks:

- Create a small calculator.
- Write addition tests.
- Write subtraction tests.
- Write multiplication tests.
- Execute the test suite.
- Interpret pass/fail output.

Deliverable:

`LAB-43-01-FIRST-UNIT-TEST/`

## Lab 02 — Assertions

**Objective:** Understand test assertions.

Tasks:

- Test equality.
- Test inequality.
- Test Boolean values.
- Test null values.
- Test exceptions.
- Test collection membership.

Deliverable:

`LAB-43-02-ASSERTIONS/`

## Lab 03 — Testing an OOP Class

**Objective:** Test object behaviour.

Tasks:

- Implement a bank account.
- Test constructors.
- Test deposits.
- Test withdrawals.
- Test invalid operations.
- Test balance invariants.

Deliverable:

`LAB-43-03-OOP-UNIT-TESTING/`

## Lab 04 — Boundary-Value Analysis

**Objective:** Identify edge cases.

Tasks:

- Build an age validator.
- Test minimum values.
- Test maximum values.
- Test values just outside the boundaries.
- Test invalid input types.

Deliverable:

`LAB-43-04-BOUNDARY-TESTING/`

## Lab 05 — Equivalence Partitioning

**Objective:** Group inputs by expected behaviour.

Tasks:

- Design valid and invalid partitions.
- Select representative values.
- Write parameterised tests.
- Explain test selection.

Deliverable:

`LAB-43-05-EQUIVALENCE-PARTITIONING/`

## Lab 06 — Test Fixtures and Isolation

**Objective:** Build independent tests.

Tasks:

- Create reusable fixtures.
- Prepare test objects.
- Use temporary files.
- Reset shared state.
- Demonstrate test-order independence.

Deliverable:

`LAB-43-06-FIXTURES-AND-ISOLATION/`

## Lab 07 — Test Doubles

**Objective:** Control dependencies.

Tasks:

- Create a dummy.
- Implement a stub.
- Build a fake repository.
- Create a mock.
- Use a spy.
- Compare their purposes.

Deliverable:

`LAB-43-07-TEST-DOUBLES/`

## Lab 08 — Parameterised Testing

**Objective:** Test multiple data sets efficiently.

Tasks:

- Write parameterised calculator tests.
- Test validation rules.
- Test multiple account operations.
- Group related cases.

Deliverable:

`LAB-43-08-PARAMETERISED-TESTS/`

## Lab 09 — Test-Driven Development

**Objective:** Practise Red-Green-Refactor.

Tasks:

- Write a failing test.
- Implement the simplest solution.
- Make the test pass.
- Refactor the implementation.
- Preserve the passing test suite.
- Record the cycle.

Deliverable:

`LAB-43-09-TDD/`

## Lab 10 — Property-Based Testing

**Objective:** Verify general properties.

Tasks:

- Test mathematical identities.
- Test sorting properties.
- Test data transformations.
- Generate random valid inputs.
- Investigate discovered failures.

Deliverable:

`LAB-43-10-PROPERTY-TESTING/`

## Lab 11 — Mutation Testing and Coverage

**Objective:** Evaluate test quality.

Tasks:

- Measure line coverage.
- Measure branch coverage.
- Introduce deliberate mutations.
- Observe surviving mutants.
- Improve weak tests.

Deliverable:

`LAB-43-11-COVERAGE-AND-MUTATION/`

## Lab 12 — Multi-Language Testing

**Objective:** Compare testing ecosystems.

Implement a common calculator and bank account test suite in:

- C++20/23.
- Java.
- Python.
- C#.
- TypeScript.
- Go.
- Rust.

Compare:

- Assertions.
- Test fixtures.
- Mocking.
- Parameterisation.
- Exception testing.
- Test discovery.
- Build integration.

Deliverable:

`LAB-43-12-MULTI-LANGUAGE-TESTING/`

---

# PART XIX — INTERNSHIP ASSIGNMENT

# 31. Assignment — University Management Testing Framework 🏫

**Assignment ID:** `STAGE-VIII-M43-A01`  
**Difficulty:** Intermediate → Advanced  
**Training Progression:** L2 → L3

## 31.1 Problem statement

Build a testing framework for a University Management System.

The system should support:

- Student registration.
- Faculty management.
- Course management.
- Course enrolment.
- Fee calculation.
- Payment processing.
- Examination results.
- Notification delivery.

Your responsibility is to create a meaningful automated test strategy.

## 31.2 Required test coverage

### Student module

- Valid registration.
- Duplicate registration.
- Invalid email.
- Missing information.
- Student lookup.

### Course module

- Course creation.
- Duplicate course code.
- Enrolment.
- Invalid enrolment.
- Capacity restrictions.

### Payment module

- Valid payment.
- Invalid amount.
- Payment failure.
- Duplicate payment attempt.
- Refund behaviour.

### Examination module

- Valid marks.
- Invalid marks.
- Grade calculation.
- Empty results.
- Boundary conditions.

### Notification module

- Successful delivery simulation.
- Provider failure.
- Retry behaviour.
- Invalid recipient.

## 31.3 Required test levels

- Unit testing.
- Integration testing.
- Regression testing.
- Selected end-to-end tests.

## 31.4 Suggested repository structure

```text
STAGE-VIII-M43-A01/
│
├── README.md
│
├── docs/
│   ├── PROJECT_REQUIREMENTS.md
│   ├── TEST_STRATEGY.md
│   ├── TEST_PLAN.md
│   ├── TEST_CASES.md
│   ├── TEST_DATA.md
│   ├── COVERAGE_REPORT.md
│   ├── DEFECT_REPORT.md
│   ├── TDD_EVIDENCE.md
│   ├── AUTOMATION_REPORT.md
│   └── FINAL_TEST_REPORT.md
│
├── src/
│   ├── student/
│   ├── course/
│   ├── payment/
│   ├── examination/
│   └── notification/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── system/
│   └── end_to_end/
│
└── .github/
    └── workflows/
        └── tests.yml
```

## 31.5 Required evidence

- Working automated tests.
- Test case documentation.
- Boundary-value tests.
- Exception tests.
- Test fixture examples.
- Test-double examples.
- TDD implementation history.
- Coverage report.
- Defect reports.
- Git commit history.
- CI execution results.

---

# PART XX — ADVANCED ENGINEERING CHALLENGE

# 32. Challenge — DHritii Companion OS Testing Architecture 🤖

**Challenge ID:** `STAGE-VIII-M43-C01`  
**Difficulty:** Advanced

Design a testing strategy for a modular AI operating system.

Potential components include:

- AI model orchestration.
- Semantic memory.
- Retrieval and ranking.
- Authentication.
- Storage.
- Voice processing.
- Notifications.
- Tool execution.
- Background agents.
- Plugin integrations.
- API services.

## 32.1 Objective

Build a testing strategy that verifies individual component behaviour and the interactions between components.

## 32.2 Testing priorities

### AI orchestration

- Correct request routing.
- Invalid model configuration.
- Timeout behaviour.
- Provider failure.
- Response validation.

### Memory subsystem

- Save and retrieve.
- Missing records.
- Duplicate records.
- Metadata validation.
- Persistence behaviour.

### Retrieval subsystem

- Query validation.
- Empty result handling.
- Ranking behaviour.
- Invalid embedding data.
- Filtering rules.

### Authentication

- Valid credentials.
- Invalid credentials.
- Expired sessions.
- Authorisation boundaries.
- Recovery flow validation.

### Tool execution

- Valid tool requests.
- Invalid arguments.
- Permission rejection.
- Execution timeout.
- Failure handling.

### Background agents

- Task creation.
- Task completion.
- Cancellation.
- Retry behaviour.
- Duplicate execution prevention.

## 32.3 Testing architecture

```text
                  DHritii System
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       AI CORE        MEMORY        SECURITY
          |             |             |
          v             v             v
       UNIT TESTS    UNIT TESTS    UNIT TESTS
          |             |             |
          +-------------+-------------+
                        |
                        v
                INTEGRATION TESTS
                        |
                        v
                 SYSTEM TESTS
                        |
                        v
                ACCEPTANCE TESTS
                        |
                        v
                 CI VALIDATION
```

## 32.4 Required deliverables

```text
STAGE-VIII-M43-C01/
│
├── README.md
│
├── docs/
│   ├── TESTING_ARCHITECTURE.md
│   ├── UNIT_TEST_STRATEGY.md
│   ├── INTEGRATION_TEST_STRATEGY.md
│   ├── SECURITY_TEST_PLAN.md
│   ├── AI_EVALUATION_STRATEGY.md
│   ├── TEST_DATA_POLICY.md
│   ├── MOCKING_STRATEGY.md
│   ├── FAILURE_SCENARIOS.md
│   ├── COVERAGE_POLICY.md
│   ├── CI_TEST_PIPELINE.md
│   └── FINAL_QUALITY_REPORT.md
│
├── tests/
│
└── reports/
```

## 32.5 Important AI testing distinction

Traditional unit tests verify deterministic software behaviour.

AI-generated outputs may be nondeterministic or vary across models, prompts and runtime configurations.

Therefore, AI systems may also need:

- Evaluation datasets.
- Quality metrics.
- Human evaluation.
- Safety evaluations.
- Regression benchmarks.
- Prompt and model version tracking.
- Statistical acceptance criteria.

A single exact-string assertion is not always suitable for evaluating a generative AI response.

---

# PART XXI — PROFESSIONAL TESTING WORKFLOW

# 33. How to Work Like a Software Testing Intern 🤝

When receiving a testing task, follow this sequence.

### Step 1 — Understand the requirement 📖

Identify the behaviour that needs verification.

### Step 2 — Define test scenarios 🎯

List the important normal, boundary and failure conditions.

### Step 3 — Design test cases 📝

Specify inputs, preconditions and expected outcomes.

### Step 4 — Prepare test data 🧰

Create deterministic and isolated test data.

### Step 5 — Implement automated tests 💻

Use the appropriate testing framework.

### Step 6 — Execute tests ▶️

Run the tests and inspect results.

### Step 7 — Investigate failures 🔍

Determine whether the failure indicates a defect, incorrect expectation or test setup problem.

### Step 8 — Report defects 🐛

Record reproduction steps, expected behaviour and actual behaviour.

### Step 9 — Validate fixes 🔧

Run regression tests and relevant integration tests.

### Step 10 — Integrate into CI/CD 🚀

Ensure tests run automatically for relevant changes.

---

# PART XXII — COMMON TESTING MISTAKES

# 34. Mistakes That Make Test Suites Weak 🚨

| Mistake | Why It Is Dangerous | Better Approach |
|---|---|---|
| Testing only normal inputs | Misses edge cases | Test boundaries and failures |
| Testing private implementation details excessively | Makes tests fragile | Prefer observable behaviour |
| Sharing mutable state | Causes order-dependent tests | Isolate test data |
| Calling real external services in every unit test | Makes tests slow and unreliable | Use suitable test doubles |
| Writing assertions that prove nothing | Creates false confidence | Assert meaningful outcomes |
| Ignoring exception paths | Leaves failure behaviour unverified | Test error conditions |
| Overusing mocks | Tests implementation rather than behaviour | Mock only relevant boundaries |
| Depending on arbitrary sleeps | Creates flaky asynchronous tests | Use explicit synchronization |
| Treating coverage as correctness | High coverage can still miss defects | Assess test quality |
| Ignoring integration testing | Component interactions remain unverified | Test real boundaries |
| Writing all tests after development | Misses some design feedback | Use TDD where appropriate |
| Testing only through the UI | Makes feedback slow and expensive | Add focused lower-level tests |
| Ignoring test maintenance | Old tests become unreliable | Keep tests readable and relevant |
| Testing nondeterministic AI output with exact strings | Produces fragile evaluations | Use suitable evaluation criteria |

---

# PART XXIII — INTERVIEW PREPARATION

# 35. Unit Testing and TDD Interview Questions 🎤

### Q1. What is software testing?

Software testing evaluates software to determine whether it satisfies requirements and behaves as expected.

### Q2. What is unit testing?

Testing a small isolated unit of software.

### Q3. What is an assertion?

A check that verifies whether an expected condition is true.

### Q4. What is a test case?

A defined set of conditions, inputs, actions and expected results.

### Q5. What is a test suite?

A collection of related test cases.

### Q6. What is the AAA pattern?

Arrange, Act and Assert.

### Q7. What is a test fixture?

Reusable setup and cleanup infrastructure for tests.

### Q8. What is test isolation?

Ensuring tests do not depend on uncontrolled shared state or execution order.

### Q9. What is a mock?

A test double configured to verify expected interactions.

### Q10. What is a stub?

A test double that returns predetermined responses.

### Q11. What is a fake?

A simplified working implementation used instead of a real dependency.

### Q12. What is parameterised testing?

Executing the same test logic with multiple data sets.

### Q13. What is equivalence partitioning?

Dividing input data into groups expected to behave similarly.

### Q14. What is boundary-value analysis?

Testing values near the edges of valid and invalid input ranges.

### Q15. What is TDD?

A development approach where tests are written before the corresponding implementation.

### Q16. Explain Red-Green-Refactor.

Write a failing test, implement the simplest solution that passes, then improve the code while keeping tests passing.

### Q17. What is regression testing?

Verifying that existing functionality remains correct after changes.

### Q18. What is code coverage?

A measure of which portions of code are executed by tests.

### Q19. Does 100% coverage guarantee correctness?

No. It does not prove that all important behaviours, requirements and input combinations are correctly tested.

### Q20. What is mutation testing?

A technique that introduces artificial code changes to evaluate whether tests detect them.

### Q21. What is property-based testing?

Testing general properties over many generated inputs.

### Q22. What is integration testing?

Testing interactions between multiple components.

### Q23. What is an end-to-end test?

Testing a complete user-facing workflow through the relevant application layers.

### Q24. Why should unit tests be fast?

Fast tests provide rapid feedback and encourage frequent execution.

### Q25. Why is mocking useful?

It helps isolate a component from dependencies whose behaviour should be controlled during a particular test.

### Q26. Can excessive mocking be harmful?

Yes. It can make tests depend heavily on implementation details and provide little evidence about real component interactions.

### Q27. What is a flaky test?

A test that produces inconsistent results without a relevant change to the code or intended test conditions.

### Q28. What is risk-based testing?

Prioritising tests according to the likelihood and impact of failures.

### Q29. What is the difference between verification and validation?

Verification checks conformance to specifications; validation checks whether the product meets intended user needs.

### Q30. Why is testing important in CI/CD?

It provides automated feedback and helps prevent defective changes from progressing through the delivery pipeline.

---

# PART XXIV — KNOWLEDGE CHECK

# 36. Test Your Understanding 🧠

## Section A — Fundamentals

1. Define software testing.
2. Explain why testing is necessary.
3. Differentiate verification and validation.
4. What is a test scenario?
5. What is a test case?
6. What is a test suite?
7. Explain the AAA pattern.

## Section B — Testing Levels

8. What is unit testing?
9. What is integration testing?
10. What is system testing?
11. What is end-to-end testing?
12. Explain the testing pyramid.
13. Why are unit tests generally faster than end-to-end tests?

## Section C — Test Design

14. What is boundary-value analysis?
15. What is equivalence partitioning?
16. What are normal inputs?
17. What are exceptional inputs?
18. Explain decision table testing.
19. What is state transition testing?

## Section D — Test Infrastructure

20. What is a test fixture?
21. Explain setup and teardown.
22. What is test isolation?
23. Explain dummy, stub, fake, mock and spy.
24. What is parameterised testing?

## Section E — TDD

25. Define Test-Driven Development.
26. Explain Red-Green-Refactor.
27. Why should the first test fail?
28. Why should refactoring happen after tests pass?
29. Is TDD the same as writing every possible test before implementation?

## Section F — Advanced Testing

30. What is property-based testing?
31. What is mutation testing?
32. Explain statement and branch coverage.
33. Does 100% coverage prove software is defect-free?
34. What makes a test flaky?
35. What special considerations apply to asynchronous testing?

## Section G — Professional Testing

36. What is risk-based testing?
37. Why is testing integrated into CI/CD?
38. How should a defect be reported?
39. Why is integration testing necessary even when unit tests pass?
40. How should AI-generated outputs be evaluated?

---

# PART XXV — MASTERY TRACKER

# 37. Module 43 Progress Dashboard 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Testing Fundamentals | Not started | Understood | Explained concepts | Applied in projects | Designed strategy | Mastered |
| Unit Testing | Not started | Understood | Wrote basic tests | Tested complex components | Designed robust suites | Mastered |
| Assertions | Not started | Understood | Used assertions | Tested edge cases | Designed expressive assertions | Mastered |
| Test Fixtures | Not started | Understood | Used fixtures | Managed isolation | Designed reusable test infrastructure | Mastered |
| Test Doubles | Not started | Understood | Used stubs and mocks | Applied appropriate doubles | Designed dependency test strategies | Mastered |
| Test Design | Not started | Understood | Applied boundary tests | Used advanced techniques | Designed risk-based test suites | Mastered |
| TDD | Not started | Understood | Completed basic cycles | Used TDD independently | Applied TDD in larger components | Mastered |
| Multi-Language Testing | Not started | Understood | Wrote tests in two languages | Compared multiple ecosystems | Built polyglot testing strategy | Mastered |
| Test Automation | Not started | Understood | Ran automated tests | Integrated CI | Managed quality gates | Mastered |
| Professional QA | Not started | Understood | Reported defects | Reviewed test evidence | Owned testing strategy | Mastered |

---

# PART XXVI — MODULE COMPLETION CRITERIA

# 38. Technical Completion Checklist 🏆

- [ ] Understand software testing.
- [ ] Differentiate verification and validation.
- [ ] Understand test cases and test suites.
- [ ] Apply the AAA pattern.
- [ ] Understand testing levels.
- [ ] Write unit tests for functions.
- [ ] Write unit tests for OOP classes.
- [ ] Use assertions.
- [ ] Test exceptions.
- [ ] Apply boundary-value analysis.
- [ ] Apply equivalence partitioning.
- [ ] Use test fixtures.
- [ ] Understand test isolation.
- [ ] Use dummy, stub, fake, mock and spy.
- [ ] Write parameterised tests.
- [ ] Apply TDD.
- [ ] Understand Red-Green-Refactor.
- [ ] Understand property-based testing.
- [ ] Understand mutation testing.
- [ ] Interpret code coverage.
- [ ] Understand asynchronous testing.
- [ ] Write tests in multiple languages.
- [ ] Integrate tests into CI workflows.

# 39. Professional Completion Checklist 🤝

- [ ] Analyse requirements.
- [ ] Create a test strategy.
- [ ] Design test scenarios.
- [ ] Prepare test data.
- [ ] Write automated tests.
- [ ] Record actual results.
- [ ] Report defects.
- [ ] Validate defect fixes.
- [ ] Create regression suites.
- [ ] Review test coverage.
- [ ] Integrate automated tests into GitHub Actions.
- [ ] Submit a testing pull request.
- [ ] Complete the internship assignment.
- [ ] Complete the advanced challenge.
- [ ] Present a final test report.

---

# PART XXVII — RECOMMENDED LEARNING RESOURCES

# 40. Official Documentation and Learning Resources 📚

### Python

- pytest: https://docs.pytest.org/
- Python unittest: https://docs.python.org/3/library/unittest.html
- Hypothesis: https://hypothesis.readthedocs.io/

### C++

- GoogleTest: https://google.github.io/googletest/
- Catch2: https://catch2-temp.readthedocs.io/

### Java

- JUnit 5: https://junit.org/junit5/docs/current/user-guide/
- Mockito: https://site.mockito.org/

### C#

- xUnit: https://xunit.net/
- NUnit: https://nunit.org/

### JavaScript and TypeScript

- Vitest: https://vitest.dev/
- Jest: https://jestjs.io/
- Node.js Test Runner: https://nodejs.org/api/test.html

### Go

- Go Testing: https://pkg.go.dev/testing

### Rust

- Rust Book — Writing Automated Tests: https://doc.rust-lang.org/book/ch11-00-testing.html

### General Testing

- ISTQB: https://www.istqb.org/
- Google Testing Blog: https://testing.googleblog.com/

---

# PART XXVIII — FINAL MENTAL MODEL

# 41. The Software Testing Machine 🧠⚙️

Let's connect the entire module.

Imagine software development as manufacturing a complex machine.

You cannot simply assemble it and assume everything works.

You need inspection, measurement and controlled experiments.

Software testing provides that engineering discipline.

```text
                 REQUIREMENTS
                      |
                      v
                 TEST DESIGN
                      |
                      v
                TEST EXECUTION
                      |
                      v
               RESULT ASSERTIONS
                      |
                      v
               DEFECT INVESTIGATION
                      |
                      v
               IMPLEMENTATION FIX
                      |
                      v
               REGRESSION TESTING
                      |
                      v
               QUALITY VALIDATION
                      |
                      v
                SOFTWARE DELIVERY
```

### Remember these concepts

**Software Testing:** Evaluate software against expected behaviour. 🔍

**Unit Testing:** Verify small isolated units. 🧪

**Assertions:** Check expected conditions. ✅

**Fixtures:** Prepare reusable test environments. 🧰

**Test Doubles:** Control external dependencies during tests. 🎭

**Boundary Testing:** Check values near input limits. 📏

**TDD:** Write tests before the corresponding implementation. 🔴🟢🔵

**Regression Testing:** Protect previously working behaviour. 🔄

**Code Coverage:** Measure which code was executed. 📊

**CI Testing:** Execute automated checks during software integration. 🚀

---

# 42. Twelve Golden Rules of Professional Testing 🏆

1. 🧠 Understand the requirement before writing the test.
2. 🎯 Test observable behaviour.
3. 🧪 Test normal, boundary and exceptional inputs.
4. 🔍 Keep tests focused and understandable.
5. 🧼 Isolate test state.
6. 🎭 Use test doubles only where they provide value.
7. 🔴 Write a failing test first when following TDD.
8. 🟢 Implement the simplest behaviour that passes.
9. 🔵 Refactor while keeping tests green.
10. 📊 Never confuse coverage with correctness.
11. 🤝 Test component interactions, not just individual units.
12. 🚀 Automate repeatable quality checks.

---

# 43. Stage VIII — Production Engineering 🏭

We have now completed the documentation for the first module of Stage VIII.

| Module | Title | Core Outcome |
|---|---|---|
| 43 | Unit Testing and Test-Driven Development | Verify individual behaviours and develop through tests |
| 44 | Integration Testing, Debugging and Static Analysis | Validate component interactions and diagnose defects |
| 45 | Git, GitHub, Code Reviews and Collaborative Development | Work professionally with collaborative version control |
| 46 | Build Systems, CI/CD and Software Delivery | Automate building, testing and releasing software |
| 47 | Production-Grade OOP Application Development | Build complete production-style applications |
| 48 | OOP Engineering Projects and Capstone | Demonstrate complete software engineering mastery |

### Module 43 status

| Component | Status |
|---|---|
| Module documentation | Completed |
| Technical concepts | Covered |
| Multi-language comparisons | Covered |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced challenge | Defined |
| Practical implementation | Pending |
| Test evidence | Pending |
| Mastery | Pending |

Remember: reading about testing does not make a program tested.

You must actually write and execute the tests.

---

# 44. Next Module Preview — Module 44 🔍

## Integration Testing, Debugging and Static Analysis

In Module 44, we will move beyond testing isolated units.

We will explore:

- How multiple components interact.
- Integration testing strategies.
- Database and API testing.
- Debugging fundamentals.
- Breakpoints and call stacks.
- Watch expressions.
- Logging and tracing.
- Exception diagnosis.
- Memory and resource debugging.
- Static analysis.
- Dynamic analysis.
- Sanitizers.
- Race-condition investigation.
- Security-oriented analysis.
- Professional defect investigation workflows.

**Final takeaway:** Good developers write code that works; professional engineers build systems that can demonstrate why it works and detect when it stops working. 🧪💻✨
