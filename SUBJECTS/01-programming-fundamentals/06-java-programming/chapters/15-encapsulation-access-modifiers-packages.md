
# Chapter 15 — Encapsulation, Access Modifiers & Packages

### ☕ Java Programming Internship — Day 15

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Learn how to protect object state, control access to class members and organize Java applications using packages.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

1. What is encapsulation?
2. Why do we need data hiding?
3. Difference between encapsulation and data hiding.
4. Access modifiers in Java.
5. `private`, `public`, `protected` and default access.
6. Access-control rules.
7. Getters and setters.
8. Validation through setters.
9. Read-only and write-only properties.
10. Immutable objects introduction.
11. Packages in Java.
12. Built-in and user-defined packages.
13. Package declaration.
14. Import statements.
15. Static imports.
16. Fully qualified class names.
17. Package naming conventions.
18. Access modifiers across packages.
19. Practical BankAccount implementation.
20. Industry-level class design.

---

# 🧸 2. First Understand the Real-World Problem

Imagine tumhare ghar mein ek locker hai. 🔐

Locker ke andar:

- Money.
- Jewellery.
- Important documents.
- Personal information.

Kya tum chahoge ki koi bhi random person locker kholkar uske andar ka data change kar de?

Obviously NO! 😂

You want:

- Only authorized people can open it.
- Only permitted operations should be allowed.
- Some information can be viewed but not modified.
- Some information should remain completely private.

Software development mein bhi same problem hoti hai.

Imagine:

```java
class BankAccount {

    double balance;

}
```

Now:

```java
BankAccount account = new BankAccount();

account.balance = -50000;
```

This is technically allowed because `balance` is accessible.

But from a banking application's perspective, this is dangerous.

We need to protect the object's internal data.

This brings us to:

**Encapsulation.**

---

# 🔐 3. What Is Encapsulation?

### Definition

Encapsulation is an OOP principle that combines data and the methods operating on that data within a class while controlling access to its internal state.

Simple language:

**Encapsulation ka matlab hai data aur usse related methods ko ek class ke andar organize karna aur data ko controlled access dena.**

### Real-World Example

Consider a BankAccount.

It contains:

**Data:**
- Account holder.
- Account number.
- Balance.

**Operations:**
- Deposit.
- Withdraw.
- Check balance.

Instead of allowing direct access to balance, we provide controlled methods.

```java
class BankAccount {

    private double balance;

    public void deposit(double amount) {

        if (amount > 0) {

            balance += amount;

        }

    }

    public double getBalance() {

        return balance;

    }

}
```

Now external code cannot directly access the private balance field.

But it can use the public methods.

```java
BankAccount account = new BankAccount();

account.deposit(5000);

System.out.println(account.getBalance());
```

Output:

```text
5000.0
```

### Visual Explanation

```text
              BANK ACCOUNT
          ┌─────────────────────┐
          │                     │
          │   PRIVATE DATA      │
          │                     │
          │   balance           │
          │                     │
          ├─────────────────────┤
          │   PUBLIC METHODS    │
          │                     │
          │   deposit()         │
          │   withdraw()        │
          │   getBalance()      │
          │                     │
          └─────────────────────┘
                     ▲
                     │
              External Code
```

External code interacts through permitted operations.

### Why Is Encapsulation Important?

1. Protects internal object state.
2. Prevents invalid modifications.
3. Provides controlled access.
4. Improves maintainability.
5. Reduces unwanted dependencies.
6. Makes code easier to test.
7. Supports clear class responsibilities.

---

# 🧠 4. Encapsulation vs Data Hiding

These two terms are related but not identical.

### Encapsulation

Combining data and related operations within a class while controlling access.

### Data Hiding

Restricting direct access to implementation details or internal data.

### Difference

| Encapsulation | Data Hiding |
|---|---|
| Organizes data and behavior together | Restricts direct access |
| Broader OOP design principle | A technique commonly used within encapsulation |
| Uses classes and access control | Commonly uses `private` and other access restrictions |
| Focuses on organization and controlled interaction | Focuses on protecting internal details |

### Remember

Encapsulation is not simply making every field private.

A well-designed class exposes the operations that users need while hiding implementation details that they should not depend on.

---

# 🏗️ 5. What Are Access Modifiers?

Imagine your college.

Different people have different permissions:

| Person | Permission |
|---|---|
| Student | Access own student portal |
| Teacher | Access academic records |
| Principal | Access administrative records |
| Public Visitor | Access public information |

Software also needs access permissions.

Java provides four access levels:

1. `private`
2. Default (package-private)
3. `protected`
4. `public`

### Definition

Access modifiers are keywords or access-control rules that determine where classes, fields, constructors and methods can be accessed.

Let's understand each one.

---

# 🔴 6. private Access Modifier

### Definition

`private` restricts access to a member to within the enclosing top-level class.

Simple language:

**Private ka matlab: sirf apni class ke andar access.**

