# Module 08 — Attributes, Methods, Access Control and Encapsulation

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage II:** Classes and Objects  
> **Module:** 08 of 48  
> **Training Level:** L1 — Guided Developer Training  
> **Technical Focus:** Attributes, Methods, Access Modifiers, Encapsulation and Information Hiding  
> **Professional Focus:** Designing Secure, Maintainable and Reusable Software Interfaces

---

# 1. Module Introduction 🎯

## 1.1 Welcome to Module 08!

Imagine that you have a bank account containing ₹50,000. 🏦

You want to withdraw ₹5,000.

A bank application should allow you to perform this operation.

But imagine that the application allows anyone to directly modify your account balance:

```cpp
account.balance = -500000;
```

That's a disaster. 😭

Someone could:

- Change your balance without permission.
- Enter invalid values.
- Modify important information accidentally.
- Break the application's business rules.

So, how do professional software engineers prevent this?

They design objects that control access to their internal information.

This brings us to four important concepts:

1. Attributes.
2. Methods.
3. Access Control.
4. Encapsulation.

These concepts help us build software components that manage their own state and expose controlled operations.

## 1.2 The Central Idea

Think of an object as a secure building. 🏢

Inside the building, there are important resources.

Different people have different permissions.

```text
                  SECURE BUILDING
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       PUBLIC        PROTECTED      PRIVATE
       AREA           AREA          AREA
          |             |             |
       Visitors     Approved       Restricted
       Allowed      Personnel      Personnel
```

You cannot enter every room just because you can enter the building.

Similarly, software objects can control which members are accessible from different parts of a program.

## 1.3 Learning Objectives

By the end of this module, you should be able to:

- Understand attributes and properties.
- Understand instance and class attributes.
- Understand methods and their responsibilities.
- Differentiate instance, static and class methods.
- Understand public, private and protected access.
- Apply access modifiers in different languages.
- Understand encapsulation.
- Understand data hiding and information hiding.
- Design getters, setters and properties appropriately.
- Validate data before changing object state.
- Understand interfaces and controlled access.
- Identify poor encapsulation.
- Design reusable software components.
- Write and test encapsulated classes.
- Compare encapsulation mechanisms across programming languages.

---

# 2. Prerequisites and Knowledge Connections 🧩

Before starting, revise Module 07.

| Previous Concept | Connection to Module 08 |
|---|---|
| Class | Contains declarations of members |
| Object | Has state and behaviour |
| Attributes | Store information |
| Methods | Perform operations |
| Object Identity | Distinguishes individual objects |
| Object State | Information that must be managed |
| Object References | Provide access to objects |
| Object Creation | Establishes object instances |

### Quick Revision

Consider:

```cpp
class Student {
public:
    string name;
    int age;

    void study() {
        cout << "Studying...";
    }
};
```

Here:

- `name` is an attribute.
- `age` is an attribute.
- `study()` is a method.
- `public` is an access specifier.

But there is a problem.

Anyone who can access the object can directly modify its public attributes.

For example:

```cpp
Student s1;

s1.age = -500;
```

Our program has accepted an invalid age.

We need to improve this design.

---

# 3. Real-World Problem and Industry Context 🌍

## 3.1 The Bank Account Problem

Imagine designing a banking application.

An account contains:

```text
BANK ACCOUNT
    |
    +-- Account Number
    |
    +-- Account Holder
    |
    +-- Balance
    |
    +-- Account Status
```

It also supports operations:

```text
BANK ACCOUNT
    |
    +-- Deposit
    |
    +-- Withdraw
    |
    +-- Check Balance
    |
    +-- Display Details
```

Now imagine allowing every attribute to be modified directly.

```cpp
account.balance = -100000;
account.accountNumber = 0;
```

The program has no protection against invalid changes.

### Better Design

Instead of allowing uncontrolled access, the object exposes operations.

```text
                BANK ACCOUNT
                      |
          +-----------+-----------+
          |                       |
          v                       v
      INTERNAL DATA          PUBLIC OPERATIONS
          |                       |
      Balance                  Deposit()
      Account No.              Withdraw()
      Account Status           CheckBalance()
          |                       |
          +-----------+-----------+
                      |
                      v
              CONTROLLED ACCESS
```

The object decides whether an operation is valid.

For example:

- Deposit must receive a valid positive amount.
- Withdrawal must not exceed the available balance.
- Account information must not be modified arbitrarily.

This is the foundation of encapsulated software design.

## 3.2 Why Industry Software Needs Encapsulation

| Industry | Example |
|---|---|
| Banking | Prevent invalid balance modifications |
| Healthcare | Protect patient records |
| E-commerce | Validate product prices and inventory |
| Education | Control academic record updates |
| Android | Manage component state through controlled interfaces |
| Operating Systems | Control access to internal resources |
| Automotive | Validate sensor and controller operations |
| AI Systems | Protect model configuration and internal state |

Encapsulation is not only about hiding variables.

It is about maintaining valid and predictable software behaviour.

---

# 4. Attributes — The Information an Object Maintains 🧠

## 4.1 What Is an Attribute?

An attribute is a named data element associated with an object or type.

Consider a smartphone.

It may have:

- Brand.
- Model.
- Storage capacity.
- Battery percentage.
- Operating system.

These represent information associated with the smartphone.

Example:

```cpp
class Smartphone {
public:
    string brand;
    string model;
    int batteryPercentage;
};
```

Here, all three are attributes.

## 4.2 Instance Attributes

