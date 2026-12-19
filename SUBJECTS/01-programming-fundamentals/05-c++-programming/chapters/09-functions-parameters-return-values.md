# 💻 Chapter 09 — Functions, Parameters & Return Values

> Breaking Large Programs into Small, Reusable and Maintainable Components 🧩⚙️

---

# 🎯 1. Welcome to the World of Functions!

Hey programmer! 👋💙

Let's start with a practical situation.

Imagine tum ek Student Management System develop kar rahe ho.

Application ko perform karna hai:

- Student details display.
- Total marks calculate.
- Percentage calculate.
- Grade determine.
- Result display.

Ab ek simple program dekho:

```cpp
#include <iostream>

int main() {

    int student1Marks = 85;
    int student2Marks = 92;
    int student3Marks = 76;

    int student1Total = student1Marks + 10;
    int student2Total = student2Marks + 10;
    int student3Total = student3Marks + 10;

    std::cout << student1Total << '\n';
    std::cout << student2Total << '\n';
    std::cout << student3Total << '\n';

    return 0;
}
```

Small program mein ye approach manageable hai.

Lekin imagine 1,000 students hain, aur har student ke liye 15 calculations perform karni hain.

Code repetitive aur difficult to maintain hone lagega.

### So, What's the Solution?

Instead of writing the same logic repeatedly, hum ek reusable function bana sakte hain.

```cpp
int addBonus(int marks) {

    return marks + 10;

}
```

Now we can call it whenever needed:

```cpp
int student1Total = addBonus(85);
int student2Total = addBonus(92);
int student3Total = addBonus(76);
```

Same logic, multiple uses!

**That's the power of functions.** 🔥

## 🧠 Learning Outcomes

Is chapter ke end tak tum:

- Functions ka concept understand kar paoge.
- Functions ki necessity explain kar paoge.
- Function declaration, definition aur calling identify kar paoge.
- Parameters aur arguments differentiate kar paoge.
- Return values use kar paoge.
- Void functions implement kar paoge.
- Different types of functions classify kar paoge.
- Call by value understand kar paoge.
- Function overloading implement kar paoge.
- Local and global scope understand kar paoge.
- Default arguments use kar paoge.
- Recursive functions ka introduction samajh paoge.
- Modular programming ke benefits identify kar paoge.

Chalo, code ko reusable banana seekhte hain! 🚀

---

# 2. What Is a Function?

### Definition

A function is a named, reusable block of code designed to perform a particular task.

Simple language:

**Function ek aisa code block hai jise hum ek naam dete hain aur zaroorat padne par call karke execute kar sakte hain.**

Example:

```cpp
void greet() {

    std::cout << "Hello Programmer!";

}
```

Here:

- `void` is the return type.
- `greet` is the function name.
- `()` contains the parameter list.
- `{}` contains the function body.

### Function Calling

Function define karna enough nahi hai.

Usko execute karne ke liye call karna padta hai.

```cpp
#include <iostream>

void greet() {

    std::cout << "Hello Programmer!";

}

int main() {

    greet();

    return 0;
}
```

Output:

```text
Hello Programmer!
```

Notice:

```cpp
greet();
```

This is a function call.

When execution reaches this statement, control transfers to `greet()`.

After the function completes, control returns to the calling code.

### Real-World Analogy

Imagine tum restaurant mein ho. 🍕

Tum waiter ko order dete ho:

"Please bring a pizza."

Waiter order kitchen tak pahunchata hai.

Kitchen pizza prepare karta hai.

Pizza wapas tumhare paas aa jata hai.

Programming mein:

| Restaurant | Programming |
|---|---|
| Order | Function call |
| Order details | Arguments |
| Kitchen | Function body |
| Preparation process | Function execution |
| Prepared pizza | Return value |

Analogy perfect technical replacement nahi hai, but concept samajhne mein helpful hai. 😄

---

# 3. Why Do We Need Functions?

Let's understand the actual engineering value.

## 3.1 Code Reusability

A function allows the same logic to be reused multiple times.

Without function:

```cpp
int result1 = 10 + 20;
int result2 = 30 + 40;
int result3 = 50 + 60;
```

With function:

```cpp
int add(int a, int b) {

    return a + b;

}
```

Usage:

```cpp
add(10, 20);
add(30, 40);
add(50, 60);
```

Same implementation, different inputs.

## 3.2 Modularity

Large programs can be divided into smaller independent tasks.

Example:

```text
Student Management System
          |
    +-----+------+
    |     |      |
    v     v      v
  Input  Result  Display
 Function Function Function
```

Each function handles a specific responsibility.

## 3.3 Easy Debugging

Suppose marks calculation is incorrect.

If calculation logic exists in one function, you can investigate that function instead of searching through hundreds of repeated statements.

## 3.4 Maintainability

If a formula changes, you can update the corresponding function.

You don't need to manually modify every duplicated implementation.

## 3.5 Abstraction

A function allows the caller to use a capability without needing to understand every internal implementation detail.

Example:

```cpp
int total = calculateTotal(80, 90);
```

You can use the function through its interface without knowing every implementation detail.

### Industry Applications

| Industry | Function Usage |
|---|---|
| Banking | Calculate interest, validate transactions |
| E-commerce | Calculate cart totals |
| Android Development | Separate application operations |
| Game Development | Physics calculations, movement updates |
| Operating Systems | System-level operations |
| Backend Development | Authentication, validation, data processing |

**Engineering Principle:** Functions help manage complexity by separating responsibilities.

---

# 4. Anatomy of a Function

Let's understand the structure properly.

```cpp
return_type function_name(parameters) {

    // Function body

    return value;

}
```

### Components

| Component | Meaning |
|---|---|
| Return type | Type of value returned |
| Function name | Identifier used to call the function |
| Parameters | Inputs accepted by the function |
| Function body | Statements performing the task |
| Return statement | Sends a result back to the caller |

Example:

```cpp
int multiply(int a, int b) {

    int result = a * b;

    return result;

}
```

Let's break it down.

```cpp
int
```

The function returns an integer.

```cpp
multiply
```

Function name.

```cpp
int a, int b
```

Two parameters.

```cpp
int result = a * b;
```

Calculation.

```cpp
return result;
```

Sends the calculated value back to the caller.

---

# 5. Function Declaration

Ab ek important concept!

Suppose `main()` function ke andar tum kisi function ko call karna chahte ho.

Compiler ko function ke baare mein pehle information chahiye.

This is where function declaration becomes useful.

### Definition

A function declaration introduces a function's name, return type and parameter types to the compiler.

It is also commonly called a function prototype when written in this form.

### Syntax

```cpp
return_type function_name(parameter_list);
```

Example:

```cpp
int add(int a, int b);
```

This declaration tells the compiler:

- Function name is `add`.
- It accepts two integer parameters.
- It returns an integer.

Notice the semicolon.

A declaration does not contain the function body.

### Complete Example

```cpp
#include <iostream>

int add(int a, int b);

int main() {

    int result = add(10, 20);

    std::cout << result;

    return 0;
}

int add(int a, int b) {

    return a + b;

}
```

Output:

```text
30
```

### Why Does This Work?

1. Compiler encounters the declaration.
2. Compiler knows the function signature.
3. `main()` calls the function.
4. The function definition provides its implementation.
5. Linker resolves the function implementation.

### Important

Function declarations are especially useful in multi-file projects and header files.

---

# 6. Function Definition

### Definition

A function definition provides the actual implementation of a function.

Syntax:

```cpp
return_type function_name(parameters) {

    // Actual implementation

}
```

Example:

```cpp
int square(int number) {

    return number * number;

}
```

Here, the function performs the actual calculation.

### Declaration vs Definition

| Declaration | Definition |
|---|---|
| Introduces function information | Provides implementation |
| Usually ends with `;` | Contains `{}` |
| Does not contain the function body | Contains the function body |
| May appear multiple times when valid | Ordinary non-inline function must follow ODR requirements |

Example:

Declaration:

```cpp
int square(int number);
```

Definition:

```cpp
int square(int number) {

    return number * number;

}
```

### Remember

A function can be defined before `main()` and then called from `main()` without a separate declaration appearing earlier.

For example:

```cpp
#include <iostream>

int square(int number) {

    return number * number;

}

int main() {

    std::cout << square(5);

    return 0;
}
```

Because the definition itself introduces the function before the call.

---

# 7. Function Calling

A function call transfers control to the function.

Example:

```cpp
int result = add(10, 20);
```

Here:

- `add` is the function being called.
- `10` and `20` are arguments.
- Returned value is assigned to `result`.

### Execution Flow

```text
             main()
               |
               v
        Call add(10, 20)
               |
               v
          add function
               |
               v
        Calculate 10 + 20
               |
               v
          return 30
               |
               v
          Back to main()
               |
               v
        Store result = 30
```

This control transfer is fundamental to function execution.

---

# 8. Parameters and Arguments

Beginners often confuse these two terms.

Let's clear that confusion permanently. 😎

### Parameter

A parameter is a variable declared in the function's parameter list.

### Argument

An argument is the actual value or expression supplied during a function call.

Example:

```cpp
int add(int a, int b) {

    return a + b;

}

int main() {

    int result = add(10, 20);

    return 0;
}
```

Here:

| Component | Meaning |
|---|---|
| `a` | Parameter |
| `b` | Parameter |
| `10` | Argument |
| `20` | Argument |

### Comparison

| Parameter | Argument |
|---|---|
| Declared in function definition/declaration | Supplied during function call |
| Receives input | Provides input |
| Example: `int a` | Example: `10` |

### Practical Example

```cpp
int calculateArea(int length, int width) {

    return length * width;

}
```

Calling:

```cpp
calculateArea(10, 5);
```

Here:

- `length` receives `10`.
- `width` receives `5`.

Returned result:

```text
50
```

---

# 9. Functions With No Parameters

Not every function needs input.

Example:

```cpp
#include <iostream>

void displayMessage() {

    std::cout << "Welcome to C++ Programming!";

}

int main() {

    displayMessage();

    return 0;
}
```

Output:

```text
Welcome to C++ Programming!
```

### Why No Parameters?

Because the function does not require external input for its task.

Possible uses:

- Displaying fixed messages.
- Showing static menu headings.
- Performing predefined initialisation.
- Printing application information.

---

# 10. Functions With Parameters

Sometimes functions require data to perform their operations.

Example:

```cpp
#include <iostream>

void greetUser(std::string name) {

    std::cout << "Hello, " << name << "!";

}

int main() {

    greetUser("Aman");

    return 0;
}
```

Output:

```text
Hello, Aman!
```

The function receives a name and uses it to generate output.

### Multiple Parameters

```cpp
int calculateTotal(int a, int b, int c) {

    return a + b + c;

}
```

Calling:

```cpp
int total = calculateTotal(10, 20, 30);
```

Result:

```text
60
```

The number and types of arguments must be compatible with the function's parameter list.

---

# 11. Return Values

Now imagine a function calculates a student's percentage.

Should it only display the percentage?

What if another part of the application wants to use that percentage to determine the grade?

A better design is to return the calculated value.

### Definition

A return value is the value produced by a function and transferred back to its caller using the `return` statement.

Example:

```cpp
int square(int number) {

    return number * number;

}
```

Calling:

```cpp
int result = square(5);
```

Result:

```text
25
```

### Understanding Return

```cpp
return number * number;
```

This statement:

1. Evaluates the expression.
2. Produces the result.
3. Returns it to the caller.
4. Ends the current function execution.

### Important

A non-void function must return an appropriate value on every control-flow path where a value is required.

Example of a problem:

```cpp
int check(int number) {

    if (number > 0) {

        return 1;

    }

}
```

If `number <= 0`, execution reaches the end without returning an integer value.

This is not a valid implementation of the intended non-void function.

Correct:

```cpp
int check(int number) {

    if (number > 0) {

        return 1;

    }

    return 0;

}
```

---

# 12. The `void` Function

Ab hum ek special return type samajhte hain.

Sometimes a function performs an operation but does not need to return a value.

For such functions, C++ provides `void`.

### Definition

A void function is a function that does not return a value.

Example:

```cpp
#include <iostream>

void display() {

    std::cout << "Hello World";

}

int main() {

    display();

    return 0;
}
```

