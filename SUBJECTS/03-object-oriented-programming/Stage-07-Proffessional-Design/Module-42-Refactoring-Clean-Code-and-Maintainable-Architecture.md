# Module 42 — Refactoring, Clean Code and Maintainable Architecture 🧹

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VII:** Professional Design 🏛️  
> **Module:** 42 of 48 📚  
> **Technical Track:** Refactoring, code quality, maintainability and architecture evolution. ⚙️  
> **Professional Track:** Code reviews, technical debt management, safe software changes and engineering quality. 🤝  
> **Training Progression:** L2 → L3 🚀

---

# 0. Welcome to the Software Renovation Laboratory! 🧪

Imagine you built a house five years ago. 🏠

At that time, it was perfectly fine.

But today:

- The electrical wiring is messy. 🔌
- Some rooms are difficult to access. 🚪
- The plumbing is unnecessarily complicated. 🚿
- New rooms cannot be added easily. 🧱
- Repairing one section sometimes damages another. 😭

Would you demolish the entire house just because its internal design needs improvement?

Probably not.

You would inspect it, identify problems, improve the structure and preserve everything that already works.

**That is the fundamental idea behind software refactoring.** 🧠

Software also becomes difficult to maintain over time.

A project may initially contain:

- Simple classes.
- Short functions.
- Clear responsibilities.
- Very few dependencies.

But as new features are added, developers may introduce:

- Duplicate code.
- Giant classes.
- Complicated conditions.
- Unnecessary dependencies.
- Confusing names.
- Fragile architecture.
- Difficult-to-test components.

Eventually, adding a small feature becomes a major engineering task.

This module teaches you how professional developers prevent and repair these problems.

## 0.1 Our mission

By the end of this module, you should be able to:

1. Explain refactoring and its purpose.
2. Distinguish refactoring from rewriting and optimisation.
3. Recognise code smells.
4. Write clean, readable and understandable code.
5. Improve functions, classes and modules.
6. Eliminate unnecessary duplication.
7. Apply common refactoring techniques.
8. Refactor object-oriented designs using SOLID.
9. Understand technical debt.
10. Use automated tests to protect existing behaviour.
11. Perform professional code reviews.
12. Improve maintainability without introducing unnecessary complexity.
13. Apply these techniques across multiple programming languages.

### The central engineering principle

**Improve the internal structure of software while preserving its externally observable behaviour.** 🏆

---

# PART I — UNDERSTANDING REFACTORING

# 1. What Is Refactoring? 🧹

Let's start with a simple example.

Suppose you have written this Python program:

```python
def calculate_student_result(marks):
    total = 0

    for mark in marks:
        total = total + mark

    average = total / len(marks)

    if average >= 90:
        grade = "A"

    elif average >= 75:
        grade = "B"

    elif average >= 50:
        grade = "C"

    else:
        grade = "F"

    print("Average:", average)
    print("Grade:", grade)
```

It works for valid non-empty input.

But imagine the same logic appears in five different places.

What happens when the university changes its grading policy?

You must update five locations.

What if you accidentally update only four?

Now your application produces inconsistent results.

We can improve the structure by extracting the grading logic into a separate function.

```python
def calculate_grade(average):

    if average >= 90:
        return "A"

    elif average >= 75:
        return "B"

    elif average >= 50:
        return "C"

    return "F"


def calculate_student_result(marks):

    if not marks:
        raise ValueError("Marks cannot be empty")

    average = sum(marks) / len(marks)

    grade = calculate_grade(average)

    return {
        "average": average,
        "grade": grade
    }
```

The new implementation:

- Separates responsibilities.
- Removes unnecessary repeated logic.
- Makes grading independently testable.
- Returns structured data instead of printing directly.
- Handles empty input explicitly.

The externally visible behaviour has also changed slightly because the original function printed results while the new function returns them.

That is an intentional interface change, not a strict behaviour-preserving refactoring by itself.

A safe refactoring exercise would first preserve the existing interface and output, then make such interface changes as a separate, deliberate step.

## 1.1 Formal definition

Refactoring is the disciplined process of changing the internal structure of existing software without changing its externally observable behaviour.

The objective is to improve qualities such as:

- Readability.
- Maintainability.
- Modularity.
- Extensibility.
- Testability.
- Understandability.
- Design quality.

## 1.2 The refactoring equation

Think of software as having two layers.

```text
              SOFTWARE
                  |
        +---------+---------+
        |                   |
        v                   v
  EXTERNAL BEHAVIOUR   INTERNAL STRUCTURE
        |                   |
        |                   |
      PRESERVE             IMPROVE
```

A refactoring operation aims to preserve the external behaviour while improving internal structure.

For example:

| Before | After |
|---|---|
| One giant function | Several focused functions |
| Repeated calculations | Shared implementation |
| Unclear names | Meaningful names |
| Concrete dependencies everywhere | Suitable abstractions |
| Giant class | Cohesive classes |
| Complicated conditions | Clear decision structure |

## 1.3 Why is refactoring necessary?

Software is not written once and then frozen forever.

It continuously changes.

New requirements arrive.

Frameworks evolve.

Security vulnerabilities are discovered.

Business rules change.

Performance requirements increase.

Without regular improvement, the codebase becomes harder to understand and modify.

Refactoring keeps the software healthy as it evolves.

---

# 2. Refactoring vs Rewriting vs Optimisation ⚖️

These three terms are often confused.

Let's separate them.

## 2.1 Refactoring

You improve internal structure while preserving behaviour.

Example:

```python
def get_total(price, quantity):
    return price * quantity
```

You rename it:

```python
def calculate_order_total(unit_price, quantity):
    return unit_price * quantity
```

If callers and observable behaviour are updated appropriately, the internal improvement can be a refactoring.

## 2.2 Rewriting

You replace an existing implementation with a new implementation.

Example:

- Existing application: Python.
- New implementation: Rust.
- Existing database: SQLite.
- New database: PostgreSQL.
- Existing architecture: monolith.
- New architecture: distributed services.

A rewrite may preserve functionality, but it is not automatically a refactoring.

It can introduce substantial behavioural and compatibility changes.

## 2.3 Optimisation

You improve execution characteristics such as:

- Runtime.
- Memory usage.
- CPU consumption.
- Network latency.
- Database query performance.

Example:

```python
def find_student(students, target_id):

    for student in students:

        if student["id"] == target_id:
            return student

    return None
```

If the students are stored in a dictionary indexed by ID, lookup can usually be faster:

```python
student = students_by_id.get(target_id)
```

This is an algorithmic/data-structure improvement.

It may also be part of a broader refactoring, but performance optimisation is a different objective.

## 2.4 Comparison

| Refactoring | Rewriting | Optimisation |
|---|---|---|
| Improves internal design | Replaces implementation | Improves performance |
| Aims to preserve behaviour | Behaviour may change | Aims to preserve required behaviour |
| Reduces maintenance difficulty | Rebuilds a system or subsystem | Reduces resource or execution cost |
| Usually incremental | Often larger in scope | Measurement-driven |
| Tests protect behaviour | Tests validate replacement | Benchmarks validate improvement |

### Golden rule

Do not rewrite an entire system when a small refactoring would solve the problem.

And do not optimise code merely because it looks slow.

**Measure first, then optimise.** 📊

---

# PART II — CODE QUALITY

# 3. What Is Clean Code? ✨

Imagine two students explain the same mathematical solution.

Student A writes:

```text
x = 5
y = 10
z = x * y
```

Student B writes:

```text
unit_price = 5
quantity = 10
total_price = unit_price * quantity
```

Both calculations are correct.

But the second version communicates its intention more clearly.

That is the essence of readable code.

## 3.1 Definition

Clean Code is code that communicates its purpose clearly, has understandable structure, avoids unnecessary complexity and can be changed safely.

Clean code is not simply code with fewer lines.

Sometimes five extra lines make a program significantly easier to understand.

## 3.2 The reader-first principle

Code is written once but read many times.

A developer may spend more time understanding existing code than writing new code.

Therefore, code should communicate its intent to the next developer.

Imagine the next developer is you, six months from now. 😭

Would you understand what you wrote?

That is a useful quality test.

## 3.3 Clean code characteristics

| Characteristic | Meaning |
|---|---|
| Readability | Easy to understand |
| Simplicity | Avoids unnecessary complexity |
| Consistency | Follows predictable conventions |
| Cohesion | Related responsibilities stay together |
| Low coupling | Avoids unnecessary dependencies |
| Testability | Behaviour can be verified |
| Maintainability | Changes can be made safely |
| Explicitness | Important behaviour is not hidden |
| Reliability | Handles expected failures correctly |
| Documentation | Explains important decisions and contracts |

---

# 4. Meaningful Naming 🏷️

Names are one of the cheapest ways to improve code quality.

Consider:

```python
def f(a, b):
    return a * b
```

What does `f` do?

What do `a` and `b` represent?

We need to inspect the implementation.

Now consider:

```python
def calculate_total_price(unit_price, quantity):
    return unit_price * quantity
```

The intention is obvious.

## 4.1 Variable naming

Bad:

```python
x = 500
y = 3
z = x * y
```

Better:

```python
unit_price = 500
quantity = 3
total_price = unit_price * quantity
```

## 4.2 Function naming

A function name should communicate its responsibility.

| Weak Name | Better Name |
|---|---|
| `do_task()` | `send_notification()` |
| `process()` | `process_payment()` |
| `get()` | `find_student_by_id()` |
| `check()` | `is_valid_email()` |
| `calc()` | `calculate_average_marks()` |
| `handle()` | `handle_login_request()` |

## 4.3 Boolean naming

Boolean variables should communicate a true/false condition.

Bad:

