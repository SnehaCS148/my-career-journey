# 🐍 Chapter 31 — Testing & Test Automation

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** Professional Python Development  
> **Chapter:** 31 of 42  
> **Level:** Beginner → Intermediate → Professional  
> **Focus:** Software Testing, Unit Testing, Integration Testing, pytest, Assertions, Fixtures, Mocking, Test Coverage and Continuous Integration

---

# 🎯 1. Chapter Mission — Code Correct Hai, Proof Kahan Hai?

Yaar, imagine karo tumne ek Student Management System develop kiya. 💻

Application mein registration, login, marks calculation aur result generation features hain.

Tumne manually application run ki aur sab kuch working laga. 😎

Lekin production mein ek student ke marks calculate karte waqt incorrect result generate ho gaya. 😭

Ab Director sahab pooch rahe hain:

- Kya calculation function test kiya tha?
- Kya zero marks ka test case tha?
- Kya maximum marks test kiye the?
- Kya invalid input test kiya tha?
- Kya database integration verify ki thi?
- Kya latest code changes ke baad previous features dobara test kiye the?

Yahi hai software testing ki importance! 🔥

**Software Testing is the process of evaluating software to identify defects and verify that it satisfies specified requirements.**

Testing ka objective sirf bugs find karna nahi, balki software quality aur expected behaviour par confidence build karna bhi hai.

## 📌 Learning Outcomes

Chapter complete karne ke baad tum:

- Software testing ka purpose explain kar paoge.
- Manual aur automated testing differentiate kar paoge.
- Unit, integration, system aur acceptance testing samajh paoge.
- Test cases aur test scenarios design kar paoge.
- Python `assert` statement use kar paoge.
- `unittest` framework understand kar paoge.
- `pytest` install aur operate kar paoge.
- Fixtures aur parametrized tests likh paoge.
- Mocking aur test isolation understand kar paoge.
- Test coverage measure kar paoge.
- Regression testing perform kar paoge.
- Continuous Integration mein automated tests execute kar paoge. 🚀

---

# 🧠 2. Software Testing Kya Hai?

Software testing ek systematic process hai jisme application ke behaviour ko verify aur validate kiya jata hai.

Simple language mein:

Hum application ko different inputs aur situations provide karte hain aur verify karte hain ki output expected hai ya nahi. 🧪

### Example

Ek function student ke marks ke basis par grade calculate karta hai.

```python
def calculate_grade(marks):

    if marks >= 90:
        return "A"

    elif marks >= 75:
        return "B"

    elif marks >= 60:
        return "C"

    else:
        return "D"
```

Ab manually ek input check karte hain:

```python
print(calculate_grade(95))
```

Output:

```text
A
```

Lekin kya sirf ek input test karna sufficient hai? 😂

Bilkul nahi!

Humein different conditions test karni hongi.

| Input | Expected Output |
|---:|---|
| 95 | A |
| 80 | B |
| 65 | C |
| 45 | D |
| 90 | A |
| 75 | B |
| 60 | C |

Testing humein verify karne mein help karti hai ki function multiple scenarios mein expected behaviour show karta hai.

### Testing vs Debugging

| Testing | Debugging |
|---|---|
| Defects detect karne mein help | Defects investigate aur correct karna |
| Expected behaviour verify karta hai | Failure ka root cause identify karta hai |
| Test cases execute karta hai | Code execution inspect karta hai |
| Quality confidence build karta hai | Defect resolution support karta hai |

**Remember:** Testing bug discover kar sakti hai; debugging us bug ko investigate karne mein help karti hai. 🔍

---

# 🏗️ 3. Why Is Software Testing Important?

Imagine karo ek banking application mein account balance calculation incorrect ho jaye. 🏦

Ya ek healthcare application mein incorrect patient record display ho.

Ya ek Android operating system update ke baad Wi-Fi functionality break ho jaye.

Software defects ka impact sirf screen par error show hone tak limited nahi hota.

### Major Reasons

1. **Correctness:** Expected output verify karna.
2. **Reliability:** Different conditions mein consistent behaviour.
3. **Security:** Vulnerabilities aur unsafe behaviour identify karna.
4. **Maintainability:** Changes ke baad existing behaviour verify karna.
5. **Performance:** Performance requirements evaluate karna.
6. **User Experience:** Application ko predictable banana.
7. **Regression Prevention:** Previously working functionality protect karna.

### Software Testing Lifecycle

```text
       REQUIREMENTS
            |
            v
       TEST PLANNING
            |
            v
       TEST DESIGN
            |
            v
       TEST EXECUTION
            |
            v
      RESULT ANALYSIS
            |
       -------------
       |           |
       v           v
      PASS        FAIL
       |           |
       v           v
   VERIFIED     DEBUGGING
                   |
                   v
                FIX BUG
                   |
                   v
               RETESTING
```

### Engineering Reality

100% defect-free software guarantee karna generally realistic nahi hai.

Testing risk reduce karti hai aur software quality par confidence improve karti hai. ❤️

---

# 🧪 4. Types of Software Testing

Software testing ke multiple levels aur approaches hote hain.

Ab inhe systematically samajhte hain. 🚀

## 4.1 Unit Testing

Unit testing mein application ke smallest independently testable components ko verify kiya jata hai.

Python mein usually individual functions, methods ya classes test kiye jaate hain.

### Example

```python
def add(a, b):
    return a + b
```

Test:

```python
assert add(2, 3) == 5
```

Yahan sirf `add()` function test ho raha hai.

### Characteristics

- Small scope.
- Fast execution.
- Usually external dependencies isolated.
- Failures identify karna comparatively easy.

**Example:** Calculator function, password validation function, price calculation function.

---

