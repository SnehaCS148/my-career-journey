# 🐍 Chapter 30 — Debugging & Logging

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** Professional Python Development  
> **Chapter:** 30 of 42  
> **Level:** Beginner → Intermediate → Professional  
> **Focus:** Debugging, Breakpoints, Stack Traces, Logging, Exception Tracing, Root-Cause Analysis and Troubleshooting

---

# 🎯 1. Chapter Mission — Bug Ko Pakadna Seekho!

Yaar, imagine karo tum ek Python application develop kar rahe ho. 😎

Application successfully start hoti hai, lekin user jab payment button click karta hai, toh application crash ho jaati hai. 💥

Developer console mein error aata hai:

```text
ZeroDivisionError: division by zero
```

Ab questions:

- Error kis function mein aaya?
- Zero denominator kahan se aaya?
- Invalid data kis component ne provide kiya?
- Kya issue input validation ka hai?
- Kya same bug dobara reproduce ho sakta hai?

Sirf error message dekhkar code change kar dena debugging nahi hai. 😂

**Debugging ka actual objective hai problem ko reproduce karna, investigate karna, root cause identify karna aur verified fix implement karna.** 🔍

## 📌 Learning Outcomes

Chapter complete karne ke baad tum:

- Debugging aur logging explain kar paoge.
- Syntax, runtime aur logical errors distinguish kar paoge.
- Tracebacks aur stack traces read kar paoge.
- `print()` debugging aur proper logging compare kar paoge.
- Python `logging` module use kar paoge.
- Logging levels configure kar paoge.
- Log messages ko file mein store kar paoge.
- Debugger aur breakpoints use kar paoge.
- Python `pdb` debugger operate kar paoge.
- Exception traceback investigate kar paoge.
- Root-cause analysis perform kar paoge.
- Automated tests ke through bugs reproduce aur prevent kar paoge. 🚀

---

# 🧠 2. Debugging Kya Hota Hai?

**Debugging is the systematic process of identifying, analysing and correcting defects in software.**

Simple language mein:

Program expected behaviour nahi dikha raha, toh uske reason ko systematically find karna debugging hai. 🐍

### Example

```python
def calculate_average(total, count):
    return total / count


print(calculate_average(100, 0))
```

**Output:**

```text
ZeroDivisionError: division by zero
```

Yahan problem hai ki `count` zero hai.

Lekin debugging ka next question hai:

**Count zero kyon hua?** 🤔

Possible reasons:

- Input file empty thi.
- Database query ne zero records return kiye.
- User input invalid tha.
- Business logic ne incorrect value calculate ki.
- Function caller ne wrong argument pass kiya.

Yahi difference hai error identify karne aur root cause investigate karne mein. 🔥

## Debugging Process

```text
       BUG REPORTED
            |
            v
     REPRODUCE ISSUE
            |
            v
     COLLECT EVIDENCE
            |
            v
     INVESTIGATE CODE
            |
            v
     FIND ROOT CAUSE
            |
            v
      IMPLEMENT FIX
            |
            v
       RUN TESTS
            |
            v
     VERIFY RESOLUTION
            |
            v
       DOCUMENT FIX
```

**Engineering Rule:** Guesswork ke basis par code change mat karo. Evidence collect karo aur hypothesis verify karo. 🧠

---

# 🚨 3. Types of Programming Errors

Python programming mein errors ko broadly different categories mein understand kiya ja sakta hai.

## 3.1 Syntax Errors

Syntax error tab occur hota hai jab code Python grammar follow nahi karta.

Example:

```python
if True
    print("Hello")
```

**Output:**

```text
SyntaxError: expected ':'
```

Correct code:

```python
if True:
    print("Hello")
```

Python program ko execute karne se pehle syntax problems identify kar sakta hai.

## 3.2 Runtime Errors

Runtime error program execution ke dauran occur hota hai.

Example:

```python
number = 10
result = number / 0
```

**Output:**

```text
ZeroDivisionError
```

Other examples:

```python
print(10 + "20")
```

```text
TypeError
```

```python
numbers = [10, 20, 30]
print(numbers[10])
```

```text
IndexError
```

## 3.3 Logical Errors

Logical error sabse tricky ho sakta hai. 😭

Program execute ho jata hai, lekin result incorrect hota hai.

Example:

```python
def calculate_area(length, width):
    return length + width


print(calculate_area(10, 5))
```

**Output:**

```text
15
```

Expected answer:

```text
50
```

Function mein addition use hua hai, jabki rectangle area ke liye multiplication required hai.

### Comparison

| Error Type | Meaning | Example |
|---|---|---|
| Syntax Error | Invalid Python syntax | Missing colon |
| Runtime Error | Error during execution | Division by zero |
| Logical Error | Incorrect program logic | Wrong formula |

### Important Observation

Logical errors detect karna difficult ho sakta hai because application crash nahi karti.

Isliye test cases, assertions aur output verification important hain. 🔍

---

# 🔍 4. What Is a Bug?

Software defect ko commonly bug kaha jata hai.

Bug ka meaning hai application ka actual behaviour expected behaviour se differ karna.

### Example

Expected:

```text
Total price = 500
```

Actual:

```text
Total price = 50
```

Yeh bug ho sakta hai.

### Common Causes