```python
status = True
```

Better:

```python
is_authenticated = True
```

Other useful prefixes:

- `is_`
- `has_`
- `can_`
- `should_`

Examples:

```python
is_active = True
has_permission = False
can_edit = True
should_retry = False
```

## 4.4 Avoid misleading names

Consider:

```python
student_count = ["Aman", "Riya", "Karan"]
```

The variable name suggests an integer, but the value is a list.

Better:

```python
student_names = ["Aman", "Riya", "Karan"]
student_count = len(student_names)
```

## 4.5 Naming conventions across languages

| Language | Common Convention |
|---|---|
| C++ | `snake_case` or project-specific convention |
| Java | `camelCase`, `PascalCase` for classes |
| Python | `snake_case`, `PascalCase` for classes |
| C# | `PascalCase` for public members, `camelCase` for locals |
| JavaScript | `camelCase`, `PascalCase` for classes |
| TypeScript | Similar to JavaScript |
| Kotlin | `camelCase`, `PascalCase` for classes |
| Go | Exported identifiers begin with uppercase |
| Rust | `snake_case` for functions and variables, `PascalCase` for types |

Consistency with the project's established conventions is more important than blindly imposing your favourite style.

---

# 5. Functions Should Have Clear Responsibilities 🎯

Imagine a function called `process_student()`.

Inside it:

- Validates student details.
- Saves the student.
- Sends an email.
- Generates a report.
- Calculates fees.
- Updates attendance.

This function is doing too many things.

It is difficult to test and difficult to modify.

## 5.1 Single-responsibility functions

A better design:

```python
def validate_student(student):
    pass


def save_student(student):
    pass


def send_registration_email(student):
    pass


def generate_student_report(student):
    pass


def calculate_student_fees(student):
    pass
```

Each function has a focused responsibility.

They can be combined through an application-level workflow:

```python
def register_student(student):

    validate_student(student)

    save_student(student)

    send_registration_email(student)

    return student
```

## 5.2 Function size

There is no universal maximum number of lines for a function.

A short function can still be confusing.

A longer function can be perfectly understandable when it represents a cohesive workflow.

Prefer functions that:

- Have a clear purpose.
- Use meaningful names.
- Avoid unrelated operations.
- Limit unnecessary side effects.
- Have manageable inputs and outputs.

## 5.3 Avoid excessive parameters

Bad:

```python
def create_student(
    name,
    email,
    phone,
    address,
    department,
    semester,
    roll_number,
    admission_year
):
    pass
```

When these values belong together, a structured parameter can improve readability.

```python
from dataclasses import dataclass


@dataclass
class StudentDetails:
    name: str
    email: str
    phone: str
    address: str
    department: str
    semester: int
    roll_number: str
    admission_year: int


def create_student(details: StudentDetails):
    pass
```

However, do not create a new class for every small group of parameters without a meaningful domain reason.

---

# PART III — CODE SMELLS

# 6. What Are Code Smells? 👃

Imagine entering a room and noticing an unpleasant smell.

You know something might be wrong, even if you cannot immediately identify the source.

In software, a code smell is a warning sign that the code may have a deeper design or maintenance problem.

A code smell does not necessarily mean the program is incorrect.

It means the structure deserves investigation.

## 6.1 Common code smells

| Code Smell | Meaning |
|---|---|
| Long Method | A function performs too many operations |
| Large Class | A class has too many responsibilities |
| Duplicate Code | Similar logic exists in multiple places |
| Long Parameter List | A function requires too many arguments |
| God Object | One object controls too much of the system |
| Feature Envy | A method depends heavily on another object's data |
| Primitive Obsession | Primitive values represent complex domain concepts poorly |
| Data Clumps | The same group of values repeatedly appears together |
| Shotgun Surgery | One change requires edits across many locations |
| Divergent Change | One class changes for several unrelated reasons |
| Dead Code | Code is no longer used |
| Speculative Generality | Abstractions exist for hypothetical future requirements |
| Inappropriate Intimacy | Classes know too much about each other's internals |
| Message Chains | Code follows long chains of object navigation |
| Temporary Field | A field is only meaningful in limited situations |

Let's examine the most important ones.

---

# 7. Long Method 🧵

A long method contains too many steps or responsibilities.

Bad:

```python
def register_student(student):

    # Validate name
    if not student["name"]:
        raise ValueError("Invalid name")

    # Validate email
    if "@" not in student["email"]:
        raise ValueError("Invalid email")

    # Save student
    print("Saving student")

    # Send email
    print("Sending registration email")

    # Generate report
    print("Generating report")
```

Better:

```python
def register_student(student):

    validate_student(student)

    save_student(student)

    notify_student(student)

    generate_registration_report(student)
```

### Refactoring technique

**Extract Method.**

Move a logical block into a separately named function.

### When to apply it

When a method contains several identifiable responsibilities or complex blocks that can be explained independently.

---

# 8. Large Class and God Object 👑

A God Object is a class that knows too much or does too much.

Bad:

```python
class UniversitySystem:

    def register_student(self):
        pass

    def process_payment(self):
        pass

    def send_email(self):
        pass

    def manage_courses(self):
        pass

    def calculate_result(self):
        pass

    def authenticate_user(self):
        pass

    def generate_report(self):
        pass
```

This class controls almost everything.

A more cohesive design:

```python
class StudentService:
    pass


class PaymentService:
    pass


class NotificationService:
    pass


class CourseService:
    pass


class ExaminationService:
    pass


class AuthenticationService:
    pass


class ReportService:
    pass
```

### Refactoring technique

**Extract Class.**

Move responsibilities into classes that represent meaningful domain or application concepts.

### Important

Do not split one class into twenty tiny classes merely to make the architecture appear sophisticated.

Each extracted class should have a coherent purpose.

---

# 9. Duplicate Code 🔁

Consider:

```python
def calculate_student_fee(amount):
    return amount + amount * 0.18


def calculate_course_fee(amount):
    return amount + amount * 0.18


def calculate_exam_fee(amount):
    return amount + amount * 0.18
```

The same formula appears three times.

If the rate changes, you must update three places.

Better:

```python
def add_tax(amount, tax_rate):
    return amount + amount * tax_rate
```

Usage:

```python
student_fee = add_tax(1000, 0.18)

course_fee = add_tax(2000, 0.18)

exam_fee = add_tax(500, 0.18)
```

### Refactoring technique

**Extract Method** or **Consolidate Duplicate Conditional Fragments**, depending on the situation.

### Important warning

Not every similar-looking block should be combined.

Two pieces of code may look alike but represent different business rules.

Do not create a shared abstraction if it makes the code less understandable or couples unrelated concepts.

---

# 10. Primitive Obsession 🔢

Primitive obsession occurs when primitive types are used to represent concepts that deserve stronger domain meaning.

Example:

```python
student_email = "aman@example.com"
payment_amount = 500
account_status = "ACTIVE"
```

These values are not necessarily wrong.

But as a system grows, they may need additional rules.

For example:

- Email validation.
- Currency handling.
- Account status constraints.
- Unique identifiers.

A stronger model might be:

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class EmailAddress:
    value: str


@dataclass(frozen=True)
class Money:
    amount_minor_units: int
    currency: str
```

Now the application can define meaningful validation and operations around these concepts.

### Why use integer minor units?

For monetary values, binary floating-point arithmetic can produce rounding errors.

For many financial applications, storing amounts as integer minor units or using a suitable decimal type is safer.

For example:

```text
₹125.50 = 12550 paise
```

The appropriate representation depends on the currency and financial requirements.

---

# 11. Feature Envy and Inappropriate Intimacy 🕵️

Suppose one class constantly accesses another class's internal data.

```python
class Student:

    def __init__(self, marks):
        self.marks = marks


class ReportGenerator:

    def calculate_average(self, student):

        total = sum(student.marks)

        return total / len(student.marks)
```

The report generator directly knows the student's internal representation.

A possible improvement:

```python
class Student:

    def __init__(self, marks):
        self.marks = marks

    def calculate_average(self):

        return sum(self.marks) / len(self.marks)
```

Now the behaviour is placed closer to the data it operates on.

But this is not an absolute rule.

If average calculation is genuinely a reporting or domain service responsibility, keeping it outside `Student` may be more appropriate.

The important question is:

**Which component should own this responsibility?**

---

# PART IV — REFACTORING TECHNIQUES

# 12. Extract Method ✂️

Extract Method means moving a logical section of code into a separately named function.

Before:

```python
def generate_invoice(order):

    subtotal = sum(item["price"] for item in order["items"])

    tax = subtotal * 0.18

    total = subtotal + tax

    print("Subtotal:", subtotal)
    print("Tax:", tax)
    print("Total:", total)
```

After:

```python
def calculate_subtotal(items):
    return sum(item["price"] for item in items)


def calculate_tax(subtotal):
    return subtotal * 0.18


def calculate_total(subtotal, tax):
    return subtotal + tax


def generate_invoice(order):

    subtotal = calculate_subtotal(order["items"])

    tax = calculate_tax(subtotal)

    total = calculate_total(subtotal, tax)

    print("Subtotal:", subtotal)
    print("Tax:", tax)
    print("Total:", total)
```

### Benefits

- Smaller logical units.
- Easier testing.
- Better naming.
- Reduced complexity.

---

# 13. Extract Class 🧱

Extract Class moves a group of related responsibilities into a separate class.

Before:

```python
class Student:

    def __init__(self, name, email):
        self.name = name
        self.email = email

    def send_email(self):
        print("Sending email")

    def generate_report(self):
        print("Generating report")
```

After:

```python
class Student:

    def __init__(self, name, email):
        self.name = name
        self.email = email