An instance attribute belongs to an individual object.

Example:

```python
class Student:
    def __init__(self, name, age):
        self.name = name
        self.age = age
```

Create two objects:

```python
s1 = Student("Aman", 20)
s2 = Student("Rahul", 21)
```

Conceptual representation:

```text
             STUDENT CLASS
                   |
           +-------+-------+
           |               |
           v               v
        OBJECT A        OBJECT B
           |               |
        Aman, 20        Rahul, 21
```

Each instance has its own `name` and `age` attributes.

Changing one object's instance attribute does not automatically change the corresponding attribute of another object.

## 4.3 Class Attributes

Some languages support attributes or fields associated with the class itself.

Example in Python:

```python
class Student:
    university = "ABC University"

    def __init__(self, name):
        self.name = name
```

Here:

- `university` is a class attribute.
- `name` is an instance attribute.

Create objects:

```python
s1 = Student("Aman")
s2 = Student("Rahul")

print(s1.university)
print(s2.university)
```

Output:

```text
ABC University
ABC University
```

Both instances can access the class attribute.

However, be careful: assigning `s1.university = "XYZ University"` normally creates or updates an instance attribute that shadows the class attribute for that instance.

It does not necessarily modify the shared class attribute.

## 4.4 Instance vs Class Attributes

| Instance Attribute | Class Attribute |
|---|---|
| Associated with an individual instance | Associated with the class |
| Stores object-specific information | Can represent information shared across instances |
| Different objects can have different values | Commonly accessible through multiple instances |
| Example: student name | Example: university name |

### Visualisation

```text
             STUDENT CLASS
                   |
        Class Attribute:
        university = "ABC"
                   |
           +-------+-------+
           |               |
           v               v
        STUDENT A       STUDENT B
           |               |
        name: Aman      name: Rahul
        age: 20         age: 21
```

The university value is associated with the class.

The names and ages are associated with individual instances.

### Engineering Warning ⚠️

Shared mutable class attributes can cause unexpected behaviour.

For example, a shared list may be modified through one instance and observed through another.

Do not use class attributes for independent object state.

---

# 5. Methods — The Behaviour of an Object ⚙️

## 5.1 What Is a Method?

A method is an operation associated with a class or object.

For example, a bank account may support:

- Deposit.
- Withdraw.
- Check balance.

These operations can be represented using methods.

```cpp
class BankAccount {
public:
    double balance;

    void deposit(double amount) {
        balance += amount;
    }

    void displayBalance() {
        cout << balance;
    }
};
```

The methods define operations that can be performed through the object.

## 5.2 Method Components

Consider:

```cpp
int calculateTotal(int a, int b) {
    return a + b;
}
```

The method has:

| Component | Meaning |
|---|---|
| `int` | Return type |
| `calculateTotal` | Method name |
| `int a, int b` | Parameters |
| `return a + b` | Returned result |

In object-oriented languages, methods can also access the relevant object or class state according to their declaration.

## 5.3 Instance Methods

An instance method operates in the context of a particular object.

Example:

```python
class Student:
    def introduce(self):
        print("I am a student.")
```

Calling:

```python
s1 = Student()
s1.introduce()
```

invokes the method with `s1` bound as the instance.

## 5.4 Static Methods

A static method belongs to a class or type-level namespace rather than requiring a particular instance.

Example in C++:

```cpp
class Calculator {
public:
    static int add(int a, int b) {
        return a + b;
    }
};
```

Call it:

```cpp
int result = Calculator::add(10, 20);
```

A static member function does not have the ordinary instance `this` pointer.

It can perform an operation without needing a particular `Calculator` object.

## 5.5 Class Methods in Python

Python supports class methods using `@classmethod`.

```python
class Student:
    university = "ABC University"

    @classmethod
    def change_university(cls, new_name):
        cls.university = new_name
```

Here:

- `cls` refers to the class.
- The method operates in the class context.
- It can modify class-level state.

## 5.6 Instance, Static and Class Methods

| Method Type | Operates On | Python Example | C++ Equivalent Concept |
|---|---|---|---|
| Instance Method | Particular object | `self` | Non-static member function |
| Class Method | Class | `cls` | No exact direct equivalent; static functions do not receive a class object |
| Static Method | Class/type namespace without implicit instance or class binding | `@staticmethod` | Static member function |

Not all languages distinguish these categories in exactly the same way.

---

# 6. Access Control — Who Can Access What? 🔐

Now we reach one of the most important concepts in this module.

## 6.1 What Is Access Control?

Access control determines which parts of a program can access particular members of a class or type.

Imagine a school:

- Students can enter classrooms.
- Teachers can access staff facilities.
- Administrators can access restricted records.

Different people have different permissions.

Programming languages provide access-control mechanisms to express similar restrictions.

## 6.2 The Three Common Access Levels

Many class-based languages provide:

1. Public.
2. Private.
3. Protected.

Their exact semantics differ between languages.

### Public

A public member can generally be accessed through the appropriate public interface wherever the language's rules permit.

Example:

```cpp
class Student {
public:
    string name;
};
```

Usage:

```cpp
Student s1;
s1.name = "Aman";
```

### Private

A private member is restricted to the class's permitted internal access context.

Example:

```cpp
class Student {
private:
    int age;
};
```

External code cannot directly access `age` through an ordinary public object interface.

### Protected

Protected members are accessible in the declaring class and in contexts permitted by the language's inheritance and access rules.

Example:

```cpp
class Person {
protected:
    string name;
};
```