## 4.2 Integration Testing

Integration testing multiple components ke interaction ko verify karti hai.

Suppose application mein:

```text
USER SERVICE
     |
     v
DATABASE SERVICE
     |
     v
DATABASE
```

Unit testing individual services verify kar sakti hai.

Integration testing verify karegi ki user service correctly database service ke saath interact kar rahi hai ya nahi.

### Example Scenario

- User registration request.
- Password hashing.
- Database insertion.
- User record retrieval.

Yeh components milkar expected workflow perform karte hain ya nahi, integration testing verify karegi.

---

## 4.3 System Testing

System testing complete integrated application ko evaluate karti hai.

Example:

Ek e-commerce application mein:

```text
LOGIN
  |
  v
PRODUCT SEARCH
  |
  v
ADD TO CART
  |
  v
CHECKOUT
  |
  v
PAYMENT
  |
  v
ORDER CONFIRMATION
```

Complete workflow expected behaviour show karta hai ya nahi, system testing verify karti hai.

---

## 4.4 Acceptance Testing

Acceptance testing verify karti hai ki software specified business requirements aur user expectations satisfy karta hai ya nahi.

Example:

Client requirement:

"User successful payment ke baad order confirmation receive kare."

Acceptance test verify karega ki complete workflow requirement satisfy karta hai.

---

## 4.5 Regression Testing

Yeh extremely important hai! 🔥

Suppose tumne payment module mein ek bug fix kiya.

Lekin us change ki wajah se discount calculation break ho gayi.

Regression testing check karti hai ki recent code changes ne previously working functionality ko unintentionally break toh nahi kiya.

### Example

Before update:

```text
Login: PASS
Payment: PASS
Discount: PASS
```

After update:

```text
Login: PASS
Payment: PASS
Discount: FAIL
```

Regression testing ne issue identify kar diya.

### Comparison Table

| Testing Type | Main Objective |
|---|---|
| Unit | Individual components |
| Integration | Component interactions |
| System | Complete application |
| Acceptance | Business requirements |
| Regression | Existing functionality after changes |

---

# 🧭 5. Black-Box and White-Box Testing

Testing ko implementation knowledge ke basis par bhi classify kiya ja sakta hai.

## 5.1 Black-Box Testing

Tester internal implementation ko inspect kiye bina input aur output behaviour verify karta hai.

Example:

```text
Input: 10 + 20
Expected Output: 30
```

Tester ko internally function kaise implement hua hai, yeh jaanana necessary nahi hai.

### Focus

- Input values.
- Expected output.
- Requirements.
- User-visible behaviour.

## 5.2 White-Box Testing

Tester internal code structure aur execution paths ko consider karta hai.

Example:

```python
def check_age(age):

    if age >= 18:
        return "Eligible"

    return "Not Eligible"
```

White-box testing mein dono branches test ki ja sakti hain.

```python
assert check_age(20) == "Eligible"
assert check_age(15) == "Not Eligible"
```

## Comparison

| Black-Box | White-Box |
|---|---|
| Internal implementation required nahi | Internal code knowledge useful |
| Inputs and outputs focus | Logic and execution paths focus |
| Requirement-oriented | Code-oriented |
| Functional behaviour | Internal structure |

**Important:** Black-box aur white-box testing complementary approaches hain. Ek doosre ka replacement nahi. 🧠

---

# 📋 6. Test Case and Test Scenario

Ab professional testing documentation samajhte hain.

### Test Scenario

Test scenario ek high-level situation describe karta hai jo verify karni hai.

Example:

"Verify student login functionality."

### Test Case

Test case detailed instructions, inputs, expected results aur execution conditions define karta hai.

Example:

| Field | Details |
|---|---|
| Test Case ID | TC-001 |
| Scenario | Valid student login |
| Input | Valid username and password |
| Expected Result | Login successful |
| Actual Result | Login successful |
| Status | PASS |

### Invalid Login Test

| Field | Details |
|---|---|
| Test Case ID | TC-002 |
| Scenario | Invalid password |
| Input | Correct username, wrong password |
| Expected Result | Login rejected |
| Actual Result | Login rejected |
| Status | PASS |

### Components of a Test Case

1. Test Case ID.
2. Test Objective.
3. Preconditions.
4. Input Data.
5. Execution Steps.
6. Expected Result.
7. Actual Result.
8. Status.

### Why Test Cases Matter?

Test cases testing ko repeatable aur measurable banate hain.

Agar same bug future mein return kare, existing test case use karke verify kar sakte ho. 🔍

---

# 🎯 7. Test Data and Boundary Value Analysis

Yaar, ek important testing technique samjho! 😎

Suppose application valid marks range accept karti hai:

```text
0 to 100
```

Kya sirf 50 test karna sufficient hai?

Nahi!

Boundary values test karna important hai.

### Boundary Values

```text
-1
 0
 1
99
100
101
```

In values se boundary behaviour verify kiya ja sakta hai.

### Boundary Value Analysis

Boundary Value Analysis ek test design technique hai jisme input range ke boundaries aur unke nearby values test kiye jaate hain.

### Example

```python
def validate_marks(marks):

    if not 0 <= marks <= 100:
        raise ValueError("Marks must be between 0 and 100")

    return True
```

Tests:

```python
assert validate_marks(0) is True
assert validate_marks(100) is True
assert validate_marks(50) is True
```

Invalid values:

```python
validate_marks(-1)
validate_marks(101)
```

Dono `ValueError` raise karenge.

### Other Important Test Categories

- Normal values.
- Boundary values.
- Invalid values.
- Empty values.
- Duplicate values.
- Very large values.
- Unexpected data types.

**Engineering Rule:** Happy path ke saath edge cases bhi test karo. 😂