class StudentNotifier:

    def send_email(self, student):
        print("Sending email to", student.email)


class StudentReportGenerator:

    def generate(self, student):
        print("Generating report for", student.name)
```

The classes now have more focused responsibilities.

---

# 14. Move Method 🚚

Move Method relocates a method to the class or module where it logically belongs.

Before:

```python
class ReportService:

    def calculate_student_average(self, student):

        return sum(student.marks) / len(student.marks)
```

If average calculation is an invariant or core behaviour of the Student domain object, it may belong there.

After:

```python
class Student:

    def __init__(self, marks):
        self.marks = marks

    def calculate_average(self):

        if not self.marks:
            raise ValueError("Marks are unavailable")

        return sum(self.marks) / len(self.marks)
```

The decision depends on domain ownership and architectural boundaries.

---

# 15. Replace Conditional with Polymorphism 🎭

Imagine a payment application.

Bad:

```python
def process_payment(payment_type, amount):

    if payment_type == "CARD":
        print("Processing card payment")

    elif payment_type == "UPI":
        print("Processing UPI payment")

    elif payment_type == "BANK":
        print("Processing bank transfer")
```

As payment types grow, this function becomes increasingly complicated.

We can use polymorphism.

```python
from abc import ABC, abstractmethod


class PaymentProcessor(ABC):

    @abstractmethod
    def process(self, amount):
        pass


class CardPayment(PaymentProcessor):

    def process(self, amount):
        print("Processing card payment:", amount)


class UPIPayment(PaymentProcessor):

    def process(self, amount):
        print("Processing UPI payment:", amount)


class BankTransfer(PaymentProcessor):

    def process(self, amount):
        print("Processing bank transfer:", amount)
```

Usage:

```python
def checkout(processor, amount):

    processor.process(amount)
```

```python
checkout(CardPayment(), 500)

checkout(UPIPayment(), 1000)
```

### Benefits

- Behaviour is separated.
- New implementations can be added.
- Conditional complexity is reduced.
- Testing becomes easier.

### Important

Polymorphism is not always better than a conditional.

For a small, stable set of simple alternatives, a straightforward conditional may be clearer.

Choose based on actual design complexity.

---

# 16. Replace Magic Numbers with Named Constants 🔢

Bad:

```python
if student["attendance"] >= 75:
    print("Eligible")
```

Better:

```python
MINIMUM_ATTENDANCE_PERCENTAGE = 75

if student["attendance"] >= MINIMUM_ATTENDANCE_PERCENTAGE:
    print("Eligible")
```

Now the business rule has a name.

For changing configuration, a named constant may not be sufficient; configuration management may be more appropriate.

---

# 17. Introduce Parameter Object 📦

Before:

```python
def create_student(
    name,
    email,
    phone,
    department,
    semester
):
    pass
```

After:

```python
from dataclasses import dataclass


@dataclass
class StudentRegistration:
    name: str
    email: str
    phone: str
    department: str
    semester: int


def create_student(registration: StudentRegistration):
    pass
```

This groups related information into a meaningful object.

---

# 18. Simplify Conditional Expressions 🧠

Before:

```python
def is_eligible(age):

    if age >= 18:
        return True
    else:
        return False
```

After:

```python
def is_eligible(age):
    return age >= 18
```

This removes unnecessary branching.

However, avoid compressing complex business rules into unreadable one-liners.

---

# PART V — SOLID AND REFACTORING

# 19. Refactoring Through SOLID Principles 🏛️

You already studied SOLID in Module 37.

Now let's apply those principles to existing software.

## 19.1 SRP — Single Responsibility Principle

A module should have one cohesive responsibility or one primary reason to change.

Bad:

```python
class StudentManager:

    def save_student(self):
        pass

    def send_email(self):
        pass

    def generate_invoice(self):
        pass
```

Improvement:

```python
class StudentRepository:
    pass


class NotificationService:
    pass


class InvoiceService:
    pass
```

Refactoring action:

- Extract Class.
- Move Method.
- Separate responsibilities.

## 19.2 OCP — Open/Closed Principle

Software components should support extension without requiring unnecessary modifications to stable existing code.

Bad:

```python
def notify(channel, message):

    if channel == "EMAIL":
        pass

    elif channel == "SMS":
        pass
```

Improvement:

```python
class NotificationProvider:

    def send(self, message):
        raise NotImplementedError
```

Implement separate providers.

Refactoring action:

- Extract Interface.
- Replace Conditional with Polymorphism.
- Introduce Strategy where useful.

## 19.3 LSP — Liskov Substitution Principle

A subtype must preserve the behavioural expectations of its base abstraction.

Consider:

A `Bird` base class with a `fly()` method.

A penguin inherits from Bird but cannot fly.

This design may violate the expected contract.

Better:

```python
class Bird:
    pass


class FlyingBird(Bird):

    def fly(self):
        pass


class Penguin(Bird):
    pass
```

Refactoring action:

- Extract a more appropriate abstraction.
- Separate capabilities.
- Correct inheritance relationships.

## 19.4 ISP — Interface Segregation Principle

Clients should not depend on operations they do not use.

Bad:

```python
class Machine:

    def print_document(self):
        pass

    def scan_document(self):
        pass

    def fax_document(self):
        pass
```

A simple printer may not support scanning or faxing.

Better:

```python
class Printer:
    def print_document(self):
        pass


class Scanner:
    def scan_document(self):
        pass


class Fax:
    def fax_document(self):
        pass
```

Refactoring action:

- Extract Interface.
- Split large interfaces.
- Define capability-specific contracts.

## 19.5 DIP — Dependency Inversion Principle

High-level and low-level modules should depend on abstractions.

Bad:

```python
class StudentService:

    def __init__(self):
        self.database = MySQLDatabase()
```

Better:

```python
class StudentService:

    def __init__(self, repository):
        self.repository = repository
```

Refactoring action:

- Introduce Abstraction.
- Apply Dependency Injection.
- Move implementation details to infrastructure boundaries.

### SOLID summary

| Principle | Common Refactoring Direction |
|---|---|
| SRP | Extract Class |
| OCP | Replace Conditional with Polymorphism |
| LSP | Correct behavioural contracts and hierarchy |
| ISP | Split large interfaces |
| DIP | Introduce abstractions and invert dependencies |

SOLID principles guide decisions; they do not require a separate interface or class for every operation.

---

# PART VI — TESTING BEFORE REFACTORING

# 20. Why Tests Are Essential Before Refactoring 🧪

Imagine you are renovating an electrical system.

Would you remove wires without first checking what they connect to?

Probably not.

Software is similar.

Before changing code, you need evidence of what it currently does.

That evidence often comes from automated tests.

## 20.1 Behaviour preservation

Suppose the original function is:

```python
def calculate_discount(price, percentage):

    return price - (price * percentage / 100)
```

Tests:

```python
def test_calculate_discount():

    assert calculate_discount(1000, 10) == 900

    assert calculate_discount(500, 20) == 400

    assert calculate_discount(100, 0) == 100
```

Now you can restructure the implementation while checking that the same inputs still produce the expected results.

## 20.2 Characterisation tests

Sometimes existing software has no reliable documentation or tests.

You may not know exactly what its behaviour is.

Characterisation tests capture observed behaviour before changing it.

Example:

```python
def test_legacy_discount_behaviour():

    assert legacy_discount(100, 10) == 90
```

These tests help protect existing behaviour.

But be careful: a characterisation test records current behaviour, including possible bugs.

It does not prove that the behaviour is correct.

If the existing behaviour is defective, document the defect and change it intentionally.

## 20.3 Regression testing

Regression testing checks that previously working behaviour remains correct after changes.

Example:

```text
BEFORE REFACTORING
        |
        v
     RUN TESTS
        |
        v
  RECORD BASELINE
        |
        v
    REFACTOR CODE
        |
        v
     RUN TESTS
        |
        v
  COMPARE RESULTS
```

If tests fail, investigate whether:

- A genuine regression occurred.
- The tests were incomplete.
- The expected behaviour intentionally changed.
- The test itself contains an error.

## 20.4 Testing pyramid

```text
                  /\
                 /  \
                / UI \
               / TESTS\
              /--------\
             / INTEGRATION\
            /    TESTS     \
           /----------------\
          /    UNIT TESTS    \
         /____________________\
```

### Unit tests

Verify individual functions or components.

### Integration tests

Verify that components work together.

### End-to-end tests

Verify important complete user workflows.

A balanced test strategy usually needs multiple test levels.

---

# PART VII — SAFE REFACTORING WORKFLOW

# 21. The Professional Refactoring Cycle 🔄

Refactoring should not be random editing.

Use a controlled process.

```text
       IDENTIFY PROBLEM
              |
              v
       UNDERSTAND BEHAVIOUR
              |
              v
       RUN EXISTING TESTS
              |
              v
       PLAN SMALL CHANGE
              |
              v
       REFACTOR CODE
              |
              v
       RUN TESTS AGAIN
              |
              v
       REVIEW THE DIFF
              |
              v
       DOCUMENT THE CHANGE
              |
              v
       COMMIT AND DELIVER