A derived class can access this member under the applicable language rules.

## 6.3 Access-Control Visualisation

```text
                 CLASS: STUDENT
                       |
             +---------+---------+
             |         |         |
             v         v         v
           PUBLIC   PROTECTED  PRIVATE
             |         |         |
             v         v         v
         Public API  Derived   Class's
                     Access    Internal
                               Access
```

Think of this as three different permission zones.

However, protected and private access rules are language-specific, and some languages do not provide exactly these three access levels.

---

# 7. Access Modifiers in C++ 💻

C++ provides three major access specifiers.

## 7.1 Public

```cpp
class Student {
public:
    string name;
};
```

Accessible through public object access:

```cpp
Student s1;
s1.name = "Aman";
```

## 7.2 Private

```cpp
class Student {
private:
    int age;
};
```

This is not permitted:

```cpp
Student s1;
s1.age = 20;
```

The compiler reports an access-control error.

## 7.3 Protected

```cpp
class Person {
protected:
    string name;
};

class Student : public Person {
public:
    void setName(string value) {
        name = value;
    }
};
```

The derived class can access the inherited protected member.

## 7.4 Important C++ Rule

For a `class`, members are private by default.

For a `struct`, members are public by default.

Example:

```cpp
class A {
    int x;
};

struct B {
    int x;
};
```

Here:

- `A::x` is private.
- `B::x` is public.

The difference is the default access level, not a completely different capability.

---

# 8. Access Modifiers in Java ☕

Java supports:

- `public`
- `protected`
- `private`
- Package-private access when no access modifier is specified

Example:

```java
class Student {
    public String name;
    private int age;
    protected String department;
}
```

### Important Java Rule

Java's `protected` access includes:

- Access within the same package.
- Access through inheritance in permitted contexts across packages.

It is not identical to C++ protected access.

### Package-Private Example

```java
class Student {
    String name;
}
```

Because no access modifier is specified, the member has package-private access.

It can be accessed by eligible code in the same package.

---

# 9. Access Control in Python 🐍

Python uses a different approach.

It does not enforce public, protected and private instance attributes using the same compile-time access rules as C++ or Java.

Instead, it follows conventions and provides mechanisms such as name mangling and properties.

## 9.1 Public Attributes

```python
class Student:
    def __init__(self):
        self.name = "Aman"
```

Usage:

```python
s1 = Student()
print(s1.name)
```

The attribute is public by convention.

## 9.2 Protected Convention

A single leading underscore indicates that a member is intended for internal or non-public use.

```python
class Student:
    def __init__(self):
        self._department = "CSE"
```

This is a convention, not strict access enforcement.

## 9.3 Private-Like Attributes

A double leading underscore triggers name mangling.

```python
class Student:
    def __init__(self):
        self.__password = "secret"
```

Python transforms the attribute name approximately into:

```text
_Student__password
```

This helps avoid accidental name collisions, particularly in inheritance.

It does not provide true security or make the attribute absolutely inaccessible.

### Important Distinction

Python's underscore conventions communicate intended usage.

They are not a substitute for security boundaries.

Never store secrets under the assumption that double underscores protect them.

---

# 10. Access Control in C# and Other Languages

## 10.1 C#

C# supports:

- `public`
- `private`
- `protected`
- `internal`
- `protected internal`
- `private protected`

Example:

```csharp
class Student
{
    public string Name;
    private int age;
    protected string Department;
    internal string UniversityCode;
}
```

`internal` generally restricts access to the same assembly.

C# also provides properties, which we will study shortly.

## 10.2 JavaScript

JavaScript supports public class fields and private class elements.

Example:

```javascript
class Student {
    name = "Aman";
    #password = "secret";

    displayName() {
        console.log(this.name);
    }
}
```

Here:

- `name` is public.
- `#password` is a private class element.

JavaScript's `#` private elements are enforced by the language.

## 10.3 TypeScript

TypeScript provides:

- `public`
- `private`
- `protected`

Example:

```typescript
class Student {
    public name: string;
    private password: string;
    protected department: string;

    constructor() {
        this.name = "Aman";
        this.password = "secret";
        this.department = "CSE";
    }
}
```

Important: TypeScript's `private` and `protected` are primarily type-system restrictions.

They are not equivalent to JavaScript's runtime `#private` elements.

## 10.4 Kotlin

Kotlin provides:

- `public`
- `private`
- `protected`
- `internal`

Example:

```kotlin
class Student {
    var name: String = "Aman"
        private set

    private var password: String = "secret"

    protected var department: String = "CSE"
}
```

Kotlin's default visibility is public.

## 10.5 Swift

Swift provides access levels including:

- `open`
- `public`
- `internal`
- `fileprivate`
- `private`

Example:

```swift
class Student {
    public var name = "Aman"
    private var password = "secret"
    internal var department = "CSE"
}
```

Swift's access-control model is based on declarations, types and module/file boundaries.

## 10.6 Go

Go uses identifier capitalisation for package visibility.

```go
package university

type Student struct {
    Name       string
    department string
}
```

Here:

- `Name` begins with an uppercase letter and is exported.
- `department` begins with a lowercase letter and is unexported outside the package.

Go does not provide conventional class-level private/protected/public modifiers.

## 10.7 Rust

Rust uses visibility rules such as:

- `pub`
- Private by default
- Restricted public visibility such as `pub(crate)` and `pub(super)`

Example:

```rust
struct Student {
    pub name: String,
    age: u32,
}
```

The `name` field is public, while `age` is private to its permitted module visibility context.