---

# 🐍 8. Python assert Statement

Python mein `assert` statement condition verify karne ke liye use hota hai.

### Syntax

```python
assert condition
```

Ya:

```python
assert condition, "Error message"
```

### Example

```python
def multiply(a, b):
    return a * b


assert multiply(2, 3) == 6
assert multiply(4, 5) == 20
```

Agar condition true hai, execution continue hoti hai.

Agar false hai, `AssertionError` raise hota hai.

### Example of Failure

```python
assert multiply(2, 3) == 10
```

Output:

```text
AssertionError
```

### Custom Message

```python
assert multiply(2, 3) == 6, "Incorrect multiplication result"
```

### Important Limitation

Python optimization mode mein assertions remove ho sakti hain.

Isliye application input validation aur critical business rules ke liye `assert` use mat karo.

Testing framework ke assertion mechanisms ya explicit exceptions use karo. ⚠️

---

# 🧰 9. Python unittest Framework

Python standard library mein `unittest` framework available hai.

Iska use automated unit testing ke liye hota hai.

### Example Project Structure

```text
calculator_project/
│
├── calculator.py
│
└── test_calculator.py
```

### calculator.py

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

### test_calculator.py

```python
import unittest

from calculator import (
    add,
    subtract,
    multiply,
    divide
)


class TestCalculator(unittest.TestCase):

    def test_add(self):
        self.assertEqual(add(2, 3), 5)

    def test_subtract(self):
        self.assertEqual(subtract(5, 3), 2)

    def test_multiply(self):
        self.assertEqual(multiply(4, 5), 20)

    def test_divide(self):
        self.assertEqual(divide(10, 2), 5)

    def test_divide_by_zero(self):

        with self.assertRaises(ValueError):
            divide(10, 0)


if __name__ == "__main__":
    unittest.main()
```

### Execute Tests

```bash
python -m unittest
```

### Common unittest Assertions

| Method | Purpose |
|---|---|
| `assertEqual(a, b)` | Values equal |
| `assertNotEqual(a, b)` | Values not equal |
| `assertTrue(x)` | Condition true |
| `assertFalse(x)` | Condition false |
| `assertIs(a, b)` | Same object |
| `assertIsNone(x)` | Value is None |
| `assertIn(a, b)` | Membership |
| `assertRaises(E)` | Expected exception |

### Advantages

- Python standard library.
- Test discovery support.
- Test classes and fixtures.
- Exception assertions.
- No third-party dependency required.

---

# 🚀 10. Introduction to pytest

Ab aate hain ek widely used Python testing framework par.

**pytest** Python applications ke liye powerful testing framework hai.

Iska syntax concise hai aur small tests se large test suites tak scale kar sakta hai.

### Installation

```bash
python -m pip install pytest
```

Verify:

```bash
python -m pytest --version
```

### Simple Example

calculator.py:

```python
def add(a, b):
    return a + b
```

test_calculator.py:

```python
from calculator import add


def test_add():
    assert add(2, 3) == 5
```

### Execute

```bash
python -m pytest
```

Possible output:

```text
============================= test session starts ==============================
collected 1 item

test_calculator.py .                                                  [100%]

============================== 1 passed ========================================
```

### Why pytest?

- Simple assertions.
- Automatic test discovery.
- Fixtures.
- Parametrization.
- Plugins.
- Detailed failure reports.
- Integration with CI systems.

**Important:** pytest normal Python `assert` statements ko rewrite karke useful failure details provide karta hai. 🧪

---

# 📁 11. pytest Test Discovery

pytest automatically tests discover kar sakta hai.

Common naming conventions:

```text
test_*.py
*_test.py
```

Test functions commonly:

```python
def test_something():
    ...
```

Test classes commonly:

```python
class TestSomething:
    ...
```

### Example Structure

```text
student_app/
│
├── src/
│   └── student_app/
│       ├── __init__.py
│       └── grades.py
│
├── tests/
│   ├── test_grades.py
│   └── test_validation.py
│
└── pyproject.toml
```

### Run All Tests

```bash
python -m pytest
```

### Run Specific File

```bash
python -m pytest tests/test_grades.py
```

### Run Specific Test

```bash
python -m pytest tests/test_grades.py::test_grade_a
```

### Verbose Output

```bash
python -m pytest -v
```

### Stop After First Failure

```bash
python -m pytest -x
```

### Show Print Output

```bash
python -m pytest -s
```

### Run Tests Matching Keyword

```bash
python -m pytest -k "grade"
```

### Useful pytest Options

| Command | Purpose |
|---|---|
| `pytest` | Run discovered tests |
| `pytest -v` | Verbose output |
| `pytest -q` | Short output |
| `pytest -x` | Stop after first failure |
| `pytest -s` | Show captured output |
| `pytest -k name` | Select matching tests |
| `pytest --collect-only` | Show discovered tests |

---

# 🧩 12. pytest Fixtures

Ab ek powerful concept! 🔥

Suppose tumhare 20 test cases ko same sample student object required hai.

Kya har test mein same object manually create karoge?

Code duplication badh jayega.

Is problem ko solve karne ke liye pytest fixtures use karte hain.

**A fixture provides reusable setup or resources for tests.**

### Example

```python
import pytest


@pytest.fixture
def student():

    return {
        "name": "Aman",
        "marks": 90
    }


def test_student_name(student):

    assert student["name"] == "Aman"


def test_student_marks(student):

    assert student["marks"] == 90
```

### Understanding

`@pytest.fixture` function ko fixture ke roop mein register karta hai.

pytest test function ke parameter name ke basis par fixture provide karta hai.

### Fixture Lifecycle