- Incorrect conditions.
- Wrong formulas.
- Invalid assumptions.
- Boundary conditions.
- Incorrect data types.
- Race conditions.
- Missing validation.
- Dependency incompatibility.
- Incorrect resource handling.

### Bug vs Error vs Exception

| Term | Meaning |
|---|---|
| Bug | Software defect |
| Error | General indication of a problem |
| Exception | Python runtime object representing an exceptional condition |
| Failure | Observable inability to perform expected behaviour |

Ek bug exception cause kar sakta hai, lekin har bug exception generate nahi karta. ⚙️

---

# 🧵 5. Traceback — Python Error Ka Execution History

Jab Python program mein unhandled exception occur hoti hai, Python traceback display karta hai.

Traceback batata hai ki exception tak execution kaise pahunchi.

### Example

```python
def divide(a, b):
    return a / b


def calculate():
    return divide(100, 0)


def main():
    calculate()


main()
```

**Output:**

```text
Traceback (most recent call last):
  File "app.py", line 12, in <module>
    main()
  File "app.py", line 9, in main
    calculate()
  File "app.py", line 6, in calculate
    return divide(100, 0)
  File "app.py", line 2, in divide
    return a / b
ZeroDivisionError: division by zero
```

### Traceback Kaise Read Karein?

| Component | Meaning |
|---|---|
| File name | Source file |
| Line number | Relevant source location |
| Function name | Execution context |
| Code line | Statement being executed |
| Exception type | Error category |
| Exception message | Error description |

### Reading Direction

Traceback generally call sequence show karta hai.

Root-level call se nested function calls tak jaate hue execution path samjho.

Sabse neeche exception type aur message hota hai, jo immediate failure explain karta hai. 🔥

### Practical Debugging Habit

Jab traceback mile:

1. Exception type identify karo.
2. Error message read karo.
3. Relevant file aur line number locate karo.
4. Function arguments inspect karo.
5. Callers tak execution trace karo.
6. Root cause identify karo.

**Director sahab ka rule:** Sirf last line padhkar code edit nahi karna! 😂

---

# 🧪 6. Reproducing a Bug

Debugging ka first practical step hai bug ko reliably reproduce karna.

Agar issue reproduce hi nahi ho raha, toh root cause investigate karna difficult ho sakta hai. 🔍

### Example

Suppose function incorrect output de raha hai:

```python
def discount(price, percentage):
    return price - percentage
```

Expected:

```text
Price = 1000
Discount = 10%
Final price = 900
```

Actual:

```text
990
```

Bug reproduce karne ke liye:

```python
print(discount(1000, 10))
```

Expected:

```text
900
```

Actual:

```text
990
```

### Root Cause

Percentage calculation missing hai.

Correct implementation:

```python
def discount(price: float, percentage: float) -> float:
    discount_amount = price * percentage / 100

    return price - discount_amount


print(discount(1000, 10))
```

**Output:**

```text
900.0
```

### Bug Reproduction Checklist

- Input values record karo.
- Expected output define karo.
- Actual output capture karo.
- Environment details note karo.
- Reproduction steps document karo.
- Minimal reproducible example create karo.

**Engineering Insight:** A reproducible bug is much easier to investigate, test and fix. 🚀

---

# 🖨️ 7. Print Debugging

Beginners ke liye sabse simple debugging technique hai `print()` statements.

Isse variables aur execution flow inspect kar sakte hain.

### Example

```python
def calculate_total(price, quantity):

    print("Price:", price)
    print("Quantity:", quantity)

    total = price * quantity

    print("Calculated Total:", total)

    return total


calculate_total(100, 5)
```

**Output:**

```text
Price: 100
Quantity: 5
Calculated Total: 500
```

### Conditional Debugging

```python
def process_marks(marks):

    print("Input received:", marks)

    total = sum(marks)

    print("Total:", total)

    average = total / len(marks)

    print("Average:", average)

    return average
```

Agar function fail hota hai, toh printed information investigation mein help kar sakti hai.

### Advantages

- Simple.
- Easy to understand.
- No additional setup.
- Small scripts mein useful.

### Limitations

- Large applications mein clutter.
- Manual removal required.
- Log levels available nahi.
- Structured filtering limited.
- Production monitoring ke liye unsuitable.

**Rule:** Print debugging learning ke liye useful hai, lekin professional applications mein logging system better choice hota hai. ⚙️

---

# 📊 8. Python Logging Module

Python standard library mein `logging` module available hai.

Iska use application events, warnings, errors aur diagnostic information record karne ke liye hota hai.

### Basic Example

```python
import logging

logging.warning("This is a warning")
logging.error("This is an error")
logging.info("Application started")
```

**Possible Output:**

```text
WARNING:root:This is a warning
ERROR:root:This is an error
```

By default, logging configuration commonly WARNING level se start hoti hai.

Isliye INFO message default configuration mein display nahi hua. 🧠

### Basic Logging Configuration

```python
import logging

logging.basicConfig(level=logging.INFO)

logging.debug("Debug message")
logging.info("Application started")
logging.warning("Low storage")
logging.error("Operation failed")
logging.critical("Critical system failure")
```

**Output:**

```text
INFO:root:Application started
WARNING:root:Low storage
ERROR:root:Operation failed
CRITICAL:root:Critical system failure
```

`DEBUG` message display nahi hua because configured threshold `INFO` hai.

---

# 🚦 9. Logging Levels