### Comparison

| Function Type | Example | Purpose |
|---|---|---|
| Returning function | `int add()` | Returns a value |
| Void function | `void display()` | Performs an operation without returning a value |

### Another Example

```cpp
void printResult(int marks) {

    if (marks >= 40) {

        std::cout << "Pass";

    }
    else {

        std::cout << "Fail";

    }

}
```

The function displays a result but does not return a value.

### Important

A `void` function can use:

```cpp
return;
```

to exit early.

But it cannot return an ordinary value.

---

# 13. Types of User-Defined Functions

A useful beginner-level classification considers whether a function accepts arguments and returns a value.

| Category | Arguments | Return Value |
|---|---|---|
| 1 | No | No |
| 2 | Yes | No |
| 3 | No | Yes |
| 4 | Yes | Yes |

Let's understand each.

### Type 1 — No Arguments, No Return Value

```cpp
void display() {

    std::cout << "Hello";

}
```

### Type 2 — Arguments, No Return Value

```cpp
void displaySum(int a, int b) {

    std::cout << a + b;

}
```

### Type 3 — No Arguments, Return Value

```cpp
int getNumber() {

    return 100;

}
```

### Type 4 — Arguments and Return Value

```cpp
int add(int a, int b) {

    return a + b;

}
```

This is a common design because it accepts input and returns a result.

---

# 14. Call by Value

Ab ek extremely important concept.

Consider:

```cpp
void changeValue(int number) {

    number = 100;

}
```

Now call it:

```cpp
int main() {

    int value = 10;

    changeValue(value);

    std::cout << value;

}
```

Output:

```text
10
```

Why didn't the original variable become 100?

Because C++ passed the argument by value.

### Definition

In call by value, the function receives its own parameter object initialised from the argument's value.

Changes to that parameter do not directly modify the original argument object.

### Memory Concept

```text
main()

value = 10
    |
    | Copy value
    v

changeValue()

number = 10
    |
    v
number = 100
```

After function returns:

```text
Original value = 10
```

### Complete Example

```cpp
#include <iostream>

void changeValue(int number) {

    number = 100;

    std::cout << "Inside function: "
              << number << '\n';

}

int main() {

    int value = 10;

    changeValue(value);

    std::cout << "Outside function: "
              << value << '\n';

    return 0;
}
```

Output:

```text
Inside function: 100
Outside function: 10
```

### Important Engineering Point

C++ passes function arguments by value by default.

Later, we will study references and pointers, which allow functions to work with the original objects in different ways.

---

# 15. Call by Reference — Introduction

Let's understand the alternative.

Suppose you want a function to modify the original variable.

You can use a reference parameter.

Example:

```cpp
#include <iostream>

void changeValue(int& number) {

    number = 100;

}

int main() {

    int value = 10;

    changeValue(value);

    std::cout << value;

    return 0;
}
```

Output:

```text
100
```

### What Changed?

Compare:

Call by value:

```cpp
void changeValue(int number)
```

Call by reference:

```cpp
void changeValue(int& number)
```

The `&` indicates a reference parameter.

The parameter refers to the original object.

### Comparison

| Call by Value | Call by Reference |
|---|---|
| Receives a separate parameter object | Parameter refers to original object |
| Changes do not directly modify original object | Changes affect original object |
| Useful for independent local input | Useful when modification or avoiding copies is needed |

### Important

C++ terminology is slightly different from some introductory textbooks.

C++ formally uses pass-by-value and reference parameters.

It does not have a separate language mechanism officially called "call by reference" in the same sense as some languages, but this phrase is commonly used to describe reference parameter passing.

---

# 16. Function Overloading

Now let's explore a powerful C++ feature.

Imagine you want an `add()` function that can work with:

- Two integers.
- Three integers.
- Two floating-point numbers.

Should you create unrelated function names?

Not necessarily.

C++ supports function overloading.

### Definition

Function overloading allows multiple functions to share the same name while having different parameter lists.

### Example 1 — Different Number of Parameters

