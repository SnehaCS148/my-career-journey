# 🐍 Chapter 17 — Exception Handling

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 17 of 42  
> **Level:** Beginner → Intermediate  
> **Focus:** Errors, Exceptions, `try`, `except`, `else`, `finally`, `raise`, Custom Exceptions, Exception Propagation & Defensive Programming

---

# 🎯 1. Learning Objectives

Hello Python warriors! 😎🔥

Chapter 16 mein humne modular programming seekhi. Ab imagine karo tumhara application multiple modules se milkar bana hai.

Sab kuch properly organised hai.

Lekin ek problem hai...

**Real-world applications mein sab kuch hamesha expected way mein nahi hota!** 😂

Examples:

- User invalid input enter kar sakta hai.
- File missing ho sakti hai.
- Network connection fail ho sakta hai.
- Database unavailable ho sakta hai.
- Division by zero ho sakta hai.
- Required permissions missing ho sakti hain.

In situations mein Python errors aur exceptions generate kar sakta hai.

Humein application ko aise design karna hai ki failures ko appropriately handle kiya ja sake.

## By the End of This Chapter

You will understand:

- What are errors?
- Syntax errors.
- Runtime errors.
- Logical errors.
- What are exceptions?
- Common built-in exceptions.
- Exception handling.
- `try` and `except`.
- Multiple `except` blocks.
- Handling multiple exception types.
- `else` block.
- `finally` block.
- `raise` statement.
- Custom exceptions.
- Exception propagation.
- Exception chaining.
- Exception hierarchy.
- Defensive programming.
- Logging and debugging basics.
- Industry-level failure handling.

---

# 💥 2. Understanding Errors in Programming

## 2.1 What Is an Error?

An error is a problem in a program that causes it to behave incorrectly or prevents it from executing successfully.

Example:

```python
print("Hello Python")
```

This code executes successfully.

But:

```python
print("Hello Python"
```

Output:

```text
SyntaxError: '(' was never closed
```

Kyun?

Opening parenthesis hai, lekin closing parenthesis missing hai.

Python syntax error detect kar leta hai.

## 2.2 Types of Programming Errors

Programming mein commonly three categories discuss ki jaati hain:

1. Syntax Errors.
2. Runtime Errors.
3. Logical Errors.

Let's understand them.

---

## 2.3 Syntax Errors

**Syntax errors occur when code violates the grammatical rules of Python.**

Example:

```python
if 10 > 5
    print("Greater")
```

Output:

```text
SyntaxError
```

Reason:

`if` statement ke end mein colon (`:`) missing hai.

Correct:

```python
if 10 > 5:
    print("Greater")
```

Another example:

```python
def greet()
    print("Hello")
```

Incorrect syntax.

Correct:

```python
def greet():
    print("Hello")
```

### Common Syntax Errors

| Mistake | Example |
|---|---|
| Missing colon | `if x > 5` |
| Missing bracket | `print("Hello"` |
| Incorrect indentation | Misaligned code block |
| Invalid assignment | `10 = x` |
| Invalid keyword usage | Incorrect Python syntax |

### Important Point

Syntax errors usually prevent the affected code from being compiled or executed.

---

## 2.4 Runtime Errors

Ab maan lo syntax bilkul correct hai.

Lekin execution ke time kuch unexpected ho gaya.

Example:

```python
a = 10
b = 0

result = a / b

print(result)
```

Output:

```text
ZeroDivisionError: division by zero
```

Syntax correct tha.

Lekin execution ke time invalid mathematical operation hui.

Ye runtime error hai.

Other examples:

```python
numbers = [10, 20, 30]

print(numbers[10])
```

Output:

```text
IndexError
```

Another example:

```python
student = {"name": "Aman"}

print(student["age"])
```

Output:

```text
KeyError
```

### Common Runtime Errors

| Error | Reason |
|---|---|
| `ZeroDivisionError` | Zero se division |
| `NameError` | Undefined name access |
| `TypeError` | Invalid operation for a type |
| `ValueError` | Correct type but invalid value |
| `IndexError` | Sequence index out of range |
| `KeyError` | Missing dictionary key |
| `FileNotFoundError` | File not found |
| `ImportError` | Import operation failed |
| `ModuleNotFoundError` | Module unavailable |
| `AttributeError` | Missing attribute access |

---

## 2.5 Logical Errors

Ab sabse dangerous category! 💀

Program execute ho raha hai.

Koi exception bhi nahi aa raha.

Lekin result incorrect hai.

Example:

```python
length = 10
width = 5

area = length + width

print(area)
```

Output:

```text
15
```

Program successfully execute ho gaya.

Lekin rectangle ka area incorrect calculate hua.

Correct formula:

```python
area = length * width
```

Correct output:

```text
50
```

Ye logical error hai.

### Why Are Logical Errors Dangerous?

- Program crash nahi karta.
- Incorrect result silently produce ho sakta hai.
- Testing ke bina identify karna difficult ho sakta hai.
- Financial aur security systems mein serious consequences ho sakte hain.