Rust's visibility model is module-oriented rather than conventional class-based access control.

---

# 11. Encapsulation — Protecting Object State 🛡️

Now we combine the concepts.

## 11.1 What Is Encapsulation?

Encapsulation is the organisation of related data and operations into a unit, together with controlled access to that unit's internal state.

In object-oriented programming, classes are a common way to implement encapsulation.

The object exposes appropriate operations while controlling how its internal state can be changed.

## 11.2 Everyday Analogy: ATM Machine

Imagine using an ATM.

You can:

- Insert your card.
- Enter your PIN.
- Withdraw money.
- Check your balance.

But you cannot directly access the bank's internal database and edit your account balance.

The ATM provides a controlled interface.

```text
              CUSTOMER
                  |
                  v
              ATM SYSTEM
                  |
          +-------+-------+
          |               |
          v               v
      PUBLIC ACTIONS   INTERNAL SYSTEM
          |               |
       Withdraw()      Account Data
       Deposit()       Validation
       Balance()       Transaction Logic
```

The customer interacts with the available operations.

The internal implementation remains controlled.

This is a useful mental model for encapsulation.

## 11.3 Poor Encapsulation

Consider:

```cpp
class BankAccount {
public:
    double balance;
};
```

Usage:

```cpp
BankAccount account;
account.balance = -100000;
```

Problem:

Any code with access to the public member can assign an invalid value.

## 11.4 Better Encapsulation

```cpp
#include <iostream>
using namespace std;

class BankAccount {
private:
    double balance = 0;

public:
    void deposit(double amount) {
        if (amount <= 0) {
            cout << "Invalid deposit amount\n";
            return;
        }

        balance += amount;
    }

    bool withdraw(double amount) {
        if (amount <= 0 || amount > balance) {
            return false;
        }

        balance -= amount;
        return true;
    }

    double getBalance() const {
        return balance;
    }
};

int main() {
    BankAccount account;

    account.deposit(5000);
    account.withdraw(1000);

    cout << account.getBalance();

    return 0;
}
```

Output:

```text
4000
```

### What Changed?

The balance is private.

External code cannot directly modify it.

Instead, the class provides controlled operations.

The class checks whether a requested operation is valid.

This helps maintain a valid account state.

## 11.5 Encapsulation Visualisation

```text
                 EXTERNAL CODE
                       |
                       v
              +------------------+
              |   PUBLIC API     |
              |                  |
              | deposit()        |
              | withdraw()       |
              | getBalance()     |
              +------------------+
                       |
                       v
              +------------------+
              | INTERNAL LOGIC   |
              |                  |
              | Validation       |
              | Business Rules   |
              | State Updates    |
              +------------------+
                       |
                       v
              +------------------+
              | PRIVATE STATE    |
              |                  |
              | balance          |
              +------------------+
```

The public interface controls interaction with the private state.

---

# 12. Getters and Setters

## 12.1 What Is a Getter?

A getter is an operation used to retrieve a value.

Example:

```cpp
int getAge() const {
    return age;
}
```

## 12.2 What Is a Setter?

A setter is an operation used to modify a value.

Example:

```cpp
void setAge(int value) {
    if (value >= 0) {
        age = value;
    }
}
```

## 12.3 Complete Example

```cpp
#include <iostream>
using namespace std;

class Student {
private:
    int age = 0;

public:
    int getAge() const {
        return age;
    }

    void setAge(int value) {
        if (value < 0 || value > 120) {
            cout << "Invalid age\n";
            return;
        }

        age = value;
    }
};

int main() {
    Student s1;

    s1.setAge(20);

    cout << s1.getAge();

    return 0;
}
```

Output:

```text
20
```

## 12.4 Why Are Getters and Setters Useful?

They provide opportunities to:

- Validate incoming data.
- Restrict modifications.
- Maintain object invariants.
- Add logging.
- Enforce business rules.
- Change internal implementation without changing the public interface.

However, do not automatically create a getter and setter for every private field.

That can weaken encapsulation.

A good interface exposes meaningful operations, not unrestricted access disguised as methods.

### Important Design Comparison

Poor design:

```cpp
account.setBalance(1000000);
```

This may allow arbitrary balance modification.

Better design:

```cpp
account.deposit(5000);
account.withdraw(1000);
```

The operations express actual business behaviour.

---

# 13. Properties Across Programming Languages

Some languages provide property mechanisms that make controlled access more convenient.

## 13.1 Python Properties

```python
class Student:
    def __init__(self, age):
        self._age = age

    @property
    def age(self):
        return self._age

    @age.setter
    def age(self, value):
        if not 0 <= value <= 120:
            raise ValueError("Invalid age")

        self._age = value
```

Usage:

```python
s1 = Student(20)

print(s1.age)

s1.age = 21
```

Although the syntax looks like direct attribute access, Python invokes property methods.

## 13.2 C# Properties

```csharp
class Student
{
    public int Age { get; private set; }

    public Student(int age)
    {
        Age = age;
    }
}
```

The property controls how callers read or modify the value.

## 13.3 Kotlin Properties

```kotlin
class Student {
    var age: Int = 20
        private set
}
```

The property can be read publicly, but its setter is private.

## 13.4 Swift Computed Properties

```swift
class Student {
    private var storedAge = 20

    var age: Int {
        get {
            return storedAge
        }
    }
}
```

Here, `age` is a computed property backed by private storage.

## 13.5 JavaScript Getters and Setters