```text
       TEST REQUESTS FIXTURE
                 |
                 v
          FIXTURE EXECUTES
                 |
                 v
          RESOURCE CREATED
                 |
                 v
            TEST RUNS
                 |
                 v
        FIXTURE CLEANUP
```

### Fixture Scope

pytest different fixture scopes support karta hai.

| Scope | Lifetime |
|---|---|
| function | Each test function |
| class | Each test class |
| module | Each module |
| package | Each package |
| session | Entire test session |

Example:

```python
@pytest.fixture(scope="module")
def database_config():

    return {
        "database": "test_database"
    }
```

**Important:** Wider scope resource reuse improve kar sakta hai, lekin tests ke beech shared mutable state leakage ka risk bhi create kar sakta hai.

---

# 🔄 13. Parametrized Testing

Suppose same function ko 10 different input combinations ke saath test karna hai.

Repeated test functions likhna unnecessary ho sakta hai.

pytest ka `@pytest.mark.parametrize` decorator is problem ko solve karta hai.

### Example

```python
import pytest


def add(a, b):
    return a + b


@pytest.mark.parametrize(
    "a, b, expected",
    [
        (2, 3, 5),
        (10, 20, 30),
        (-1, 1, 0),
        (0, 0, 0),
        (-5, -5, -10)
    ]
)
def test_add(a, b, expected):

    assert add(a, b) == expected
```

pytest har parameter set ke liye separate test execution perform karega.

### Advantages

- Less repetitive code.
- More test inputs.
- Better edge-case coverage.
- Consistent test structure.

### Practical Example

Marks validation:

```python
import pytest


@pytest.mark.parametrize(
    "marks",
    [0, 1, 50, 99, 100]
)
def test_valid_marks(marks):

    assert 0 <= marks <= 100
```

Invalid values:

```python
@pytest.mark.parametrize(
    "marks",
    [-1, 101, 200]
)
def test_invalid_marks(marks):

    assert not 0 <= marks <= 100
```

---

# 🧯 14. Testing Exceptions

Software functions ko invalid inputs aur exceptional situations bhi handle karni chahiye.

pytest mein `pytest.raises()` expected exception verify karta hai.

### Example

```python
import pytest


def divide(a, b):

    if b == 0:
        raise ValueError("Division by zero is not allowed")

    return a / b


def test_divide_by_zero():

    with pytest.raises(ValueError):
        divide(10, 0)
```

### Verify Exception Message

```python
def test_divide_error_message():

    with pytest.raises(
        ValueError,
        match="Division by zero"
    ):
        divide(10, 0)
```

### Why Test Exceptions?

- Invalid input handling verify karna.
- Failure behaviour test karna.
- Application robustness improve karna.
- Unexpected exception types identify karna.

**Engineering Rule:** Sirf successful execution test mat karo; failure behaviour bhi verify karo. 🚨

---

# 🎭 15. Mocking — External Dependencies Ko Isolate Karna

Yaar, ab aate hain professional testing ke important concepts mein se ek par! 😎

Suppose tumhara function external payment API call karta hai.

Har test execution mein real payment request send karna safe ya practical nahi hoga.

Problems:

- Real money transactions ka risk.
- Network dependency.
- Slow tests.
- API rate limits.
- External service downtime.

Solution: Mocking.

**Mocking replaces or simulates dependencies so that tests can verify behaviour without relying on the real external system.**

### Example

application.py:

```python
import requests


def get_user(user_id):

    response = requests.get(
        f"https://example.com/users/{user_id}",
        timeout=5
    )

    response.raise_for_status()

    return response.json()
```

test_application.py:

```python
from unittest.mock import patch

from application import get_user


@patch("application.requests.get")
def test_get_user(mock_get):

    mock_response = mock_get.return_value

    mock_response.json.return_value = {
        "id": 1,
        "name": "Aman"
    }

    mock_response.raise_for_status.return_value = None

    result = get_user(1)

    assert result["name"] == "Aman"

    mock_get.assert_called_once_with(
        "https://example.com/users/1",
        timeout=5
    )
```

### What Happened?

- Real network request execute nahi hui.
- Mock object ne simulated response provide ki.
- Test ne function behaviour verify kiya.
- Call arguments bhi verify hue.

### Mocking Use Cases

| Dependency | Why Mock? |
|---|---|
| Payment API | Avoid real transactions |
| Email Service | Avoid sending real emails |
| Database | Isolate unit tests |
| External HTTP API | Avoid network dependency |
| Clock / Time | Control time-dependent tests |

### Important Rule

Har dependency ko mock karna necessary nahi hai.

Agar actual component interaction verify karna objective hai, integration test mein real test database ya test service use karna more appropriate ho sakta hai.

**Mocking ka purpose meaningful isolation hai, reality ko completely replace karna nahi.** 🧠

---

# 📊 16. Test Coverage

Test coverage measure karti hai ki test suite code ke kitne portions execute karti hai.

Lekin high coverage ka matlab automatically high-quality testing nahi hota.

### Example

```python
def check_number(number):

    if number > 0:
        return "Positive"

    else:
        return "Non-positive"
```

Agar sirf positive input test karoge:

```python
assert check_number(5) == "Positive"
```

Toh negative branch execute nahi hui.

### Branch Coverage

```python
assert check_number(5) == "Positive"
assert check_number(-5) == "Non-positive"
```

Ab dono branches execute ho chuki hain.

### Common Coverage Metrics

| Metric | Meaning |
|---|---|
| Line Coverage | Executed source lines |
| Statement Coverage | Executed statements |
| Branch Coverage | Executed decision branches |
| Function Coverage | Executed functions |

### Using coverage.py

Install:

```bash
python -m pip install coverage
```

Run:

```bash
python -m coverage run -m pytest
```

Generate report:

```bash
python -m coverage report
```

HTML report:

```bash
python -m coverage html
```

Generated HTML report generally `htmlcov/` directory mein available hoti hai.

### Important Limitation

100% line coverage ka matlab software defect-free nahi hai.

Example:

```python
def divide(a, b):
    return a / b
```

Line execute ho sakti hai, lekin zero denominator test nahi hua toh important failure scenario miss ho sakta hai.

**Coverage is a measurement tool, not a guarantee of correctness.** 🎯

---

# 🧪 17. Test-Driven Development (TDD)

Ab ek interesting software development approach! 🔥

**Test-Driven Development is a development practice in which tests are written before the corresponding implementation.**

Iska commonly used cycle hai:

### Red → Green → Refactor

```text
        WRITE TEST
            |
            v
       RED (FAIL)
            |
            v
    IMPLEMENT MINIMUM CODE
            |
            v
       GREEN (PASS)
            |
            v
         REFACTOR
            |
            v
       RUN TESTS AGAIN
```

### Step 1 — Write Test First

```python
def test_add():

    assert add(2, 3) == 5
```

Abhi `add()` function implement nahi hua.

Test fail hoga.

### Step 2 — Implement Code

```python
def add(a, b):
    return a + b
```

Ab test pass hona chahiye.

### Step 3 — Refactor

Code readability aur design improve karo.

Phir tests dobara execute karo.

### Benefits

- Requirements clarify hote hain.
- Testable design encourage hota hai.
- Regression risk reduce hota hai.
- Small development cycles promote hote hain.

### Limitation

TDD har situation mein automatically best strategy nahi hoti.

Legacy systems, exploratory work aur uncertain requirements mein testing approach context ke according adapt karni padti hai.

---

# 🔁 18. Regression Testing and Automated Test Suites

Suppose tumne authentication module mein changes kiye.

Ab tumhe verify karna hai ki:

- Login working hai.
- Logout working hai.
- Password validation working hai.
- Session handling working hai.
- User registration working hai.

Har change ke baad manually sab features test karna time-consuming ho sakta hai.

Automated regression tests is process ko repeatable banate hain.

### Example Project

```text
authentication/
│
├── auth.py
│
└── tests/
    ├── test_login.py
    ├── test_logout.py
    ├── test_password.py
    └── test_registration.py
```

Run complete suite:

```bash
python -m pytest
```

### Test Automation Benefits

- Fast repeated execution.
- Consistent verification.
- Reduced manual effort.
- Earlier defect detection.
- Safer refactoring.
- Better release confidence.

### Important

Automated tests ko maintain karna bhi necessary hai.

Outdated ya poorly designed tests false confidence create kar sakte hain. ⚙️

---

# 🏭 19. Industry Reality Check — Payment System Regression Failure

Ab ek hypothetical production engineering scenario! 🏢

Ek e-commerce company apne payment service mein discount feature add karti hai.

Development team changes complete karke release prepare karti hai.

Lekin release ke baad kuch orders par incorrect totals calculate hone lagte hain. 😭

### 🔴 Reported Issue

Original price:

```text
1000
```

Discount:

```text
10%
```

Expected:

```text
900
```

Actual:

```text
990
```

### Step 1 — Reproduce Bug

```python
def calculate_discount(price, percentage):

    return price - percentage
```

Test:

```python
assert calculate_discount(1000, 10) == 900
```

Test fail hoga.

### Step 2 — Root Cause

Discount percentage ko actual discount amount mein convert nahi kiya gaya.

### Step 3 — Correct Implementation

```python
def calculate_discount(price, percentage):

    discount_amount = price * percentage / 100

    return price - discount_amount
```

### Step 4 — Comprehensive Tests

```python
import pytest


@pytest.mark.parametrize(
    "price, percentage, expected",
    [
        (1000, 10, 900),
        (500, 20, 400),
        (100, 0, 100),
        (100, 100, 0),
    ]
)
def test_discount(
    price,
    percentage,
    expected
):

    assert calculate_discount(
        price,
        percentage
    ) == expected
```

### Step 5 — Invalid Input Tests

```python
def calculate_discount(price, percentage):

    if price < 0:
        raise ValueError("Price cannot be negative")

    if not 0 <= percentage <= 100:
        raise ValueError("Invalid discount percentage")

    discount_amount = price * percentage / 100

    return price - discount_amount
```

Additional tests:

```python
def test_negative_price():

    with pytest.raises(ValueError):
        calculate_discount(-100, 10)


def test_invalid_percentage():

    with pytest.raises(ValueError):
        calculate_discount(100, 120)
```

### Step 6 — Regression Test Suite

Release se pehle:

- Discount calculation.
- Zero discount.
- Full discount.
- Invalid percentage.
- Negative price.
- Existing payment workflow.

Sab verify kiye jayenge.

### Root-Cause Analysis

| Stage | Action |
|---|---|
| Detection | Incorrect order total |
| Reproduction | Test case failure |
| Investigation | Discount formula inspected |
| Root Cause | Percentage calculation missing |
| Fix | Correct discount formula |
| Verification | Parametrized tests |
| Prevention | Automated regression suite |

### Engineering Lesson

A single successful example application correctness prove nahi karta.

Good test suites normal inputs, boundaries, invalid inputs aur important business scenarios cover karti hain. 🚀

---

# ⚙️ 20. Continuous Integration — Automated Testing in GitHub

Ab software development ko team workflow se connect karte hain. 💻

Suppose tum GitHub repository mein changes push karte ho.

Kya har baar manually laptop par tests run karna enough hai?

Team projects mein automated verification helpful hoti hai.