### Error Types Comparison

| Type | When detected | Example |
|---|---|---|
| Syntax Error | Parsing/compilation stage | Missing colon |
| Runtime Error | During execution | Division by zero |
| Logical Error | Through incorrect behaviour/results | Wrong formula |

**Remember:** Exception handling runtime failures ko manage karti hai. Ye incorrect business logic ko automatically correct nahi karti.

---

# 🧠 3. What Is an Exception?

## 3.1 Definition

**An exception is an event that occurs during program execution and disrupts the normal flow of instructions.**

Example:

```python
number = int("Aman")
```

Output:

```text
ValueError: invalid literal for int()
```

Python integer conversion perform nahi kar paaya.

Isliye `ValueError` exception raise hui.

## 3.2 Why Do Exceptions Exist?

Imagine karo Python exception generate hi nahi karta.

Agar file missing hai, invalid input hai ya division by zero hua, toh program ko problem communicate karne ka standard mechanism nahi milega.

Exceptions help karte hain:

- Errors identify karne mein.
- Failure information communicate karne mein.
- Normal execution ko interrupt karne mein.
- Appropriate recovery logic execute karne mein.
- Failures ko calling functions tak propagate karne mein.

### Simple Execution Flow

```text
Program Starts
      |
      v
Normal Execution
      |
      v
Exception Occurs
      |
      v
Exception Raised
      |
      v
Matching Handler Found?
      |
   ┌──┴──┐
   |     |
  Yes    No
   |     |
   v     v
Handle  Propagate
   |
   v
Continue or Exit
```

---

# 🛡️ 4. Exception Handling in Python

Ab aate hain chapter ke most important concept par.

Python exception handling ke liye following keywords provide karta hai:

- `try`
- `except`
- `else`
- `finally`
- `raise`

Inka combination program ko unexpected situations handle karne mein help karta hai.

---

# 🔹 5. The try and except Blocks

## 5.1 What Is try?

`try` block mein woh code likhte hain jahan exception occur hone ki possibility ho.

## 5.2 What Is except?

`except` block matching exception ko handle karta hai.

Syntax:

```python
try:
    # Risky code

except:
    # Exception handling code
```

Example:

```python
try:
    number = int(input("Enter a number: "))
    print(number)

except:
    print("Something went wrong!")
```

Agar user integer enter karta hai:

```text
Enter a number: 25
25
```

Agar user text enter karta hai:

```text
Enter a number: Aman
Something went wrong!
```

Exception handle ho gayi.

### Important Engineering Advice

Bare `except:` generally avoid karo.

Kyun?

Ye `KeyboardInterrupt` aur `SystemExit` jaise exceptions ko bhi catch kar sakta hai, jo generally application-level error handling ke liye intended nahi hote.

Specific exceptions catch karna better hai.

---

# 🎯 6. Handling Specific Exceptions

Example:

```python
try:
    number = int(input("Enter a number: "))

    result = 100 / number

    print(result)

except ValueError:
    print("Please enter a valid integer.")

except ZeroDivisionError:
    print("Number cannot be zero.")
```

Possible cases:

### Case 1

Input:

```text
10
```

Output:

```text
10.0
```

### Case 2

Input:

```text
Aman
```

Output:

```text
Please enter a valid integer.
```

### Case 3

Input:

```text
0
```

Output:

```text
Number cannot be zero.
```

Ab application specific problems ke according meaningful messages display kar rahi hai.

## 6.1 Why Specific Exceptions Matter

Compare:

```python
try:
    number = int("Aman")

except:
    print("Error")
```

With:

```python
try:
    number = int("Aman")

except ValueError:
    print("Input must be a valid integer.")
```

Second approach better hai because:

- Error category clear hai.
- Unexpected errors hide nahi hote.
- Debugging easier hoti hai.
- User ko meaningful feedback milta hai.

---

# 🔀 7. Handling Multiple Exceptions

Ek operation different exceptions generate kar sakta hai.

Example:

```python
numbers = [10, 20, 30]

index = int(input("Enter index: "))

print(numbers[index])
```

Possible failures:

- Invalid integer input → `ValueError`.
- Invalid index → `IndexError`.

Handle:

```python
try:
    index = int(input("Enter index: "))

    numbers = [10, 20, 30]

    print(numbers[index])

except ValueError:
    print("Please enter an integer.")

except IndexError:
    print("Index is outside the list.")
```

## 7.1 Multiple Exceptions in One except

Agar multiple exception types ke liye same handling logic hai:

```python
try:
    number = int(input("Enter a number: "))

    result = 100 / number

    print(result)

except (ValueError, ZeroDivisionError):
    print("Invalid input or mathematical operation.")
```

Yahan exception types tuple mein specify kiye gaye hain.

### Important Rule

Specific exception handlers ko generally broader handlers se pehle rakho.

Example:

```python
try:
    number = int(input("Enter number: "))

except ValueError:
    print("Invalid integer.")

except Exception:
    print("Unexpected application error.")
```

`Exception` broader category hai.