Python logging module five commonly used standard severity levels provide karta hai.

| Level | Numeric Value | Purpose |
|---|---:|---|
| DEBUG | 10 | Detailed diagnostic information |
| INFO | 20 | Normal application events |
| WARNING | 30 | Unexpected but recoverable situations |
| ERROR | 40 | Operation failed |
| CRITICAL | 50 | Severe failure |

### 9.1 DEBUG

Detailed investigation ke liye.

```python
logging.debug("User object: %s", user)
```

### 9.2 INFO

Normal application lifecycle information.

```python
logging.info("Application started")
```

### 9.3 WARNING

Unexpected situation jo immediate failure nahi hai.

```python
logging.warning("API response is slower than expected")
```

### 9.4 ERROR

Specific operation fail hui.

```python
logging.error("Unable to save user record")
```

### 9.5 CRITICAL

Severe application problem.

```python
logging.critical("Database connection unavailable")
```

### Logging Level Behaviour

Agar level `WARNING` set hai, toh WARNING, ERROR aur CRITICAL messages generally process honge.

DEBUG aur INFO messages threshold ke neeche hone ke karan filter ho jayenge.

**Important:** Logging level numeric severity threshold ke roop mein work karta hai. 🔥

---

# ⚙️ 10. Logging Configuration

Professional applications mein logging ko properly configure karna chahiye.

### Example

```python
import logging

logging.basicConfig(
    level=logging.DEBUG,
    format="%(asctime)s - %(levelname)s - %(message)s"
)

logging.debug("Debugging started")
logging.info("Application running")
logging.warning("Memory usage increasing")
logging.error("Request failed")
```

**Possible Output:**

```text
2026-12-19 10:30:00 - DEBUG - Debugging started
2026-12-19 10:30:00 - INFO - Application running
2026-12-19 10:30:00 - WARNING - Memory usage increasing
2026-12-19 10:30:00 - ERROR - Request failed
```

Timestamp actual execution time ke according different hoga.

### Common Format Attributes

| Attribute | Meaning |
|---|---|
| `%(asctime)s` | Timestamp |
| `%(levelname)s` | Logging level |
| `%(message)s` | Log message |
| `%(name)s` | Logger name |
| `%(filename)s` | Source filename |
| `%(lineno)d` | Source line number |
| `%(funcName)s` | Function name |

### Detailed Configuration

```python
import logging

logging.basicConfig(
    level=logging.DEBUG,
    format=(
        "%(asctime)s | "
        "%(name)s | "
        "%(levelname)s | "
        "%(filename)s:%(lineno)d | "
        "%(message)s"
    )
)

logger = logging.getLogger("student_app")

logger.info("Application initialized")
```

**Engineering Benefit:** Consistent log formats large applications mein troubleshooting easier banate hain. 📊

---

# 🏷️ 11. Creating Custom Loggers

Python logging system mein custom logger create kar sakte ho.

```python
import logging

logger = logging.getLogger("payment_service")

logger.setLevel(logging.DEBUG)

logger.info("Payment service initialized")
logger.warning("Payment retry required")
```

### Why Use Custom Loggers?

Large applications mein multiple modules hote hain.

Example:

```text
application/
│
├── authentication.py
├── payments.py
├── database.py
└── notifications.py
```

Har module apna logger use kar sakta hai.

```python
# payments.py

import logging

logger = logging.getLogger(__name__)


def process_payment():

    logger.info("Payment processing started")
```

Yahan `__name__` logger ko module name ke saath associate karta hai.

### Logging Hierarchy

Python loggers hierarchical naming support karte hain.

For example:

```text
application
application.payments
application.database
application.authentication
```

Parent-child logger relationships ke through configuration inherit aur propagation ho sakti hai.

**Professional Habit:** Har module mein named logger use karna large projects ke liye useful pattern hai. 🚀

---

# 📁 12. Logging to a File

Console par logs display karna useful hai.

Lekin application terminate hone ke baad console output lost ho sakta hai.

Isliye logs file mein store kiye ja sakte hain.

### Example

```python
import logging

logging.basicConfig(
    filename="application.log",
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)

logging.info("Application started")
logging.warning("Disk space is low")
logging.error("Failed to process request")
```

Application run hone par `application.log` file create ho sakti hai.

### Example File Content

```text
2026-12-19 10:30:00 - INFO - Application started
2026-12-19 10:30:02 - WARNING - Disk space is low
2026-12-19 10:30:05 - ERROR - Failed to process request
```

### Append vs Write

Logging file handler generally append mode use karta hai by default.

Agar `filemode="w"` specify karoge, toh existing file overwrite ho sakti hai.

```python
logging.basicConfig(
    filename="application.log",
    filemode="a",
    level=logging.INFO
)
```

### Important

`logging.basicConfig()` generally tab configuration apply karta hai jab root logger par pehle se handlers configured na hon.

Repeated calls se configuration expected way mein change na ho, toh handler setup investigate karo. 🔍

---

# 🔄 13. Logging to Console and File

Kabhi tumhe logs terminal aur file dono mein chahiye hote hain.

Iske liye handlers use kar sakte hain.