```

## 21.1 Step 1 — Identify the problem

Examples:

- Duplicate validation.
- Large class.
- Complex method.
- Circular dependency.
- Difficult testing.
- Unclear naming.

Do not refactor simply because a file looks old.

## 21.2 Step 2 — Understand the existing behaviour

Read:

- Requirements.
- Documentation.
- Existing tests.
- Call sites.
- Error handling.
- Dependencies.

You must understand what the code currently does before changing its structure.

## 21.3 Step 3 — Establish a baseline

Run:

- Unit tests.
- Integration tests.
- Static analysis.
- Build checks.
- Relevant benchmarks if performance matters.

Record the current state.

## 21.4 Step 4 — Make small changes

Prefer small, focused refactoring operations.

For example:

1. Rename a confusing variable.
2. Run tests.
3. Extract a function.
4. Run tests.
5. Remove duplication.
6. Run tests.

This makes failures easier to investigate.

## 21.5 Step 5 — Review the diff

Inspect exactly what changed.

Check:

- Did the public API change?
- Were error conditions preserved?
- Did dependencies increase?
- Were tests removed?
- Was unrelated functionality modified?
- Did generated files change unexpectedly?

## 21.6 Step 6 — Deliver

Create a meaningful commit and explain:

- What was changed.
- Why it was changed.
- What behaviour was preserved.
- Which tests were executed.
- Any known risks.

---

# PART VIII — REFACTORING ACROSS PROGRAMMING LANGUAGES

# 22. Multi-Language Refactoring 🌍

The principles of refactoring are language-independent.

However, implementation details differ.

## 22.1 C++20/23

Common refactoring opportunities:

- Extract functions.
- Replace raw ownership with RAII.
- Introduce smart pointers where ownership requires them.
- Reduce unnecessary copying.
- Simplify templates.
- Improve const-correctness.
- Separate headers and implementation.
- Reduce compile-time dependencies.
- Replace complex inheritance with composition where appropriate.

Example:

Before:

```cpp
class StudentService {
public:
    void registerStudent() {
        MySQLRepository repository;
        repository.save();
    }
};
```

After:

```cpp
class Repository {
public:
    virtual void save() = 0;
    virtual ~Repository() = default;
};


class StudentService {
private:
    Repository& repository;

public:
    explicit StudentService(Repository& repo)
        : repository(repo) {}

    void registerStudent() {
        repository.save();
    }
};
```

The service now receives its dependency.

Important C++ considerations:

- Respect object lifetime.
- Do not return references to destroyed local objects.
- Avoid unnecessary ownership through raw pointers.
- Use virtual destructors for polymorphic base classes intended for deletion through base pointers.
- Preserve exception-safety guarantees.
- Use standard containers and RAII.

## 22.2 Java

Common opportunities:

- Extract methods and classes.
- Introduce interfaces where substitution is useful.
- Replace duplicated conditionals with polymorphism.
- Use immutable value objects.
- Apply constructor injection.
- Simplify exception handling.
- Reduce unnecessary inheritance.
- Use records for suitable data carriers.

Example:

```java
class StudentService {

    private final StudentRepository repository;

    StudentService(StudentRepository repository) {
        this.repository = repository;
    }

    void register() {
        repository.save();
    }
}
```

Use IDE refactoring features where appropriate, but inspect the result.

## 22.3 Python

Common opportunities:

- Extract functions.
- Introduce dataclasses.
- Use Protocols or ABCs at meaningful boundaries.
- Simplify control flow.
- Replace duplicated logic.
- Improve type hints.
- Use context managers.
- Separate domain logic from infrastructure.

Example:

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Student:
    student_id: int
    name: str
    email: str


def format_student(student: Student) -> str:

    return f"{student.student_id}: {student.name}"
```

Python's dynamic nature does not remove the need for clear contracts.

## 22.4 C#

Common opportunities:

- Extract methods and classes.
- Introduce interfaces.
- Use records for suitable value-like data.
- Apply constructor injection.
- Reduce oversized services.
- Use nullable reference type analysis.
- Simplify LINQ expressions.
- Implement proper disposal.

Example:

```csharp
public class StudentService
{
    private readonly IStudentRepository _repository;

    public StudentService(IStudentRepository repository)
    {
        _repository = repository;
    }
}
```

## 22.5 JavaScript and TypeScript

Common opportunities:

- Extract reusable functions.
- Separate UI from business logic.
- Use modules with clear responsibilities.
- Replace deeply nested callbacks with clearer asynchronous flows.
- Introduce suitable interfaces and types.
- Reduce unnecessary state.
- Improve component composition.

Example:

```typescript
interface Student {
    id: number;
    name: string;
}

function formatStudent(student: Student): string {
    return `${student.id}: ${student.name}`;
}
```

Remember:

TypeScript interfaces generally disappear during compilation.

Runtime validation is still required for untrusted external data.

## 22.6 Kotlin

Common opportunities:

- Extract functions.
- Use data classes.
- Reduce unnecessary inheritance.
- Use interfaces and delegation.
- Apply null safety.
- Separate platform-specific infrastructure from domain logic.

## 22.7 Go

Common opportunities:

- Extract cohesive packages.
- Simplify error handling.
- Reduce giant structs.
- Use small interfaces.
- Improve dependency direction.
- Prefer composition over inheritance-like structures.
- Remove unnecessary abstractions.

## 22.8 Rust

Common opportunities:

- Clarify ownership.
- Reduce unnecessary cloning.
- Improve borrowing.
- Extract cohesive modules.
- Use enums for explicit state modelling.
- Improve error handling with `Result`.
- Introduce traits where useful.
- Simplify generic bounds.

### Cross-language lesson

Good refactoring respects the language's natural programming model.

Do not force C++-style inheritance into Go or Rust.

Do not force Java-style interfaces into every Python function.

Use idiomatic abstractions.

---

# PART IX — TECHNICAL DEBT

# 23. What Is Technical Debt? 💳

Imagine borrowing money.

You receive something useful today.

But you must pay it back later, often with interest.

Technical debt works similarly.

A team may choose a quick implementation to meet a deadline.

That decision may increase future maintenance costs.

## 23.1 Definition

Technical debt represents the future cost of maintaining or extending a system because of previous implementation or design decisions.

Examples:

- Duplicated business logic.
- Missing tests.
- Outdated dependencies.
- Poor architecture.
- Incomplete documentation.
- Security weaknesses.
- Temporary workarounds.
- Excessive coupling.

## 23.2 Visualisation

```text
           QUICK IMPLEMENTATION
                    |
                    v
             SHORT-TERM SPEED
                    |
                    v
             TECHNICAL DEBT
                    |
          +---------+---------+
          |         |         |
          v         v         v
       MORE       MORE      MORE
      CHANGES     BUGS     COMPLEXITY
          |         |         |
          +---------+---------+
                    |
                    v
            HIGHER FUTURE COST
```

## 23.3 Is all technical debt bad?

No.

Some technical debt is intentional.

For example:

A startup may choose a simple database design to validate a product quickly.

That can be reasonable if:

- The decision is understood.
- The risk is documented.
- The debt has an owner.
- A repayment strategy exists.
- The system remains safe enough for its current use.

Unmanaged technical debt is the bigger problem.

## 23.4 Types of technical debt

| Type | Example |
|---|---|
| Code debt | Duplicate or unreadable code |
| Architecture debt | Incorrect module boundaries |
| Test debt | Missing automated tests |
| Documentation debt | Outdated technical instructions |
| Dependency debt | Outdated or vulnerable packages |
| Infrastructure debt | Fragile deployment setup |
| Security debt | Known but unresolved security weaknesses |

## 23.5 Technical debt prioritisation

Not every problem deserves immediate attention.

Evaluate:

- Business impact.
- Security risk.
- Frequency of change.
- Failure probability.
- Maintenance cost.
- Remediation cost.
- Dependency impact.

A useful qualitative model:

```text
PRIORITY =
IMPACT × LIKELIHOOD × EXPOSURE
```

This is a prioritisation heuristic, not a universal mathematical law.

Security-critical issues may require immediate action even when they are difficult to quantify.

---

# PART X — MAINTAINABLE ARCHITECTURE

# 24. What Is Maintainability? 🏗️

Maintainability describes how easily software can be understood, corrected, modified, tested and extended.

Imagine two applications.

### Application A

- One giant file.
- Unclear naming.
- Repeated logic.
- No tests.
- Hidden dependencies.

### Application B

- Clear modules.
- Focused responsibilities.
- Explicit dependencies.
- Automated tests.
- Useful documentation.

Both may produce the same output.

But Application B is generally easier to maintain.

## 24.1 Important maintainability qualities

| Quality | Meaning |
|---|---|
| Modularity | Components have controlled boundaries |
| Readability | Developers understand the code |
| Testability | Behaviour can be verified |
| Extensibility | New functionality can be added safely |
| Changeability | Existing behaviour can be modified predictably |
| Analysability | Problems can be investigated |
| Reusability | Components can be used in appropriate contexts |
| Portability | Software can operate across supported environments |

## 24.2 Architecture should support change

Software requirements change.

A maintainable architecture should make likely changes manageable.

For example:

```text
                PAYMENT SERVICE
                       |
                       v
                PAYMENT CONTRACT
                       |
             +---------+---------+
             |         |         |
             v         v         v
            UPI       CARD      BANK
```

Adding a new payment provider should not require rewriting unrelated student management logic.

## 24.3 Avoid overengineering

A maintainable architecture is not necessarily a complicated architecture.

A small application may need only:

- A few modules.
- A clear database layer.
- Simple services.
- Automated tests.

It may not need:

- Microservices.
- A plugin framework.
- Multiple abstraction layers.
- A complex DI container.
- Distributed messaging.

Use the simplest architecture that adequately supports current requirements and reasonably expected change.

---

# PART XI — API AND BACKWARD COMPATIBILITY

# 25. Refactoring Public APIs Safely 🔌

Sometimes internal refactoring affects a public API.

For example:

```python
def calculate_fee(amount):
    pass
```

Other parts of the application may depend on this function.

Changing its name or parameters can break those consumers.

## 25.1 Internal versus external interfaces

```text
          PUBLIC API
               |
               v
         INTERNAL LOGIC
               |
               v
       PRIVATE IMPLEMENTATION
```