Example:

```java
class Student {

    private String name;

}
```

Now:

```java
Student student = new Student();

student.name = "Aman";
```

Compilation error!

Because `name` is private.

### Correct Approach

```java
class Student {

    private String name;

    public void setName(String studentName) {

        name = studentName;

    }

    public String getName() {

        return name;

    }

}
```

Now:

```java
public class Main {

    public static void main(String[] args) {

        Student student = new Student();

        student.setName("Aman");

        System.out.println(student.getName());

    }

}
```

Output:

```text
Aman
```

### Important Points

- Private fields cannot be accessed directly from unrelated external classes.
- Private methods cannot be called directly from unrelated external classes.
- A class's own methods can access its private members.
- Private members are not inherited as accessible members by subclasses.

**Engineering Tip:** Use `private` for internal fields by default, then expose only the required operations.

---

# 🟢 7. public Access Modifier

### Definition

`public` allows access wherever the containing type and its accessibility permit.

Simple language:

**Public ka matlab: allowed from anywhere, subject to the surrounding class and module rules.**

Example:

```java
class Student {

    public String name;

}
```

Now:

```java
Student student = new Student();

student.name = "Aman";

System.out.println(student.name);
```

Output:

```text
Aman
```

### Public Method Example

```java
class Calculator {

    public int add(int a, int b) {

        return a + b;

    }

}
```

Usage:

```java
Calculator calculator = new Calculator();

System.out.println(calculator.add(10, 20));
```

Output:

```text
30
```

### Important

A public member does not automatically make its enclosing class public.

For example, a package-private class containing a public method is still inaccessible by its class name outside the package.

---

# 🟡 8. Default Access Modifier — Package-Private

This one confuses beginners.

Java has no `default` keyword that you write to declare package-private access.

When you do not specify an access modifier, the member gets package-private access.

### Definition

Package-private access allows access from classes in the same package, but not from unrelated classes in other packages.

Example:

```java
class Student {

    String name;

    void display() {

        System.out.println(name);

    }

}
```

Notice:

We did not write:

- `public`
- `private`
- `protected`

Therefore, `name` and `display()` have package-private access.

### Visual Explanation

```text
              PACKAGE: college
        ┌──────────────────────────┐
        │                          │
        │       Student.java       │
        │                          │
        │       String name;       │
        │                          │
        │       display();         │
        │                          │
        │                          │
        │   Teacher.java           │
        │                          │
        │   Can access name        │
        │   Can call display()     │
        │                          │
        └──────────────────────────┘

           Other Package
                  |
                  ▼
          Cannot access directly
```

### Example

File: `Student.java`

```java
package college;

class Student {

    String name = "Aman";

}
```

File: `Teacher.java`

```java
package college;

class Teacher {

    void display() {

        Student student = new Student();

        System.out.println(student.name);

    }

}
```

Both classes belong to the same package.

Therefore, access is allowed.

### Important

Package-private is the default access level for class members when no access modifier is specified.

---

# 🔵 9. protected Access Modifier

Now comes an interesting one.

`protected` is useful when working with inheritance.

### Definition

A protected member is accessible:

1. Within the same package.
2. In subclasses in other packages, subject to Java's protected-access rules.

Simple language:

**Protected apne package mein accessible hota hai aur doosre package ki subclasses mein bhi controlled access deta hai.**

### Example — Same Package

```java
package college;

class Student {

    protected String name = "Aman";

}
```

Another class:

```java
package college;

class Teacher {

    void display() {

        Student student = new Student();

        System.out.println(student.name);

    }

}
```

Allowed because both classes are in the same package.

### Example — Different Package

Package structure:

```text
src/
│
├── college/
│   └── Student.java
│
└── university/
    └── CSEStudent.java
```

`Student.java`

```java
package college;

public class Student {

    protected String name = "Aman";

}
```

`CSEStudent.java`

```java
package university;

import college.Student;

public class CSEStudent extends Student {

    public void display() {

        System.out.println(name);

    }

}
```

This is allowed because `CSEStudent` is a subclass of `Student`.

### Important Protected Rule

Outside the declaring package, a subclass accesses protected instance members through the inheritance relationship and the applicable qualifying-reference rules.

Do not assume that any object reference can access a protected member merely because the code is inside a subclass.

This is a more advanced Java access-control detail.

We will study inheritance properly in Chapter 16.

---

# ⚖️ 10. Comparison of All Four Access Levels

This is one of the most important tables of this chapter.

| Access Level | Same Class | Same Package | Subclass in Different Package | Unrelated Different Package |
|---|---:|---:|---:|---:|
| `private` | Yes | No | No | No |
| Default | Yes | Yes | No | No |
| `protected` | Yes | Yes | Yes, subject to protected rules | No |
| `public` | Yes | Yes | Yes | Yes |

### Memory Trick 🧠

Think of access levels as permission levels:

```text
private
   |
   ▼
Only my class


default
   |
   ▼
My package


protected
   |
   ▼
My package + qualifying subclasses


public
   |
   ▼
Generally accessible everywhere
```

---

# 🧪 11. Practical Access Modifier Experiment

Let's test access control.

### Project Structure

```text
AccessDemo/
│
└── src/
    │
    ├── college/
    │   └── Student.java
    │
    └── university/
        └── Main.java
```

### Student.java

```java
package college;

public class Student {

    private String privateName = "Private Aman";

    String defaultName = "Default Aman";

    protected String protectedName = "Protected Aman";

    public String publicName = "Public Aman";

}
```

### Main.java

```java
package university;

import college.Student;

public class Main {

    public static void main(String[] args) {

        Student student = new Student();

        System.out.println(student.publicName);

    }

}
```

Output:

```text
Public Aman
```

Now try:

```java
System.out.println(student.privateName);
```

Compilation error.

Try:

```java
System.out.println(student.defaultName);
```

Compilation error.

Try:

```java
System.out.println(student.protectedName);
```

Compilation error because `Main` is not a subclass and belongs to another package.

### What Did We Learn?

Access modifiers determine who can interact with class members.

---

# 🧩 12. Getters and Setters

Now imagine we have a private field.

```java
class Student {

    private String name;

}
```

How can external code read or update it?

We use methods called getters and setters.

### Getter

A getter is a method that returns the value of a field.

Example:

```java
public String getName() {

    return name;

}
```

### Setter

A setter is a method that updates the value of a field.

Example:

```java
public void setName(String name) {

    this.name = name;

}
```

### Complete Program

```java
class Student {

    private String name;

    public void setName(String name) {

        this.name = name;

    }

    public String getName() {

        return name;

    }

}

public class Main {

    public static void main(String[] args) {

        Student student = new Student();

        student.setName("Aman");

        System.out.println(student.getName());

    }

}
```

Output:

```text
Aman
```

### Visual Explanation

```text
          EXTERNAL CODE
                |
                |
          setName("Aman")
                |
                ▼
        ┌─────────────────┐
        │                 │
        │   STUDENT       │
        │                 │
        │ private name    │
        │                 │
        │ getName()       │
        │ setName()       │
        │                 │
        └─────────────────┘
                |
                ▼
           getName()
                |
                ▼
             "Aman"
```

External code uses controlled methods rather than directly modifying the field.

---

# 🛡️ 13. Validation Through Setters

Now let's improve our code.

Suppose a student can have an age between 16 and 100.

Should we accept this?

```java
student.setAge(-500);
```

Obviously not! 😂

We can validate values inside setters.

### Example

```java
class Student {

    private int age;

    public void setAge(int age) {

        if (age >= 16 && age <= 100) {

            this.age = age;

        } else {

            System.out.println("Invalid age!");

        }

    }

    public int getAge() {

        return age;

    }

}
```

Usage:

```java
public class Main {

    public static void main(String[] args) {

        Student student = new Student();

        student.setAge(20);

        System.out.println(student.getAge());

        student.setAge(-5);

    }

}
```

Output:

```text
20
Invalid age!
```

### Why Is This Better?

Without validation:

```java
student.age = -500;
```

Invalid state can be created.

With validation:

```java
student.setAge(-500);
```

The class controls how its state changes.

### Engineering Lesson

**Validation should happen at the boundary where untrusted data enters your object.**

This is important in:

- Banking systems.
- Registration systems.
- Payment applications.
- E-commerce platforms.
- Android forms.
- REST APIs.

---

# 🔒 14. Read-Only and Write-Only Properties

Getters and setters can be used selectively.

## 14.1 Read-Only Property

A property is read-only through the public API when callers can retrieve its value but cannot modify it through a public setter.

Example:

```java
class Student {

    private final int rollNumber;

    Student(int rollNumber) {

        this.rollNumber = rollNumber;

    }

    public int getRollNumber() {

        return rollNumber;

    }

}
```

There is no public setter.

External code can read the roll number but cannot change it through the public API.

## 14.2 Write-Only Property

A property can expose an update operation without providing a getter.

Example:

```java
class User {

    private String password;

    public void setPassword(String password) {

        if (password != null && !password.isBlank()) {

            this.password = password;

        }

    }

}
```

There is no getter.

This avoids exposing the stored password through an ordinary accessor.

**Security note:** Real password systems should store appropriately salted password hashes using a suitable password-hashing algorithm, not plaintext passwords.

### Important

Read-only and write-only are API design concepts.

Java does not have dedicated `readonly` or `writeonly` field keywords.

---

# 🧊 15. Introduction to Immutable Objects

Imagine you create a date of birth.

Should it randomly change after the object is created?

Probably not.

Some objects should not change after initialization.

Such objects are called immutable objects.

### Definition

An immutable object is an object whose observable state cannot be changed after its construction.

### Example

