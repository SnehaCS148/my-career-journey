
# Chapter 20 — Exception Handling & Custom Exceptions

### ☕ Java Programming Internship — Day 20

**Role:** Junior Java Developer Intern  
**Department:** Backend Engineering & Application Reliability  
**Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Learn how to detect, handle, propagate and design exceptions in Java applications.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

### Part A — Exception Fundamentals 🚨

1. What is an error?
2. What is an exception?
3. Why exception handling is required.
4. Exception hierarchy.
5. Checked exceptions.
6. Unchecked exceptions.
7. Errors vs exceptions.
8. Common Java exceptions.

### Part B — Exception Handling Mechanisms 🛡️

9. `try` block.
10. `catch` block.
11. Multiple catch blocks.
12. Multi-catch.
13. Nested try-catch.
14. `finally` block.
15. `throw` keyword.
16. `throws` keyword.
17. Exception propagation.
18. Exception chaining.

### Part C — Advanced Exception Handling 🧠

19. Custom exceptions.
20. Checked vs unchecked custom exceptions.
21. Try-with-resources.
22. AutoCloseable.
23. Suppressed exceptions.
24. Best practices.
25. Debugging and testing.

### Internship Mission 🚀

Build a Banking Application with proper exception handling, custom exceptions and safe resource management.

---

# 🚨 PART A — UNDERSTANDING EXCEPTIONS

# 🧸 2. What Is an Exception?

Imagine tum ek calculator bana rahe ho.

User enters:

```text
10 + 20
```

Everything works perfectly.

Output:

```text
30
```

But what if the user enters:

```text
10 / 0
```

Oops! 😵

Mathematics mein division by zero is undefined for ordinary integer arithmetic.

Java also detects this situation.

Example:

```java
public class Main {

    public static void main(String[] args) {

        int result = 10 / 0;

        System.out.println(result);

    }

}
```

Output:

```text
Exception in thread "main" java.lang.ArithmeticException: / by zero
```

The program terminates before printing the result.

### Definition

An exception is an event that occurs during program execution and disrupts the normal flow of instructions.

Simple language:

**Exception matlab program ke andar koi unexpected situation aa gayi, jiske kaaran normal execution continue nahi ho pa raha.**

Examples:

- Dividing an integer by zero.
- Accessing an invalid array index.
- Opening a file that does not exist.
- Converting invalid text into a number.
- Accessing a method on a null reference.

### Real-Life Analogy 🏫

Imagine:

```text
School
  |
  ├── Student enters classroom
  |
  ├── Teacher starts teaching
  |
  ├── Electricity goes off ⚡
  |
  └── Normal activity interrupted
```

Electricity failure is an unexpected event.

The school needs a response.

Similarly, Java applications need exception-handling mechanisms.

---

# 🧠 3. Why Do We Need Exception Handling?

Consider this program:

```java
public class Main {

    public static void main(String[] args) {

        System.out.println("Program started");

        int result = 10 / 0;

        System.out.println("Result: " + result);

        System.out.println("Program completed");

    }

}
```

Output:

```text
Program started

Exception in thread "main" java.lang.ArithmeticException: / by zero
```

The last two statements never execute.

Why?

Because an uncaught exception interrupted normal execution.

### Now Let's Handle It

```java
public class Main {

    public static void main(String[] args) {

        System.out.println("Program started");

        try {

            int result = 10 / 0;

            System.out.println(result);

        }

        catch (ArithmeticException e) {

            System.out.println("Cannot divide by zero!");

        }

        System.out.println("Program completed");

    }

}
```

Output:

```text
Program started

Cannot divide by zero!

Program completed
```

See the difference? 😂

The application handled the problem and continued executing after the catch block.

### Benefits of Exception Handling

1. Prevents uncontrolled termination due to uncaught exceptions.
2. Separates normal logic from error-handling logic.
3. Provides meaningful error messages.
4. Allows exceptions to be handled at appropriate layers.
5. Helps applications recover from certain failures.
6. Improves maintainability.
7. Helps developers debug problems.

### Important

Exception handling does not magically fix every problem.

For example, if the database server is unavailable, catching the exception does not bring the database back online.

It gives the application an opportunity to respond appropriately.

---

# 🧬 4. Java Exception Hierarchy

This is one of the most important topics in Java.

Java organizes exceptions and errors using classes.

At the top of this hierarchy is:

```java
Throwable
```

### Definition

Throwable is the superclass of all objects that can be thrown and caught in Java's exception-handling mechanism.

The simplified hierarchy:

```text
                 Object
                    |
                 Throwable
                    |
          ┌─────────┴─────────┐
          |                   |
        Error              Exception
          |                   |
          |           ┌───────┴────────┐
          |           |                |
       Serious     Checked        RuntimeException
       Problems   Exceptions           |
                                  Unchecked
                                  Exceptions
```

Let's understand each part.

## 4.1 Throwable

`Throwable` is the parent class of:

- Error.
- Exception.

Both can be thrown using Java's exception mechanism.

## 4.2 Error

An Error generally represents serious problems that applications are not normally expected to recover from.

Examples:

```java
OutOfMemoryError
```

```java
StackOverflowError
```

```java
NoClassDefFoundError
```

Example:

Imagine your application requires more heap memory than the JVM can provide.

It may throw:

```text
OutOfMemoryError
```

Another example:

A method calls itself endlessly without a terminating condition.

```java
public class Main {

    static void test() {

        test();

    }

    public static void main(String[] args) {

        test();

    }

}
```

This can eventually produce:

```text
StackOverflowError
```

### Should We Catch Errors?

Usually, applications should not attempt to recover from serious JVM errors through ordinary catch blocks.

Some systems have specialized strategies, but treating Error as an ordinary application exception is generally a bad design.

## 4.3 Exception

An Exception represents conditions that an application may reasonably handle.

Examples:

```java
IOException
```

```java
SQLException
```

```java
ClassNotFoundException
```

```java
RuntimeException
```

Exceptions are divided into two important categories:

- Checked exceptions.
- Unchecked exceptions.

Let's understand them.

---

# ⚖️ 5. Checked Exceptions

Imagine your program wants to read a file.

```java
FileReader file = new FileReader("notes.txt");
```

But what if:

- File does not exist.
- File cannot be accessed.
- Disk operation fails.

Java wants developers to acknowledge certain situations.

This is where checked exceptions come in.

### Definition

A checked exception is an exception that the compiler requires the programmer to handle or declare.

Examples:

| Checked Exception | Meaning |
|---|---|
| IOException | Input/output operation failed |
| FileNotFoundException | Requested file was not found |
| SQLException | Database operation failed |
| ClassNotFoundException | Requested class could not be located |
| InterruptedException | Thread was interrupted while waiting or sleeping |

### Example Without Handling

```java
import java.io.FileReader;

public class Main {

    public static void main(String[] args) {

        FileReader file =
            new FileReader("notes.txt");

    }

}
```

Compilation error!

Why?

Because FileReader construction can throw FileNotFoundException, a checked exception.

Java requires handling or declaration.

### Solution 1 — Using try-catch

```java
import java.io.FileReader;
import java.io.IOException;

public class Main {

    public static void main(String[] args) {

        try {

            FileReader file =
                new FileReader("notes.txt");

            System.out.println("File opened!");

            file.close();

        }

        catch (IOException e) {

            System.out.println("File operation failed!");

        }

    }

}
```

Now the checked exception is handled.

We will improve resource handling using try-with-resources later.

### Solution 2 — Using throws

```java
import java.io.FileReader;
import java.io.IOException;

public class Main {

    public static void main(String[] args)
            throws IOException {

        FileReader file =
            new FileReader("notes.txt");

        file.close();

    }

}
```

Here:

```java
throws IOException
```

declares that the method may allow an IOException to propagate to its caller.

The exception is not handled here.

It is delegated to the caller.

---

# ⚡ 6. Unchecked Exceptions

Imagine someone writes:

```java
int[] numbers = {10, 20, 30};

System.out.println(numbers[10]);
```

The array contains only three elements.

Valid indexes:

```text
0, 1, 2
```

But we accessed:

```text
10
```

Java throws:

```text
ArrayIndexOutOfBoundsException
```

This is an unchecked exception.

### Definition

An unchecked exception is an exception that the compiler does not require the programmer to catch or declare.

Unchecked exceptions are subclasses of RuntimeException.

### Common Unchecked Exceptions

| Exception | Reason |
|---|---|
| ArithmeticException | Invalid integer arithmetic such as division by zero |
| NullPointerException | Invalid use of a null reference |
| ArrayIndexOutOfBoundsException | Invalid array index |
| NumberFormatException | Invalid numeric conversion |
| ClassCastException | Invalid reference type cast |
| IllegalArgumentException | Invalid method argument |
| IllegalStateException | Method called when object is in an inappropriate state |
| IndexOutOfBoundsException | Invalid index in an indexed structure |

### Example 1 — NullPointerException

```java
public class Main {

    public static void main(String[] args) {

        String name = null;

        System.out.println(name.length());

    }

}
```

Problem:

The reference `name` points to no String object.

Calling `length()` on it causes NullPointerException.

### Example 2 — NumberFormatException

```java
public class Main {

    public static void main(String[] args) {

        String value = "Aman";

        int number = Integer.parseInt(value);

        System.out.println(number);

    }

}
```

Problem:

"Aman" is not a valid integer representation.

Java throws NumberFormatException.

### Example 3 — ArrayIndexOutOfBoundsException

```java
public class Main {

    public static void main(String[] args) {

        int[] marks = {80, 90, 85};

        System.out.println(marks[5]);

    }

}
```

Problem:

Index 5 does not exist.

### Checked vs Unchecked Exceptions

| Checked | Unchecked |
|---|---|
| Compiler requires handling or declaration | Compiler does not require handling or declaration |
| Subclasses of Exception excluding RuntimeException subclasses | RuntimeException and its subclasses |
| Often represent conditions such as external I/O failures | Often indicate programming errors or invalid operations |
| Examples: IOException, SQLException | Examples: NullPointerException, ArithmeticException |

### Important Engineering Note

Not every unchecked exception is necessarily a programmer mistake, and not every checked exception represents an external failure.

Choose handling strategies according to the actual application requirements.

---

# 🧠 7. Difference Between Error and Exception

| Error | Exception |
|---|---|
| Generally represents serious JVM or environment problems | Represents conditions applications may handle |
| Usually not intended for ordinary recovery | Often suitable for controlled recovery |
| Examples: OutOfMemoryError, StackOverflowError | Examples: IOException, SQLException |
| Subclass of Throwable | Subclass of Throwable |

### Memory Trick

```text
Error
   |
   └── Usually serious system-level problem 🚨

Exception
   |
   └── Application-level exceptional condition 🛡️
```

---

# 🚨 PART B — EXCEPTION HANDLING MECHANISMS

# 🧸 8. What Is a try Block?

Imagine you are performing a risky operation.

You want Java to watch that operation.

For that, use:

```java
try
```

### Definition

A try block contains code that may throw exceptions that the program intends to handle.

### Syntax

```java
try {

    // Risky code

}
```

However, a try block must be followed by at least one catch block or a finally block.

### Example

```java
public class Main {

    public static void main(String[] args) {

        try {

            int result = 10 / 0;

        }

        catch (ArithmeticException e) {

            System.out.println("Problem handled!");

        }

    }

}
```

Output:

```text
Problem handled!
```

---

# 🛡️ 9. What Is a catch Block?

A catch block handles a compatible exception thrown from its associated try block.

### Syntax

```java
try {

    // Risky code

}

catch (ExceptionType e) {

    // Handling code

}
```

Here:

- `ExceptionType` specifies the exception type.
- `e` is the exception reference.
- The catch block contains the handling logic.

### Example

```java
public class Main {

    public static void main(String[] args) {

        try {

            int result = 10 / 0;

        }

        catch (ArithmeticException e) {

            System.out.println(
                "Cannot divide by zero!"
            );

        }

    }

}
```

Output:

```text
Cannot divide by zero!
```

### What Is `e`?

`e` is an object reference representing the thrown exception.

We can inspect it.

```java
System.out.println(e.getMessage());
```

Output:

```text
/ by zero
```

We can also print the complete stack trace:

```java
e.printStackTrace();
```

This helps developers investigate where an exception occurred.

---

# 🧩 10. Multiple catch Blocks