```cpp
#include <iostream>

int add(int a, int b) {

    return a + b;

}

int add(int a, int b, int c) {

    return a + b + c;

}

int main() {

    std::cout << add(10, 20) << '\n';

    std::cout << add(10, 20, 30) << '\n';

    return 0;
}
```

Output:

```text
30
60
```

Compiler selects the appropriate overload based on the arguments.

### Example 2 — Different Parameter Types

```cpp
double add(double a, double b) {

    return a + b;

}

int add(int a, int b) {

    return a + b;

}
```

Both functions have the same name but different parameter types.

### Important Rule

Function overloading cannot be achieved only by changing the return type.

Incorrect:

```cpp
int calculate(int a);

double calculate(int a);
```

These declarations cannot form two distinct overloads because their parameter lists are identical.

### Why Is Overloading Useful?

- Improves API usability.
- Supports multiple input types.
- Allows related operations to share a meaningful name.
- Reduces unnecessary naming complexity.

---

# 17. Default Arguments

Sometimes a function has a parameter that usually receives the same value.

Instead of supplying it every time, we can define a default argument.

### Example

```cpp
#include <iostream>

void greet(std::string name = "Guest") {

    std::cout << "Hello, " << name;

}

int main() {

    greet();

    std::cout << '\n';

    greet("Aman");

    return 0;
}
```

Output:

```text
Hello, Guest
Hello, Aman
```

### How Does It Work?

First call:

```cpp
greet();
```

No argument supplied, so default value `"Guest"` is used.

Second call:

```cpp
greet("Aman");
```

Explicit argument is supplied, so `"Aman"` is used.

### Important Rules

- Default arguments are specified in declarations or definitions.
- A parameter with a default argument should generally be followed only by parameters that also have default arguments.
- Default arguments are applied when arguments are omitted.

Example:

```cpp
int calculate(int a, int b = 10);
```

Valid calls:

```cpp
calculate(5);
calculate(5, 20);
```

---

# 18. Scope of Variables in Functions

Let's understand where variables can be accessed.

### Local Variable

A local variable is declared inside a function or block.

Example:

```cpp
void display() {

    int number = 10;

    std::cout << number;

}
```

`number` is local to the function body.

It cannot be directly accessed from `main()`.

### Global Variable

A global variable is declared outside all functions.

Example:

```cpp
#include <iostream>

int value = 100;

void display() {

    std::cout << value;

}

int main() {

    display();

    return 0;
}
```

Output:

```text
100
```

### Comparison

| Local Variable | Global Variable |
|---|---|
| Declared inside a function/block | Declared outside functions |
| Scope is limited | Can be accessible across its scope |
| Usually automatic storage duration for ordinary local variables | Typically static storage duration |
| Preferred for local logic | Use carefully |

### Important Engineering Advice

Avoid unnecessary global variables.

They can make program state difficult to track and increase coupling between components.

Prefer passing required data through parameters and returning results.

---

# 19. Recursion — Introduction

Now a fascinating concept! 🤯

Imagine a function that calls itself.

Sounds strange?

This is called recursion.

### Definition

Recursion is a programming technique in which a function calls itself to solve a problem through smaller subproblems.

Example:

```cpp
void countDown(int number) {

    if (number == 0) {

        return;

    }

    std::cout << number << '\n';

    countDown(number - 1);

}
```

Calling:

```cpp
countDown(3);
```

Output:

```text
3
2
1
```

### Two Essential Components

1. Base case.
2. Recursive case.

**Base Case:**

The condition that stops further recursive calls.

```cpp
if (number == 0) {

    return;

}
```

**Recursive Case:**

The function calls itself with a smaller problem.

```cpp
countDown(number - 1);
```

### Why Is a Base Case Important?

Without a terminating base case, recursion may continue until resources are exhausted, potentially causing stack overflow.

We will study recursion in greater depth in later DSA topics.

---

# 20. Function Prototype and Multi-File Programming

Now let's think like software engineers.

A large C++ application should not necessarily keep every function inside one source file.

We can separate declarations and implementations.

Consider a small calculator project:

```text
Calculator/
│
├── main.cpp
├── calculator.h
└── calculator.cpp
```

### File 1 — calculator.h

```cpp
#ifndef CALCULATOR_H
#define CALCULATOR_H

int add(int a, int b);

int subtract(int a, int b);

#endif
```