```python
import logging


logger = logging.getLogger("application")
logger.setLevel(logging.DEBUG)

logger.handlers.clear()

formatter = logging.Formatter(
    "%(asctime)s - %(levelname)s - %(message)s"
)

console_handler = logging.StreamHandler()
console_handler.setLevel(logging.INFO)
console_handler.setFormatter(formatter)

file_handler = logging.FileHandler(
    "application.log",
    encoding="utf-8"
)
file_handler.setLevel(logging.DEBUG)
file_handler.setFormatter(formatter)

logger.addHandler(console_handler)
logger.addHandler(file_handler)

logger.debug("Detailed diagnostic message")
logger.info("Application started")
logger.error("Application error")
```

### Handler Architecture

```text
          APPLICATION
               |
               v
          LOGGER
               |
       -----------------
       |               |
       v               v
 CONSOLE HANDLER   FILE HANDLER
       |               |
       v               v
    TERMINAL       application.log
```

### Important Concepts

| Component | Purpose |
|---|---|
| Logger | Logging events create karta hai |
| Handler | Logs ko destination tak send karta hai |
| Formatter | Log message ka format define karta hai |
| Filter | Log records ko selectively allow/reject karta hai |

**Engineering Insight:** Logger, handler aur formatter ko separate samajhna professional logging configuration ke liye essential hai. ⚙️

---

# 🧯 14. Exception Logging

Jab exception occur hoti hai, toh sirf message log karna sufficient nahi hota.

Humein traceback information bhi chahiye ho sakti hai.

### Example

```python
import logging

logging.basicConfig(level=logging.ERROR)

try:
    result = 10 / 0

except ZeroDivisionError:
    logging.exception("Calculation failed")
```

**Possible Output:**

```text
ERROR:root:Calculation failed
Traceback (most recent call last):
  ...
ZeroDivisionError: division by zero
```

### `logging.exception()` Kya Karta Hai?

`logging.exception()` ERROR level par message log karta hai aur current exception traceback include karta hai.

Iska use generally `except` block ke andar hota hai.

### Alternative

```python
try:
    result = 10 / 0

except ZeroDivisionError:
    logging.error(
        "Calculation failed",
        exc_info=True
    )
```

`exc_info=True` traceback information include karne ke liye use hota hai.

### Important Security Rule

Exception logs mein sensitive information accidentally expose ho sakti hai.

Passwords, access tokens, session identifiers aur personal data ko blindly log mat karo. 🔐

---

# 🧭 15. Debugger Kya Hota Hai?

Ab logging se aage badhte hain.

**A debugger is a software tool that allows developers to inspect program execution and investigate errors.**

Debugger ki help se tum:

- Execution pause kar sakte ho.
- Variables inspect kar sakte ho.
- Function calls follow kar sakte ho.
- Expressions evaluate kar sakte ho.
- Step-by-step execution perform kar sakte ho.
- Breakpoints set kar sakte ho.

### Debugger vs Logging

| Debugger | Logging |
|---|---|
| Interactive investigation | Recorded application events |
| Execution pause kar sakta hai | Normally execution pause nahi karta |
| Variables inspect kar sakta hai | Selected information record karta hai |
| Development mein useful | Development and production dono mein useful |
| Manual investigation | Long-term diagnostic history |

### Common Debugging Tools

- Python `pdb`.
- VS Code debugger.
- PyCharm debugger.
- IDE-integrated debugging tools.

**Important:** Debugger aur logging competitors nahi hain. Dono different debugging needs solve karte hain. 🧠

---

# 🛑 16. Breakpoints

Breakpoint ek specified code location hai jahan debugger execution pause kar sakta hai.

### Example

```python
def calculate_total(price, quantity):

    total = price * quantity

    return total


result = calculate_total(100, 5)

print(result)
```

Suppose tumhe `total` calculation inspect karni hai.

Debugger mein is line par breakpoint set karo:

```python
total = price * quantity
```

Ab execution pause hone par inspect kar sakte ho:

```text
price = 100
quantity = 5
```

### Why Breakpoints?

- Variable values inspect karna.
- Incorrect conditions investigate karna.
- Function call sequence understand karna.
- Unexpected branches locate karna.
- Logic errors diagnose karna.

### Conditional Breakpoints

Kuch debuggers conditional breakpoints support karte hain.

Example condition:

```python
quantity > 100
```

Debugger tab pause karega jab condition true hogi.

Yeh large loops aur complex applications mein useful hai. 🔥

---

# 🐞 17. Python pdb Debugger

Python standard library mein `pdb` module available hai.

Iska use command-line debugging ke liye hota hai.

### Example

```python
def calculate_total(price, quantity):

    total = price * quantity

    return total


def main():

    result = calculate_total(100, 5)

    print(result)


if __name__ == "__main__":
    main()
```

### Start Debugger

```bash
python -m pdb app.py
```

Debugger interactive mode mein start ho jayega.

### Common pdb Commands

| Command | Purpose |
|---|---|
| `n` | Next line |
| `s` | Step into function |
| `c` | Continue execution |
| `l` | Show source code |
| `p expression` | Print expression |
| `pp expression` | Pretty-print expression |
| `b line` | Set breakpoint |
| `w` | Show stack |
| `u` | Move up stack |
| `d` | Move down stack |
| `q` | Quit debugger |

### Example Debugging Session

```text
(Pdb) l
(Pdb) n
(Pdb) p price
(Pdb) p quantity
(Pdb) n
(Pdb) p total
(Pdb) c
```