Imagine your calculator supports:

- Division.
- Array access.
- Number conversion.

Different operations may produce different exceptions.

Java allows multiple catch blocks.

### Example

```java
public class Main {

    public static void main(String[] args) {

        try {

            int[] numbers = {10, 20, 30};

            int result = numbers[5] / 0;

            System.out.println(result);

        }

        catch (ArrayIndexOutOfBoundsException e) {

            System.out.println("Invalid array index!");

        }

        catch (ArithmeticException e) {

            System.out.println("Division by zero!");

        }

        catch (Exception e) {

            System.out.println("Some other problem occurred!");

        }

    }

}
```

Output:

```text
Invalid array index!
```

Why?

Java evaluates:

```java
numbers[5] / 0
```

But `numbers[5]` already throws an exception.

The division is never performed.

### Important Rule

Specific exception types must appear before more general exception types.

Incorrect:

```java
catch (Exception e) {
}

catch (ArithmeticException e) {
}
```

Compilation error!

Why?

Because Exception already catches ArithmeticException.

The second catch block becomes unreachable.

### Correct Order

```java
catch (ArithmeticException e) {
}

catch (Exception e) {
}
```

---

# ⚡ 11. Multi-Catch Block

Sometimes you want to handle multiple exception types in exactly the same way.

Java provides multi-catch.

### Syntax

```java
catch (ExceptionType1 | ExceptionType2 e) {

}
```

### Example

```java
public class Main {

    public static void main(String[] args) {

        try {

            String value = "Aman";

            int number = Integer.parseInt(value);

        }

        catch (NumberFormatException
                | NullPointerException e) {

            System.out.println(
                "Invalid input received!"
            );

        }

    }

}
```

This example demonstrates syntax, although the particular value shown triggers NumberFormatException, not NullPointerException.

### Important

The alternatives in a multi-catch must not be related through subclassing.

For example, you cannot combine:

```java
catch (Exception | ArithmeticException e)
```

because ArithmeticException is already a subclass of Exception.

---

# 🧸 12. Nested try-catch

A try-catch block can exist inside another try block.

This is called nested exception handling.

### Example

```java
public class Main {

    public static void main(String[] args) {

        try {

            System.out.println("Outer try started");

            try {

                int result = 10 / 0;

            }

            catch (ArithmeticException e) {

                System.out.println(
                    "Inner exception handled"
                );

            }

            System.out.println("Outer try continues");

        }

        catch (Exception e) {

            System.out.println(
                "Outer exception handled"
            );

        }

    }

}
```

Output:

```text
Outer try started

Inner exception handled

Outer try continues
```

### Why Use Nested try-catch?

Sometimes different parts of a larger operation need separate recovery behavior.

However, excessive nesting can make code difficult to understand.

Prefer simple structures and extract methods when appropriate.

---

# 🧹 13. The finally Block

Imagine you open a file.

You read its contents.

Then an exception occurs.

Should the file remain open forever? 😂

No!

We need cleanup.

Java provides:

```java
finally
```

### Definition

A finally block contains cleanup code that normally executes when control leaves the associated try/catch construct.

### Syntax

```java
try {

    // Risky operation

}

catch (Exception e) {

    // Exception handling

}

finally {

    // Cleanup code

}
```

### Example

```java
public class Main {

    public static void main(String[] args) {

        try {

            int result = 10 / 0;

        }

        catch (ArithmeticException e) {

            System.out.println(
                "Exception handled"
            );

        }

        finally {

            System.out.println(
                "Finally block executed"
            );

        }

    }

}
```

Output:

```text
Exception handled

Finally block executed
```

### Example Without Exception

```java
public class Main {

    public static void main(String[] args) {

        try {

            System.out.println("Inside try");

        }

        finally {

            System.out.println("Inside finally");

        }

    }

}
```

Output:

```text
Inside try

Inside finally
```

### Important Properties of finally

1. Usually executes whether an exception occurs or not.
2. Can execute after a catch block.
3. Can be used for cleanup.
4. A try block can have finally without catch.
5. A finally block can exist with try-catch.

### Does finally Always Execute?

No.

For example:

```java
try {

    System.out.println("Inside try");

    System.exit(0);

}

finally {

    System.out.println("Inside finally");

}
```

The JVM begins termination through System.exit(0), so the finally block is not guaranteed to execute.

Other abrupt termination scenarios can also prevent execution.

### Return Inside finally — Avoid It!

Consider:

```java
public class Main {

    static int test() {

        try {

            return 10;

        }

        finally {

            return 20;

        }

    }

    public static void main(String[] args) {

        System.out.println(test());

    }

}
```

Output:

```text
20
```

The return from finally overrides the pending return from try.

This is dangerous because it can hide exceptions and make code confusing.

**Professional rule: Avoid return, break or continue statements in finally blocks when they interfere with pending control flow.**

---

# ⚡ 14. The `throw` Keyword

Now imagine your application has a rule:

A student cannot have negative marks.

User enters:

```text
-50
```

Java does not automatically know your business rule.

You must enforce it.

One way is using:

```java
throw
```

### Definition

The `throw` keyword is used to explicitly throw a Throwable object.

### Syntax

```java
throw new ExceptionType("Message");
```

### Example

```java
public class Main {

    static void checkMarks(int marks) {

        if (marks < 0) {

            throw new IllegalArgumentException(
                "Marks cannot be negative"
            );

        }

        System.out.println("Valid marks");

    }

    public static void main(String[] args) {

        checkMarks(-50);

    }

}
```

Output:

```text
Exception in thread "main" java.lang.IllegalArgumentException:
Marks cannot be negative
```

### Explanation

```java
throw new IllegalArgumentException(...)
```

Creates an exception object and throws it.

Execution of the current method stops at that point unless the exception is handled through an applicable handler.

### Another Example

```java
static void checkAge(int age) {

    if (age < 18) {

        throw new IllegalArgumentException(
            "Age must be at least 18"
        );

    }

}
```

This is useful for input validation.

### Important

`throw` is a statement that throws an exception object.

---

# 🧠 15. The `throws` Keyword

Now imagine a method reads a file.

It does not want to handle the IOException itself.

It wants the caller to handle it.

Java provides:

```java
throws
```

### Definition