You can often improve private implementation details without changing the public API.

However, public API changes require additional care.

## 25.2 Backward compatibility

Backward compatibility means newer software continues to support relevant behaviours or interfaces expected by existing consumers.

Examples:

- API endpoint compatibility.
- Function signature compatibility.
- Database schema compatibility.
- File format compatibility.
- Protocol compatibility.

## 25.3 Safe API evolution

Possible techniques:

1. Introduce a new method.
2. Keep the old method temporarily.
3. Mark the old method as deprecated.
4. Update internal consumers.
5. Notify external consumers.
6. Remove the old method in a planned breaking release.

## 25.4 Semantic versioning

Semantic Versioning commonly uses:

```text
MAJOR.MINOR.PATCH
```

- **MAJOR:** Incompatible public API changes.
- **MINOR:** Backward-compatible functionality additions.
- **PATCH:** Backward-compatible fixes.

The exact policy depends on the project's versioning contract.

A private internal refactoring normally does not require a public major-version change if no public contract changes.

---

# PART XII — DOCUMENTATION AND ENGINEERING DECISIONS

# 26. Documentation as Part of Maintainability 📝

Code explains implementation.

Documentation explains context, usage and important decisions.

Useful documentation includes:

- README.
- Architecture overview.
- API documentation.
- Setup instructions.
- Development workflow.
- Testing instructions.
- Deployment instructions.
- Troubleshooting guide.
- Architecture Decision Records.

## 26.1 Architecture Decision Records (ADRs)

An ADR records an important architectural decision and its reasoning.

Example:

```markdown
# ADR-001: Use a Modular Monolith

## Status
Accepted

## Context
The university application is initially maintained
by a small development team.

## Decision
Use a modular monolith with explicit module boundaries.

## Consequences
- Simpler deployment.
- In-process communication.
- Easier local development.
- Module boundaries must be enforced.
- Independent deployment is not initially available.
```

ADRs help future developers understand why the architecture looks the way it does.

## 26.2 Documentation should remain accurate

Outdated documentation can be worse than missing documentation.

Whenever architecture changes, review the relevant documentation.

Do not document every trivial implementation detail.

Focus on information that helps people understand, operate and change the system.

---

# PART XIII — CODE REVIEW

# 27. What Is Code Review? 🤝

Imagine a student solves a difficult programming problem.

Before submitting it, another student checks:

- Is the logic correct?
- Are there edge cases?
- Is the code readable?
- Are there mistakes?
- Can it be improved?

This is the basic idea of code review.

In professional software development, code review is a structured examination of proposed changes by other developers.

## 27.1 Why code review matters

Code review can identify:

- Logic errors.
- Security vulnerabilities.
- Missing tests.
- Poor naming.
- Unnecessary complexity.
- Architecture violations.
- Performance problems.
- Compatibility issues.

It also improves shared understanding of the codebase.

## 27.2 Code review workflow

```text
         DEVELOPER
             |
             v
       CREATE BRANCH
             |
             v
       IMPLEMENT CHANGE
             |
             v
        WRITE TESTS
             |
             v
       OPEN PULL REQUEST
             |
             v
       REVIEW BY TEAM
             |
       +-----+------+
       |            |
       v            v
    APPROVED     CHANGES
       |            |
       v            v
     MERGE       REVISE
                    |
                    v
                 REVIEW
```

## 27.3 What should reviewers examine?

### Correctness

- Does the code implement the requirement?
- Are edge cases handled?
- Are failure conditions understood?

### Design

- Are responsibilities clear?
- Are dependencies appropriate?
- Does the change respect module boundaries?

### Readability

- Are names meaningful?
- Is the logic understandable?
- Is complexity justified?

### Testing

- Are relevant tests included?
- Are tests meaningful?
- Are important failure paths covered?

### Security

- Is input validated?
- Are permissions enforced?
- Are secrets protected?
- Are dangerous operations controlled?

### Reliability

- Are resources cleaned up?
- Are timeouts and errors handled?
- Are concurrency concerns addressed?

### Compatibility

- Are public APIs preserved?
- Are database migrations safe?
- Are supported versions respected?

## 27.4 How to write good review comments

Bad:

> This code is bad.

Better:

> This method currently performs both persistence and notification. Could we move notification into a separate component so that persistence can be tested independently?

A good review comment:

- Identifies the issue.
- Explains the impact.
- Suggests a possible improvement.
- Remains respectful.
- Distinguishes mandatory changes from optional suggestions.

## 27.5 Review comment categories

| Category | Meaning |
|---|---|
| Blocker | Must be fixed before merge |
| Major | Significant correctness or design issue |
| Minor | Small improvement |
| Suggestion | Optional enhancement |
| Question | Requests clarification |
| Praise | Highlights good engineering |

A code review is not a competition to find the most mistakes.

Its purpose is to improve software quality.

---

# PART XIV — AUTOMATED QUALITY TOOLS

# 28. Static Analysis, Formatting and Quality Gates 🔍

Professional developers do not rely entirely on manual code inspection.

They use automated tools.

## 28.1 Formatting

Formatters enforce consistent code layout.

Examples:

| Language | Tool |
|---|---|
| C++ | clang-format |
| Python | Black, Ruff formatter |
| Java | Google Java Format |
| C# | dotnet format |
| JavaScript/TypeScript | Prettier |
| Go | gofmt |
| Rust | rustfmt |

Formatting reduces unproductive debates about whitespace.

## 28.2 Linting

Linters identify suspicious or inconsistent code patterns.

Examples:

| Language | Tool |
|---|---|
| C++ | clang-tidy |
| Python | Ruff, Pylint |
| Java | Checkstyle, PMD |
| C# | Roslyn analyzers |
| TypeScript | ESLint |
| Go | golangci-lint |
| Rust | Clippy |

## 28.3 Static analysis

Static analysis examines code without executing the complete application.

It can detect:

- Potential bugs.
- Unused variables.
- Unsafe patterns.
- Type problems.
- Certain security issues.
- Complexity warnings.

## 28.4 Code quality platforms

Examples include:

- SonarQube.
- CodeQL.
- Semgrep.
- Language-specific analyzers.

No tool detects every possible defect.

Automated analysis complements human reasoning and testing.

## 28.5 Quality gates

A quality gate is a set of conditions that must pass before a change can be accepted or released.

Example:

```text
PULL REQUEST
     |
     v
BUILD SUCCESS
     |
     v
UNIT TESTS PASS
     |
     v
LINTER PASS
     |
     v
SECURITY CHECKS PASS
     |
     v
REVIEW APPROVED
     |
     v
MERGE ALLOWED
```

The exact quality gates should reflect project risk and requirements.

---

# PART XV — PERFORMANCE AND REFACTORING

# 29. Refactoring Without Accidentally Damaging Performance ⚡

A cleaner design is valuable, but it should not introduce unacceptable performance regressions.

For example:

Before:

```python
def calculate_total(values):
    return sum(values)
```

After:

```python
def calculate_total(values):

    result = 0

    for value in values:
        result += value

    return result
```

Both have linear time complexity.

The second implementation may be more verbose without offering any benefit in Python.

A refactoring should not make code more complicated without a reason.

## 29.1 Big-O considerations

Understand the algorithmic cost of operations.

| Operation | Typical Complexity |
|---|---|
| Array indexing | O(1) |
| Linear search | O(n) |
| Binary search | O(log n) |
| Hash table lookup | Average O(1) |
| Sorting comparison-based data | O(n log n) typical |

Actual performance depends on implementation, data distribution, hardware and workload.

## 29.2 Profiling

Profiling measures where a program spends time or memory.

Useful tools:

- Python: `cProfile`, `tracemalloc`.
- C++: `perf`, Valgrind tools, platform profilers.
- Java: Java Flight Recorder, VisualVM.
- C#: dotnet-counters, dotnet-trace, BenchmarkDotNet.
- JavaScript: browser performance tools, Node.js profiler.
- Go: `pprof`.
- Rust: `perf`, Criterion and profiling tools.

## 29.3 Performance workflow

```text
       OBSERVE SLOWDOWN
              |
              v
       PROFILE APPLICATION
              |
              v
       IDENTIFY BOTTLENECK
              |
              v
       DESIGN IMPROVEMENT
              |
              v
       IMPLEMENT CHANGE
              |
              v
       BENCHMARK AGAIN
              |
              v
       VERIFY CORRECTNESS
```

Never assume that a visually complicated function is necessarily the performance bottleneck.

---

# PART XVI — SECURITY-FOCUSED REFACTORING

# 30. Refactoring for Secure Software 🔐

Security is not a separate final activity.

Code quality and security influence each other.

Consider:

```python
def get_user(user_id):

    query = "SELECT * FROM users WHERE id = " + user_id

    return database.execute(query)
```

This pattern may create SQL injection risk if untrusted input is concatenated into SQL.

A safer approach uses parameterised queries.

```python
def get_user(user_id):

    query = "SELECT * FROM users WHERE id = ?"

    return database.execute(query, (user_id,))
```

The exact parameter syntax depends on the database driver.

## 30.1 Security refactoring objectives

- Remove hardcoded secrets.
- Validate untrusted input.
- Use parameterised database queries.
- Enforce authorisation.
- Apply safe output encoding.
- Avoid insecure deserialisation.
- Use secure cryptographic APIs.
- Remove vulnerable dependencies.
- Apply least privilege.
- Improve error handling without leaking sensitive information.

## 30.2 Security regression testing

After a security-related refactoring, verify both:

- Expected functionality still works.
- The original vulnerability is actually addressed.

A cleaner-looking function does not automatically mean a safer function.

---

# PART XVII — REAL-WORLD ENGINEERING CASE STUDY