```javascript
class Student {
    #age;

    constructor(age) {
        this.#age = age;
    }

    get age() {
        return this.#age;
    }

    set age(value) {
        if (value < 0 || value > 120) {
            throw new Error("Invalid age");
        }

        this.#age = value;
    }
}
```

JavaScript supports property accessors through `get` and `set`.

---

# 14. Encapsulation vs Data Hiding vs Abstraction vs Information Hiding

These concepts are closely related, but they are not identical.

## 14.1 Encapsulation

Organises related data and operations together and controls access to internal state.

Example:

```text
BankAccount
    |
    +-- Balance
    +-- Deposit()
    +-- Withdraw()
```

## 14.2 Data Hiding

Restricts direct access to internal data.

Example:

```cpp
private:
    double balance;
```

## 14.3 Abstraction

Shows essential operations while hiding unnecessary implementation details.

For example, a user can call:

```cpp
account.withdraw(500);
```

without needing to understand every internal step.

## 14.4 Information Hiding

Designs components so that internal implementation decisions are concealed behind stable interfaces.

For example, the internal storage of a list may change from an array to a linked list without requiring every caller to change.

## 14.5 Comparison

| Concept | Main Purpose |
|---|---|
| Encapsulation | Organise data and behaviour with controlled access |
| Data Hiding | Restrict direct access to internal data |
| Abstraction | Expose essential functionality |
| Information Hiding | Conceal implementation decisions behind interfaces |

### Relationship Visualisation

```text
              COMPONENT DESIGN
                     |
          +----------+----------+
          |          |          |
          v          v          v
     Encapsulation  Abstraction  Information
                                  Hiding
          |
          v
     Controlled Access
          |
          v
      Data Hiding
```

This is a conceptual relationship, not a strict hierarchy of definitions.

---

# 15. Interface Design and Public APIs

A public interface is the set of operations and declarations that other components are intended to use.

Imagine a library.

A library user should know:

- How to borrow a book.
- How to return a book.
- How to search for a book.

They should not need to know the internal database structure.

### Public API

```cpp
class Library {
public:
    bool borrowBook(int bookId);
    bool returnBook(int bookId);
    void searchBook(string title);

private:
    // Internal implementation details.
};
```

The public methods form part of the component's API.

The private members represent internal implementation details.

## 15.1 Why API Design Matters

A good API should be:

- Understandable.
- Consistent.
- Minimal.
- Predictable.
- Difficult to misuse.
- Easy to test.
- Stable where compatibility matters.

## 15.2 Interface Stability

Suppose an application uses:

```cpp
account.withdraw(500);
```

Later, the developer changes how balances are stored internally.

If the public method remains compatible, callers may not need to change.

This is one major benefit of information hiding.

---

# 16. Multi-Language Encapsulation Comparison 🌐

| Language | Access Control / Encapsulation Mechanism |
|---|---|
| C++ | Public, private, protected |
| Java | Public, private, protected, package-private |
| Python | Naming conventions, name mangling, properties |
| C# | Access modifiers and properties |
| JavaScript | Public fields and `#private` elements |
| TypeScript | Access modifiers and type-system restrictions |
| Kotlin | Public, private, protected, internal |
| Swift | Open, public, internal, fileprivate, private |
| Go | Exported and unexported identifiers |
| Rust | Module-based visibility using `pub` and restricted visibility |

## 16.1 A Critical Comparison

The following mechanisms should not be treated as interchangeable:

- C++ `private`.
- Java `private`.
- Python `__attribute`.
- JavaScript `#attribute`.
- TypeScript `private`.
- Go unexported identifiers.
- Rust private fields.

They operate within different language rules and enforcement models.

A professional engineer must understand the actual semantics of the language being used.

---

# 17. Internal Working: How Controlled Access Works 🔬

Consider:

```cpp
class Student {
private:
    int age;

public:
    void setAge(int value) {
        if (value >= 0) {
            age = value;
        }
    }
};
```

When external code executes:

```cpp
Student s1;
s1.setAge(20);
```

The operation follows this conceptual sequence:

```text
            EXTERNAL CALL
                 |
                 v
             setAge(20)
                 |
                 v
          VALIDATION CHECK
                 |
            +----+----+
            |         |
            v         v
          Valid     Invalid
            |         |
            v         v
       UPDATE AGE   REJECT
            |
            v
        NEW STATE
```

The public method is the controlled entry point.

The private field is modified through the permitted internal operation.

## 17.1 Does Private Mean Physically Invisible?

No.

Access control is a language-level programming rule, not necessarily a physical security boundary.

For example:

- C++ private members can still exist in an object's memory representation.
- Python name mangling is not security.
- TypeScript private modifiers are primarily enforced by the type checker.
- JavaScript `#private` elements have runtime language enforcement.

Never confuse access modifiers with encryption or operating-system security.

---

# 18. Object Invariants and Controlled State

An invariant is a condition that should remain true for a valid object throughout its relevant lifetime.

Consider a bank account.

Possible invariants:

```text
balance >= 0
accountNumber != 0
accountStatus is valid
```

The exact rules depend on the banking system.

A class should maintain its required invariants through its public operations.

## 18.1 Poor Design

```cpp
class BankAccount {
public:
    double balance;
};
```

External code can assign an invalid balance.

## 18.2 Better Design

```cpp
class BankAccount {
private:
    double balance = 0;

public:
    bool deposit(double amount) {
        if (amount <= 0) {
            return false;
        }

        balance += amount;
        return true;
    }

    bool withdraw(double amount) {
        if (amount <= 0 || amount > balance) {
            return false;
        }

        balance -= amount;
        return true;
    }

    double getBalance() const {
        return balance;
    }
};
```