This header provides function declarations.

### File 2 — calculator.cpp

```cpp
#include "calculator.h"

int add(int a, int b) {

    return a + b;

}

int subtract(int a, int b) {

    return a - b;

}
```

This source file provides implementations.

### File 3 — main.cpp

```cpp
#include <iostream>
#include "calculator.h"

int main() {

    std::cout << add(10, 20) << '\n';

    std::cout << subtract(20, 10) << '\n';

    return 0;
}
```

### Compilation

Using GCC:

```bash
g++ -std=c++17 -Wall -Wextra -pedantic main.cpp calculator.cpp -o calculator
```

Run:

```bash
./calculator
```

On Windows, the executable may be named:

```bash
calculator.exe
```

### Why Is This Useful?

- Separates interface and implementation.
- Improves organisation.
- Makes components reusable.
- Supports team development.
- Helps manage large projects.

This is the beginning of professional C++ project architecture.

---

# 21. Practical Engineering Project — Student Result Management

Let's combine functions into one meaningful project! 🎓

### Problem Statement

Create a student result program with reusable functions for:

1. Calculating total marks.
2. Calculating percentage.
3. Determining pass/fail.
4. Displaying results.

### Implementation

```cpp
#include <iostream>
#include <iomanip>

int calculateTotal(int a, int b, int c) {

    return a + b + c;

}

double calculatePercentage(int total) {

    return (total / 300.0) * 100.0;

}

bool isPassed(int a, int b, int c) {

    return a >= 40 && b >= 40 && c >= 40;

}

void displayResult(int total,
                   double percentage,
                   bool passed) {

    std::cout << "Total Marks: "
              << total << "/300\n";

    std::cout << "Percentage: "
              << std::fixed
              << std::setprecision(2)
              << percentage << "%\n";

    std::cout << "Result: "
              << (passed ? "PASS" : "FAIL")
              << '\n';

}

int main() {

    int subject1 = 85;
    int subject2 = 90;
    int subject3 = 78;

    int total = calculateTotal(
        subject1,
        subject2,
        subject3
    );

    double percentage = calculatePercentage(total);

    bool passed = isPassed(
        subject1,
        subject2,
        subject3
    );

    displayResult(total, percentage, passed);

    return 0;
}
```

### Expected Output

```text
Total Marks: 253/300
Percentage: 84.33%
Result: PASS
```

### Let's Review the Architecture

```text
                main()
                  |
       +----------+-----------+
       |          |           |
       v          v           v
 calculateTotal  calculatePercentage  isPassed
       |          |           |
       +----------+-----------+
                  |
                  v
             displayResult
```

### Why Is This Design Better?

Each function has a specific responsibility.

- `calculateTotal()` calculates total marks.
- `calculatePercentage()` calculates percentage.
- `isPassed()` checks the result condition.
- `displayResult()` handles output.

If percentage calculation changes, we can update its implementation without rewriting the entire program.

**This is modular programming in practice.** 💙

---

# 22. Industry Reality Check — Duplicated Business Logic

Let's simulate a hypothetical software engineering problem. 🏢

### Context

An e-commerce application calculates discounts in multiple parts of its codebase.

One component applies a 10% discount.

Another component applies a 12% discount.

A third component uses an older formula.

The business changes its discount policy, but developers forget to update one implementation.

Now different parts of the application calculate different prices.

### Root Cause

The same business logic was duplicated instead of being maintained through a shared component.

### Investigation

An engineer:

1. Searches for all discount calculations.
2. Identifies duplicated implementations.
3. Compares formulas.
4. Determines the correct business rule.
5. Centralises the calculation.

### Possible Solution

```cpp
double calculateDiscount(double price,
                         double discountRate) {

    return price * discountRate / 100.0;

}
```

Usage:

```cpp
double discount = calculateDiscount(1000.0, 10.0);
```

Result:

```text
100
```

### Testing

Test cases:

| Price | Discount Rate | Expected Discount |
|---:|---:|---:|
| 1000 | 10 | 100 |
| 2000 | 15 | 300 |
| 500 | 0 | 0 |