```java
final class StudentID {

    private final int id;

    StudentID(int id) {

        this.id = id;

    }

    public int getId() {

        return id;

    }

}
```

Here:

- Class is `final`.
- Field is `private`.
- Field is `final`.
- There is no setter.

The ID cannot be changed after construction.

### String Example

You already studied:

```java
String name = "Aman";
```

Strings are immutable.

For example:

```java
String name = "Aman";

name.concat(" Singh");

System.out.println(name);
```

Output:

```text
Aman
```

Why?

Because `concat()` creates a new String rather than modifying the original.

Correct:

```java
name = name.concat(" Singh");
```

Now:

```text
Aman Singh
```

### Important

Making a field `final` does not automatically make every object reachable through that field immutable.

If the field references a mutable object, that object's internal state may still change.

---

# 📦 16. What Are Packages in Java?

Imagine your Java project contains:

- Student.
- Teacher.
- Course.
- Payment.
- Database.
- Authentication.
- Notifications.
- Reports.
- Utilities.

If every class is placed randomly in one directory, managing the project becomes difficult.

Java provides packages.

### Definition

A package is a namespace used to organize related Java types and help control access.

Simple language:

**Package Java classes ko folders ki tarah logically organize karta hai.**

### Real-World Example

Think about a college:

```text
College
│
├── Students
│
├── Teachers
│
├── Accounts
│
├── Library
│
└── Administration
```

Similarly:

```text
com.company.app
│
├── student
│
├── teacher
│
├── payment
│
├── database
│
└── utility
```

### Benefits of Packages

1. Organize related classes.
2. Avoid naming conflicts.
3. Improve maintainability.
4. Support access control.
5. Make large projects easier to manage.
6. Encourage modular design.

---

# 🏗️ 17. Types of Packages

We commonly discuss two broad categories.

1. Built-in packages.
2. User-defined packages.

## 17.1 Built-in Packages

Java provides standard API packages.

Examples:

| Package | Purpose |
|---|---|
| `java.lang` | Fundamental language classes |
| `java.util` | Collections and utilities |
| `java.io` | Traditional input/output |
| `java.nio` | Modern I/O APIs |
| `java.net` | Networking |
| `java.time` | Date and time |
| `java.sql` | Database connectivity |
| `java.math` | Mathematical and arbitrary-precision number classes |

Example:

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner input = new Scanner(System.in);

        System.out.print("Enter name: ");

        String name = input.nextLine();

        System.out.println("Hello " + name);

        input.close();

    }

}
```

Here:

```java
import java.util.Scanner;
```

Imports Scanner from the `java.util` package.

### Important

`java.lang` is automatically available for ordinary Java source code.

That is why you can write:

```java
String name = "Aman";
```

Without explicitly importing `java.lang.String`.

## 17.2 User-Defined Packages

These are packages created by developers.

Example:

```java
package college.student;

public class Student {

    public void display() {

        System.out.println("Student details");

    }

}
```

Here:

```java
package college.student;
```

Declares the package.

---

# 🧭 18. Package Declaration

A package declaration specifies which package a top-level type belongs to.

### Syntax

```java
package packageName;
```

Example:

```java
package com.company.student;

public class Student {

}
```

### Important Rules

1. A package declaration must appear before imports and type declarations.
2. A source file can have at most one package declaration.
3. The package declaration determines the package of the declared top-level types.
4. Package names conventionally use lowercase letters.
5. The directory structure should correspond to the package structure when using normal file-based compilation.

### Example Directory Structure

```text
MyJavaProject/
│
└── src/
    │
    └── com/
        │
        └── company/
            │
            └── student/
                │
                └── Student.java
```

`Student.java`

```java
package com.company.student;

public class Student {

    public void display() {

        System.out.println("Welcome to Java!");

    }

}
```

---

# 📥 19. Import Statement

Suppose you have created a class inside:

```java
package com.company.student;
```

Now another class needs to use it.

You can import it.

### Syntax

```java
import packageName.ClassName;
```

Example:

```java
import com.company.student.Student;
```

### Complete Example

Project structure:

```text
src/
│
├── com/
│   └── company/
│       └── student/
│           └── Student.java
│
└── com/
    └── company/
        └── app/
            └── Main.java
```

### Student.java

```java
package com.company.student;

public class Student {

    public void display() {

        System.out.println("Hello from Student class!");

    }

}
```

### Main.java

```java
package com.company.app;

import com.company.student.Student;

public class Main {

    public static void main(String[] args) {

        Student student = new Student();

        student.display();

    }

}
```

Output:

```text
Hello from Student class!
```

### What Did We Do?

1. Created a Student package.
2. Created a Student class.
3. Created an app package.
4. Imported Student.
5. Created its object.
6. Called its method.

---

# 🌟 20. Importing an Entire Package

Java allows importing all accessible top-level types from a package using `*`.

Example:

```java
import java.util.*;
```

Now you can use types such as:

```java
Scanner
ArrayList
HashMap
HashSet
```

Without writing separate imports for each one.

### Important

This does not import subpackages.

For example:

```java
import java.util.*;
```

Does not automatically import:

```java
java.util.concurrent
```

### Professional Tip

Explicit imports are often easier to understand.

Use wildcard imports when they improve readability and follow your project's conventions.

---

# 🎯 21. Fully Qualified Class Names

You do not always need an import statement.

You can use the fully qualified class name.

### Example

```java
public class Main {