# 31. Case Study — Refactoring a University Management System 🏫

Suppose we inherit an old university management application.

Its structure looks like this:

```text
              UNIVERSITY SYSTEM
                      |
                      v
              UNIVERSITY MANAGER
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
    STUDENTS        PAYMENTS       COURSES
       |              |              |
       +--------------+--------------+
                      |
                      v
                 DATABASE
```

The `UniversityManager` class performs nearly everything.

Problems:

1. Student logic is mixed with payment logic.
2. Notification code is duplicated.
3. Database implementation is hardcoded.
4. Tests require a real database.
5. One small change affects several modules.
6. Error handling is inconsistent.
7. No clear module ownership exists.

## 31.1 Step 1 — Identify code smells

| Problem | Code Smell |
|---|---|
| Giant UniversityManager | God Object |
| Repeated email logic | Duplicate Code |
| Complex registration method | Long Method |
| Direct MySQL construction | Tight Coupling |
| Mixed responsibilities | Low Cohesion |
| Repeated conditionals | Conditional Complexity |

## 31.2 Step 2 — Define the target structure

```text
             UNIVERSITY APPLICATION
                       |
         +-------------+-------------+
         |             |             |
         v             v             v
    STUDENT MODULE  PAYMENT MODULE  COURSE MODULE
         |             |             |
         v             v             v
    STUDENT API    PAYMENT API    COURSE API
         |             |             |
         +-------------+-------------+
                       |
                       v
                INFRASTRUCTURE
                       |
              +--------+--------+
              |        |        |
              v        v        v
           DATABASE  EMAIL    STORAGE
```

## 31.3 Step 3 — Apply refactoring

- Extract StudentService.
- Extract PaymentService.
- Extract CourseService.
- Extract NotificationService.
- Introduce repository abstractions.
- Apply constructor injection.
- Consolidate duplicated validation.
- Add automated tests.
- Document module boundaries.

## 31.4 Step 4 — Verify behaviour

Run:

- Unit tests.
- Integration tests.
- Registration workflow tests.
- Payment workflow tests.
- Course enrolment tests.
- Security tests.

## 31.5 Step 5 — Document the architecture

Create:

- Updated class diagrams.
- Dependency graph.
- Module contracts.
- Architecture decisions.
- Testing report.
- Refactoring summary.

The result is not simply fewer lines of code.

The result is a system that is easier to understand, test, change and extend.

---

# PART XVIII — PRACTICAL CODING LABORATORY

# 32. Refactoring Laboratory 🧪

Complete the following exercises progressively.

## Lab 01 — Code Smell Detection

**Objective:** Identify structural problems.

Tasks:

- Analyse a deliberately poorly written application.
- Find long methods.
- Find duplicate code.
- Identify God Objects.
- Identify tight coupling.
- Record your findings.

Deliverable:

`LAB-42-01-CODE-SMELL-DETECTION/`

## Lab 02 — Naming Refactoring

**Objective:** Improve readability.

Tasks:

- Rename unclear variables.
- Rename misleading functions.
- Improve Boolean names.
- Follow language conventions.
- Review readability.

Deliverable:

`LAB-42-02-NAMING-REFACTORING/`

## Lab 03 — Extract Method

**Objective:** Split large functions into cohesive operations.

Tasks:

- Select a long function.
- Identify logical blocks.
- Extract methods.
- Preserve behaviour.
- Add tests.

Deliverable:

`LAB-42-03-EXTRACT-METHOD/`

## Lab 04 — Extract Class

**Objective:** Separate mixed responsibilities.

Tasks:

- Identify a class with multiple unrelated responsibilities.
- Extract suitable classes.
- Define interfaces.
- Update callers.
- Test interactions.

Deliverable:

`LAB-42-04-EXTRACT-CLASS/`

## Lab 05 — Remove Duplicate Code

**Objective:** Consolidate genuinely shared logic.

Tasks:

- Find duplicate validation.
- Find repeated calculations.
- Extract reusable behaviour.
- Avoid over-generalisation.

Deliverable:

`LAB-42-05-DUPLICATE-REMOVAL/`

## Lab 06 — Replace Conditional with Polymorphism

**Objective:** Apply polymorphic design.

Tasks:

- Build a payment processor.
- Implement multiple payment types.
- Replace an expanding conditional.
- Test every implementation.

Deliverable:

`LAB-42-06-POLYMORPHISM-REFACTORING/`

## Lab 07 — Apply SOLID Refactoring

**Objective:** Improve class and dependency design.

Tasks:

- Apply SRP.
- Apply OCP where appropriate.
- Review substitutability.
- Apply ISP.
- Apply DIP.

Deliverable:

`LAB-42-07-SOLID-REFACTORING/`

## Lab 08 — Refactoring with Automated Tests

**Objective:** Preserve behaviour.

Tasks:

- Write baseline tests.
- Refactor a function.
- Run regression tests.
- Add edge-case tests.
- Review test coverage.

Deliverable:

`LAB-42-08-SAFE-REFACTORING/`

## Lab 09 — Technical Debt Assessment

**Objective:** Evaluate maintenance risks.

Tasks:

- Inspect a codebase.
- Categorise technical debt.
- Evaluate impact and likelihood.
- Prioritise remediation.
- Create a repayment plan.

Deliverable:

`LAB-42-09-TECHNICAL-DEBT/`

## Lab 10 — API Compatibility Refactoring

**Objective:** Improve internals without breaking consumers.

Tasks:

- Identify public APIs.
- Refactor internal implementation.
- Preserve public signatures.
- Test existing clients.
- Document compatibility.

Deliverable:

`LAB-42-10-API-COMPATIBILITY/`

## Lab 11 — Code Review Simulation

**Objective:** Practise professional review.

Tasks:

- Review a pull request.
- Identify correctness problems.
- Identify code smells.
- Check tests.
- Write constructive review comments.
- Approve or request changes with reasons.

Deliverable:

`LAB-42-11-CODE-REVIEW/`

## Lab 12 — Multi-Language Refactoring

**Objective:** Compare language-specific engineering.

Perform similar refactoring exercises in:

- C++20/23.
- Java.
- Python.
- C#.
- TypeScript.
- Go.
- Rust.

Compare:

- Abstraction.
- Ownership.
- Memory.
- Error handling.
- Testing.
- Language idioms.

Deliverable:

`LAB-42-12-MULTI-LANGUAGE-REFACTORING/`

---

# PART XIX — INTERNSHIP ASSIGNMENT

# 33. Assignment — University Management System Refactoring 🏫

**Assignment ID:** `STAGE-VII-M42-A01`  
**Difficulty:** Intermediate → Advanced  
**Training Progression:** L2 → L3

## 33.1 Problem statement

You receive an existing University Management System containing poor design decisions.

Your responsibility is to improve the internal architecture without unintentionally changing existing business behaviour.

The system must support:

- Student registration.
- Faculty management.
- Course management.
- Course enrolment.
- Payment processing.
- Notifications.
- Examination reports.
- Database persistence.

## 33.2 Initial codebase requirements

Your initial implementation should deliberately contain selected problems:

- A large service class.
- Duplicate validation.
- Tight database coupling.
- Complex conditional logic.
- Inconsistent naming.
- Limited automated tests.

This gives you realistic refactoring experience.

## 33.3 Target engineering requirements

1. Separate responsibilities.
2. Improve naming and readability.
3. Reduce genuine duplication.
4. Introduce appropriate abstractions.
5. Apply SOLID principles.
6. Use dependency injection.
7. Eliminate accidental dependency cycles.
8. Add automated tests.
9. Preserve existing business behaviour unless a change is explicitly approved.
10. Document architectural decisions.
11. Use professional Git workflows.
12. Complete a code review.

## 33.4 Suggested repository structure

```text
STAGE-VII-M42-A01/
│
├── README.md
│
├── docs/
│   ├── PROJECT_REQUIREMENTS.md
│   ├── INITIAL_ARCHITECTURE.md
│   ├── CODE_SMELL_REPORT.md
│   ├── TECHNICAL_DEBT_REGISTER.md
│   ├── REFACTORING_PLAN.md
│   ├── TARGET_ARCHITECTURE.md
│   ├── MODULE_BOUNDARIES.md
│   ├── DEPENDENCY_GRAPH.md
│   ├── TEST_STRATEGY.md
│   ├── API_COMPATIBILITY.md
│   ├── SECURITY_REVIEW.md
│   ├── PERFORMANCE_REPORT.md
│   ├── CODE_REVIEW_REPORT.md
│   └── PROJECT_REVIEW.md
│
├── src/
│   ├── student/
│   ├── faculty/
│   ├── course/
│   ├── payment/
│   ├── notification/
│   ├── examination/
│   └── infrastructure/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   └── regression/
│
└── examples/
```

## 33.5 Required evidence

- Initial architecture.
- Code smell inventory.
- Refactoring plan.
- Updated architecture.
- Before/after code comparisons.
- Automated tests.
- Regression test results.
- Technical debt register.
- Code review.
- Git commit history.
- Final engineering report.

---

# PART XX — ADVANCED ENGINEERING CHALLENGE

# 34. Challenge — DHritii Maintainability and Architecture Refactoring 🤖

**Challenge ID:** `STAGE-VII-M42-C01`  
**Difficulty:** Advanced

Design a refactoring programme for a complex AI companion operating system.

The application may contain:

- AI model orchestration.
- Semantic memory.
- Retrieval and ranking.
- Authentication.
- Storage.
- Voice processing.
- Tool execution.
- Background agents.
- Notifications.
- Plugin systems.
- User interfaces.
- API integrations.

## 34.1 Objective

Improve maintainability without casually replacing the entire system.