Agar pehle broad handler likh doge, toh later specific handlers unreachable ho sakte hain.

---

# 🔍 8. Understanding the Exception Object

Exception sirf error category nahi hoti.

Exception object mein error-related information bhi hoti hai.

`as` keyword se exception object ko access kar sakte hain.

Example:

```python
try:
    number = int("Python")

except ValueError as error:
    print("Error occurred:", error)
```

Output:

```text
Error occurred: invalid literal for int() with base 10: 'Python'
```

Yahan:

```python
except ValueError as error:
```

`error` exception object ko reference karta hai.

## Practical Example

```python
try:
    file = open("data.txt", "r")

except FileNotFoundError as error:
    print("File problem:", error)
```

Error message dynamically available ho jayega.

### Important

Exception messages debugging ke liye useful hain, lekin raw internal error details users ko expose karna security-sensitive applications mein avoid karna chahiye.

---

# 🔹 9. The else Block

Ab ek interesting keyword!

Python exception handling mein `else` block bhi provide karta hai.

## 9.1 What Is else?

`else` block tab execute hota hai jab `try` block successfully complete ho aur koi exception raise na hui ho.

Syntax:

```python
try:
    # Risky operation

except SomeException:
    # Error handling

else:
    # Runs if no exception occurred
```

Example:

```python
try:
    number = int(input("Enter a number: "))

except ValueError:
    print("Invalid input.")

else:
    print("Valid number:", number)
```

Input:

```text
25
```

Output:

```text
Valid number: 25
```

Invalid input:

```text
Aman
```

Output:

```text
Invalid input.
```

`else` execute nahi hoga.

## 9.2 Why Use else?

Successful operation ka code error-handling code se separate rehta hai.

Example:

```python
try:
    file = open("data.txt", "r")

except FileNotFoundError:
    print("File does not exist.")

else:
    content = file.read()
    print(content)
    file.close()
```

Yahan file successfully open hone par reading operation perform hoti hai.

**Note:** Resource cleanup ke liye `with` statement better hai, jise hum Chapter 18 mein detail mein padhenge.

---

# 🔹 10. The finally Block

Ab maan lo file open hui.

Uske baad exception aa gayi.

File close kaise karoge?

Yahan `finally` useful hai.

## 10.1 What Is finally?

`finally` block generally cleanup operations ke liye use hota hai.

Ye normal completion aur exception-handling paths dono mein execute hota hai.

Syntax:

```python
try:
    # Risky code

except SomeException:
    # Handle error

finally:
    # Cleanup code
```

Example:

```python
try:
    number = int(input("Enter number: "))

    print(100 / number)

except ValueError:
    print("Invalid number.")

except ZeroDivisionError:
    print("Cannot divide by zero.")

finally:
    print("Program operation completed.")
```

### Case 1 — Valid Input

```text
Enter number: 10
10.0
Program operation completed.
```

### Case 2 — Invalid Input

```text
Enter number: Aman
Invalid number.
Program operation completed.
```

### Case 3 — Zero

```text
Enter number: 0
Cannot divide by zero.
Program operation completed.
```

`finally` teeno cases mein execute hua.

## 10.2 Why Is finally Useful?

Common uses:

- Releasing resources.
- Closing connections.
- Cleaning temporary state.
- Releasing locks.
- Final cleanup actions.

### Important Technical Note

`finally` normal exception flow mein execute hota hai, lekin forced process termination, interpreter crash ya certain abrupt shutdown conditions mein execution guarantee nahi ki ja sakti.

---

# ⚖️ 11. Understanding try, except, else and finally Together

Ab four blocks combine karte hain.

```python
try:
    number = int(input("Enter a number: "))

    result = 100 / number

except ValueError:
    print("Invalid integer.")

except ZeroDivisionError:
    print("Division by zero is not allowed.")

else:
    print("Result:", result)

finally:
    print("Execution completed.")
```

## Execution Flow

```text
             START
               |
               v
           try block
               |
               v
         Exception raised?
            /      \
          Yes       No
           |         |
           v         v
        except     else
         block     block
           |         |
           └────┬────┘
                |
                v
             finally
                |
                v
               END
```

### Comparison Table

| Block | Execution Condition |
|---|---|
| `try` | Always entered |
| `except` | Matching exception occurs |
| `else` | No exception occurs in try |
| `finally` | Normally executes during exit from the construct |

---

# 🚨 12. Raising Exceptions Using raise

Ab tak Python exceptions generate kar raha tha.

Lekin kya developer khud bhi exception generate kar sakta hai?

Absolutely!

Python mein `raise` keyword use hota hai.

## 12.1 What Is raise?

`raise` statement explicitly an exception raise karta hai.

Example:

```python
age = 15

if age < 18:
    raise ValueError("Age must be at least 18.")
```

Output:

```text
ValueError: Age must be at least 18.
```

## 12.2 Why Raise Exceptions?

Suppose function ko positive number required hai.