The class controls state changes.

### Important Financial Engineering Note

Real financial software needs much stronger guarantees than this educational example.

It must consider precision, currency representation, transaction atomicity, concurrency, authorisation, auditing and regulatory requirements.

The example demonstrates encapsulation, not a production banking implementation.

---

# 19. Practical Coding Laboratory 🧪

## Lab 01 — Student Encapsulation

**Objective:** Protect student information.

Requirements:

- Create a `Student` class.
- Store name and age.
- Make age private where supported.
- Implement a controlled update operation.
- Reject invalid ages.
- Provide a suitable read operation.

Expected behaviour:

```text
Student: Aman
Age: 20

Attempting to set age to -5...

Invalid age!
```

## Lab 02 — Bank Account Protection

Requirements:

- Create a `BankAccount`.
- Store a balance.
- Implement deposit.
- Implement withdrawal.
- Implement balance retrieval.
- Prevent invalid withdrawals.

Test:

```text
Initial Balance: 5000
Deposit: 2000
Withdraw: 1500
Final Balance: 5500
```

## Lab 03 — Access Modifier Experiment

Create a class containing:

- One public member.
- One private member.
- One protected member.

Test access from:

1. The same class.
2. External code.
3. A derived class.
4. Another module or package where applicable.

Document language-specific differences.

## Lab 04 — Property Experiment

Implement an age property in:

- Python.
- C#.
- Kotlin.
- JavaScript.

Add validation.

Compare the syntax and behaviour.

## Lab 05 — Poor vs Good Encapsulation

Create two versions of a BankAccount component.

**Version A:** Public balance.

**Version B:** Private balance with controlled operations.

Explain why Version B is generally safer.

---

# 20. Problem-Solving and Optimisation 🧠

## Problem 01 — Public Data

Given:

```cpp
class Employee {
public:
    double salary;
};
```

Question:

Why might this be problematic?

**Answer:**

Any permitted caller can directly modify salary without passing through business-rule validation.

A better design would control salary changes through suitable operations and authorisation rules.

## Problem 02 — Too Many Setters

Suppose a class provides:

```cpp
setBalance()
setAge()
setSalary()
setAccountNumber()
setStatus()
setDepartment()
```

Is this automatically good encapsulation?

No.

Private fields with unrestricted setters may simply expose the entire internal state through another route.

Design operations around valid domain behaviour.

## Problem 03 — Shared Mutable Data

Consider:

```python
class Classroom:
    students = []
```

Now:

```python
a = Classroom()
b = Classroom()

a.students.append("Aman")

print(b.students)
```

Output:

```text
['Aman']
```

Why?

Because `students` is a shared class attribute.

It is not an independent list for each object.

A better design for independent classroom state is:

```python
class Classroom:
    def __init__(self):
        self.students = []
```

Now each instance receives its own list.

## Problem 04 — Choose the Right Operation

For a bank account, compare:

```cpp
account.setBalance(10000);
```

with:

```cpp
account.deposit(10000);
```

The second operation expresses a meaningful business action.

It also provides a place to enforce rules and record the transaction.

---

# 21. Requirements and Design Exercise 🏗️

## Exercise: Secure Student Management Component

### Scenario

A university wants a student component that protects academic information.

### Functional Requirements

1. Store student name.
2. Store registration number.
3. Store age.
4. Store department.
5. Provide controlled information updates.
6. Reject invalid age values.
7. Provide a display operation.

### Non-functional Requirements

- Maintainable interface.
- Controlled state modification.
- Clear method responsibilities.
- Consistent naming.
- Testable behaviour.
- Implementation independence where practical.

### Design Sketch

```text
                 STUDENT
                    |
           +--------+--------+
           |                 |
           v                 v
       PRIVATE DATA      PUBLIC API
           |                 |
       Name              getName()
       Age               setAge()
       Roll Number       getAge()
       Department        display()
```

### Design Questions

1. Which fields should be private?
2. Which operations should be public?
3. Should every attribute have a setter?
4. What values should be rejected?
5. How can the interface prevent invalid state?
6. Which details should remain hidden?

Write your reasoning in `DESIGN.md`.

---

# 22. Professional Engineering Workflow 💼

## 22.1 Internship-Style Task

**Task ID:** `STAGE-II-M08-A01`

**Task Title:** Develop an Encapsulated Student Component.

### Task Description

Develop a reusable Student component with controlled access to internal information.

### Requirements

- Define appropriate attributes.
- Apply access control.
- Implement controlled modification.
- Validate incoming values.
- Expose meaningful operations.
- Document the public interface.
- Write tests.

### Expected Deliverables

```text
student-component/
│
├── README.md
│
├── src/
│   └── student-implementation
│
├── tests/
│   └── student-tests
│
└── docs/
    ├── DESIGN.md
    └── API_SPECIFICATION.md
```

Adapt the structure to the chosen language.

## 22.2 Professional Development Workflow

```text
             REQUIREMENT
                  |
                  v
            IDENTIFY DATA
                  |
                  v
         IDENTIFY VALID OPERATIONS
                  |
                  v
           DEFINE ACCESS RULES
                  |
                  v
          DESIGN PUBLIC INTERFACE
                  |
                  v
             IMPLEMENT CLASS
                  |
                  v
            ADD VALIDATION
                  |
                  v
             WRITE TESTS
                  |
                  v
             CODE REVIEW
                  |
                  v
             DELIVERY
```