The `throws` keyword is used in a method or constructor declaration to specify exceptions that may be propagated to its caller.

### Syntax

```java
returnType methodName() throws ExceptionType {

    // Method code

}
```

### Example

```java
import java.io.FileReader;
import java.io.IOException;

class FileService {

    void readFile() throws IOException {

        FileReader file =
            new FileReader("notes.txt");

        file.close();

    }

}
```

Here:

```java
throws IOException
```

declares that the method may propagate IOException.

### Handling at Caller

```java
public class Main {

    public static void main(String[] args) {

        FileService service = new FileService();

        try {

            service.readFile();

        }

        catch (IOException e) {

            System.out.println(
                "Unable to read file"
            );

        }

    }

}
```

Now the caller handles the exception.

---

# ⚖️ 16. Difference Between throw and throws

Very important AKTU and interview question.

| throw | throws |
|---|---|
| Used to explicitly throw an exception object | Used to declare possible exceptions |
| Used inside method or constructor body | Used in method or constructor declaration |
| Followed by an object | Followed by exception type names |
| Throws one object at a time | Can declare multiple exception types |
| Transfers control to exception handling | Documents/delegates exception responsibility |

### Example of throw

```java
throw new IOException("File error");
```

### Example of throws

```java
void readFile() throws IOException {
}
```

### Memory Trick

```text
throw
    = Actually throw something 🥎

throws
    = Announce what may be thrown 📢
```

---

# 🧭 17. Exception Propagation

Imagine a company.

A junior employee encounters a problem.

Instead of solving it, the issue is passed to the team lead.

If the team lead cannot solve it, it is passed to the manager.

Java exceptions can travel through method calls similarly.

This is called exception propagation.

### Definition

Exception propagation is the process by which an exception moves up the call stack until an appropriate handler is found or the exception remains uncaught.

### Example

```java
public class Main {

    static void method3() {

        int result = 10 / 0;

    }

    static void method2() {

        method3();

    }

    static void method1() {

        method2();

    }

    public static void main(String[] args) {

        try {

            method1();

        }

        catch (ArithmeticException e) {

            System.out.println(
                "Exception handled in main"
            );

        }

    }

}
```

Output:

```text
Exception handled in main
```

### Execution Flow

```text
main()
  |
  ▼
method1()
  |
  ▼
method2()
  |
  ▼
method3()
  |
  ▼
ArithmeticException
  |
  ▼
method3 has no handler
  |
  ▼
method2 has no handler
  |
  ▼
method1 has no handler
  |
  ▼
main catches exception
  |
  ▼
Exception handled
```

### Important

For checked exceptions, each method must handle or declare the exception according to Java's compile-time rules.

Unchecked exceptions do not require this declaration.

---

# 🔗 18. Exception Chaining

Imagine a database service fails.

The database layer throws:

```java
SQLException
```

But your application wants to report:

```java
DataAccessException
```

You should not lose the original cause.

Java supports exception chaining.

### Definition

Exception chaining is the process of associating one exception with another underlying cause.

### Example

```java
class DataAccessException extends RuntimeException {

    DataAccessException(String message, Throwable cause) {

        super(message, cause);

    }

}
```

Using it:

```java
public class Main {

    static void loadData() {

        try {

            throw new IllegalStateException(
                "Database connection failed"
            );

        }

        catch (IllegalStateException e) {

            throw new DataAccessException(
                "Unable to load application data",
                e
            );

        }

    }

    public static void main(String[] args) {

        try {

            loadData();

        }

        catch (DataAccessException e) {

            System.out.println(e.getMessage());

            System.out.println(
                "Original cause: " +
                e.getCause().getMessage()
            );

        }

    }

}
```

Output:

```text
Unable to load application data

Original cause: Database connection failed
```

### Why Is Exception Chaining Useful?

- Preserves the original failure.
- Adds meaningful context.
- Helps debugging.
- Separates low-level details from application-level errors.
- Improves logging and observability.

---

# 🏗️ PART C — CUSTOM EXCEPTIONS

# 🧸 19. What Is a Custom Exception?

Imagine you are building a banking application.

Java already provides exceptions like:

```java
ArithmeticException
```

```java
IOException
```

But what if your banking application needs to represent:

- Insufficient balance.
- Invalid account number.
- Daily withdrawal limit exceeded.
- Account blocked.

These are business-specific situations.

Java allows developers to create their own exception classes.

### Definition

A custom exception is a user-defined exception class created to represent application-specific exceptional conditions.

### Types of Custom Exceptions

1. Custom checked exception.
2. Custom unchecked exception.

Let's create both.

---

# 🔵 20. Creating a Custom Checked Exception

A custom checked exception extends Exception directly or indirectly, without extending RuntimeException.

### Example

```java
class InsufficientBalanceException
        extends Exception {

    InsufficientBalanceException(String message) {

        super(message);

    }

}
```

Here:

```java
extends Exception
```

makes it a checked exception.

### Using Custom Exception

```java
class BankAccount {

    double balance = 5000;

    void withdraw(double amount)
            throws InsufficientBalanceException {

        if (amount <= 0) {

            throw new IllegalArgumentException(
                "Amount must be positive"
            );

        }

        if (amount > balance) {

            throw new InsufficientBalanceException(
                "Insufficient account balance"
            );

        }

        balance -= amount;

        System.out.println(
            "Withdrawal successful"
        );

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        BankAccount account = new BankAccount();

        try {

            account.withdraw(7000);

        }

        catch (InsufficientBalanceException e) {

            System.out.println(e.getMessage());

        }

    }

}
```

Output:

```text
Insufficient account balance
```

### What Happened?

1. Account balance = 5000.
2. Withdrawal amount = 7000.
3. Amount exceeds balance.
4. Custom exception is created.
5. Exception is thrown.
6. Catch block handles it.

---

# 🟣 21. Creating a Custom Unchecked Exception

A custom unchecked exception extends RuntimeException.

### Example

```java
class InvalidAgeException extends RuntimeException {

    InvalidAgeException(String message) {

        super(message);

    }

}
```

### Using It

```java
class VotingSystem {

    void checkEligibility(int age) {

        if (age < 18) {

            throw new InvalidAgeException(
                "Person is not eligible to vote"
            );

        }

        System.out.println("Eligible to vote");

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        VotingSystem system = new VotingSystem();

        system.checkEligibility(16);

    }

}
```