Your refactoring strategy must preserve existing contracts and verified behaviour unless a deliberate change is approved.

## 34.2 Investigation areas

### Code quality

- Duplicate logic.
- Large modules.
- Long functions.
- Poor naming.
- Inconsistent error handling.

### Architecture

- Circular dependencies.
- Unclear module boundaries.
- Infrastructure leaking into domain logic.
- Unnecessary shared state.
- Excessive coupling.

### Reliability

- Missing tests.
- Resource lifecycle issues.
- Background task failures.
- Unhandled external service errors.

### Security

- Authentication boundaries.
- Authorisation checks.
- Secret handling.
- Input validation.
- Plugin permissions.
- Tool execution safeguards.

### Performance

- Expensive repeated operations.
- Unnecessary data copying.
- Memory retention.
- Database query inefficiency.
- Slow external calls.

## 34.3 Refactoring roadmap

```text
          SYSTEM BASELINE
                 |
                 v
          ARCHITECTURE AUDIT
                 |
                 v
          CODE SMELL ANALYSIS
                 |
                 v
          TECHNICAL DEBT REVIEW
                 |
                 v
          TEST COVERAGE REVIEW
                 |
                 v
          PRIORITISED REFACTORING
                 |
                 v
          INCREMENTAL CHANGES
                 |
                 v
          REGRESSION VALIDATION
                 |
                 v
          ARCHITECTURE REVIEW
                 |
                 v
          PRODUCTION READINESS
```

## 34.4 Required documentation

```text
STAGE-VII-M42-C01/
│
├── README.md
│
├── docs/
│   ├── SYSTEM_BASELINE.md
│   ├── ARCHITECTURE_AUDIT.md
│   ├── CODE_SMELL_REGISTER.md
│   ├── TECHNICAL_DEBT_REGISTER.md
│   ├── REFACTORING_ROADMAP.md
│   ├── DEPENDENCY_REVIEW.md
│   ├── MODULE_OWNERSHIP.md
│   ├── API_COMPATIBILITY.md
│   ├── TEST_COVERAGE_REVIEW.md
│   ├── SECURITY_REFACTORING.md
│   ├── PERFORMANCE_BASELINE.md
│   ├── ARCHITECTURE_DECISIONS.md
│   ├── CHANGE_VALIDATION.md
│   └── FINAL_ENGINEERING_REVIEW.md
│
├── src/
│
├── tests/
│
└── reports/
```

## 34.5 Success criteria

- Existing critical behaviour remains verified.
- Major code smells are documented.
- Refactoring priorities are justified.
- Module responsibilities are clear.
- Dependency boundaries are improved.
- Tests protect important workflows.
- Security requirements are preserved.
- Performance is measured where relevant.
- Architecture decisions are documented.
- Changes are reviewable and traceable.

---

# PART XXI — PROFESSIONAL ENGINEERING WORKFLOW

# 35. How to Refactor Like an Engineering Intern 👨‍💻

Follow this workflow when receiving a real-world refactoring task.

### Step 1 — Understand the issue 📖

Read the task description and identify the expected outcome.

### Step 2 — Explore the codebase 🔍

Understand relevant files, modules, dependencies and call sites.

### Step 3 — Reproduce the current behaviour 🧪

Run the application and relevant tests.

### Step 4 — Identify the design problem 🧠

Find code smells and explain their actual impact.

### Step 5 — Propose a small refactoring plan 📝

Define the scope and expected changes.

### Step 6 — Implement incrementally 🔧

Use small, understandable changes.

### Step 7 — Validate behaviour ✅

Run unit, integration and regression tests.

### Step 8 — Review quality 🔍

Check naming, complexity, dependencies, security and maintainability.

### Step 9 — Inspect the diff 📋

Ensure unrelated changes are not included.

### Step 10 — Open a pull request 🤝

Explain the motivation, implementation and validation evidence.

### Step 11 — Respond to review feedback 💬

Discuss feedback constructively and update the implementation.

### Step 12 — Deliver 🚀

Merge only after the required checks and approvals pass.

---

# PART XXII — COMMON REFACTORING MISTAKES

# 36. Mistakes That Make Code Worse Instead of Better 🚨

| Mistake | Why It Is Dangerous | Better Approach |
|---|---|---|
| Refactoring without understanding behaviour | May introduce regressions | Inspect requirements and tests |
| Changing everything at once | Failures become difficult to diagnose | Make incremental changes |
| Refactoring without tests | Behaviour may silently change | Establish test coverage first |
| Creating too many tiny classes | Increases unnecessary complexity | Extract meaningful responsibilities |
| Creating interfaces everywhere | Adds abstraction without value | Introduce abstractions at real boundaries |
| Removing code based only on appearance | May break hidden consumers | Search references and validate behaviour |
| Treating every code smell as a mandatory fix | Creates unnecessary churn | Evaluate actual impact |
| Optimising without profiling | Wastes time and may worsen code | Measure first |
| Ignoring public API compatibility | Breaks existing consumers | Version and migrate deliberately |
| Removing comments without understanding them | Can lose important context | Verify whether the comment explains a non-obvious decision |
| Replacing inheritance everywhere | Can create unnecessary composition layers | Choose relationships based on the domain |
| Using design patterns unnecessarily | Overcomplicates simple solutions | Apply patterns when they solve real problems |
| Ignoring security during refactoring | May preserve or introduce vulnerabilities | Include security review |
| Treating code formatting as refactoring | Formatting alone does not improve architecture | Address structural problems too |

---

# PART XXIII — INTERVIEW PREPARATION

# 37. Refactoring and Clean Code Interview Questions 🎤

### Q1. What is refactoring?

Refactoring is improving the internal structure of software while preserving its externally observable behaviour.

### Q2. Why is refactoring important?

It improves readability, maintainability, testability and extensibility.

### Q3. What is clean code?

Code that communicates its intent clearly and can be understood, tested and maintained without unnecessary complexity.

### Q4. What is a code smell?

A structural warning sign that may indicate a deeper design or maintenance problem.

### Q5. What is a long method?

A method that contains too many operations or responsibilities and becomes difficult to understand or maintain.

### Q6. What is a God Object?

A class that takes responsibility for too much of an application's behaviour.

### Q7. What is duplicate code?

Repeated implementation of the same or genuinely shared logic in multiple locations.

### Q8. What is Extract Method?

A refactoring technique that moves a logical block of code into a separately named function.

### Q9. What is Extract Class?

A technique that moves related responsibilities from an oversized class into a more cohesive class.

### Q10. What is Replace Conditional with Polymorphism?

A technique that replaces expanding type-based conditional logic with polymorphic implementations when appropriate.

### Q11. What is technical debt?

Future maintenance cost caused by earlier implementation or design decisions.

### Q12. Is all technical debt bad?

No. Some debt is intentional and acceptable when documented, controlled and prioritised.

### Q13. What is regression testing?

Testing that verifies previously working behaviour remains correct after changes.

### Q14. Why should tests exist before refactoring?

They provide evidence of existing behaviour and help detect unintended changes.

### Q15. What is a characterisation test?

A test that records observed behaviour of an existing system, especially when formal specifications are incomplete.

### Q16. What is maintainability?

The ease with which software can be understood, modified, corrected and extended.

### Q17. What is the difference between refactoring and rewriting?

Refactoring improves internal structure while preserving behaviour; rewriting replaces an implementation and may change behaviour or architecture.

### Q18. What is the difference between refactoring and optimisation?

Refactoring focuses on internal design; optimisation focuses on execution or resource efficiency.

### Q19. What is technical debt repayment?

The deliberate effort to reduce accumulated maintenance and design costs.

### Q20. What is a code review?

A structured examination of proposed changes to evaluate correctness, design, quality, security and maintainability.

### Q21. What is backward compatibility?

The ability of newer software to continue supporting relevant interfaces and behaviours expected by existing consumers.

### Q22. Why is profiling important?

It identifies actual performance bottlenecks rather than relying on assumptions.

### Q23. What is an ADR?

An Architecture Decision Record documenting an important architectural decision, its context and consequences.

### Q24. Does clean code mean fewer lines?

No. It means clearer and more maintainable code, even if the result contains more lines.

### Q25. Should every code smell be fixed immediately?

No. Evaluate risk, impact, maintenance cost and scope before prioritising a change.

---

# PART XXIV — KNOWLEDGE CHECK

# 38. Test Your Understanding 🧠

## Section A — Fundamentals

1. Define refactoring.
2. Explain behaviour preservation.
3. Differentiate refactoring, rewriting and optimisation.
4. Why is maintainability important?
5. What makes code readable?

## Section B — Code Smells

6. What is a long method?
7. Explain God Object.
8. What is duplicate code?
9. Explain primitive obsession.
10. What is feature envy?
11. What is shotgun surgery?
12. What is speculative generality?
13. Are code smells always proof of defects?

## Section C — Refactoring Techniques

14. Explain Extract Method.
15. Explain Extract Class.
16. Explain Move Method.
17. Explain Replace Conditional with Polymorphism.
18. What is a Parameter Object?
19. How do named constants improve readability?
20. When should duplicate code be extracted?

## Section D — SOLID

21. How does refactoring support SRP?
22. Explain OCP in the context of refactoring.
23. How can an inheritance hierarchy violate LSP?
24. How does interface segregation reduce unnecessary dependencies?
25. How does DIP improve maintainability?

## Section E — Testing

26. Why should tests exist before refactoring?
27. What is regression testing?
28. What are characterisation tests?
29. Why are integration tests necessary?
30. Does passing tests guarantee the absence of bugs?

## Section F — Technical Debt and Architecture