## 22.3 Git Practice

Suggested commands:

```bash
git switch -c feature/student-encapsulation

git add .

git commit -m "feat: encapsulate student state"

git push -u origin feature/student-encapsulation
```

Suggested pull request description:

- What component was developed?
- Which attributes are protected?
- Which operations are publicly available?
- What validation rules were introduced?
- Which tests were added?

---

# 23. Testing and Quality Assurance 🧪

Testing should verify that the component behaves correctly through its public interface.

## 23.1 Test Cases

| Test | Input | Expected Behaviour |
|---|---|---|
| Valid age | 20 | Accepted |
| Negative age | -5 | Rejected |
| Excessive age | 500 | Rejected under our example rule |
| Valid deposit | 5000 | Balance increases |
| Invalid deposit | -500 | Rejected |
| Valid withdrawal | 1000 | Balance decreases |
| Excessive withdrawal | 100000 | Rejected |
| Balance retrieval | No input | Current balance returned |

## 23.2 Testing Example in Python

```python
class BankAccount:
    def __init__(self):
        self.__balance = 0

    def deposit(self, amount):
        if amount <= 0:
            return False

        self.__balance += amount
        return True

    def withdraw(self, amount):
        if amount <= 0 or amount > self.__balance:
            return False

        self.__balance -= amount
        return True

    @property
    def balance(self):
        return self.__balance


account = BankAccount()

assert account.deposit(5000) is True
assert account.withdraw(1000) is True
assert account.balance == 4000

assert account.deposit(-500) is False
assert account.withdraw(10000) is False

print("All tests passed!")
```

Expected output:

```text
All tests passed!
```

Remember that Python's double-underscore name mangling is not a security mechanism.

The important part of this example is that the public operations validate changes.

## 23.3 Quality Checklist

- [ ] Important internal state is protected.
- [ ] Public methods have clear responsibilities.
- [ ] Invalid input is handled.
- [ ] Unnecessary setters are avoided.
- [ ] Shared mutable state is understood.
- [ ] Public APIs are documented.
- [ ] Tests cover normal and invalid operations.
- [ ] Implementation follows language conventions.

---

# 24. Debugging and Code Review 🔧

Consider this implementation:

```python
class Student:
    def __init__(self, age):
        self.age = age
```

A developer creates:

```python
s1 = Student(-100)
```

The object accepts an invalid age.

### Review Finding

The constructor does not validate its initial input.

### Possible Improvement

```python
class Student:
    def __init__(self, age):
        if age < 0 or age > 120:
            raise ValueError("Invalid age")

        self._age = age
```

The improved implementation rejects invalid initial state.

A complete implementation may also provide a validated property setter for subsequent updates.

### Code Review Questions

1. Are important attributes protected appropriately?
2. Are public methods meaningful?
3. Is validation performed at the correct boundary?
4. Are internal implementation details exposed unnecessarily?
5. Are access modifiers being used correctly?
6. Does the design follow the language's conventions?
7. Can the class maintain its required invariants?

---

# 25. Industry Applications 🌐

## 25.1 Android Engineering

Consider a ViewModel.

It may manage application state and expose controlled operations to the user interface.

```text
            USER INTERFACE
                  |
                  v
               VIEWMODEL
                  |
          +-------+-------+
          |               |
          v               v
       PUBLIC API      INTERNAL STATE
          |               |
       Actions          Data
       Observations     Business Logic
```

Kotlin properties, visibility modifiers and interfaces help organise this design.

## 25.2 Operating Systems

Operating systems expose controlled interfaces to applications.

For example, applications request file operations through APIs instead of directly modifying arbitrary kernel memory.

This is not simply class encapsulation; it also involves privilege boundaries, system calls and memory protection.

However, the design principle of controlled access is conceptually related.

## 25.3 Banking Systems

A bank account component should enforce rules around transactions.

Public operations may include:

- Deposit.
- Withdraw.
- Transfer.
- Retrieve balance.

Sensitive state should not be freely mutable.

## 25.4 E-commerce

An inventory component can expose:

```text
addStock()
removeStock()
getAvailableStock()
```

Instead of allowing arbitrary modification of inventory values.

## 25.5 AI Systems

A model component may expose:

```text
load()
predict()
evaluate()
```

while hiding internal configuration and implementation details.

---

# 26. Internship-Style Assignment 🎓

## Assignment ID: STAGE-II-M08-A01

### Title: Secure Bank Account Component

### Objective

Develop a reusable bank account component using encapsulation.

### Minimum Requirements

1. Define a BankAccount class.
2. Store account information.
3. Protect the balance.
4. Implement deposit.
5. Implement withdrawal.
6. Implement balance retrieval.
7. Validate input.
8. Prevent invalid state changes.
9. Write tests.
10. Document the public interface.

### Multi-Language Requirement

Implement the component in:

- C++.
- Python.

Then choose one:

- Java.
- C#.
- TypeScript.

### Expected Documentation

Create:

```text
API_SPECIFICATION.md
```

Include:

- Public operations.
- Input requirements.
- Output behaviour.
- Validation rules.
- Error handling.
- Internal implementation decisions.

### Assessment

| Category | Marks |
|---|---:|
| Class Design | 15 |
| Access Control | 20 |
| Encapsulation | 20 |
| Input Validation | 15 |
| Multi-Language Implementation | 10 |
| Testing | 10 |
| Documentation | 10 |
| **Total** | **100** |