Output:

```text
Exception in thread "main" InvalidAgeException:
Person is not eligible to vote
```

The exception is unchecked.

Therefore, Java does not force us to catch or declare it.

### Checked vs Unchecked Custom Exceptions

| Checked Custom Exception | Unchecked Custom Exception |
|---|---|
| Extends Exception | Extends RuntimeException |
| Must be caught or declared | Catching or declaring is not compulsory |
| Suitable when callers are expected to handle a recoverable condition | Often suitable for invalid arguments or inappropriate state |
| Example: InsufficientBalanceException | Example: InvalidAgeException |

### How to Choose?

Ask:

**Can the caller reasonably be expected to recover from this condition and must the API force them to consider it?**

If yes, a checked exception may be appropriate.

If the condition indicates invalid usage, invalid state or a programming error, an unchecked exception may be more suitable.

There is no universal rule that all business exceptions must be checked or all validation exceptions must be unchecked.

---

# 🧠 22. Custom Exception with Multiple Constructors

Professional custom exceptions often support more than one constructor.

Example:

```java
class PaymentException extends Exception {

    PaymentException() {

        super();

    }

    PaymentException(String message) {

        super(message);

    }

    PaymentException(String message, Throwable cause) {

        super(message, cause);

    }

    PaymentException(Throwable cause) {

        super(cause);

    }

}
```

### Why Multiple Constructors?

They allow different ways to create an exception.

```java
throw new PaymentException();
```

```java
throw new PaymentException(
    "Payment failed"
);
```

```java
throw new PaymentException(
    "Payment service unavailable",
    originalException
);
```

The third form preserves the original cause.

---

# 🧰 23. Try-With-Resources

Now we reach a very important professional Java feature.

Imagine you open a file:

```java
FileReader reader =
    new FileReader("notes.txt");
```

After using it, you must close it.

Otherwise, system resources may remain occupied.

Earlier, we used:

```java
finally
```

for cleanup.

But Java provides an easier and safer mechanism:

**Try-with-resources.**

### Definition

Try-with-resources is a Java language feature that automatically closes resources implementing AutoCloseable when the try statement completes.

It was introduced in Java 7.

### Basic Syntax

```java
try (ResourceType resource = createResource()) {

    // Use resource

}
```

Java automatically closes the resource when control exits the try statement.

### Example

```java
import java.io.FileReader;
import java.io.IOException;

public class Main {

    public static void main(String[] args) {

        try (
            FileReader reader =
                new FileReader("notes.txt")
        ) {

            System.out.println("File opened");

            int data = reader.read();

            System.out.println(data);

        }

        catch (IOException e) {

            System.out.println(
                "File operation failed"
            );

        }

    }

}
```

No explicit `reader.close()` is required.

Java closes the reader automatically.

### Why Is This Better?

Without try-with-resources:

```java
FileReader reader = null;

try {

    reader = new FileReader("notes.txt");

}

catch (IOException e) {

    System.out.println(e.getMessage());

}

finally {

    if (reader != null) {

        try {

            reader.close();

        }

        catch (IOException e) {

            System.out.println(
                "Could not close file"
            );

        }

    }

}
```

With try-with-resources:

```java
try (FileReader reader =
        new FileReader("notes.txt")) {

    // Use reader

}
```

Much cleaner!

### Important

Resources are closed automatically even when an exception occurs inside the try block.

If multiple resources are declared, they are closed in reverse order of initialization.

---

# 🔌 24. What Is AutoCloseable?

How does Java know which resources should be automatically closed?

It uses an interface:

```java
AutoCloseable
```

### Definition

AutoCloseable is an interface that defines a `close()` method for releasing resources.

It is located in:

```java
java.lang.AutoCloseable
```

### Basic Structure

```java
public interface AutoCloseable {

    void close() throws Exception;

}
```

### Example — Creating Our Own Resource

```java
class MyResource implements AutoCloseable {

    void use() {

        System.out.println("Resource is being used");

    }

    @Override
    public void close() {

        System.out.println("Resource closed");

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        try (MyResource resource = new MyResource()) {

            resource.use();

        }

    }

}
```

Output:

```text
Resource is being used

Resource closed
```

### What Happened?

1. Resource object created.
2. Try block executed.
3. Resource used.
4. Try block completed.
5. Java automatically called `close()`.

### AutoCloseable vs Closeable

| AutoCloseable | Closeable |
|---|---|
| General resource-management interface | Specialized for I/O resources |
| `close()` may throw Exception | `close()` throws IOException |
| Introduced in Java 7 | Available since Java 1.5 |
| Parent interface of Closeable | Extends AutoCloseable |

---

# 🧠 25. Suppressed Exceptions

This is an advanced but important concept.

Imagine:

1. Reading a file throws IOException.
2. Closing the file also throws another IOException.

Which exception should Java report as the main exception?

Java preserves the primary exception and records the closing exception as a suppressed exception in try-with-resources.

### Example

```java
class Resource implements AutoCloseable {

    void work() throws Exception {

        throw new Exception("Work failed");

    }

    @Override
    public void close() throws Exception {

        throw new Exception("Close failed");

    }

}
```

Main:

```java
public class Main {

    public static void main(String[] args) {

        try (Resource resource = new Resource()) {

            resource.work();

        }

        catch (Exception e) {

            System.out.println(
                "Main: " + e.getMessage()
            );

            for (Throwable suppressed :
                    e.getSuppressed()) {

                System.out.println(
                    "Suppressed: " +
                    suppressed.getMessage()
                );

            }

        }

    }

}
```

Output:

```text
Main: Work failed

Suppressed: Close failed
```

### Why Is This Useful?

The original failure is preserved.

The cleanup failure is not silently discarded.

This is valuable in professional resource management.

---

# 🏢 26. Hypothetical Industry Reality Check — Banking Application Failure

Imagine a fintech company has developed a money transfer application.

A customer wants to transfer ₹5,000.

The application performs:

```text
Customer Request
      |
      ▼
Validate Account
      |
      ▼
Check Balance
      |
      ▼
Process Transfer
      |
      ▼
Update Transaction Record
```