    public static void main(String[] args) {

        java.util.Scanner input =
            new java.util.Scanner(System.in);

        System.out.println("Enter age:");

        int age = input.nextInt();

        System.out.println(age);

        input.close();

    }

}
```

Here:

```java
java.util.Scanner
```

Is the fully qualified name.

It contains:

- Package name.
- Class name.

### Why Is It Useful?

When two packages contain classes with the same simple name, a fully qualified name can remove ambiguity.

Example:

```java
java.util.Date
```

And:

```java
java.sql.Date
```

Both classes are named `Date`, but belong to different packages.

---

# ✨ 22. Static Import

You have already studied static members.

Now let's learn static imports.

A static import allows static members of a type to be used without qualifying them with the class name.

### Without Static Import

```java
public class Main {

    public static void main(String[] args) {

        System.out.println(Math.sqrt(25));

        System.out.println(Math.PI);

    }

}
```

### With Static Import

```java
import static java.lang.Math.sqrt;

import static java.lang.Math.PI;

public class Main {

    public static void main(String[] args) {

        System.out.println(sqrt(25));

        System.out.println(PI);

    }

}
```

Output:

```text
5.0
3.141592653589793
```

### Static Wildcard Import

```java
import static java.lang.Math.*;
```

This imports accessible static members of Math for use without the class name.

### Important

Static import does not copy methods or variables into your class.

It only allows you to refer to imported static members using their simple names.

---

# 🏢 23. Package Naming Conventions

Professional Java projects generally use reverse-domain naming.

Example:

```text
com.google.android
org.apache.commons
com.company.project
in.example.application
```

Why reverse-domain?

Because it reduces naming conflicts between organizations.

### Good Package Names

```text
com.company.student
com.company.payment
com.company.database
com.company.authentication
```

### Avoid

```text
StudentPackage
MY_PACKAGE
studentPackage
```

Package names are conventionally lowercase.

---

# 🔐 24. Access Modifiers and Packages Together

Now let's connect two important concepts.

Packages organize classes.

Access modifiers control which classes can access members.

Consider:

```text
src/
│
├── college/
│   └── Student.java
│
└── university/
    └── Main.java
```

`Student.java`

```java
package college;

public class Student {

    private String privateName = "Aman";

    String defaultName = "Rahul";

    protected String protectedName = "Sneha";

    public String publicName = "Riya";

}
```

`Main.java`

```java
package university;

import college.Student;

public class Main {

    public static void main(String[] args) {

        Student student = new Student();

        System.out.println(student.publicName);

    }

}
```

Only the public field is accessible from this unrelated class in another package.

### Important Comparison

| Member | Same Package | Different Package, Unrelated Class | Different Package, Subclass |
|---|---:|---:|---:|
| Private | No | No | No |
| Default | Yes | No | No |
| Protected | Yes | No | Yes, subject to protected rules |
| Public | Yes | Yes | Yes |

---

# 🧪 25. Practical Internship Lab — Secure Bank Account

Now let's combine everything.

Your senior developer gives you this requirement:

"Create a BankAccount class that protects its balance."

### Requirements

Private fields:

- Account holder.
- Account number.
- Balance.

Public methods:

- Deposit.
- Withdraw.
- Get balance.
- Display details.

Validation:

- Account holder cannot be empty.
- Account number must be positive.
- Initial balance cannot be negative.
- Deposit amount must be positive.
- Withdrawal amount must be positive.
- Withdrawal cannot exceed available balance.

### Complete Program

```java
class BankAccount {

    private String accountHolder;

    private long accountNumber;

    private double balance;

    public BankAccount(
        String accountHolder,
        long accountNumber,
        double balance
    ) {

        if (
            accountHolder == null ||
            accountHolder.isBlank()
        ) {

            throw new IllegalArgumentException(
                "Invalid account holder"
            );

        }

        if (accountNumber <= 0) {

            throw new IllegalArgumentException(
                "Invalid account number"
            );

        }

        if (balance < 0) {

            throw new IllegalArgumentException(
                "Invalid initial balance"
            );

        }

        this.accountHolder = accountHolder;

        this.accountNumber = accountNumber;

        this.balance = balance;

    }

    public void deposit(double amount) {

        if (!Double.isFinite(amount) || amount <= 0) {

            throw new IllegalArgumentException(
                "Deposit amount must be positive and finite"
            );

        }

        balance += amount;

    }