**Continuous Integration (CI) is a development practice in which code changes are automatically built and tested through an automated pipeline.**

### Basic CI Workflow

```text
       DEVELOPER
           |
           v
      CODE CHANGES
           |
           v
      GIT COMMIT
           |
           v
       GITHUB PUSH
           |
           v
       CI WORKFLOW
           |
           v
     INSTALL PYTHON
           |
           v
     INSTALL PACKAGES
           |
           v
       RUN TESTS
           |
       -----------
       |         |
       v         v
      PASS      FAIL
       |         |
       v         v
   SUCCESS    INVESTIGATE
```

### GitHub Actions Example

Create:

```text
.github/workflows/python-tests.yml
```

File content:

```yaml
name: Python Tests

on:
  push:
  pull_request:

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout Repository
        uses: actions/checkout@v4

      - name: Set Up Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install Dependencies
        run: |
          python -m pip install --upgrade pip
          python -m pip install pytest
          
      - name: Run Tests
        run: |
          python -m pytest
```

### Workflow Explanation

| Step | Purpose |
|---|---|
| Checkout | Repository code retrieve |
| Setup Python | Python runtime configure |
| Install Dependencies | Required packages install |
| Run Tests | Automated test execution |

### Important

Yeh example basic workflow hai.

Production repositories mein action versions ko security policy ke according pin karna, dependency installation configure karna aur test environment accurately reproduce karna important hai.

**CI ka goal hai code changes ko automatically verify karna before they move further through the delivery process.** 🚀

---

# 🧪 21. Complete Practical Project — Student Result Testing System

Ab ek mini-project build karte hain. 😎

Project:

**Student Result Management Testing Suite**

### Project Structure

```text
student-result/
│
├── student.py
│
├── tests/
│   └── test_student.py
│
├── requirements.txt
└── README.md
```

### Step 1 — student.py

```python
def calculate_average(marks):

    if not marks:
        raise ValueError("Marks list cannot be empty")

    if any(
        not isinstance(mark, (int, float))
        or isinstance(mark, bool)
        for mark in marks
    ):
        raise TypeError("Marks must be numeric")

    if any(mark < 0 or mark > 100 for mark in marks):
        raise ValueError("Marks must be between 0 and 100")

    return sum(marks) / len(marks)


def calculate_grade(average):

    if not 0 <= average <= 100:
        raise ValueError("Invalid average")

    if average >= 90:
        return "A"

    elif average >= 75:
        return "B"

    elif average >= 60:
        return "C"

    return "D"
```

### Step 2 — Install pytest

```bash
python -m pip install pytest
```

### Step 3 — test_student.py

```python
import pytest

from student import (
    calculate_average,
    calculate_grade
)


def test_average():

    assert calculate_average(
        [80, 90, 100]
    ) == 90


def test_grade_a():

    assert calculate_grade(95) == "A"


def test_grade_b():

    assert calculate_grade(80) == "B"


def test_grade_c():

    assert calculate_grade(65) == "C"


def test_grade_d():

    assert calculate_grade(40) == "D"


def test_empty_marks():

    with pytest.raises(ValueError):
        calculate_average([])


def test_invalid_marks():

    with pytest.raises(ValueError):
        calculate_average([50, 120])


def test_invalid_data_type():

    with pytest.raises(TypeError):
        calculate_average([50, "A"])


@pytest.mark.parametrize(
    "marks, expected",
    [
        ([100], 100),
        ([0], 0),
        ([50, 50], 50),
        ([80, 90], 85),
    ]
)
def test_average_multiple_inputs(marks, expected):

    assert calculate_average(marks) == expected
```

### Step 4 — Execute

```bash
python -m pytest -v
```

### Step 5 — Analyse Results

Check:

- Total tests discovered.
- Passed tests.
- Failed tests.
- Error messages.
- Execution time.

### Project Learning

Is mini-project mein tumne:

- Input validation.
- Unit testing.
- Exception testing.
- Parametrized testing.
- Regression-ready test suite.

Sab practically implement kiya. 🎉

---

# ⚖️ 22. Testing Best Practices

Professional testing mein sirf tests ki quantity important nahi hoti.

Tests meaningful, maintainable aur reliable hone chahiye.

### Best Practices

**1. One Clear Objective**

Har test ka purpose understandable hona chahiye.

**2. Independent Tests**

Ek test ka result unnecessary doosre test par depend nahi karna chahiye.

**3. Deterministic Results**

Same conditions mein tests consistently same result dene chahiye.

**4. Meaningful Names**

```python
def test_negative_price_is_rejected():
    ...
```

Yeh naam `test_1()` se much better hai.

**5. Edge Cases**

Empty inputs, boundaries aur invalid values cover karo.

**6. Avoid Unnecessary Mocking**

Mock tab use karo jab isolation ya controlled behaviour genuinely required ho.

**7. Keep Tests Fast**

Fast tests developer feedback improve karte hain.

**8. Test Failure Behaviour**

Exceptions aur invalid scenarios verify karo.

**9. Maintain Test Data**

Tests ko realistic aur understandable inputs provide karo.

**10. Run Tests in CI**

Important code changes ko automated verification se pass karao.

---

# ⚠️ 23. Common Testing Mistakes

Yeh mistakes beginners aur experienced developers dono kar sakte hain. 😂

| Mistake | Problem |
|---|---|
| Only Happy Path Testing | Edge cases miss ho jaate hain |
| Testing Implementation Details | Refactoring se unnecessary failures |
| Shared Mutable State | Tests interfere kar sakte hain |
| Excessive Mocking | Real integration issues miss |
| Weak Assertions | Incorrect behaviour pass ho sakta hai |
| Flaky Tests | Random pass/fail results |
| Ignoring Failed Tests | Defects remain unresolved |
| No Regression Tests | Old bugs return ho sakte hain |
| Treating Coverage as Quality | High coverage false confidence de sakti hai |