```python
def calculate_square_root_input(number):

    if number < 0:
        raise ValueError("Number must be non-negative.")

    return number ** 0.5


print(calculate_square_root_input(25))
```

Output:

```text
5.0
```

Invalid input:

```python
calculate_square_root_input(-25)
```

Raises:

```text
ValueError
```

### Engineering Insight

`raise` use karke function apne input contract ko enforce kar sakta hai.

Matlab function clearly communicate karta hai ki kaunse inputs acceptable hain.

---

# 🔁 13. Re-Raising Exceptions

Kabhi-kabhi exception catch karni hoti hai, log karna hota hai aur phir original exception ko propagate bhi karna hota hai.

Example:

```python
try:
    number = int("Aman")

except ValueError:
    print("Conversion failed.")

    raise
```

Output:

```text
Conversion failed.
ValueError: invalid literal for int()
```

Yahan:

```python
raise
```

current exception ko re-raise karta hai.

### Why Is This Useful?

- Error log karna.
- Cleanup perform karna.
- Higher-level handler ko failure communicate karna.
- Original traceback preserve karna.

---

# 🧬 14. Python Exception Hierarchy

Python exceptions inheritance hierarchy follow karti hain.

Important base classes:

```text
BaseException
    |
    ├── SystemExit
    ├── KeyboardInterrupt
    ├── GeneratorExit
    |
    └── Exception
          |
          ├── ArithmeticError
          │      |
          │      ├── ZeroDivisionError
          │      ├── OverflowError
          │      └── FloatingPointError
          |
          ├── LookupError
          │      |
          │      ├── IndexError
          │      └── KeyError
          |
          ├── ValueError
          ├── TypeError
          ├── RuntimeError
          ├── OSError
          │      |
          │      ├── FileNotFoundError
          │      └── PermissionError
          |
          └── ImportError
                 |
                 └── ModuleNotFoundError
```

Ye simplified hierarchy hai; actual Python exception tree mein additional classes aur inheritance relationships hain.

## 14.1 BaseException vs Exception

`BaseException` most built-in exception classes ka common ancestor hai.

`Exception` ordinary application errors ka base class hai.

Normally application-level exception handling mein:

```python
except Exception:
```

use kiya jata hai.

`BaseException` ko indiscriminately catch karna avoid karo, kyunki isse `KeyboardInterrupt` aur `SystemExit` jaise control-flow exceptions bhi catch ho sakte hain.

---

# 🧩 15. Custom Exceptions

Ab professional application development ki taraf move karte hain.

Suppose tum banking application bana rahe ho.

Built-in `ValueError` technically use kar sakte ho.

Lekin application-specific problem ke liye custom exception create karna more expressive ho sakta hai.

Examples:

- Insufficient balance.
- Invalid transaction.
- Account not found.
- Payment rejected.

## 15.1 Creating a Custom Exception

Custom exceptions generally `Exception` class inherit karti hain.

Example:

```python
class InsufficientBalanceError(Exception):
    pass
```

Ab use karte hain:

```python
def withdraw(balance, amount):

    if amount > balance:
        raise InsufficientBalanceError(
            "Insufficient account balance."
        )

    return balance - amount


print(withdraw(5000, 1000))
```

Output:

```text
4000
```

Invalid withdrawal:

```python
withdraw(5000, 6000)
```

Raises:

```text
InsufficientBalanceError
```

## 15.2 Handling Custom Exceptions

```python
class InsufficientBalanceError(Exception):
    pass


def withdraw(balance, amount):

    if amount > balance:
        raise InsufficientBalanceError(
            "Insufficient balance."
        )

    return balance - amount


try:
    remaining = withdraw(5000, 6000)

except InsufficientBalanceError as error:
    print("Transaction failed:", error)
```

Output:

```text
Transaction failed: Insufficient balance.
```

## 15.3 Multiple Custom Exceptions

```python
class InvalidAmountError(Exception):
    pass


class InsufficientBalanceError(Exception):
    pass


def withdraw(balance, amount):

    if amount <= 0:
        raise InvalidAmountError(
            "Amount must be positive."
        )

    if amount > balance:
        raise InsufficientBalanceError(
            "Insufficient balance."
        )

    return balance - amount
```

Ab different failure conditions ke liye different exception classes hain.

### Benefits of Custom Exceptions

- Application-specific errors.
- Better error classification.
- Cleaner exception handling.
- More expressive APIs.
- Easier testing.

---

# 🔗 16. Exception Propagation

Ab ek important concept samjho.

Agar function ke andar exception raise hoti hai aur function usse handle nahi karta, toh kya hota hai?

Exception caller tak propagate hoti hai.

## 16.1 Example

```python
def divide(a, b):
    return a / b


def calculate():
    return divide(10, 0)


def main():
    try:
        result = calculate()
        print(result)

    except ZeroDivisionError:
        print("Cannot divide by zero.")


main()
```

Output:

```text
Cannot divide by zero.
```

### Execution Flow

```text
main()
  |
  v
calculate()
  |
  v
divide(10, 0)
  |
  v
ZeroDivisionError
  |
  v
divide() does not handle it
  |
  v
calculate() does not handle it
  |
  v
main() handles it
```