Additional validation should reject invalid negative prices or unsupported discount rates.

### Trade-Off

Centralising logic improves consistency, but the shared function must be designed carefully.

A function that becomes responsible for too many unrelated tasks can itself become difficult to maintain.

**Industry Lesson:** Reusability is valuable, but good function design also requires clear responsibility and well-defined interfaces.

---

# 23. Practical Laboratory — Become Comfortable with Functions

Ab tumhari practice! 😎

## Lab 01 — Simple Greeting

Create a function:

```cpp
void greet();
```

Print a welcome message.

## Lab 02 — Addition Function

Create:

```cpp
int add(int a, int b);
```

Return the sum.

## Lab 03 — Square Function

Accept an integer and return its square.

## Lab 04 — Even/Odd Function

Create:

```cpp
bool isEven(int number);
```

Return `true` for even numbers and `false` otherwise.

## Lab 05 — Maximum of Two Numbers

Create a function that returns the greater value.

## Lab 06 — Factorial Function

Create:

```cpp
long long factorial(int n);
```

Calculate factorial iteratively.

Define the valid input range carefully to avoid overflow.

## Lab 07 — Call by Value Experiment

Create a function that modifies its parameter.

Observe whether the original variable changes.

## Lab 08 — Reference Parameter Experiment

Create a function using:

```cpp
void modify(int& value);
```

Observe the difference.

## Lab 09 — Function Overloading

Create multiple `add()` functions for:

- Two integers.
- Three integers.
- Two doubles.

## Lab 10 — Default Arguments

Create a function that displays a user name.

Use `"Guest"` as the default argument.

## Lab 11 — Recursive Countdown

Create a recursive function that prints numbers from N to 1.

## Lab 12 — Modular Calculator

Separate operations into:

- `add()`
- `subtract()`
- `multiply()`
- `divide()`

## Lab 13 — Student Result System

Implement the complete project from Section 21.

## Lab 14 — Debugging Challenge

Identify the problems:

```cpp
int add(int a, int b);

int main() {

    int result = add(10, 20);

    return 0;

}

void add(int a, int b) {

    return a + b;

}
```

Check the declaration, definition, return type and return statement.

## Lab 15 — Multi-File Calculator

Create:

- `main.cpp`
- `calculator.h`
- `calculator.cpp`

Compile and run them together.

---

# 24. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define function.
2. Why are functions required?
3. What is a function declaration?
4. What is a function definition?
5. What is function calling?
6. Define parameters and arguments.
7. What is a return value?
8. What is a void function?
9. Define call by value.
10. What is call by reference?
11. What is function overloading?
12. What are default arguments?
13. Define local and global variables.
14. What is recursion?
15. What is modular programming?

## Important Long Questions

1. Explain functions in C++ with syntax and examples.
2. Differentiate function declaration and function definition.
3. Explain different categories of user-defined functions.
4. Explain parameters, arguments and return values.
5. Differentiate call by value and call by reference.
6. Explain function overloading with examples.
7. Explain default arguments.
8. Explain local and global variables.
9. Explain recursion with a suitable program.
10. Discuss the advantages of modular programming.

## Important Programming Questions

- Program to add two numbers using a function.
- Program to calculate factorial using a function.
- Program to check even or odd using a function.
- Program to find the maximum of two numbers.
- Program to demonstrate call by value.
- Program to demonstrate reference parameters.
- Program to demonstrate function overloading.
- Program to implement a modular calculator.
- Program to calculate student percentage using functions.

---

# 25. GATE-Oriented Conceptual Questions 🧠

### Q1. What is the purpose of a function declaration?

**Answer:** It introduces the function's name, return type and parameter types to the compiler.

### Q2. What is the difference between parameters and arguments?

**Answer:** Parameters are variables declared in the function interface; arguments are values or expressions supplied during a function call.

### Q3. What happens when a function returns a value?

**Answer:** The value is transferred to the caller, and the current function execution ends.

### Q4. What happens when a void function uses `return;`?

**Answer:** The function exits without returning a value.

### Q5. Can function overloading depend only on return type?

**Answer:** No. Overloaded functions must have distinguishable parameter lists.