Exact commands aur output program execution state ke according vary karenge.

### Programmatic Breakpoint

Python 3.7+ mein:

```python
def calculate_total(price, quantity):

    breakpoint()

    return price * quantity
```

Jab execution `breakpoint()` tak aayegi, debugger activate ho jayega using the configured breakpoint hook.

**Engineering Habit:** Complex logic ko guess karne ke bajaye breakpoint par actual variable values inspect karo. 🔍

---

# 🧩 18. Step Over, Step Into and Step Out

Debugger mein three important execution controls hote hain.

### Step Over

Current line execute hoti hai, lekin function call ke andar debugger enter nahi karta.

Common shortcut: F10 in many IDEs.

### Step Into

Current function call ke andar enter karta hai.

Common shortcut: F11 in many IDEs.

### Step Out

Current function finish hone tak execute karta hai aur caller par return karta hai.

Common shortcut: Shift + F11 in many IDEs.

### Visual Understanding

```text
             MAIN()
               |
               v
          calculate()
               |
        ----------------
        |              |
        v              v
      STEP IN       STEP OVER
        |              |
        v              v
  Function Internals  Next Line
        |
        v
      STEP OUT
        |
        v
     MAIN()
```

Exact shortcuts IDE ke according different ho sakte hain.

---

# 🔬 19. Variable Inspection and Watch Expressions

Debugger ka ek important feature hai variable inspection.

Suppose:

```python
def calculate_discount(price, percentage):

    discount = price * percentage / 100

    final_price = price - discount

    return final_price
```

Breakpoint set karne ke baad inspect karo:

```text
price
percentage
discount
final_price
```

### Watch Expressions

Kuch debuggers expressions ko continuously evaluate kar sakte hain.

Example:

```python
price * percentage / 100
```

Isse tum values change hone par expression result observe kar sakte ho.

### Why Is This Useful?

Kabhi-kabhi individual variables correct hote hain, lekin combination of operations incorrect result produce karta hai.

Watch expressions intermediate calculations verify karne mein help karte hain. 🧠

---

# 🧪 20. Assertions for Debugging

Python mein `assert` statement use karke assumptions verify kar sakte ho.

### Syntax

```python
assert condition, "Error message"
```

Agar condition false hoti hai, toh `AssertionError` raise hota hai.

### Example

```python
def calculate_average(total, count):

    assert count > 0, "Count must be positive"

    return total / count


print(calculate_average(100, 5))
```

**Output:**

```text
20.0
```

Invalid input:

```python
calculate_average(100, 0)
```

**Result:**

```text
AssertionError: Count must be positive
```

### Important Difference: Assert vs Validation

`assert` internal assumptions aur debugging checks ke liye useful hai.

User input validation ke liye explicit checks use karo:

```python
def calculate_average(total, count):

    if count <= 0:
        raise ValueError("Count must be positive")

    return total / count
```

Reason: Python optimization mode mein assertions disable ho sakti hain.

**Rule:** Application correctness ke liye required validation ko `assert` par depend mat karo. ⚠️

---

# 🧵 21. Stack Traces and Call Stack

Jab ek function doosre function ko call karta hai, execution context maintain hota hai.

Is process ko call stack ke through understand kiya ja sakta hai.

### Example

```python
def first():
    second()


def second():
    third()


def third():
    print("Inside third")


first()
```

### Call Sequence

```text
first()
   |
   v
second()
   |
   v
third()
   |
   v
print()
```

Execution return sequence reverse order mein hota hai:

```text
third() completes
       |
       v
second() resumes
       |
       v
first() resumes
       |
       v
Program completes
```

### Call Stack

Call stack active function calls ko track karta hai.

Jab exception unhandled hoti hai, traceback execution call sequence ke baare mein information provide karta hai.

### Why Important?

- Deep nested calls investigate karna.
- Recursive function errors identify karna.
- Unexpected call sequence understand karna.
- Function argument flow trace karna.

**Engineering Insight:** Stack trace ko properly read karna debugging ki core skill hai. 🔥

---

# 🧰 22. Exception Handling and Debugging

Exception handling ka purpose exceptional situations ko safely manage karna hai.

Lekin debugging ke dauran exceptions ko hide kar dena dangerous ho sakta hai.

### Incorrect Approach

```python
def process_data():

    try:
        result = 10 / 0

    except Exception:
        pass
```

Yahan error silently ignore ho gaya.

Application incorrect state mein continue kar sakti hai.

### Better Approach

```python
import logging

logger = logging.getLogger(__name__)


def process_data():

    try:
        result = 10 / 0

    except ZeroDivisionError:
        logger.exception("Unable to process data")
        raise
```

Yahan:

1. Exception log hoti hai.
2. Traceback preserve hota hai.
3. Exception caller tak propagate hoti hai.

### Exception Chaining

```python
def load_configuration():

    try:
        open("config.json", encoding="utf-8")

    except OSError as error:
        raise RuntimeError(
            "Configuration loading failed"
        ) from error
```

`raise ... from error` original exception ko cause ke roop mein preserve karta hai.

### Why Exception Chaining?

High-level application error aur low-level root cause ko connect karne mein help milti hai.

---

# 📊 23. Structured Logging

Traditional logging mein message ek plain string hota hai.

Large systems mein structured logging useful ho sakti hai.

### Traditional Log