Yahan exception call stack ke through propagate hui.

## 16.2 Why Is Propagation Useful?

Har function ko har exception handle karne ki zaroorat nahi.

Example:

- Low-level function error detect kare.
- Middle layer additional context add kare.
- Application boundary appropriate response de.

Ye layered architecture mein useful hai.

### Important Engineering Principle

Exception ko us layer par handle karo jahan meaningful recovery ya response possible ho.

Har jagah catch karke ignore mat karo.

---

# 🔗 17. Exception Chaining

Kabhi low-level exception ko higher-level meaningful exception mein convert karna useful hota hai.

Python `raise ... from ...` syntax provide karta hai.

Example:

```python
class ConfigurationError(Exception):
    pass


def load_port(value):

    try:
        return int(value)

    except ValueError as error:
        raise ConfigurationError(
            "Invalid server port configuration."
        ) from error


load_port("invalid")
```

Yahan:

- Original exception: `ValueError`.
- New exception: `ConfigurationError`.

`from error` original exception ko explicit cause ke roop mein preserve karta hai.

## 17.1 Why Exception Chaining Matters

Suppose application configuration file se port read kar rahi hai.

User ko generic message dena hai:

```text
Invalid server port configuration.
```

Lekin developer ko original cause bhi chahiye:

```text
ValueError: invalid literal for int()
```

Exception chaining dono levels ka context maintain karti hai.

### Suppressing Exception Context

Python mein:

```python
raise ConfigurationError("Invalid configuration.") from None
```

Original exception context ko displayed traceback mein suppress kar sakte ho.

Iska use carefully karna chahiye, because debugging context hide ho sakta hai.

---

# 🧯 18. Defensive Programming

Ab ek broader engineering concept.

**Defensive programming is a programming approach in which software is designed to handle invalid inputs, unexpected states and potential failures safely.**

Simple language:

Assume karo ki inputs hamesha perfect nahi honge.

System ko robust banao.

## 18.1 Validate Inputs

Bad:

```python
def calculate_age(age):
    return age + 1
```

Better:

```python
def calculate_age(age):

    if not isinstance(age, int):
        raise TypeError("Age must be an integer.")

    if age < 0:
        raise ValueError("Age cannot be negative.")

    return age + 1
```

Note: Python mein `bool` subclass of `int` hai. Agar strictly boolean reject karna hai, toh `type(age) is int` jaisi explicit validation policy use kar sakte ho.

## 18.2 Avoid Silent Failures

Bad:

```python
try:
    result = 10 / 0

except:
    pass
```

Ye exception silently ignore kar deta hai.

Debugging difficult ho sakti hai.

Better:

```python
try:
    result = 10 / 0

except ZeroDivisionError:
    print("Invalid mathematical operation.")
```

## 18.3 Use Specific Exceptions

Prefer:

```python
except FileNotFoundError:
```

Instead of unnecessarily broad handling:

```python
except Exception:
```

## 18.4 Fail Clearly

Invalid application state ko silently continue karne ke bajay meaningful exception raise karo.

```python
def set_port(port):

    if not 1 <= port <= 65535:
        raise ValueError("Port must be between 1 and 65535.")

    return port
```

## 18.5 Resource Management

Files, database connections aur locks ko properly release karna important hai.

Python ka `with` statement resource management ke liye recommended hai.

Example:

```python
with open("data.txt", "r", encoding="utf-8") as file:
    content = file.read()
```

File automatically close ho jaati hai when execution leaves the `with` block, including exception paths handled by the context manager.

Is concept ko Chapter 18 mein detail se study karenge.

---

# 🪵 19. Logging and Exception Handling

Professional applications mein errors ko sirf print nahi kiya jata.

Logging system use kiya jata hai.

Python ka built-in `logging` module available hai.

## 19.1 Basic Logging

```python
import logging

logging.basicConfig(level=logging.INFO)

logging.info("Application started")
logging.warning("Low disk space")
logging.error("Operation failed")
```

Output:

```text
INFO:root:Application started
WARNING:root:Low disk space
ERROR:root:Operation failed
```

## 19.2 Logging an Exception

```python
import logging

logging.basicConfig(level=logging.ERROR)


try:
    result = 10 / 0

except ZeroDivisionError:
    logging.exception("Calculation failed")
```

`logging.exception()` exception traceback include karta hai aur normally exception handler ke andar use hota hai.

### Logging Levels

| Level | Purpose |
|---|---|
| DEBUG | Detailed diagnostic information |
| INFO | Normal application events |
| WARNING | Unexpected but recoverable conditions |
| ERROR | Operation failed |
| CRITICAL | Severe application failure |

### Engineering Recommendation

- `print()` debugging ke liye temporary useful hai.
- Logging production applications mein more suitable hai.
- Passwords, tokens aur sensitive information logs mein expose mat karo.
- Error messages ko actionable rakho.

---