    public void withdraw(double amount) {

        if (!Double.isFinite(amount) || amount <= 0) {

            throw new IllegalArgumentException(
                "Withdrawal amount must be positive and finite"
            );

        }

        if (amount > balance) {

            throw new IllegalArgumentException(
                "Insufficient balance"
            );

        }

        balance -= amount;

    }

    public double getBalance() {

        return balance;

    }

    public String getAccountHolder() {

        return accountHolder;

    }

    public long getAccountNumber() {

        return accountNumber;

    }

    public void displayDetails() {

        System.out.println("Account Holder: " + accountHolder);

        System.out.println("Account Number: " + accountNumber);

        System.out.println("Balance: " + balance);

    }

}

public class Main {

    public static void main(String[] args) {

        BankAccount account =
            new BankAccount("Aman", 1001, 5000);

        account.deposit(2000);

        account.withdraw(1000);

        account.displayDetails();

    }

}
```

### Output

```text
Account Holder: Aman
Account Number: 1001
Balance: 6000.0
```

### Try This

Now attempt:

```java
account.balance = -5000;
```

Compilation error!

Why?

Because `balance` is private.

Try:

```java
account.deposit(-1000);
```

An exception is thrown.

Why?

Because the deposit method validates the input.

### What Did We Achieve?

- Protected object state.
- Controlled balance modifications.
- Input validation.
- Public API.
- Private implementation details.

**This is encapsulation in action.**

### Production Warning

This is still an educational model.

Real banking systems should use `BigDecimal` with explicit currency and rounding rules, transactional persistence, concurrency control, authorization and audit logging.

---

# 🧪 26. Practical Internship Lab — Package-Based Student Management

Now let's organize a small application into packages.

### Project Structure

```text
StudentManagement/
│
└── src/
    │
    └── com/
        └── college/
            │
            ├── model/
            │   └── Student.java
            │
            ├── service/
            │   └── StudentService.java
            │
            └── app/
                └── Main.java
```

### File 1 — Student.java

```java
package com.college.model;

public class Student {

    private String name;

    private int age;

    public Student(String name, int age) {

        this.name = name;

        this.age = age;

    }

    public String getName() {

        return name;

    }

    public int getAge() {

        return age;

    }

}
```

### File 2 — StudentService.java

```java
package com.college.service;

import com.college.model.Student;

public class StudentService {

    public void displayStudent(Student student) {

        System.out.println("Name: " + student.getName());

        System.out.println("Age: " + student.getAge());

    }

}
```

### File 3 — Main.java

```java
package com.college.app;

import com.college.model.Student;

import com.college.service.StudentService;

public class Main {

    public static void main(String[] args) {

        Student student = new Student("Aman", 20);

        StudentService service = new StudentService();

        service.displayStudent(student);

    }

}
```

### Output

```text
Name: Aman
Age: 20
```

### What Did We Learn?

| Package | Responsibility |
|---|---|
| `model` | Stores application data models |
| `service` | Contains business operations |
| `app` | Contains application entry point |

This is a basic separation of responsibilities.

In larger applications, you may also see:

- `controller`
- `repository`
- `config`
- `exception`
- `security`
- `dto`
- `util`

Do not create packages just to increase folder count. Organize code around meaningful responsibilities.

---

# 🏢 27. Industry Reality Check — Hypothetical Production Incident

## Scenario: E-Commerce Application Allows Invalid Product Prices

Imagine a company has developed an e-commerce application.

The Product class looks like this:

```java
class Product {

    public String name;

    public double price;

}
```

Any code can execute:

```java
product.price = -999;
```

Now the application may display an invalid product price.

### Step 01 — Identify the Problem

Product data can be changed without validation.

### Step 02 — Root Cause

Fields are publicly exposed.

There is no controlled update mechanism.

### Step 03 — Solution

Use encapsulation.

```java
class Product {

    private String name;

    private double price;

    public void setPrice(double price) {

        if (!Double.isFinite(price) || price < 0) {

            throw new IllegalArgumentException(
                "Invalid price"
            );

        }

        this.price = price;

    }