```text
User 101 payment failed
```

### Structured Log Concept

```json
{
  "event": "payment_failed",
  "user_id": 101,
  "payment_id": "PAY-202",
  "reason": "timeout"
}
```

Structured logs machine-readable fields provide karte hain.

Inhe log aggregation aur monitoring systems mein search aur analyse karna easier ho sakta hai.

### Basic Python Example

```python
import json
import logging

logger = logging.getLogger("payment")


def log_payment_failure(user_id, payment_id, reason):

    record = {
        "event": "payment_failed",
        "user_id": user_id,
        "payment_id": payment_id,
        "reason": reason
    }

    logger.error(json.dumps(record))
```

Yeh simplified example JSON text log karta hai.

Production systems mein structured logging libraries ya custom formatters use kiye ja sakte hain.

### Important

Logs mein unnecessary personal information, passwords, tokens aur sensitive payment data store mat karo. 🔐

---

# 📈 24. Log Rotation and Retention

Suppose application daily log file mein information store kar rahi hai.

Ek month baad log file hundreds of megabytes ya several gigabytes tak grow kar sakti hai. 😵

Isliye log rotation useful hoti hai.

Python logging module mein `RotatingFileHandler` aur `TimedRotatingFileHandler` available hain.

### RotatingFileHandler Example

```python
import logging
from logging.handlers import RotatingFileHandler


logger = logging.getLogger("application")
logger.setLevel(logging.INFO)

handler = RotatingFileHandler(
    "application.log",
    maxBytes=1024 * 1024,
    backupCount=5
)

formatter = logging.Formatter(
    "%(asctime)s - %(levelname)s - %(message)s"
)

handler.setFormatter(formatter)

logger.addHandler(handler)

logger.info("Application started")
```

### Parameters

| Parameter | Purpose |
|---|---|
| `maxBytes` | Maximum log file size before rotation |
| `backupCount` | Number of backup files retained |
| `filename` | Log file path |

### TimedRotatingFileHandler

Time-based rotation ke liye:

```python
from logging.handlers import TimedRotatingFileHandler

handler = TimedRotatingFileHandler(
    "application.log",
    when="midnight",
    backupCount=7
)
```

Yeh midnight-based rotation configure karta hai.

### Engineering Considerations

- Disk space monitoring.
- Retention policies.
- Log access permissions.
- Sensitive data redaction.
- Centralised log collection.
- Backup and deletion strategy.

**Rule:** Logging system ko disk space unlimited assume karke design mat karo. ⚙️

---

# 🏭 25. Industry Reality Check — Production Incident Investigation

Ab ek hypothetical production incident simulate karte hain. 🏢

Suppose ek e-commerce application mein kuch users ko incorrect order totals mil rahe hain.

Application crash nahi ho rahi, lekin calculations incorrect hain.

### 🔴 Reported Problem

Expected:

```text
Price: 1000
Quantity: 2
Total: 2000
```

Actual:

```text
Total: 200
```

### Initial Hypothesis

Developer suspect karta hai ki quantity calculation incorrect hai.

Lekin guess karne ke bajaye evidence collect karte hain.

### Step 1 — Reproduce

```python
def calculate_total(price, quantity):

    total = price * quantity

    return total


print(calculate_total(100, 2))
```

Output:

```text
200
```

Function mathematically correct hai.

### Step 2 — Inspect Input

```python
def process_order(order):

    print("Order received:", order)

    total = calculate_total(
        order["price"],
        order["quantity"]
    )

    return total
```

Input:

```python
order = {
    "price": 100,
    "quantity": 2
}
```

Ab issue identify hua:

Expected price 1000 tha, lekin application ko 100 receive hua.

### Step 3 — Trace Data Source

Investigation database mapping ya upstream request processing tak jaati hai.

Hypothetical root cause: price conversion logic mein decimal scaling incorrectly implement hui thi.

### Step 4 — Fix

Fix data source ya transformation layer mein implement kiya jayega, na ki mathematically correct multiplication function mein.

### Step 5 — Regression Test

```python
def test_order_total():

    order = {
        "price": 1000,
        "quantity": 2
    }

    total = calculate_total(
        order["price"],
        order["quantity"]
    )

    assert total == 2000
```

### Root-Cause Analysis Table

| Stage | Action |
|---|---|
| Detection | Incorrect total reported |
| Reproduction | Same incorrect input/output verified |
| Evidence | Function arguments inspected |
| Investigation | Data source traced |
| Root Cause | Incorrect upstream price conversion |
| Fix | Transformation logic corrected |
| Verification | Regression tests passed |

### Lessons

- Har incorrect output ka bug calculation function mein nahi hota.
- Data flow trace karna important hai.
- Logging input boundaries investigate karne mein help karti hai.
- Regression tests future recurrence prevent karne mein useful hain.

**Engineering Lesson:** Debugging ka objective symptom ko hide karna nahi, actual root cause solve karna hai. 🚀

---

# 🧪 26. Practical Laboratory

Ab coding practice! 💻🔥

## Lab 1 — Traceback Investigation

Aisa program likho jo `ZeroDivisionError` generate kare.

Traceback inspect karo aur error location identify karo.

## Lab 2 — Logging Levels

Ek program banao jo DEBUG, INFO, WARNING, ERROR aur CRITICAL messages generate kare.

Different logging thresholds experiment karo.