# 🏢 20. Industry Reality Check — Reliable File Import System

Ab ek realistic engineering simulation! 😂🔥

**Scenario: Hypothetical Student Data Import Service**

Imagine karo ek application CSV file se student records import karti hai.

Input file:

```text
name,age,marks
Aman,20,85
Rahul,21,90
Sneha,invalid,95
```

Problem:

Third record mein age invalid hai.

Agar application exception handle nahi karti, toh import operation unexpectedly terminate ho sakta hai.

## Step 1 — Basic Import Function

```python
def parse_student(name, age, marks):

    return {
        "name": name,
        "age": int(age),
        "marks": float(marks)
    }
```

## Step 2 — Add Validation

```python
def parse_student(name, age, marks):

    age = int(age)
    marks = float(marks)

    if age <= 0:
        raise ValueError("Age must be positive.")

    if not 0 <= marks <= 100:
        raise ValueError("Marks must be between 0 and 100.")

    return {
        "name": name,
        "age": age,
        "marks": marks
    }
```

## Step 3 — Handle Invalid Records

```python
records = [
    ("Aman", "20", "85"),
    ("Rahul", "21", "90"),
    ("Sneha", "invalid", "95")
]

valid_students = []
failed_records = []

for record in records:

    try:
        student = parse_student(*record)

    except (ValueError, TypeError) as error:
        failed_records.append({
            "record": record,
            "reason": str(error)
        })

    else:
        valid_students.append(student)


print("Valid:", valid_students)
print("Failed:", failed_records)
```

## Step 4 — Expected Behaviour

- Aman ka record accepted.
- Rahul ka record accepted.
- Sneha ka record rejected.
- Invalid record ka reason capture hua.

## Step 5 — Production Engineering Considerations

Real production system mein:

1. Input file encoding verify karni hogi.
2. CSV structure validate karna hoga.
3. Duplicate records detect karne honge.
4. File size limits apply karni hongi.
5. Partial import vs all-or-nothing policy define karni hogi.
6. Error logs maintain karne honge.
7. Sensitive student information protect karni hogi.

### Important Design Decision

Kya ek invalid record ke karan poori file reject karni chahiye?

Ya valid records import karke invalid records report karne chahiye?

Ye business requirement aur data consistency policy par depend karega.

**Engineering ka kaam sirf exception catch karna nahi, correct failure policy design karna bhi hai.**

---

# 🧪 21. Practical Programming Laboratory

Ab concepts ko hands-on programs mein convert karte hain! 💻🔥

## Lab 1 — Safe Division Calculator

Create a calculator that:

- Accepts two numbers.
- Handles invalid numeric input.
- Handles division by zero.
- Displays meaningful messages.

## Lab 2 — File Reader

Create a program that:

- Opens a text file.
- Handles missing files.
- Handles permission errors.
- Displays file contents.
- Uses proper resource management.

## Lab 3 — List Access

Write a program that accesses a list using user-provided indexes.

Handle:

- Invalid integer input.
- Out-of-range index.

## Lab 4 — Custom Age Exception

Create:

```python
class InvalidAgeError(Exception):
    pass
```

Reject ages below zero.

## Lab 5 — Banking Application

Create custom exceptions:

- `InvalidAmountError`
- `InsufficientBalanceError`

Implement deposit and withdrawal operations.

## Lab 6 — Exception Propagation

Create three functions:

```text
main()
  |
  v
process()
  |
  v
calculate()
```

Raise an exception in `calculate()` and handle it in `main()`.

## Lab 7 — Exception Chaining

Convert a low-level `ValueError` into a custom `ConfigurationError`.

Preserve the original exception as the cause.

## Lab 8 — Logging Application

Use `logging` to record:

- Application startup.
- Successful operations.
- Warnings.
- Exceptions.

## Lab 9 — CSV Import Simulator

Create a student record importer that:

- Accepts multiple records.
- Validates each record.
- Separates valid and invalid records.
- Produces an error report.

---

# ⚠️ 22. Common Mistakes and Debugging

## Mistake 1 — Using Bare except Everywhere

Avoid:

```python
try:
    result = 10 / 0

except:
    print("Error")
```

Prefer:

```python
try:
    result = 10 / 0

except ZeroDivisionError:
    print("Cannot divide by zero.")
```

## Mistake 2 — Wrong Exception Order

Incorrect:

```python
try:
    number = int("Aman")

except Exception:
    print("General error")

except ValueError:
    print("Invalid integer")
```

Second handler unreachable hai because first handler already catches `ValueError`.

Correct:

```python
try:
    number = int("Aman")

except ValueError:
    print("Invalid integer")

except Exception:
    print("Unexpected error")
```

## Mistake 3 — Swallowing Exceptions

Avoid:

```python
try:
    process_data()

except Exception:
    pass
```

Aise failures silently disappear ho sakte hain.

## Mistake 4 — Raising Generic Exceptions

Avoid unnecessarily:

```python
raise Exception("Invalid age")
```

Prefer meaningful built-in or custom exception:

```python
raise ValueError("Age cannot be negative")
```

## Mistake 5 — Putting Too Much Code Inside try

Avoid:

```python
try:
    number = int(input())
    calculate(number)
    save_result(number)
    generate_report(number)

except ValueError:
    print("Invalid input")
```

Agar `calculate()` ya `save_result()` internally `ValueError` raise kare, toh error incorrectly input error samjha ja sakta hai.

Better: `try` block ko risky operation ke around focused rakho.

## Mistake 6 — Returning from finally

`finally` ke andar return statement pending return values ya exceptions ko override kar sakta hai.

Avoid:

```python
def calculate():
    try:
        return 10 / 0

    finally:
        return 100
```

Ye dangerous behaviour create kar sakta hai.

Cleanup ke liye `finally` use karo, normal return logic ke liye nahi.

---

# 🎓 23. AKTU Examination Preparation

Exam preparation mode ON! 📚🔥

## Important Short Answer Questions

1. Define an error.
2. Differentiate syntax and runtime errors.
3. What is a logical error?
4. Define exception.
5. What is exception handling?
6. Explain the `try` block.
7. Explain the `except` block.
8. What is the purpose of `else`?
9. What is the purpose of `finally`?
10. Explain the `raise` statement.
11. What is a custom exception?
12. Define exception propagation.
13. What is exception chaining?
14. What is defensive programming?
15. What is the difference between `BaseException` and `Exception`?

## Important Long Answer Questions

1. Explain different types of programming errors with examples.
2. Explain exception handling in Python using `try` and `except`.
3. Explain `try`, `except`, `else` and `finally` with a program.
4. Explain multiple exception handling.
5. Explain the `raise` statement with examples.
6. Explain custom exception creation and handling.
7. Explain exception propagation with a suitable program.
8. Explain Python exception hierarchy.
9. Explain exception chaining.
10. Discuss defensive programming and logging.

## Important Programming Questions

1. Write a program to handle division by zero.
2. Write a program to handle invalid integer input.
3. Write a program using multiple `except` blocks.
4. Write a program demonstrating `else` and `finally`.
5. Write a program to raise a `ValueError`.
6. Create and handle a custom exception.
7. Write a banking application using custom exceptions.
8. Demonstrate exception propagation.
9. Demonstrate exception chaining.
10. Write a program using the logging module.

---

# 🎤 24. Interview Preparation

### Q1. What is an exception?

An exception is an event during execution that disrupts the normal flow of a program.

### Q2. What is the difference between syntax and runtime errors?

Syntax errors violate language grammar, while runtime errors occur during program execution.

### Q3. What is the purpose of try and except?

`try` contains code that may raise exceptions, while `except` handles matching exceptions.

### Q4. What is the purpose of else?

The `else` block executes when the `try` block completes without raising an exception.

### Q5. What is finally?

`finally` is used for cleanup code that normally executes when leaving the try statement.

### Q6. What is the raise statement?

`raise` explicitly raises an exception.

### Q7. Can we create custom exceptions?

Yes. Custom exception classes are generally created by inheriting from `Exception`.

### Q8. What is exception propagation?

It is the process through which an unhandled exception moves up through calling functions until a matching handler is found or the program terminates.

### Q9. What is exception chaining?

It connects a higher-level exception with the original exception that caused it.

### Q10. Why should bare except be avoided?

It can catch unexpected exceptions, including control-flow exceptions such as `KeyboardInterrupt` and `SystemExit`.

### Q11. What is the difference between `ValueError` and `TypeError`?

`ValueError` generally indicates an inappropriate value of an otherwise acceptable type, while `TypeError` indicates an operation or function received an inappropriate type.

### Q12. What is defensive programming?

It is an approach that anticipates invalid inputs and unexpected conditions to make software more reliable.

---

# 🧩 25. Knowledge Check — MCQs

**Q1. Which error occurs when Python syntax is incorrect?**

A. RuntimeError  
B. SyntaxError  
C. ValueError  
D. KeyError

**Q2. Which exception occurs during division by zero?**

A. ValueError  
B. TypeError  
C. ZeroDivisionError  
D. IndexError

**Q3. Which block contains code that may raise an exception?**

A. except  
B. finally  
C. try  
D. else

**Q4. Which block handles a matching exception?**

A. try  
B. except  
C. else  
D. finally

**Q5. When does the else block execute?**

A. When an exception occurs  
B. When try completes without an exception  
C. Always before try  
D. Only when finally fails

**Q6. Which block is commonly used for cleanup?**

A. try  
B. except  
C. else  
D. finally

**Q7. Which keyword explicitly raises an exception?**

A. throw  
B. error  
C. raise  
D. except

**Q8. Custom application exceptions generally inherit from:**

A. int  
B. str  
C. Exception  
D. list

**Q9. Which syntax preserves an original exception as the cause of a new exception?**

A. `raise ... from ...`  
B. `except ... as ...`  
C. `finally ...`  
D. `import ...`

**Q10. Which function logs an exception with traceback information?**