31. Define technical debt.
32. Explain intentional technical debt.
33. What is maintainable architecture?
34. Why should architecture avoid unnecessary complexity?
35. What is backward compatibility?
36. What is an ADR?
37. Why is documentation part of maintainability?

## Section G — Professional Engineering

38. What should a code reviewer inspect?
39. How should review feedback be written?
40. Why should changes be incremental?
41. What is a quality gate?
42. Why is profiling necessary?
43. How should security be included in refactoring?
44. What evidence should a refactoring pull request contain?

---

# PART XXV — MASTERY TRACKER

# 39. Module 42 Progress Dashboard 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Refactoring Fundamentals | Not started | Understood | Performed simple changes | Refactored complex modules | Planned large refactoring | Mastered |
| Clean Code | Not started | Understood | Improved readability | Applied consistent quality standards | Reviewed complex codebases | Mastered |
| Code Smell Detection | Not started | Understood | Identified common smells | Diagnosed design problems | Prioritised architectural improvements | Mastered |
| Refactoring Techniques | Not started | Understood | Applied common techniques | Combined techniques safely | Led complex refactoring | Mastered |
| SOLID Refactoring | Not started | Understood | Applied principles | Improved component architecture | Evaluated trade-offs | Mastered |
| Automated Testing | Not started | Understood | Wrote unit tests | Built regression suites | Designed comprehensive validation | Mastered |
| Technical Debt | Not started | Understood | Identified debt | Prioritised remediation | Managed repayment strategy | Mastered |
| Maintainable Architecture | Not started | Understood | Built modules | Improved boundaries | Evolved architecture | Mastered |
| Code Review | Not started | Observed | Reviewed simple changes | Conducted detailed reviews | Led review process | Mastered |
| Professional Delivery | Not started | Observed | Completed tasks | Delivered reviewed changes | Owned a subsystem | Mastered |

---

# PART XXVI — MODULE COMPLETION CRITERIA

# 40. Technical Completion Checklist 🏆

- [ ] Understand refactoring.
- [ ] Distinguish refactoring from rewriting.
- [ ] Distinguish refactoring from optimisation.
- [ ] Identify common code smells.
- [ ] Apply Extract Method.
- [ ] Apply Extract Class.
- [ ] Apply Move Method.
- [ ] Remove unnecessary duplication.
- [ ] Apply Replace Conditional with Polymorphism appropriately.
- [ ] Improve naming and readability.
- [ ] Apply SOLID during refactoring.
- [ ] Write regression tests.
- [ ] Understand characterisation testing.
- [ ] Understand technical debt.
- [ ] Improve module boundaries.
- [ ] Preserve API compatibility where required.
- [ ] Use static analysis and formatting tools.
- [ ] Understand profiling and performance validation.
- [ ] Perform security-focused refactoring.
- [ ] Apply techniques across multiple languages.

# 41. Professional Completion Checklist 🤝

- [ ] Analyse an unfamiliar codebase.
- [ ] Reproduce existing behaviour.
- [ ] Identify and document code smells.
- [ ] Create a refactoring plan.
- [ ] Prioritise technical debt.
- [ ] Implement changes incrementally.
- [ ] Run automated quality checks.
- [ ] Produce before-and-after evidence.
- [ ] Write meaningful Git commits.
- [ ] Open a pull request.
- [ ] Conduct a code review.
- [ ] Respond to review feedback.
- [ ] Document architecture decisions.
- [ ] Complete the internship assignment.
- [ ] Complete the advanced challenge.
- [ ] Present the final engineering review.

---

# PART XXVII — RECOMMENDED LEARNING RESOURCES

# 42. Professional References 📚

### Refactoring and Design

- Martin Fowler — Refactoring:  
  https://refactoring.com/

- Martin Fowler — Refactoring Catalog:  
  https://refactoring.guru/refactoring

- Refactoring.Guru — Code Smells:  
  https://refactoring.guru/refactoring/smells

### Clean Code and Engineering

- Google Engineering Practices:  
  https://google.github.io/eng-practices/

- Google Code Review Developer Guide:  
  https://google.github.io/eng-practices/review/

- Microsoft .NET Code Analysis:  
  https://learn.microsoft.com/en-us/dotnet/fundamentals/code-analysis/overview

### Testing

- pytest Documentation:  
  https://docs.pytest.org/

- GoogleTest Documentation:  
  https://google.github.io/googletest/

- JUnit Documentation:  
  https://junit.org/junit5/docs/current/user-guide/

### Architecture

- Microsoft Architecture Center:  
  https://learn.microsoft.com/en-us/azure/architecture/

- C4 Model:  
  https://c4model.com/

---

# PART XXVIII — FINAL MENTAL MODEL

# 43. The Software Maintenance Machine 🧠⚙️

Let's connect everything.

Imagine an application as a living building.

Its code is the internal structure.

Its tests are safety inspections.

Its documentation is the maintenance manual.

Its architecture is the building plan.

Its developers are the engineers maintaining it.

```text
                 SOFTWARE SYSTEM
                        |
                        v
                  CODEBASE AUDIT
                        |
             +----------+----------+
             |          |          |
             v          v          v
         CODE SMELLS  TEST GAPS  DEBT
             |          |          |
             +----------+----------+
                        |
                        v
                 REFACTORING PLAN
                        |
                        v
                INCREMENTAL CHANGES
                        |
                        v
                AUTOMATED VALIDATION
                        |
                        v
                 CODE REVIEW
                        |
                        v
               MAINTAINABLE SOFTWARE
```

Remember these concepts:

### Refactoring 🧹

Improve internal structure while preserving externally observable behaviour.

### Clean Code ✨

Make the code communicate its intention clearly.

### Code Smell 👃

A warning sign of a possible structural problem.

### Technical Debt 💳

Future maintenance cost created by earlier decisions.

### Regression Testing 🧪

Verify that existing behaviour remains correct.

### Maintainability 🏗️

Make software easier to understand, fix and extend.

### Code Review 🤝

Evaluate changes collaboratively before integration.

### Architecture Evolution 🚀

Improve system structure incrementally as requirements change.

---

# 44. Twelve Golden Rules of Maintainable Software 🏆

1. 🧠 Write code for the next developer who must understand it.
2. 🏷️ Choose meaningful names.
3. 🎯 Keep responsibilities cohesive.
4. 🔁 Remove genuine duplication.
5. 🧩 Avoid unnecessary coupling.
6. 🏗️ Apply SOLID principles proportionately.
7. 🧪 Protect behaviour with automated tests.
8. 🔍 Measure before optimising.
9. 💳 Track technical debt instead of pretending it does not exist.
10. 🔐 Include security in everyday engineering decisions.
11. 🤝 Treat code reviews as collaboration, not criticism.
12. 🚀 Improve software incrementally instead of rewriting everything unnecessarily.

---

# 45. Stage VII — Final Review 🏛️

You have now reached the end of Stage VII: Professional Design.

| Module | Title | Core Outcome |
|---|---|---|
| 37 | SOLID Design Principles | Design robust and maintainable components |
| 38 | Creational Design Patterns | Control object creation |
| 39 | Structural Design Patterns | Organise object and component relationships |
| 40 | Behavioural Design Patterns | Organise object interactions |
| 41 | Dependency Injection, Inversion of Control and Modular Design | Manage dependencies and modular architecture |
| 42 | Refactoring, Clean Code and Maintainable Architecture | Improve existing software safely |

### Stage VII learning progression

```text
          SOLID PRINCIPLES
                 |
                 v
         CREATIONAL PATTERNS
                 |
                 v
         STRUCTURAL PATTERNS
                 |
                 v
         BEHAVIOURAL PATTERNS
                 |
                 v
         DEPENDENCY MANAGEMENT
                 |
                 v
             REFACTORING
                 |
                 v
       PROFESSIONAL SOFTWARE DESIGN
```

### Stage VII project

**`STAGE-VII-P01` — Professional Extensible Application Framework**

Expected capabilities:

- Extensible components.
- Appropriate design patterns.
- SOLID architecture.
- Controlled dependencies.
- Modular design.
- Automated tests.
- Refactoring strategy.
- Code review.
- Technical documentation.
- Maintainable implementation.

### Stage VII status

| Component | Status |
|---|---|
| Module documentation | Documented across Modules 37–42 |
| Technical concepts | Covered |
| Professional workflows | Defined |
| Practical laboratories | Defined |
| Stage project | Defined |
| Implementation evidence | Pending |
| Code review evidence | Pending |
| Stage mastery | Pending |

Documentation completion does not automatically mean practical mastery.

Complete the laboratories and demonstrate the engineering skills before marking Stage VII as mastered.

---

# 46. Next Stage Preview — Stage VIII: Production Engineering 🚀

Now we move from professional design to production-grade software delivery.

The final stage contains:

| Module | Title |
|---|---|
| 43 | Unit Testing and Test-Driven Development |
| 44 | Integration Testing, Debugging and Static Analysis |
| 45 | Git, GitHub, Code Reviews and Collaborative Development |
| 46 | Build Systems, CI/CD and Software Delivery |
| 47 | Production-Grade OOP Application Development |
| 48 | OOP Engineering Projects and Capstone |

The next module is:

## Module 43 — Unit Testing and Test-Driven Development 🧪

We will learn:

- What software testing actually means.
- Test cases and test scenarios.
- Unit testing fundamentals.
- Assertions and test fixtures.
- Test isolation.
- Test doubles.
- Parameterised tests.
- Boundary-value testing.
- Equivalence partitioning.
- Test-Driven Development.
- Red-Green-Refactor.
- Testing across programming languages.
- Continuous testing.
- Professional testing standards.

**Final takeaway:** Writing code makes software work today; maintaining and improving it makes software useful tomorrow. 🧠✨