## Lab 3 — File Logging

Application events ko `application.log` file mein store karo.

## Lab 4 — Exception Logging

File opening aur division operations mein exceptions log karo.

## Lab 5 — Debugger Practice

`pdb` use karke function execution step-by-step inspect karo.

## Lab 6 — Conditional Breakpoints

Loop mein sirf particular value aane par debugger pause karvao.

## Lab 7 — Log Rotation

`RotatingFileHandler` use karke rotating logs implement karo.

## Lab 8 — Root-Cause Analysis

Ek intentionally incorrect program lo.

Bug reproduce karo, root cause document karo aur regression test likho.

---

# 🎓 27. AKTU Semester Examination Preparation

Ab exam point of view se important topics revise karte hain. 📚

## Important Short Questions

**Q1. What is debugging?**

Debugging is the systematic process of identifying, analysing and correcting defects in software.

**Q2. What is logging?**

Logging is the process of recording application events and diagnostic information.

**Q3. What is a traceback?**

A traceback shows the sequence of function calls that led to an exception.

**Q4. What is a breakpoint?**

A breakpoint is a location where a debugger can pause program execution.

**Q5. What is pdb?**

`pdb` is Python's built-in interactive source-code debugger.

**Q6. Name the five standard logging levels.**

DEBUG, INFO, WARNING, ERROR and CRITICAL.

**Q7. What does `logging.exception()` do?**

It logs a message at ERROR level and includes exception traceback information.

**Q8. What is root-cause analysis?**

Root-cause analysis is a systematic investigation process used to identify the underlying reason behind a problem.

## Important Long Questions

1. Explain debugging and its importance in software development.
2. Differentiate between syntax, runtime and logical errors.
3. Explain Python traceback with an example.
4. Explain Python logging module and its levels.
5. Explain logging configuration with an example.
6. Explain file-based logging.
7. Explain Python pdb debugger and its commands.
8. Explain breakpoints and variable inspection.
9. Differentiate between debugging and logging.
10. Explain exception logging and traceback analysis.

## Important Programming Questions

- Write a program using different logging levels.
- Write logs into a file.
- Demonstrate exception logging.
- Use `pdb` to debug a Python function.
- Implement a custom logger.
- Demonstrate log rotation.

---

# 🎤 28. Interview Questions and Answers

### Q1. What is the difference between debugging and logging?

Debugging is an investigative process for identifying defects. Logging records application events and diagnostic information.

### Q2. What is a traceback?

A traceback provides the execution call sequence associated with an exception.

### Q3. What is the difference between a syntax error and a logical error?

A syntax error violates Python grammar. A logical error allows execution but produces incorrect behaviour.

### Q4. What is the default logging level?

The default threshold of the basic logging configuration is generally WARNING.

### Q5. What is the difference between `logging.error()` and `logging.exception()`?

Both log at ERROR level. `logging.exception()` additionally includes current exception traceback information.

### Q6. What is pdb?

It is Python's built-in interactive debugger.

### Q7. What is a breakpoint?

A breakpoint pauses execution at a selected source-code location.

### Q8. What is the difference between Step Over and Step Into?

Step Over executes a function call without entering its body. Step Into enters the called function.

### Q9. Why should we avoid logging sensitive information?

Because logs may be accessible to operators, monitoring systems or other authorised services, creating security and privacy risks.

### Q10. What is regression testing?

Regression testing verifies that changes have not broken previously working functionality.

---

# 🧠 29. Multiple Choice Questions

**Q1. Which module provides Python's standard debugger?**

A. `logging`  
B. `pdb`  
C. `debug`  
D. `inspect`

**Answer:** B — `pdb` ✅

**Q2. Which logging level has the highest standard severity?**

A. DEBUG  
B. INFO  
C. WARNING  
D. CRITICAL

**Answer:** D — CRITICAL ✅

**Q3. Which method includes exception traceback information?**

A. `logging.info()`  
B. `logging.exception()`  
C. `logging.debug()`  
D. `logging.clear()`

**Answer:** B — `logging.exception()` ✅

**Q4. What is a breakpoint used for?**

A. Delete code  
B. Pause execution  
C. Install packages  
D. Create modules

**Answer:** B — Pause execution ✅

**Q5. Which logging level is commonly used for diagnostic details?**

A. DEBUG  
B. CRITICAL  
C. WARNING  
D. ERROR

**Answer:** A — DEBUG ✅

**Q6. Which handler supports size-based log rotation?**

A. `StreamHandler`  
B. `FileHandler`  
C. `RotatingFileHandler`  
D. `NullHandler`

**Answer:** C — `RotatingFileHandler` ✅

**Q7. What does `assert` raise when its condition is false?**

A. TypeError  
B. AssertionError  
C. KeyError  
D. ImportError

**Answer:** B — AssertionError ✅

**Q8. Which command continues execution in pdb?**

A. `n`  
B. `s`  
C. `c`  
D. `q`

**Answer:** C — `c` ✅

---

# 🏗️ 30. Engineering Challenges

Ab thoda serious engineering work! 😎

### Challenge 1 — Application Logging System

Ek reusable logging module create karo.

Requirements:

- Named loggers.
- Console handler.
- File handler.
- Configurable severity.
- Consistent formatting.

### Challenge 2 — Exception Monitoring

Ek application create karo jo:

- Errors log kare.
- Traceback preserve kare.
- Exception re-raise kare.
- Sensitive information redact kare.

### Challenge 3 — Debugging Case Study

Ek intentionally buggy program create karo.

Document:

- Expected behaviour.
- Actual behaviour.
- Reproduction steps.
- Root cause.
- Fix.
- Regression test.

### Challenge 4 — Log Rotation

Large log generation simulate karo.

`RotatingFileHandler` configure karke file size aur backup count verify karo.

### Challenge 5 — Production Incident Report

Hypothetical production issue investigate karke technical incident report likho.

Include:

- Summary.
- Impact.
- Timeline.
- Root cause.
- Resolution.
- Preventive measures.

---

# 📋 31. Chapter Summary

Aaj humne debugging aur logging ke professional foundations cover kiye. 🔥

| Concept | Key Learning |
|---|---|
| Debugging | Defects identify and correct |
| Syntax Error | Invalid syntax |
| Runtime Error | Execution-time failure |
| Logical Error | Incorrect behaviour |
| Bug Reproduction | Issue consistently reproduce karna |
| Traceback | Exception execution path |
| Print Debugging | Manual diagnostic output |
| Logging | Application events record karna |
| Logging Levels | Severity classification |
| Custom Logger | Module-specific logging |
| File Logging | Persistent log storage |
| Handlers | Log destinations |
| Formatter | Log message structure |
| pdb | Interactive debugger |
| Breakpoints | Pause execution |
| Assertions | Verify internal assumptions |
| Stack Trace | Function call history |
| Log Rotation | Manage growing log files |
| Root-Cause Analysis | Underlying problem identify karna |

### Final Checklist

- [ ] Syntax, runtime aur logical errors distinguish kar sakta hoon.
- [ ] Traceback read kar sakta hoon.
- [ ] Bugs reproduce kar sakta hoon.
- [ ] Print debugging use kar sakta hoon.
- [ ] Logging levels explain kar sakta hoon.
- [ ] Custom logger create kar sakta hoon.
- [ ] Logs file mein store kar sakta hoon.
- [ ] Exception traceback log kar sakta hoon.
- [ ] pdb debugger use kar sakta hoon.
- [ ] Breakpoints set kar sakta hoon.
- [ ] Variables inspect kar sakta hoon.
- [ ] Root-cause analysis perform kar sakta hoon.
- [ ] Regression tests write kar sakta hoon.

---

# 🌍 32. Career Connection — Debugging Is an Engineering Superpower

Yaar, ek important career reality samjho. 🧠

Professional developers ka kaafi time existing code ko understand karne, bugs reproduce karne aur failures investigate karne mein spend hota hai.

Har din greenfield project build nahi hota. 😂

Real engineering mein tumhe unfamiliar repositories, complex dependencies aur unexpected production behaviour investigate karna pad sakta hai.

### Industry Applications

| Domain | Debugging / Logging Use |
|---|---|
| Backend Engineering | API failures investigate karna |
| DevOps | Deployment failures diagnose karna |
| Data Engineering | Data pipeline errors |
| Cybersecurity | Security event analysis |
| Systems Programming | Runtime and resource issues |
| Open Source | Bug reports reproduce karna |
| Testing | Regression defects identify karna |

### Open-Source Contribution Connection

Jab tum GitHub repository mein bug fix karne jaoge:

1. Issue read karoge. 🔍
2. Codebase explore karoge.
3. Bug reproduce karoge.
4. Traceback aur logs inspect karoge.
5. Root cause identify karoge.
6. Fix implement karoge.
7. Regression test likhoge.
8. Pull request submit karoge.

Yeh workflow professional open-source engineering ka important part hai. 🚀

**Career takeaway:** Fast coder hona useful hai, lekin strong debugging skills tumhe complex engineering problems solve karne layak banati hain. ❤️

---

# 📚 33. Official References

- Python Documentation — `logging`: https://docs.python.org/3/library/logging.html
- Python Documentation — `pdb`: https://docs.python.org/3/library/pdb.html
- Python Documentation — `traceback`: https://docs.python.org/3/library/traceback.html
- Python Documentation — `assert` Statement: https://docs.python.org/3/reference/simple_stmts.html#the-assert-statement
- Python Documentation — `breakpoint()`: https://docs.python.org/3/library/functions.html#breakpoint
- Python Documentation — Logging Cookbook: https://docs.python.org/3/howto/logging-cookbook.html

---

# 🎉 Chapter 30 Completed!

AREYYYY! 😂🔥

Ab jab Python application crash hogi, tum bas random lines edit nahi karoge.

Tum traceback read karoge, logs inspect karoge, debugger se execution trace karoge aur evidence ke basis par root cause identify karoge. 🔍

Yaad rakhna:

**A bug is not solved when the error disappears. It is solved when the underlying cause is understood and the fix is verified.** 🧠

## ⏭️ Next Chapter 31 — Testing & Test Automation

Agli meeting mein Director sahab bolenge:

*"Developer keh raha hai code sahi hai. Lekin proof kya hai? Kisne test kiya?"* 😂

Hum seekhenge Unit Testing, Integration Testing, `pytest`, Test Cases, Fixtures, Assertions, Mocking aur Automated Test Execution. 🧪🚀

**Keep Coding. Keep Debugging. Keep Building!** ❤️🐍