A. `logging.info()`  
B. `logging.exception()`  
C. `logging.debug()`  
D. `logging.warning()`

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | C |
| Q3 | C |
| Q4 | B |
| Q5 | B |
| Q6 | D |
| Q7 | C |
| Q8 | C |
| Q9 | A |
| Q10 | B |

---

# 🚀 26. Engineering Challenges

Ab independent problem-solving! 🧠🔥

## Challenge 1 — Robust Calculator

Create a calculator that handles:

- Invalid numeric input.
- Division by zero.
- Unsupported operators.
- Invalid calculations.

## Challenge 2 — Banking Exception System

Create custom exceptions for:

- Invalid transaction amount.
- Insufficient balance.
- Account not found.

## Challenge 3 — File Processing System

Create a program that:

- Reads a file.
- Handles missing files.
- Handles permission errors.
- Processes content.
- Logs failures.

## Challenge 4 — Student Record Validator

Validate:

- Student name.
- Age.
- Roll number.
- Marks.

Use appropriate built-in and custom exceptions.

## Challenge 5 — Exception Propagation

Build a three-layer application:

```text
Controller
    |
    v
Service
    |
    v
Repository
```

Raise an exception in the repository layer and handle it at the correct application boundary.

## Challenge 6 — Reliable CSV Importer

Create a CSV importer that:

- Validates records.
- Rejects malformed rows.
- Records error details.
- Supports partial import.
- Generates a summary.

## Challenge 7 — Logging and Debugging

Create a small application that logs:

- INFO events.
- WARNING events.
- ERROR events.
- Full exception tracebacks.

---

# 🏁 27. Chapter Mastery Checklist

Before moving to Chapter 18, confirm that you can:

- [ ] Differentiate syntax, runtime and logical errors.
- [ ] Explain exceptions.
- [ ] Identify common built-in exceptions.
- [ ] Use `try`.
- [ ] Use specific `except` handlers.
- [ ] Handle multiple exception types.
- [ ] Access exception objects using `as`.
- [ ] Use `else`.
- [ ] Use `finally`.
- [ ] Raise exceptions explicitly.
- [ ] Re-raise exceptions.
- [ ] Create custom exceptions.
- [ ] Understand exception hierarchy.
- [ ] Explain exception propagation.
- [ ] Use exception chaining.
- [ ] Apply defensive programming.
- [ ] Use Python logging.
- [ ] Avoid silently swallowing exceptions.
- [ ] Design meaningful failure-handling policies.

---

# 🔗 28. References & Further Learning

1. [Python Official Documentation — Errors and Exceptions](https://docs.python.org/3/tutorial/errors.html)
2. [Python Official Documentation — Built-in Exceptions](https://docs.python.org/3/library/exceptions.html)
3. [Python Official Documentation — raise Statement](https://docs.python.org/3/reference/simple_stmts.html#the-raise-statement)
4. [Python Official Documentation — try Statement](https://docs.python.org/3/reference/compound_stmts.html#the-try-statement)
5. [Python Official Documentation — Logging](https://docs.python.org/3/library/logging.html)
6. [Python Official Documentation — Exception Chaining](https://docs.python.org/3/tutorial/errors.html#exception-chaining)

---

# 🎉 Chapter 17 Complete!

BHAIIII! 😂🔥

Aaj humne Python applications ko failures handle karna sikhaya.

Quick revision:

| Concept | Purpose |
|---|---|
| Syntax Error | Incorrect Python syntax |
| Runtime Error | Failure during execution |
| Logical Error | Incorrect program behaviour |
| `try` | Risky code |
| `except` | Handle matching exceptions |
| `else` | Successful try completion |
| `finally` | Cleanup |
| `raise` | Explicit exception generation |
| Custom Exception | Application-specific error |
| Propagation | Exception caller tak jaana |
| Chaining | Original exception preserve karna |
| Logging | Record application events and failures |

## 🧠 Today's Engineering Takeaway

**A reliable application is not one that never fails. It is one that handles failures predictably, protects its resources, communicates problems clearly and recovers safely where possible.**

Production engineering mein happy path ke saath failure paths bhi design karne padte hain.

Aur yaad rakhna:

`except: pass` likhkar error ko gayab kar dena debugging nahi, problem ko carpet ke neeche chhupana hai. 😂💀

---

# ⏭️ Coming Next: Chapter 18 — File Handling

Next chapter mein hum seekhenge Python se files ke saath kaam karna:

- What is file handling?
- File paths.
- Opening and closing files.
- `open()`.
- Read modes.
- Write modes.
- Append mode.
- Reading file contents.
- Writing data.
- File pointers.
- `seek()` and `tell()`.
- Text files.
- Binary files.
- Encoding.
- File exceptions.
- Practical file processing.

Ab tak humne memory mein data ke saath kaam kiya.

Chapter 18 mein hum seekhenge ki data ko permanently files mein store aur retrieve kaise karte hain! 💾🔥

**Keep coding, keep debugging, and remember: every exception is a signal worth understanding!** ❤️🐍