    public double getPrice() {

        return price;

    }

}
```

### Step 04 — Organize Packages

```text
com.company.ecommerce
│
├── model
├── service
├── repository
├── controller
└── exception
```

### Step 05 — Testing

Test:

| Input | Expected Result |
|---|---|
| Price = 100 | Accept |
| Price = 0 | Accept |
| Price = -100 | Reject |
| Price = NaN | Reject |
| Price = Infinity | Reject |

### Step 06 — Engineering Lesson

A class should control its internal state.

A package structure should communicate the responsibilities of the application.

### Career Connection

These concepts are essential in:

- Android architecture.
- Spring Boot applications.
- REST API development.
- Enterprise Java.
- Financial applications.
- Open-source software.

---

# ⚠️ 28. Common Beginner Mistakes

## Mistake 01 — Making Every Field Public

Bad:

```java
public double balance;
```

Anyone with access can modify it.

Better:

```java
private double balance;
```

Expose controlled operations.

## Mistake 02 — Writing Getters and Setters Without Validation

Bad:

```java
public void setAge(int age) {

    this.age = age;

}
```

Better:

```java
public void setAge(int age) {

    if (age < 0) {

        throw new IllegalArgumentException("Invalid age");

    }

    this.age = age;

}
```

## Mistake 03 — Thinking Default Access Means Public

It does not.

Package-private members are accessible within the same package.

## Mistake 04 — Thinking Protected Means Only Subclasses

Not exactly.

Protected members are also accessible to classes in the same package.

## Mistake 05 — Confusing Packages and Directories

Packages are Java namespaces.

Directory structures normally mirror package names, but a package is not merely a physical folder.

## Mistake 06 — Importing Subpackages Automatically

Incorrect assumption:

```java
import java.util.*;
```

Imports every class in `java.util` and all its subpackages.

No!

It imports accessible top-level types from `java.util`, not its subpackages.

## Mistake 07 — Thinking Private Means Completely Secure

`private` is a language-level access-control mechanism.

It is not a complete security system against reflection, privileged code, instrumentation or other advanced mechanisms.

Never treat access modifiers as a replacement for authentication, authorization or secure architecture.

---

# 🧰 29. Professional Coding Practices

### Rule 01 — Prefer Private Instance Fields

```java
private String name;
```

### Rule 02 — Expose Only Required Operations

Do not make every internal method public.

### Rule 03 — Validate Incoming Data

Validate at the boundary of your object.

### Rule 04 — Avoid Unnecessary Setters

Not every field needs to be modifiable.

### Rule 05 — Prefer Immutable State When Appropriate

Use `final` fields and controlled construction where suitable.

### Rule 06 — Keep Packages Meaningful

Organize classes by responsibility.

### Rule 07 — Avoid Giant Utility Packages

Do not put unrelated classes into one enormous package just because it is convenient.

### Rule 08 — Do Not Confuse Encapsulation With Security

Access control improves software design but does not replace application security.

### Rule 09 — Design Clear Public APIs

A public method should communicate what an object can do.

### Rule 10 — Keep Business Rules Inside the Appropriate Domain Class or Service

For example, balance validation should not be scattered randomly throughout the application.

---

# 🎓 30. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define encapsulation.
2. What is data hiding?
3. Define access modifier.
4. Name the four access levels in Java.
5. What is private access?
6. What is public access?
7. What is default access?
8. What is protected access?
9. What is a getter?
10. What is a setter?
11. Define package.
12. What is a built-in package?
13. What is a user-defined package?
14. What is an import statement?
15. What is static import?
16. What is an immutable object?
17. What is the purpose of the `private` keyword?

## Important 5-Mark Questions

1. Explain encapsulation with an example.
2. Differentiate between encapsulation and data hiding.
3. Explain all four access modifiers.
4. Differentiate between public, private and protected.
5. Explain getters and setters.
6. Explain validation through setters.
7. Explain immutable objects.
8. Explain packages in Java.
9. Differentiate between built-in and user-defined packages.
10. Explain package declaration and import statements.
11. Explain static import.
12. Explain access control across packages.

## Important 10-Mark Questions

1. Explain encapsulation and its advantages with a suitable Java program.
2. Explain all four access modifiers with examples.
3. Differentiate between all access modifiers using an access-control table.
4. Write a Java program demonstrating encapsulation using getters and setters.
5. Explain packages and their advantages.
6. Explain built-in and user-defined packages with examples.
7. Explain package declaration and import statements.
8. Explain access modifiers across different packages.
9. Explain immutable objects with a suitable example.
10. Design a BankAccount class demonstrating encapsulation and data validation.

### AKTU Answer-Writing Strategy

For a 10-mark encapsulation question:

1. Definition.
2. Explanation.
3. Need for encapsulation.
4. Diagram.
5. Java program.
6. Output.
7. Advantages.

For access modifiers:

1. Definition.
2. Four access levels.
3. Comparison table.
4. Code example.
5. Conclusion.

For packages:

1. Definition.
2. Types.
3. Advantages.
4. Syntax.
5. Directory structure.
6. Example program.

---

# 🧪 31. Internship Assignments

Your senior developer has assigned three tasks.

Do not simply copy the solutions.

Design your class and access rules first.

## 🟢 Assignment 01 — Beginner

### Task: Student Profile Protection

Create a Student class.

Private fields:

- Name.
- Age.
- Roll number.
- Course.

Public methods:

- Getters.
- Setters.
- Display details.

Requirements:

1. Validate student age.
2. Prevent empty names.
3. Do not allow negative roll numbers.
4. Create three Student objects.
5. Demonstrate private-field protection.

Skills tested:

- Encapsulation.
- Private fields.
- Getters and setters.
- Validation.

## 🟡 Assignment 02 — Intermediate

### Task: Employee Management System

Create packages:

```text
com.company.employee
com.company.service
com.company.app
```

Employee class:

- Private employee ID.
- Private name.
- Private salary.
- Public getters.
- Controlled salary update method.

EmployeeService:

- Display employee details.
- Calculate annual salary.

Main:

- Create employees.
- Call service methods.
- Test package imports.

Skills tested:

- Packages.
- Access modifiers.
- Encapsulation.
- Import statements.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Secure Banking Model

Create a BankAccount class.

Private fields:

- Account holder.
- Account number.
- Balance.
- Account status.

Public operations:

- Deposit.
- Withdraw.
- Get balance.
- Close account.

Requirements:

1. Validate initial account information.
2. Prevent direct balance modification.
3. Prevent invalid deposits.
4. Prevent withdrawal beyond available balance.
5. Prevent transactions on closed accounts.
6. Expose only necessary getters.
7. Organize the project into meaningful packages.
8. Write test cases for valid and invalid operations.
9. Explain why private fields alone do not guarantee complete application security.

Skills tested:

- Encapsulation.
- Data hiding.
- Access modifiers.
- Packages.
- API design.
- Validation.
- Testing.
- Software architecture.

---

# 🧠 32. Final Knowledge Check

Answer these without looking at the notes.

1. What is encapsulation?
2. Why do we need data hiding?
3. What is the difference between encapsulation and data hiding?
4. What are access modifiers?
5. Name all four Java access levels.
6. What is private access?
7. What is public access?
8. What is default access?
9. What is protected access?
10. Can a private field be accessed directly from an unrelated class?
11. What is a getter?
12. What is a setter?
13. How can a setter validate data?
14. What is a read-only property?
15. What is an immutable object?
16. What is a package?
17. Why do we use packages?
18. What is a built-in package?
19. What is a user-defined package?
20. What is a package declaration?
21. What is an import statement?
22. What does `import java.util.*` import?
23. What is a fully qualified class name?
24. What is static import?
25. Can an unrelated class in another package access a protected member directly?
26. Does `private` guarantee complete application security?
27. Why should we avoid unnecessary setters?
28. Why are meaningful package names important?

---

# 🏁 33. Internship Day 15 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Encapsulation | Combine data and related operations |
| Data Hiding | Restrict direct access |
| Private | Protect internal members |
| Public | Expose permitted functionality |
| Default | Understand package-private access |
| Protected | Understand package and subclass access |
| Getters | Read private state |
| Setters | Update state through controlled methods |
| Validation | Reject invalid input |
| Immutable Objects | Design objects with unchanging state |
| Packages | Organize related Java classes |
| Built-in Packages | Use Java API packages |
| User-defined Packages | Create custom packages |
| Imports | Import classes and types |
| Static Imports | Use static members without qualification |
| API Design | Expose appropriate functionality |
| Debugging | Identify access-control errors |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned how to protect data and organize Java applications.

You now understand:

- Encapsulation.
- Data hiding.
- Four access modifiers.
- Getters and setters.
- Validation.
- Read-only and write-only properties.
- Immutable objects.
- Packages.
- Built-in packages.
- User-defined packages.
- Package declarations.
- Imports.
- Static imports.
- Fully qualified names.
- Access control across packages.
- Practical BankAccount design.

### 🏅 Remember These Five Things

**1. Encapsulation**

```java
private double balance;
```

Protects internal state.

**2. Getter**

```java
public double getBalance() {

    return balance;

}
```

Provides controlled reading.

**3. Setter**

```java
public void setAge(int age) {

    if (age >= 0) {

        this.age = age;

    }

}
```

Provides controlled modification.

**4. Package**

```java
package com.company.student;
```

Organizes related classes.

**5. Import**

```java
import com.company.student.Student;
```

Makes an accessible type available through its simple name.

### 🧠 The Engineering Mindset

A beginner writes:

```java
account.balance = -5000;
```

A programmer writes:

```java
account.setBalance(-5000);
```

An engineer asks:

"Should external code even be allowed to set the balance directly?"

And then designs a controlled API with appropriate business rules.

**That is the difference between simply writing code and designing software.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 16 — Inheritance, `super` & Method Overriding

Imagine your application has:

- Student.
- Teacher.
- Employee.
- Manager.

All these entities have some common properties:

- Name.
- Age.
- Email.

Should you write the same fields and methods repeatedly in every class?

That would be boring! 😭

Java provides **Inheritance**.

In Chapter 16, we will learn:

- What is inheritance?
- Why inheritance is useful.
- Parent and child classes.
- `extends` keyword.
- Single inheritance.
- Multilevel inheritance.
- Hierarchical inheritance.
- Why Java does not support multiple inheritance of classes.
- `super` keyword.
- Parent constructors.
- Method overriding.
- `@Override`.
- Dynamic method dispatch introduction.
- IS-A relationship.
- Practical Employee Management System.

**Next day, we will teach Java classes how to inherit superpowers from their parents!** 😂🦸