### Q6. Does call by value modify the original argument?

**Answer:** No. The function receives a separate parameter object.

### Q7. What happens when a reference parameter is modified?

**Answer:** The referenced original object is modified.

### Q8. What is recursion?

**Answer:** A function calling itself to solve smaller subproblems.

### Q9. Why is a base case necessary in recursion?

**Answer:** It provides a termination condition.

### Q10. What is modular programming?

**Answer:** A software design approach that divides a program into smaller, organised components.

---

# 26. Interview Questions 💼

**Q1. What is a function?**

A reusable named block of code that performs a particular task.

**Q2. What is the difference between declaration and definition?**

Declaration introduces the function interface; definition provides its implementation.

**Q3. What is function overloading?**

Using the same function name with different parameter lists.

**Q4. Can two functions differ only by return type?**

No. Return type alone cannot distinguish overloaded functions.

**Q5. What is the difference between pass by value and pass by reference?**

Pass by value creates a separate parameter object; a reference parameter refers to the original object.

**Q6. Why are functions important in large projects?**

They support modularity, reuse, testing and maintainability.

**Q7. What is a default argument?**

A value automatically supplied when a corresponding argument is omitted.

**Q8. What is recursion?**

A technique where a function calls itself.

**Q9. Why should global variables be used carefully?**

They create shared mutable state and can make dependencies difficult to track.

**Q10. What is the benefit of separating header and source files?**

It separates interface from implementation and improves project organisation.

---

# 🏆 27. Chapter Completion Checklist

Before moving to Chapter 10, verify that you can:

- [ ] Define functions.
- [ ] Explain why functions are required.
- [ ] Write function declarations.
- [ ] Write function definitions.
- [ ] Call functions.
- [ ] Use parameters and arguments.
- [ ] Return values.
- [ ] Implement void functions.
- [ ] Explain four basic function categories.
- [ ] Understand call by value.
- [ ] Understand reference parameters.
- [ ] Implement function overloading.
- [ ] Use default arguments.
- [ ] Explain local and global scope.
- [ ] Understand recursion.
- [ ] Explain base cases.
- [ ] Separate code into multiple files.
- [ ] Build a modular calculator.
- [ ] Build a Student Result Management System.

---

# ❤️ 28. Final Takeaway — Start Designing, Not Just Coding!

Yaar, aaj humne ek bahut important shift kiya hai. 😭💙

Earlier, tum programs ko mostly statements ke sequence ke roop mein dekh rahe the.

Ab tum programs ko smaller reusable components ke roop mein design karna seekh rahe ho.

For example:

```cpp
int total = calculateTotal(80, 90, 85);

double percentage = calculatePercentage(total);

bool passed = isPassed(80, 90, 85);

displayResult(total, percentage, passed);
```

Look at this!

Har function ka ek clear purpose hai.

Aur isi tarah large software systems ko manageable banaya jata hai.

### Golden Engineering Principle

> **A well-designed function should have a clear responsibility, a meaningful interface and predictable behaviour.**

Don't worry if function declaration, reference parameters or overloading feel confusing initially.

Khud code likho, values change karo, output observe karo aur functions ke andar execution trace karo.

Confidence practice se build hota hai. ❤️

---

# 🚀 NEXT CHAPTER

# Chapter 10 — Arrays and Multidimensional Arrays

Ab tak tum individual variables aur functions ke saath kaam kar rahe the.

But imagine tumhe 10,000 students ke marks store karne hain.

Kya tum 10,000 separate variables banaoge? 😂

Of course not!

Next chapter mein hum **Arrays** seekhenge — a data structure that stores multiple elements of the same type under one name.

Topics:

- Introduction to arrays.
- Why arrays are needed.
- Array declaration and initialisation.
- Accessing array elements.
- Array indexing.
- Traversing arrays using loops.
- Updating array elements.
- One-dimensional arrays.
- Two-dimensional arrays.
- Multidimensional arrays.
- Array memory representation.
- Basic array operations.
- Practical array-based programs.

Aur yahan se tumhari DSA journey ke liye bhi ek important foundation build hona start hoga! 🚀

**Keep coding, keep questioning, and keep building!** 💻❤️