Suddenly, the database connection fails.

What should happen?

A poor implementation might:

- Show a blank screen.
- Expose an internal stack trace.
- Lose the transaction context.
- Leave the customer confused.
- Retry the transfer unsafely.

### Problem

The application does not handle exceptional situations properly.

### Root Cause

1. Database errors are not translated into meaningful application errors.
2. Exceptions are swallowed or logged poorly.
3. Transaction boundaries are unclear.
4. The API does not distinguish business failures from infrastructure failures.
5. Retry behavior is unsafe.

### Solution

Create application-specific exceptions and handle them at the correct application boundary.

### Step 01 — Custom Exception

```java
class TransferException extends RuntimeException {

    TransferException(String message, Throwable cause) {

        super(message, cause);

    }

}
```

### Step 02 — Service Layer

```java
class TransferService {

    void transfer() {

        try {

            // Simulate database operation

            throw new IllegalStateException(
                "Database connection unavailable"
            );

        }

        catch (IllegalStateException e) {

            throw new TransferException(
                "Unable to process transfer",
                e
            );

        }

    }

}
```

### Step 03 — Application Layer

```java
public class Main {

    public static void main(String[] args) {

        TransferService service = new TransferService();

        try {

            service.transfer();

        }

        catch (TransferException e) {

            System.out.println(
                "Transaction could not be processed"
            );

            // Log the exception securely in a real application.

        }

    }

}
```

### Expected User Experience

Instead of exposing:

```text
IllegalStateException
Database connection unavailable
Internal implementation details...
```

The application can show:

```text
We could not process your transfer right now.

Please check your transaction status before retrying.
```

### Critical Engineering Note

A failed response does not always mean a financial transaction failed.

The server may have completed the transaction but lost the response.

Real payment systems therefore require:

- Transactional consistency.
- Idempotency keys.
- Reliable transaction status checks.
- Secure audit logs.
- Appropriate retry policies.
- Database transaction management.
- Monitoring and alerting.

Exception handling alone cannot guarantee safe financial transactions.

### Testing Strategy

Test:

1. Successful transfer.
2. Invalid account.
3. Insufficient balance.
4. Database unavailable before transaction.
5. Database failure during transaction.
6. Client timeout after server-side completion.
7. Duplicate retry requests.

### Career Connection

These concepts are essential in:

- Java backend development.
- Spring Boot applications.
- Android networking.
- Database-driven systems.
- Payment systems.
- Distributed systems.
- Production debugging.

---

# 🐛 27. Debugging Exceptions Like a Professional

Suppose you see:

```text
Exception in thread "main"
java.lang.NullPointerException
    at Student.display(Student.java:15)
    at Main.main(Main.java:8)
```

Don't panic! 😂

Let's decode it.

### Step 01 — Identify Exception Type

```text
NullPointerException
```

Something was used as if it were an object, but the reference was null.

### Step 02 — Identify Location

```text
Student.java:15
```

The likely failure occurred at line 15.

### Step 03 — Inspect the Code

```java
class Student {

    String name;

    void display() {

        System.out.println(name.length());

    }

}
```

If name is null, this causes NullPointerException.

### Step 04 — Find Root Cause

Perhaps the name was never initialized.

### Step 05 — Fix the Design

```java
class Student {

    private final String name;

    Student(String name) {

        if (name == null || name.isBlank()) {

            throw new IllegalArgumentException(
                "Name cannot be empty"
            );

        }

        this.name = name;

    }

    void display() {

        System.out.println(name.length());

    }

}
```

Now invalid input is rejected during construction.

### Professional Debugging Checklist

1. Read the exception type.
2. Read the exception message.
3. Inspect the stack trace.
4. Find the first relevant application-code location.
5. Reproduce the issue.
6. Identify the root cause.
7. Fix the actual cause.
8. Add a regression test.
9. Verify the fix.
10. Check whether the same failure can occur elsewhere.

---

# ⚠️ 28. Common Exception Handling Mistakes

### Mistake 01 — Empty Catch Block

Bad:

```java
try {

    int result = 10 / 0;

}

catch (Exception e) {

}
```

Problem:

The exception is silently ignored.

Better:

Handle it meaningfully or propagate it.

### Mistake 02 — Catching Exception Everywhere

Bad:

```java
catch (Exception e) {

    System.out.println("Error");

}
```

This can hide the actual problem.

Prefer catching the specific exception you can meaningfully handle.

### Mistake 03 — Using Exceptions for Normal Control Flow

Bad design:

Repeatedly throwing exceptions to check ordinary expected conditions.

Prefer normal condition checks when they express the logic clearly.

### Mistake 04 — Exposing Internal Stack Traces to Users

Stack traces are useful for developers.

They should not normally be displayed to ordinary application users.

### Mistake 05 — Losing Original Exception

Bad:

```java
catch (IOException e) {

    throw new RuntimeException("Failed");

}
```

The original cause is discarded.

Better:

```java
catch (IOException e) {

    throw new RuntimeException(
        "Failed",
        e
    );

}
```

### Mistake 06 — Using return in finally

This may override pending return values and hide exceptions.

Avoid it.

### Mistake 07 — Forgetting to Close Resources

Prefer try-with-resources.

### Mistake 08 — Catching Throwable

Avoid catching Throwable for ordinary application handling.

It also catches serious Errors.

### Mistake 09 — Logging and Rethrowing Everywhere

If every layer logs the same exception and rethrows it, logs become noisy and confusing.

Log at an appropriate boundary where sufficient context is available.

### Mistake 10 — Swallowing InterruptedException

When handling InterruptedException, consider restoring the interrupt status if you cannot propagate it:

```java
catch (InterruptedException e) {

    Thread.currentThread().interrupt();

    return;

}
```

This preserves the thread's interruption signal.

We will explore thread interruption properly in Chapter 22.

---

# 🧪 29. Practical Internship Lab — Banking Application

Now your senior developer gives you a proper assignment.

Build a small banking application.

### Requirements

1. Create a BankAccount class.
2. Store account number and balance.
3. Validate deposit amounts.
4. Validate withdrawal amounts.
5. Create InsufficientBalanceException.
6. Handle invalid operations.
7. Display account details.
8. Test successful and unsuccessful transactions.