### Flaky Test Kya Hota Hai?

Flaky test kabhi pass aur kabhi fail ho sakta hai, even when code changes nahi hue.

Possible causes:

- Timing dependency.
- Shared state.
- Network instability.
- Random data.
- Test execution order dependency.

**Engineering Insight:** Unreliable tests developer trust destroy kar sakte hain. Test suite bhi software ki tarah maintain karni padti hai. 🧠

---

# 🎓 24. AKTU Semester Examination Preparation

Ab exam point of view se important questions! 📚

## Important Short Questions

**Q1. What is software testing?**

Software testing is the process of evaluating software to identify defects and verify specified behaviour.

**Q2. What is unit testing?**

Unit testing verifies individual functions, methods or components independently.

**Q3. What is integration testing?**

Integration testing verifies interactions between combined components.

**Q4. What is regression testing?**

Regression testing checks whether code changes have broken previously working functionality.

**Q5. What is pytest?**

pytest is a Python testing framework used to write and execute automated tests.

**Q6. What is a fixture?**

A fixture provides reusable setup or resources for test functions.

**Q7. What is mocking?**

Mocking replaces or simulates dependencies to isolate the component being tested.

**Q8. What is test coverage?**

Test coverage measures how much of the code is executed by a test suite.

**Q9. What is TDD?**

Test-Driven Development is a development approach in which tests are written before implementation.

**Q10. What is CI?**

Continuous Integration automatically integrates and verifies code changes through automated processes.

## Important Long Questions

1. Explain different levels of software testing.
2. Differentiate between unit and integration testing.
3. Explain Python `unittest` framework with example.
4. Explain pytest and its features.
5. Explain pytest fixtures and their scopes.
6. Explain parametrized testing.
7. Explain mocking with an example.
8. Discuss test coverage and its limitations.
9. Explain Test-Driven Development.
10. Explain Continuous Integration using GitHub Actions.

---

# 🎤 25. Interview Questions and Answers

### Q1. Why is software testing necessary?

It helps identify defects, verify requirements and improve confidence in application behaviour.

### Q2. What is the difference between unit and integration testing?

Unit testing verifies individual components. Integration testing verifies interactions between components.

### Q3. What is the difference between unittest and pytest?

`unittest` is included in Python's standard library and uses a class-based testing style. pytest is a third-party framework with concise assertions, fixtures, parametrization and an extensible plugin ecosystem.

### Q4. What is a fixture in pytest?

A reusable setup mechanism that provides resources or state to test functions.

### Q5. What is parametrization?

Running the same test logic with multiple input combinations.

### Q6. Why is mocking used?

To isolate a component from external dependencies and control their behaviour during testing.

### Q7. Does 100% test coverage mean no bugs?

No. Coverage measures code execution, not whether every possible behaviour is correct.

### Q8. What is regression testing?

Verifying that existing functionality still works after modifications.

### Q9. What is a flaky test?

A test whose result changes unpredictably under apparently identical conditions.

### Q10. What is TDD?

A development approach based on the Red-Green-Refactor cycle.

---

# 🧠 26. Multiple Choice Questions

**Q1. Which Python testing framework is included in the standard library?**

A. pytest  
B. unittest  
C. coverage  
D. tox

**Answer:** B — unittest ✅

**Q2. Which decorator defines a pytest fixture?**

A. `@pytest.test`  
B. `@pytest.fixture`  
C. `@pytest.mock`  
D. `@pytest.setup`

**Answer:** B — `@pytest.fixture` ✅

**Q3. Which decorator supports multiple input combinations?**

A. `@pytest.mark.parametrize`  
B. `@pytest.multiple`  
C. `@pytest.repeat`  
D. `@pytest.input`

**Answer:** A — `@pytest.mark.parametrize` ✅

**Q4. Which test level verifies individual functions?**

A. System testing  
B. Acceptance testing  
C. Unit testing  
D. Performance testing

**Answer:** C — Unit testing ✅

**Q5. Which testing type checks existing functionality after code changes?**

A. Regression testing  
B. Acceptance testing  
C. Smoke testing  
D. Installation testing

**Answer:** A — Regression testing ✅

**Q6. What does `pytest.raises()` verify?**

A. Function execution time  
B. Expected exception  
C. Code coverage  
D. Database connection

**Answer:** B — Expected exception ✅

**Q7. What is the primary purpose of mocking?**

A. Increase code size  
B. Simulate dependencies  
C. Delete test cases  
D. Install packages

**Answer:** B — Simulate dependencies ✅

**Q8. Which sequence represents TDD?**

A. Green → Red → Delete  
B. Red → Green → Refactor  
C. Test → Deploy → Ignore  
D. Build → Delete → Commit

**Answer:** B — Red → Green → Refactor ✅

**Q9. Does 100% line coverage guarantee defect-free software?**

A. Yes  
B. No  
C. Only in Python  
D. Only with pytest

**Answer:** B — No ✅

**Q10. What does CI commonly automate?**

A. Only code formatting  
B. Code integration and verification  
C. Hardware installation  
D. Manual debugging

**Answer:** B — Code integration and verification ✅

---

# 🏗️ 27. Engineering Challenges

Ab tumhari engineering skills test karte hain! 😎

### Challenge 1 — Calculator Testing Suite

Calculator application ke liye:

- Addition.
- Subtraction.
- Multiplication.
- Division.
- Zero division.
- Negative values.

Sabke automated tests likho.

### Challenge 2 — Authentication Testing

Login function ke liye:

- Valid credentials.
- Invalid password.
- Empty username.
- Empty password.
- Unknown user.
- Locked account.

Test cases design karo.

### Challenge 3 — API Mocking

External HTTP API consume karne wale function ke liye mock-based tests implement karo.

### Challenge 4 — Test Coverage

Apne project par coverage.py run karo.

Uncovered lines aur branches identify karo.

### Challenge 5 — CI Pipeline

GitHub Actions workflow create karo jo every push aur pull request par tests run kare.

### Challenge 6 — TDD Implementation

Pehle tests likho, phir implementation complete karo.

Red-Green-Refactor cycle document karo.

---

# 📋 28. Chapter Summary

Aaj humne Python testing ecosystem ka foundation cover kiya. 🔥

| Concept | Key Learning |
|---|---|
| Software Testing | Verify application behaviour |
| Unit Testing | Individual component testing |
| Integration Testing | Component interaction |
| System Testing | Complete application |
| Acceptance Testing | Requirements verification |
| Regression Testing | Existing functionality protection |
| Black-Box Testing | Input/output behaviour |
| White-Box Testing | Internal code structure |
| Test Case | Detailed verification procedure |
| Boundary Testing | Edge values |
| unittest | Standard library framework |
| pytest | Third-party testing framework |
| Fixtures | Reusable test setup |
| Parametrization | Multiple input combinations |
| Mocking | Dependency simulation |
| Coverage | Code execution measurement |
| TDD | Red-Green-Refactor |
| CI | Automated verification |

### Final Checklist

- [ ] Testing ka purpose explain kar sakta hoon.
- [ ] Unit aur integration testing differentiate kar sakta hoon.
- [ ] Test cases design kar sakta hoon.
- [ ] Boundary values identify kar sakta hoon.
- [ ] unittest use kar sakta hoon.
- [ ] pytest install aur execute kar sakta hoon.
- [ ] Fixtures create kar sakta hoon.
- [ ] Parametrized tests likh sakta hoon.
- [ ] Expected exceptions test kar sakta hoon.
- [ ] Mocking implement kar sakta hoon.
- [ ] Test coverage measure kar sakta hoon.
- [ ] Regression tests maintain kar sakta hoon.
- [ ] TDD workflow explain kar sakta hoon.
- [ ] GitHub Actions mein tests automate kar sakta hoon.

---

# 🌍 29. Career Connection — Testing Makes You a Reliable Engineer

Yaar, ek important baat! ❤️

Professional developer ka kaam sirf feature deliver karna nahi hota.

Usse confidence ke saath demonstrate karna hota hai ki feature expected requirements satisfy karta hai aur existing functionality ko break nahi karta.

### Industry Applications

| Domain | Testing Application |
|---|---|
| Backend Engineering | API and service testing |
| Android Development | Unit and instrumentation testing |
| Systems Programming | Component and integration testing |
| DevOps | CI test automation |
| Data Engineering | Pipeline validation |
| Open Source | Regression tests for bug fixes |
| Security Engineering | Security test cases |

### Open-Source Contribution Workflow

```text
       FIND GITHUB ISSUE
              |
              v
       REPRODUCE BUG
              |
              v
        WRITE TEST
              |
              v
       IMPLEMENT FIX
              |
              v
        RUN TESTS
              |
              v
       CHECK REGRESSION
              |
              v
       CREATE PULL REQUEST
              |
              v
        CI VERIFICATION
```

### Connection to Android and Systems Engineering

Jab tum Android platform, Linux systems ya custom ROM development mein contribute karoge, testing ka role aur important ho jayega.

Different components ke interactions verify karne honge.

Examples:

- Framework behaviour.
- System services.
- Hardware abstraction interfaces.
- Device-specific functionality.
- Boot and update workflows.
- Regression after code changes.

**Career takeaway:** A reliable engineer is not someone who simply says "my code works." A reliable engineer can demonstrate why it works. 🚀

---

# 📚 30. Official References

- Python `unittest`: https://docs.python.org/3/library/unittest.html
- pytest Documentation: https://docs.pytest.org/
- pytest Fixtures: https://docs.pytest.org/en/stable/how-to/fixtures.html
- pytest Parametrization: https://docs.pytest.org/en/stable/how-to/parametrize.html
- Python `unittest.mock`: https://docs.python.org/3/library/unittest.mock.html
- Coverage.py: https://coverage.readthedocs.io/
- GitHub Actions Documentation: https://docs.github.com/en/actions

---

# 🎉 Chapter 31 Completed!

AREYYYYYYYY! 😂🔥

Aaj tumne ek important transition complete kiya hai.

Ab tum sirf Python code likhna nahi jaante, tum us code ko systematically verify karne ka process bhi samajhte ho. 🧪

Tum test cases design kar sakte ho, automated tests run kar sakte ho, dependencies mock kar sakte ho aur CI pipeline mein testing integrate kar sakte ho. 🚀

### ❤️ One Final Engineering Principle

**Untested code is unverified code. Passing tests do not prove perfection, but meaningful tests provide evidence that software behaves as expected.**

---

# ⏭️ Next Chapter 32 — Code Quality, PEP 8 & Documentation

Agli meeting mein Director sahab ek aur sawaal poochhenge:

*"Code chal toh raha hai, lekin kya doosra developer ise samajh bhi sakta hai? Naming conventions kahan hain? Documentation kahan hai? Code review kaise hoga?"* 😂

Agla chapter cover karega:

- PEP 8.
- Naming conventions.
- Readability.
- Code formatting.
- Linting.
- Static analysis.
- Docstrings.
- Type-aware documentation.
- Maintainable code design.
- Professional code review practices.

**Keep Coding. Keep Testing. Keep Building!** ❤️🐍