---

# 27. Engineering Challenge 🚀

## Challenge: Secure University Records System

Design a system containing:

- Student.
- Teacher.
- Department.
- Course.

Each component must protect its important internal information.

### Requirements

- Define appropriate attributes.
- Identify public operations.
- Apply access control.
- Validate state changes.
- Document the public interfaces.
- Write tests.
- Compare implementations across two languages.

### Advanced Challenge

Introduce role-based application permissions.

For example:

- Students can view their own academic records.
- Teachers can submit eligible academic information.
- Administrators can perform authorised management operations.

Important distinction: class-level access modifiers alone do not provide application-level authorisation.

Role-based access control must be enforced through the application's security architecture.

---

# 28. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Understanding

1. Define an attribute.
2. Define a method.
3. Explain instance and class attributes.
4. Explain public, private and protected access.
5. Define encapsulation.
6. Explain data hiding.
7. Explain abstraction.
8. Explain information hiding.

### T2 — Programming

1. Create a class with private data.
2. Implement a getter.
3. Implement a validated setter.
4. Create an encapsulated BankAccount.
5. Implement an equivalent Python property.

### T3 — Language Comparison

1. Compare C++ and Java access control.
2. Explain Python's underscore conventions.
3. Explain JavaScript private class elements.
4. Explain TypeScript's `private`.
5. Explain Go's exported and unexported identifiers.
6. Explain Rust module visibility.

### T4 — Engineering Reasoning

1. Why is a private field with an unrestricted setter not necessarily good encapsulation?
2. Why should objects validate important state changes?
3. Why is a meaningful operation better than unrestricted state modification?
4. Why are access modifiers not security boundaries?

## Professional Assessment

### P1 — Requirement Analysis

Identify the information that should be protected in a bank account.

### P2 — Interface Design

Design meaningful public operations.

### P3 — Implementation Quality

Write maintainable and testable code.

### P4 — Documentation

Document the component's public API.

### P5 — Code Review

Identify poor encapsulation and recommend improvements.

---

# 29. Mastery and Progress Tracker 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Attributes | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Methods | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Instance vs Class Members | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Access Control | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Encapsulation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Getters and Setters | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Properties | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Information Hiding | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| API Design | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Professional Delivery | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery Levels

- L0 — Not Started.
- L1 — Concepts Understood.
- L2 — Implementation Completed.
- L3 — Standard Problems Solved.
- L4 — Unfamiliar Problems Solved.
- L5 — Advanced Mastery Demonstrated.

---

# 30. Completion Criteria and Next Steps 🏁

Before moving to Module 09, verify the following.

## Technical Completion

- [ ] Explain attributes and methods.
- [ ] Distinguish instance and class attributes.
- [ ] Understand instance and static methods.
- [ ] Understand public, private and protected access.
- [ ] Implement access control in C++.
- [ ] Understand access control in Java.
- [ ] Understand Python's naming conventions.
- [ ] Understand properties.
- [ ] Implement encapsulation.
- [ ] Design meaningful getters and setters.
- [ ] Understand information hiding.
- [ ] Validate important state changes.
- [ ] Write tests for encapsulated components.

## Professional Completion

- [ ] Analyse component requirements.
- [ ] Identify sensitive or important state.
- [ ] Design a public interface.
- [ ] Document API behaviour.
- [ ] Review access-control decisions.
- [ ] Use Git and GitHub.
- [ ] Complete the bank account assignment.
- [ ] Explain your design decisions.

---

# 31. Final Mental Model 🧠

Let's compress everything into one visual.

```text
                 SOFTWARE OBJECT
                        |
             +----------+----------+
             |                     |
             v                     v
          ATTRIBUTES             METHODS
             |                     |
          Store Data           Perform Actions
             |                     |
             +----------+----------+
                        |
                        v
                  ACCESS CONTROL
                        |
              +---------+---------+
              |                   |
              v                   v
          INTERNAL             PUBLIC
           STATE             INTERFACE
              |                   |
              +---------+---------+
                        |
                        v
                   ENCAPSULATION
                        |
                        v
               CONTROLLED OBJECT
                        |
                        v
              MAINTAINABLE SOFTWARE
```

Remember these five ideas:

1. Attributes describe the information associated with an object.
2. Methods describe operations associated with an object or class.
3. Access control determines who can access particular members.
4. Encapsulation organises state and behaviour while controlling access.
5. Good interfaces make components easier to use without exposing unnecessary implementation details.

The real objective is not to make every variable private.

The objective is to design objects that are difficult to misuse and easy to understand.

---

# 32. Module 08 Final Status

| Component | Status |
|---|---|
| Module Introduction | Documented |
| Attributes | Documented |
| Instance and Class Attributes | Documented |
| Methods | Documented |
| Access Control | Documented |
| Multi-Language Access Modifiers | Documented |
| Encapsulation | Documented |
| Getters and Setters | Documented |
| Properties | Documented |
| Abstraction and Information Hiding | Documented |
| Object Invariants | Introduced |
| Practical Laboratories | Defined |
| Professional Workflow | Defined |
| Testing and QA | Defined |
| Internship Assignment | Defined |
| Engineering Challenge | Defined |
| Assessment Framework | Defined |
| Mastery Tracker | Defined |

**Next Module: Module 09 — Constructors, Initialisation and Object Creation.**

In the next module, we'll explore how objects are born, how their initial state is established, and how different programming languages manage object construction. 🏗️