### Step 01 — Custom Exception

```java
class InsufficientBalanceException extends Exception {

    InsufficientBalanceException(String message) {

        super(message);

    }

}
```

### Step 02 — BankAccount Class

```java
class BankAccount {

    private final String accountNumber;

    private double balance;

    BankAccount(String accountNumber, double balance) {

        if (accountNumber == null
                || accountNumber.isBlank()) {

            throw new IllegalArgumentException(
                "Invalid account number"
            );

        }

        if (!Double.isFinite(balance) || balance < 0) {

            throw new IllegalArgumentException(
                "Invalid opening balance"
            );

        }

        this.accountNumber = accountNumber;

        this.balance = balance;

    }

    void deposit(double amount) {

        if (!Double.isFinite(amount) || amount <= 0) {

            throw new IllegalArgumentException(
                "Deposit amount must be positive and finite"
            );

        }

        balance += amount;

    }

    void withdraw(double amount)
            throws InsufficientBalanceException {

        if (!Double.isFinite(amount) || amount <= 0) {

            throw new IllegalArgumentException(
                "Withdrawal amount must be positive and finite"
            );

        }

        if (amount > balance) {

            throw new InsufficientBalanceException(
                "Insufficient balance"
            );

        }

        balance -= amount;

    }

    void displayAccount() {

        System.out.println(
            "Account Number: " + accountNumber
        );

        System.out.println(
            "Balance: " + balance
        );

    }

}
```

### Step 03 — Main Class

```java
public class Main {

    public static void main(String[] args) {

        BankAccount account =
            new BankAccount("ACC101", 5000);

        try {

            account.deposit(2000);

            account.withdraw(1000);

            account.withdraw(10000);

        }

        catch (InsufficientBalanceException e) {

            System.out.println(
                "Transaction failed: " +
                e.getMessage()
            );

        }

        catch (IllegalArgumentException e) {

            System.out.println(
                "Invalid input: " +
                e.getMessage()
            );

        }

        finally {

            System.out.println(
                "Transaction operation completed"
            );

            account.displayAccount();

        }

    }

}
```

### Expected Output

```text
Transaction failed: Insufficient balance

Transaction operation completed

Account Number: ACC101

Balance: 6000.0
```

### Dry Run

Opening balance:

```text
5000
```

Deposit:

```text
+2000
```

New balance:

```text
7000
```

Withdrawal:

```text
-1000
```

New balance:

```text
6000
```

Next withdrawal:

```text
10000
```

But balance is only 6000.

Therefore:

```text
InsufficientBalanceException
```

is thrown.

The catch block handles it.

Final balance:

```text
6000
```

### Important Engineering Limitations

This example uses `double` for educational simplicity.

A real banking application should not use floating-point `double` for monetary calculations.

Use `BigDecimal` with a defined precision and rounding policy.

Real banking systems also require concurrency control, transactional persistence, authorization, audit trails and idempotency.

---

# 🧠 30. Exception Handling Flowchart

```text
           Program Starts
                  |
                  ▼
              try block
                  |
                  ▼
          Risky operation
                  |
             ┌────┴────┐
             |         |
         No Error    Exception
             |         |
             ▼         ▼
       Continue     Matching catch?
       execution        |
                    ┌───┴───┐
                    |       |
                   Yes      No
                    |       |
                    ▼       ▼
               Handle    Propagate
               exception exception
                    |       |
                    └───┬───┘
                        |
                        ▼
                   finally
                        |
                        ▼
                  Continue or
                  terminate
```

Remember:

The finally block is normally executed when control exits the associated try/catch construct, subject to abrupt JVM termination and other exceptional circumstances.

---

# 🧰 31. Professional Exception Handling Practices

As a Java developer, follow these practices:

1. Catch only exceptions you can handle meaningfully.
2. Prefer specific exception types.
3. Never silently ignore important exceptions.
4. Preserve original causes when wrapping exceptions.
5. Use custom exceptions for meaningful domain failures.
6. Use try-with-resources for AutoCloseable resources.
7. Avoid using exceptions for ordinary control flow.
8. Do not expose internal details to end users.
9. Include useful context in exception messages.
10. Avoid sensitive information in logs.
11. Do not catch Error for ordinary application recovery.
12. Restore interrupt status when appropriate.
13. Avoid duplicate logging at every application layer.
14. Test exceptional paths, not only successful paths.
15. Keep exception handling close to the layer that can make a meaningful decision.

### Senior Engineer's Rule

**An exception should communicate a meaningful failure, preserve useful diagnostic information and be handled at the layer that knows what to do about it.**

---

# 🎓 32. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define exception.
2. What is exception handling?
3. What is Throwable?
4. What is an Error?
5. Define checked exception.
6. Define unchecked exception.
7. What is the purpose of try?
8. What is the purpose of catch?
9. What is finally?
10. Differentiate throw and throws.
11. What is exception propagation?
12. What is a custom exception?
13. What is try-with-resources?
14. What is AutoCloseable?
15. What is exception chaining?

## Important 5-Mark Questions

1. Explain the Java exception hierarchy.
2. Differentiate Error and Exception.
3. Differentiate checked and unchecked exceptions.
4. Explain try-catch with a program.
5. Explain multiple catch blocks.
6. Explain nested try-catch.
7. Explain finally with an example.
8. Explain throw and throws.
9. Explain exception propagation.
10. Explain custom exceptions.
11. Explain try-with-resources.
12. Explain AutoCloseable.
13. Differentiate checked and unchecked custom exceptions.
14. Explain exception chaining.

## Important 10-Mark Questions

1. Explain the exception hierarchy in Java with a suitable diagram.
2. Explain checked and unchecked exceptions with examples.
3. Explain try, catch and finally with a suitable program.
4. Explain multiple catch blocks and nested try-catch.
5. Differentiate throw and throws with examples.
6. Explain exception propagation with a suitable program.
7. Explain the creation and implementation of custom exceptions.
8. Explain try-with-resources and AutoCloseable.
9. Explain exception chaining and suppressed exceptions.
10. Design a banking application using custom exception handling.

### AKTU Answer-Writing Strategy

For an exception hierarchy question:

1. Define Throwable.
2. Draw the hierarchy.
3. Explain Error.
4. Explain Exception.
5. Differentiate checked and unchecked exceptions.
6. Give examples.

For a try-catch-finally question:

1. Define each block.
2. Write syntax.
3. Explain execution flow.
4. Give a Java program.
5. Write output.

For custom exceptions:

1. Define custom exception.
2. Explain checked and unchecked forms.
3. Show class declaration.
4. Throw the exception.
5. Handle it using catch.
6. Explain practical applications.

---

# 🧪 33. Internship Assignments

Your senior developer has assigned three tasks.

## 🟢 Assignment 01 — Beginner

### Task: Age Validation System

Create a program that:

1. Accepts age from the user.
2. Rejects negative age.
3. Rejects invalid input.
4. Displays whether the user is eligible to vote.
5. Uses try-catch.
6. Uses a custom InvalidAgeException.

Skills tested:

- Scanner.
- Input validation.
- NumberFormatException.
- Custom exceptions.
- try-catch.

## 🟡 Assignment 02 — Intermediate

### Task: File Reader Application

Create a program that:

1. Accepts a filename.
2. Opens the file.
3. Reads its contents.
4. Handles IOException.
5. Uses try-with-resources.
6. Displays meaningful error messages.

Skills tested:

- File handling.
- IOException.
- FileNotFoundException.
- try-with-resources.
- AutoCloseable.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Banking Transaction System

Create a banking application with:

```text
BankingSystem
     |
     ├── BankAccount
     |
     ├── InsufficientBalanceException
     |
     ├── InvalidAccountException
     |
     ├── DailyLimitExceededException
     |
     └── TransactionService
```

Requirements:

1. Create custom checked and unchecked exceptions where appropriate.
2. Implement deposit.
3. Implement withdrawal.
4. Validate account numbers.
5. Enforce transaction limits.
6. Use exception chaining where appropriate.
7. Handle errors at the service/application boundary.
8. Preserve useful diagnostic information.
9. Test successful and failed operations.
10. Explain why each exception type was selected.

Skills tested:

- OOP.
- Exception hierarchy.
- Custom exceptions.
- Validation.
- Exception propagation.
- Exception chaining.
- Application architecture.
- Testing.

---

# 🧠 34. Final Knowledge Check

Try answering these without looking at the notes.

1. What is an exception?
2. Why is exception handling necessary?
3. What is Throwable?
4. Explain the Java exception hierarchy.
5. What is an Error?
6. What is a checked exception?
7. What is an unchecked exception?
8. Give five examples of unchecked exceptions.
9. Differentiate Error and Exception.
10. What is a try block?
11. What is a catch block?
12. Can we use multiple catch blocks?
13. Why must specific catch blocks appear before general ones?
14. What is multi-catch?
15. What is nested try-catch?
16. What is finally?
17. Does finally always execute?
18. What is the throw keyword?
19. What is the throws keyword?
20. Differentiate throw and throws.
21. What is exception propagation?
22. What is exception chaining?
23. What is a custom exception?
24. How do we create a checked custom exception?
25. How do we create an unchecked custom exception?
26. What is try-with-resources?
27. What is AutoCloseable?
28. What are suppressed exceptions?
29. Why should we avoid empty catch blocks?
30. Why should we avoid using exceptions for normal control flow?

---

# 🏁 35. Internship Day 20 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Exception Fundamentals | Understand exceptional conditions |
| Throwable | Understand exception hierarchy |
| Error | Identify serious JVM problems |
| Checked Exceptions | Handle or declare them |
| Unchecked Exceptions | Understand runtime failures |
| try | Isolate risky operations |
| catch | Handle matching exceptions |
| Multiple catch | Handle different failure types |
| Multi-catch | Handle multiple types together |
| Nested try | Organize separate handling scopes |
| finally | Perform cleanup |
| throw | Explicitly throw exceptions |
| throws | Declare possible propagation |
| Propagation | Understand call-stack movement |
| Chaining | Preserve original causes |
| Custom Exceptions | Design application-specific failures |
| Try-with-resources | Manage resources safely |
| AutoCloseable | Implement automatic cleanup |
| Suppressed Exceptions | Understand cleanup failures |
| Debugging | Read and analyze stack traces |

---

# 🎉 Congratulations, Junior Java Developer!

You have completed another major Java programming chapter.

Let's revise the most important syntax.

### try-catch

```java
try {

    // Risky code

}

catch (Exception e) {

    // Handle exception

}
```

### finally

```java
finally {

    // Cleanup

}
```

### throw

```java
throw new IllegalArgumentException(
    "Invalid input"
);
```

### throws

```java
void readFile() throws IOException {
}
```

### Custom Checked Exception

```java
class MyException extends Exception {

    MyException(String message) {

        super(message);

    }

}
```

### Custom Unchecked Exception

```java
class MyException extends RuntimeException {

    MyException(String message) {

        super(message);

    }

}
```

### Try-With-Resources

```java
try (MyResource resource = new MyResource()) {

    resource.use();

}
```

---

# 🧠 The Engineering Mindset

A beginner thinks:

"My program crashed. 😭"

A programmer thinks:

"Which exception occurred?"

An engineer thinks:

"What was the root cause, which layer should handle it, can the application recover safely, and how do I prevent this failure from happening again?"

That is the difference between simply writing code and engineering reliable software.

**Your goal is not to prevent every possible failure. Your goal is to design software that responds to failures predictably, safely and transparently.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 21 — Generics, Generic Methods & Type Safety

Imagine tumhare paas ek school bag hai. 🎒

Usmein tum rakh sakte ho:

- Books.
- Notebooks.
- Pencils.
- Water bottles.

But imagine ek special box hai jo sirf books accept karta hai.

Java Generics bhi kuch aisa hi kaam karti hai!

Generics help us write reusable, type-safe code.

In Chapter 21, we will learn:

- Why Generics are required.
- Generic classes.
- Generic methods.
- Type parameters.
- Bounded type parameters.
- Multiple bounds.
- Wildcards.
- Upper-bounded wildcards.
- Lower-bounded wildcards.
- Type erasure.
- Generic interfaces.
- Generic constructors.
- PECS principle.
- Practical Generic Repository System.

**Next day, we will teach Java how to create one reusable class that can work with multiple data types without sacrificing type safety!** 😂🎒
