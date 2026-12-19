# Module 09 — Constructors, Initialisation and Object Creation

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage II:** Classes and Objects  
> **Module:** 09 of 48  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development  
> **Technical Focus:** Constructors, Object Creation, Initialisation and Construction Mechanisms  
> **Professional Focus:** Reliable Object Creation and Valid Initial-State Design

---

# 1. Module Introduction 🎯

## 1.1 Welcome to Module 09!

Imagine that you are developing a banking application. 🏦

A customer creates a new bank account.

What should happen immediately?

The account should receive:

- An account number.
- An account holder's name.
- An initial balance.
- An account status.

But what if the account is created without a name?

What if the initial balance is negative?

What if the account number is missing?

Your application could end up creating an object that represents an invalid bank account. 😭

We need a mechanism that establishes the object's initial state correctly when it is created.

This is where **constructors and initialisation mechanisms** become important.

## 1.2 The Birth Certificate Analogy 👶

Imagine a newborn baby receiving a birth certificate.

The certificate establishes important initial information:

- Name.
- Date of birth.
- Registration details.

Similarly, when an object is created, its initialisation process establishes the information required for that object to operate correctly.

Think of object creation as a process:

```text
                  OBJECT CREATION
                         |
                         v
                 ALLOCATE STORAGE
                         |
                         v
                  INITIALISE DATA
                         |
                         v
                 ESTABLISH VALID STATE
                         |
                         v
                   USABLE OBJECT
```

This is a conceptual overview, not the exact execution sequence for every programming language.

Different languages perform object creation and initialisation differently.

## 1.3 Learning Objectives

By the end of this module, you should be able to:

1. Explain object creation and initialisation.
2. Understand what a constructor is.
3. Differentiate construction from ordinary method execution.
4. Understand default constructors.
5. Understand parameterised constructors.
6. Understand constructor overloading.
7. Understand constructor chaining.
8. Understand constructor delegation.
9. Understand copy construction in C++.
10. Understand move construction in C++.
11. Understand initialiser lists.
12. Understand object creation through factory functions.
13. Understand object initialisation in different languages.
14. Understand construction order.
15. Identify invalid and incomplete object states.
16. Design reliable object-creation interfaces.
17. Write and test constructors across programming languages.
18. Understand language-specific construction mechanisms.

---

# 2. Prerequisites and Knowledge Connections 🧩

Before starting, revise Modules 07 and 08.

| Previous Concept | Connection to Module 09 |
|---|---|
| Class | Defines the type being instantiated |
| Object | Individual instance being created |
| Attributes | Information requiring initialisation |
| Methods | Operations available after creation |
| Encapsulation | Controls how object state is modified |
| Access Control | Controls access to construction mechanisms |
| Object State | Must begin in a valid condition |
| Object Identity | Identifies the created object |

### Quick Revision

Consider:

```cpp
class Student {
public:
    string name;
    int age;
};
```

We have defined a class.

Now:

```cpp
Student s1;
```

We have created an object.

But what are the initial values of its members?

For this particular C++ example, because `name` is a `std::string`, it is default-constructed as an empty string, while the built-in `int` member `age` is not automatically given a meaningful value.

This is an important problem.

We need to understand how initialisation works.

---

# 3. Real-World Problem and Industry Context 🌍

## 3.1 The Uninitialised Student Problem

Imagine a university application.

You create a student object:

```cpp
Student s1;
```

But the object does not yet have meaningful student information.

What should happen?

A poorly designed application might allow the object to exist with incomplete information.

A better design establishes required information during construction.

For example:

```cpp
Student s1("Aman", 101, 20);
```

Now the object receives:

```text
Student
  |
  +-- Name: Aman
  |
  +-- Roll Number: 101
  |
  +-- Age: 20
```

The object begins with meaningful data.

## 3.2 Why Object Initialisation Matters

Imagine creating these objects:

| Object | Required Initial Information |
|---|---|
| Student | Name, roll number |
| BankAccount | Account number, holder |
| Smartphone | Brand, model |
| Employee | Employee ID, department |
| DatabaseConnection | Connection configuration |
| GamePlayer | Player ID, starting state |
| AIModel | Model configuration and parameters |

Each object may require different information before it can be used correctly.

Construction mechanisms help establish those requirements.

## 3.3 Industry Applications

| Industry | Object Initialisation Example |
|---|---|
| Banking | Creating an account with valid details |
| Android | Initialising application components |
| E-commerce | Creating an order with valid information |
| Healthcare | Initialising patient records |
| Game Development | Creating a player with starting attributes |
| AI Engineering | Initialising model configuration |
| Operating Systems | Initialising system resource abstractions |
| Networking | Initialising connection objects |

---

# 4. Object Creation and Initialisation 🧠

## 4.1 What Is Object Creation?

Object creation is the process through which an individual object or value comes into existence according to the language's object model.

The exact mechanism depends on the language.

For example:

```cpp
Student s1;
```

In C++, this declares an object with automatic storage duration.

In Java:

```java
Student s1 = new Student();
```

The `new` expression creates an object and invokes an appropriate constructor.

In Python:

```python
s1 = Student()
```

Calling the class normally creates an instance through Python's object creation machinery.

## 4.2 What Is Initialisation?

Initialisation establishes the initial values or state of an object or variable.

For example:

```cpp
int age = 20;
```

Here, the variable `age` is initialised with `20`.

For a class:

```cpp
class Student {
public:
    string name;
    int age;

    Student() : name("Aman"), age(20) {
    }
};
```

When an object is created using the default constructor, its members are initialised.

## 4.3 Creation vs Initialisation

These concepts are related, but not identical.

| Object Creation | Initialisation |
|---|---|
| Establishes an object or instance | Establishes its initial values |
| Concerns object existence | Concerns initial state |
| Depends on the language's object model | Depends on initialisation rules |
| May involve storage allocation | May initialise members and resources |

### Visual Analogy

Think about constructing a house. 🏠

- Construction establishes the physical house.
- Initialisation prepares it for use by installing essential facilities and configuring its systems.

An object also needs both a valid existence and appropriate initial state.

---

# 5. Constructors — The Object's Initialisation Mechanism 🏗️

## 5.1 What Is a Constructor?

A constructor is a special language-defined or language-recognised mechanism used during object construction to initialise an instance.

In class-based languages such as C++, Java and C#, constructors have special syntax and rules.

Example in C++:

```cpp
class Student {
public:
    Student() {
        cout << "Student object constructed!";
    }
};
```

The constructor has the same name as the class and has no declared return type.

Create an object:

```cpp
Student s1;
```

Output:

```text
Student object constructed!
```

The constructor is invoked as part of object construction.

## 5.2 Why Do We Need Constructors?

Suppose we write:

```cpp
class Student {
public:
    string name;
    int age;
};
```

Then:

```cpp
Student s1;
```

The object has been created, but the built-in integer member is not automatically assigned a useful student age.

A constructor can establish appropriate values.

```cpp
class Student {
public:
    string name;
    int age;

    Student() {
        name = "Unknown";
        age = 0;
    }
};
```

Now the object receives initial values through the constructor body.

A better C++ approach is usually to initialise members directly using an initialiser list, which we will study later.

## 5.3 Constructor Characteristics

In C++:

- A constructor has the same name as its class.
- It has no return type.
- It is invoked during object construction.
- It can accept parameters.
- It can be overloaded.
- It can use member initialiser lists.
- It can have access-control restrictions.
- It cannot be virtual.

Java and C# have their own constructor rules.

Python and JavaScript use different mechanisms.

---

# 6. Default Constructors

## 6.1 What Is a Default Constructor?

A default constructor is a constructor that can be called without supplying arguments.

Example:

```cpp
class Student {
public:
    Student() {
        cout << "Default constructor called";
    }
};
```

Create an object:

```cpp
Student s1;
```

The default constructor is selected.

## 6.2 Default Constructor with Initialisation

```cpp
class Student {
public:
    string name;
    int age;

    Student() : name("Unknown"), age(0) {
    }
};
```

The object starts with:

```text
name = "Unknown"
age  = 0
```

## 6.3 Compiler-Generated Default Constructors in C++

C++ may implicitly declare a default constructor under the language rules.

However, the existence and behaviour of an implicitly declared default constructor depend on the class's other constructors and member requirements.

For example:

```cpp
class Student {
public:
    int age;
};
```

The compiler can provide a default constructor.

But:

```cpp
class Student {
public:
    int age;

    Student(int value) {
        age = value;
    }
};
```

Now the class has a user-declared constructor with a parameter.

The compiler does not automatically provide the usual default constructor.

Therefore:

```cpp
Student s1;
```

will fail to compile unless a default constructor is also provided.

## 6.4 Explicitly Defaulted Constructor

C++ allows:

```cpp
class Student {
public:
    Student() = default;
};
```

This requests a defaulted constructor.

Its availability and behaviour still depend on the class's members and language rules.

## 6.5 Deleted Constructor

C++ can explicitly prohibit certain construction operations.

```cpp
class Student {
public:
    Student() = delete;
};
```

Now ordinary default construction is prohibited.

This is useful when a type must only be created through particular controlled mechanisms.

---

# 7. Parameterised Constructors

## 7.1 What Is a Parameterised Constructor?

A parameterised constructor accepts information during object creation.

Example:

```cpp
class Student {
public:
    string name;
    int age;

    Student(string n, int a) {
        name = n;
        age = a;
    }
};
```

Create an object:

```cpp
Student s1("Aman", 20);
```

Now the constructor receives:

```text
n = "Aman"
a = 20
```

And establishes:

```text
name = "Aman"
age  = 20
```

## 7.2 Visualisation

```text
               OBJECT CREATION
                      |
                      v
             Student("Aman", 20)
                      |
              +-------+-------+
              |               |
              v               v
          Parameter 1     Parameter 2
              |               |
             Aman             20
              |               |
              +-------+-------+
                      |
                      v
                CONSTRUCTOR
                      |
                      v
               INITIALISE MEMBERS
                      |
                      v
                VALID STUDENT
```

## 7.3 Complete Example

```cpp
#include <iostream>
#include <string>
using namespace std;

class Student {
public:
    string name;
    int rollNumber;

    Student(string n, int r) {
        name = n;
        rollNumber = r;
    }

    void display() const {
        cout << "Name: " << name << endl;
        cout << "Roll: " << rollNumber << endl;
    }
};

int main() {
    Student s1("Aman", 101);

    s1.display();

    return 0;
}
```

Output:

```text
Name: Aman
Roll: 101
```

## 7.4 Why Parameterised Constructors Are Useful

They allow us to:

- Provide required information during construction.
- Avoid incomplete initial states.
- Validate construction parameters.
- Reduce repetitive assignment statements.
- Express the information required to create an object.

---

# 8. Constructor Initialiser Lists in C++ 🔬

This is a particularly important C++ concept.

## 8.1 What Is an Initialiser List?

A member initialiser list is the part of a C++ constructor that directly initialises base-class subobjects and data members before the constructor body executes.

Example:

```cpp
class Student {
private:
    string name;
    int age;

public:
    Student(string n, int a)
        : name(n), age(a) {
    }
};
```

Here:

```cpp
: name(n), age(a)
```

is the member initialiser list.

## 8.2 Initialisation vs Assignment

Compare these two versions.

### Version A — Assignment in Constructor Body

```cpp
class Student {
private:
    string name;
    int age;

public:
    Student(string n, int a) {
        name = n;
        age = a;
    }
};
```

The members are initialised before the constructor body according to their types' default or applicable initialisation rules.

Then the body assigns new values.

### Version B — Member Initialiser List

```cpp
class Student {
private:
    string name;
    int age;

public:
    Student(string n, int a)
        : name(n), age(a) {
    }
};
```

The members are directly initialised with the supplied values.

For members such as `const` fields and references, direct initialisation is particularly important because they cannot simply be assigned later in the constructor body.

## 8.3 Why Is Member Initialisation Important?

It can:

- Avoid unnecessary assignment operations.
- Support correct initialisation of `const` members.
- Support reference members.
- Initialise base classes.
- Initialise members that do not have default constructors.
- Make construction intent clearer.

## 8.4 Initialisation Order

C++ initialises members in the order in which they are declared inside the class, not the order in which they appear in the member initialiser list.

Example:

```cpp
class Example {
    int first;
    int second;

public:
    Example()
        : second(20), first(10) {
    }
};
```

The actual initialisation order is:

1. `first`.
2. `second`.

The declaration order controls the sequence.

Professional rule: write initialiser lists in the same order as member declarations.

This helps avoid confusing code and compiler warnings.

---

# 9. Constructor Overloading

## 9.1 What Is Constructor Overloading?

Constructor overloading means defining multiple constructors with different parameter lists so that objects can be constructed in different ways.

Example:

```cpp
class Student {
public:
    string name;
    int age;

    Student() {
        name = "Unknown";
        age = 0;
    }

    Student(string n) {
        name = n;
        age = 0;
    }

    Student(string n, int a) {
        name = n;
        age = a;
    }
};
```

Now we can create objects in different ways:

```cpp
Student s1;
Student s2("Aman");
Student s3("Rahul", 21);
```

## 9.2 Visualisation

```text
                 STUDENT CLASS
                       |
             +---------+---------+
             |         |         |
             v         v         v
         Constructor Constructor Constructor
             1         2         3
             |         |         |
           No Args   One Arg   Two Args
             |         |         |
             v         v         v
            s1        s2        s3
```

## 9.3 Why Overload Constructors?

Different situations may require different initialisation information.

For example:

- A student may be created with default information.
- A student may be created with a name.
- A student may be created with a name and registration number.

However, too many constructor overloads can make an API confusing.

Choose construction options that represent meaningful use cases.

---

# 10. Constructor Chaining and Delegation

## 10.1 What Is Constructor Chaining?

Constructor chaining is the process of one constructor invoking or delegating construction to another constructor according to the language's rules.

It helps avoid duplicated initialisation logic.

## 10.2 C++ Constructor Delegation

C++11 introduced delegating constructors.

Example:

```cpp
class Student {
private:
    string name;
    int age;

public:
    Student()
        : Student("Unknown", 0) {
    }

    Student(string n, int a)
        : name(n), age(a) {
    }
};
```

Here:

```cpp
Student()
    : Student("Unknown", 0)
```

delegates construction to another constructor.

The target constructor performs the main initialisation.

## 10.3 Why Is This Useful?

Without delegation, we might duplicate code:

```cpp
Student() {
    name = "Unknown";
    age = 0;
}

Student(string n, int a) {
    name = n;
    age = a;
}
```

If initialisation rules change, both constructors may need updates.

Delegation centralises the main construction logic.

## 10.4 Java Constructor Chaining

Java uses `this()` to invoke another constructor in the same class.

```java
class Student {
    String name;
    int age;

    Student() {
        this("Unknown", 0);
    }

    Student(String name, int age) {
        this.name = name;
        this.age = age;
    }
}
```

The `this()` constructor invocation must appear first in the constructor body under traditional Java constructor rules.

Modern Java also supports constructor-body features such as flexible constructor bodies, subject to language restrictions.

## 10.5 C# Constructor Chaining

C# supports constructor initialisers:

```csharp
class Student {
    string name;
    int age;

    public Student() : this("Unknown", 0) {
    }

    public Student(string name, int age) {
        this.name = name;
        this.age = age;
    }
}
```

## 10.6 Kotlin Constructor Delegation

```kotlin
class Student(
    val name: String,
    val age: Int
) {
    constructor() : this("Unknown", 0)
}
```

The secondary constructor delegates to the primary constructor.

---

# 11. Copy Construction in C++ 📋

This section introduces an important C++ concept.

## 11.1 What Is a Copy Constructor?

A copy constructor is a constructor that initialises a new object from another object of the same class.

Typical form:

```cpp
ClassName(const ClassName& other);
```

Example:

```cpp
class Student {
public:
    string name;
    int age;

    Student(string n, int a)
        : name(n), age(a) {
    }

    Student(const Student& other)
        : name(other.name), age(other.age) {
    }
};
```

Create an object:

```cpp
Student s1("Aman", 20);
Student s2(s1);
```

The second object is initialised from the first.

## 11.2 Visualisation

```text
              ORIGINAL OBJECT
                    |
                    v
               Student s1
                    |
              +-----+-----+
              |           |
              v           v
            Aman          20
                    |
                    | COPY CONSTRUCTION
                    v
               Student s2
                    |
              +-----+-----+
              |           |
              v           v
            Aman          20
```

The two objects are separate objects.

They may initially contain equivalent values.

## 11.3 Default Copy Constructor

C++ can implicitly generate a copy constructor when the relevant rules allow it.

For many ordinary classes, the implicitly generated copy constructor copies members according to their respective copy semantics.

However, copying a class containing raw pointers may produce a shallow copy of pointer values.

This can create ownership problems.

We will study this deeply in Stage III.

## 11.4 Copy Construction vs Assignment

These are different operations.

### Copy Construction

```cpp
Student s2 = s1;
```

A new object is being initialised from an existing object.

### Copy Assignment

```cpp
s2 = s1;
```

An already existing object is being assigned from another object.

The language invokes different special member operations.

---

# 12. Move Construction in C++ 🚀

## 12.1 What Is Move Construction?

Move construction initialises a new object using resources from another object, usually allowing resource ownership to be transferred instead of performing an expensive deep copy.

Typical form:

```cpp
ClassName(ClassName&& other);
```

The `&&` denotes an rvalue reference in this context.

## 12.2 Simple Example

```cpp
#include <iostream>
#include <string>
#include <utility>
using namespace std;

class Student {
public:
    string name;

    Student(string n) : name(std::move(n)) {
    }
};

int main() {
    Student s1("Aman");

    Student s2(std::move(s1));

    cout << s2.name << endl;
}
```

This example allows the `std::string` member to use move construction.

The class itself has an implicitly generated move constructor only if the applicable C++ rules permit it.

## 12.3 Copy vs Move

| Copy Construction | Move Construction |
|---|---|
| Initialises from another object by copying | Initialises using resources from another object |
| Source normally retains its original value | Source remains valid but may have a changed state |
| May involve resource duplication | May avoid expensive resource duplication |
| Uses copy-construction semantics | Uses move-construction semantics |

### Important Rule

`std::move` does not itself move resources.

It converts an expression into an rvalue expression that can enable move operations.

The actual movement depends on the selected constructor or operation.

We will explore ownership and move semantics in Stage III.

---

# 13. Constructors and Object Creation in Python 🐍

Python uses a different object creation model.

Two important methods are:

- `__new__()`
- `__init__()`

## 13.1 Understanding `__init__()`

Example:

```python
class Student:
    def __init__(self, name, age):
        self.name = name
        self.age = age
```

Create an instance:

```python
s1 = Student("Aman", 20)
```

The `__init__()` method initialises the newly created instance.

Important: `__init__()` is technically an initialisation method, not the method that creates the instance.

## 13.2 Understanding `__new__()`

`__new__()` is responsible for creating and returning a new instance.

Example:

```python
class Student:
    def __new__(cls, *args, **kwargs):
        print("Creating instance")
        return super().__new__(cls)

    def __init__(self, name):
        print("Initialising instance")
        self.name = name
```

Now:

```python
s1 = Student("Aman")
```

Conceptual output:

```text
Creating instance
Initialising instance
```

### Visualisation

```text
              Student("Aman")
                    |
                    v
                 __new__()
                    |
                    v
              CREATE INSTANCE
                    |
                    v
                 __init__()
                    |
                    v
             INITIALISE INSTANCE
                    |
                    v
                 READY
```

## 13.3 Default Parameters

Python can support optional construction arguments using default parameter values.

```python
class Student:
    def __init__(self, name="Unknown", age=0):
        self.name = name
        self.age = age
```

Create:

```python
s1 = Student()
s2 = Student("Aman", 20)
```

This is not constructor overloading in the same way as C++ or Java.

Python has one `__init__` method per class definition, but flexible argument handling can provide multiple construction forms.

## 13.4 Class Methods as Alternative Constructors

Python commonly uses class methods as named alternative constructors.

```python
class Student:
    def __init__(self, name, age):
        self.name = name
        self.age = age

    @classmethod
    def from_string(cls, data):
        name, age = data.split(",")
        return cls(name, int(age))
```

Usage:

```python
s1 = Student.from_string("Aman,20")
```

This makes the construction intention clear.

---

# 14. Constructors in Java ☕

Java constructors are special declarations that initialise newly created objects.

Example:

```java
class Student {
    String name;
    int age;

    Student(String name, int age) {
        this.name = name;
        this.age = age;
    }
}
```

Create:

```java
Student s1 = new Student("Aman", 20);
```

## 14.1 Default Constructor Rule

If a class declares no constructor, Java generally provides an implicit default constructor.

However, if you declare your own constructor, Java does not automatically provide an additional no-argument constructor.

Example:

```java
class Student {
    Student(String name) {
    }
}
```

Now:

```java
Student s1 = new Student();
```

will fail to compile because no no-argument constructor exists.

## 14.2 Constructor Overloading

```java
class Student {
    String name;
    int age;

    Student() {
        this("Unknown", 0);
    }

    Student(String name, int age) {
        this.name = name;
        this.age = age;
    }
}
```

## 14.3 Important Java Concept

Java constructors do not have a return type.

Even writing `void` before the constructor name would turn it into an ordinary method rather than a constructor.

---

# 15. Constructors in C# and TypeScript

## 15.1 C#

```csharp
class Student {
    public string Name;
    public int Age;

    public Student(string name, int age) {
        Name = name;
        Age = age;
    }
}
```

Usage:

```csharp
Student s1 = new Student("Aman", 20);
```

C# also supports constructor initialisers and other construction features.

## 15.2 TypeScript

```typescript
class Student {
    name: string;
    age: number;

    constructor(name: string, age: number) {
        this.name = name;
        this.age = age;
    }
}
```

Usage:

```typescript
const s1 = new Student("Aman", 20);
```

TypeScript's constructor syntax is based on JavaScript's class model, with static type checking added.

## 15.3 Parameter Properties in TypeScript

TypeScript provides a concise feature:

```typescript
class Student {
    constructor(
        public name: string,
        public age: number
    ) {}
}
```

The parameter properties declare and initialise corresponding class properties.

This is a TypeScript feature and is not identical to ordinary JavaScript constructor syntax.

---

# 16. Constructors in Kotlin

Kotlin supports primary and secondary constructors.

## 16.1 Primary Constructor

```kotlin
class Student(
    val name: String,
    val age: Int
)
```

This defines a primary constructor.

Create:

```kotlin
val s1 = Student("Aman", 20)
```

## 16.2 Secondary Constructor

```kotlin
class Student(
    val name: String,
    val age: Int
) {
    constructor() : this("Unknown", 0)
}
```

## 16.3 Initialisation Block

Kotlin provides `init` blocks.

```kotlin
class Student(
    val name: String,
    val age: Int
) {
    init {
        require(age >= 0) {
            "Age cannot be negative"
        }
    }
}
```

The `init` block executes as part of primary-constructor initialisation.

---

# 17. Initialisers in Swift 🍎

Swift uses initialisers rather than conventional constructor syntax.

## 17.1 Designated Initialiser

```swift
class Student {
    let name: String
    let age: Int

    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
}
```

Create:

```swift
let s1 = Student(name: "Aman", age: 20)
```

## 17.2 Convenience Initialiser

Swift supports convenience initialisers for alternative construction paths.

```swift
class Student {
    let name: String
    let age: Int

    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }

    convenience init() {
        self.init(name: "Unknown", age: 0)
    }
}
```

A convenience initialiser delegates to another initialiser in the same class.

## 17.3 Failable Initialisers

Swift supports failable initialisers that can return `nil` when initialisation fails.

```swift
struct Student {
    let age: Int

    init?(age: Int) {
        guard age >= 0 else {
            return nil
        }

        self.age = age
    }
}
```

Usage:

```swift
let student = Student(age: 20)
```

A negative age would result in failed initialisation.

This is useful when a value cannot be constructed from invalid input.

---

# 18. Object Creation in Go

Go does not use conventional class constructors.

Instead, developers commonly use:

- Composite literals.
- Constructor functions.
- Factory functions.

Example:

```go
package main

import "fmt"

type Student struct {
    Name string
    Age  int
}

func NewStudent(name string, age int) *Student {
    return &Student{
        Name: name,
        Age:  age,
    }
}

func main() {
    s1 := NewStudent("Aman", 20)

    fmt.Println(s1.Name)
}
```

## 18.1 Why `NewStudent()`?

The function is a conventional constructor-style function.

It allows the package to:

- Validate input.
- Apply defaults.
- Create internal structures.
- Return an appropriately initialised value.

Go does not require constructor functions to use the `New` prefix, but it is a common convention.

---

# 19. Object Creation in Rust 🦀

Rust does not have conventional constructors.

It commonly uses associated functions to construct values.

## 19.1 Basic Construction

```rust
struct Student {
    name: String,
    age: u32,
}

fn main() {
    let s1 = Student {
        name: String::from("Aman"),
        age: 20,
    };
}
```

This uses a struct expression.

## 19.2 Associated Constructor Function

```rust
struct Student {
    name: String,
    age: u32,
}

impl Student {
    fn new(name: String, age: u32) -> Self {
        Self {
            name,
            age,
        }
    }
}

fn main() {
    let s1 = Student::new(
        String::from("Aman"),
        20
    );
}
```

`new()` is an ordinary associated function by convention.

It is not a special constructor keyword.

## 19.3 Validation During Construction

```rust
struct Student {
    name: String,
    age: u32,
}

impl Student {
    fn new(name: String, age: u32) -> Result<Self, String> {
        if name.trim().is_empty() {
            return Err(String::from("Name cannot be empty"));
        }

        Ok(Self {
            name,
            age,
        })
    }
}
```

The function returns:

- `Ok(Student)` for successful construction.
- `Err(...)` for invalid input.

This is a useful way to express construction failure.

---

# 20. Construction Mechanisms Across Languages 🌐

| Language | Construction Mechanism | Important Features |
|---|---|---|
| C++ | Constructors | Overloading, initialiser lists, copy and move construction |
| Java | Constructors | Overloading and constructor chaining |
| Python | `__new__()` and `__init__()` | Flexible arguments and class methods |
| C# | Constructors | Overloading, constructor initialisers |
| JavaScript | `constructor()` | Class-based syntax over prototype model |
| TypeScript | `constructor()` | Type annotations and parameter properties |
| Kotlin | Primary and secondary constructors | `init` blocks and delegation |
| Swift | Initialisers | Designated, convenience and failable initialisers |
| Go | Constructor-style functions | Composite literals and validation |
| Rust | Struct expressions and associated functions | Ownership-aware construction and `Result` |

### Important Engineering Lesson

A programming language may have a constructor keyword, a special constructor mechanism or no conventional constructor at all.

The engineering objective remains similar:

**Create values or objects with the state and resources required for correct operation.**

---

# 21. Factory Functions and Alternative Object Creation 🏭

## 21.1 What Is a Factory Function?

A factory function is an operation that creates and returns an object or value.

It separates the caller from the exact construction details.

Imagine ordering a phone online.

You request a particular phone configuration.

The manufacturing system handles the construction details.

Similarly, a factory function can create an object based on supplied requirements.

## 21.2 C++ Example

```cpp
#include <memory>
#include <string>
using namespace std;

class Student {
public:
    string name;

    explicit Student(string n)
        : name(std::move(n)) {
    }
};

unique_ptr<Student> createStudent(string name) {
    return make_unique<Student>(std::move(name));
}
```

Usage:

```cpp
auto s1 = createStudent("Aman");
```

The factory function creates and returns a managed object.

## 21.3 Python Example

```python
class Student:
    def __init__(self, name):
        self.name = name

def create_student(name):
    return Student(name)

s1 = create_student("Aman")
```

## 21.4 Why Use Factories?

Factory functions can:

- Hide complicated construction logic.
- Apply validation.
- Select an appropriate implementation.
- Provide meaningful creation names.
- Centralise configuration.
- Return error information when creation fails.

## 21.5 Factory vs Constructor

| Constructor | Factory Function |
|---|---|
| Part of the language's construction mechanism | Ordinary function or method |
| Initialises an instance during construction | Creates or returns an object/value |
| Usually has language-defined rules | Can contain arbitrary selection and validation logic |
| May have restricted return behaviour | Can return different types or results depending on language |

A factory may internally invoke constructors or other creation mechanisms.

---

# 22. Valid and Invalid Object States 🔐

A well-designed component should establish a valid state before it is used.

Consider:

```text
STUDENT
  |
  +-- Name
  +-- Roll Number
  +-- Age
```

Possible validation rules:

```text
Name must not be empty.
Roll number must be valid.
Age must follow the application's rules.
```

These rules depend on the actual domain.

## 22.1 Poor Initialisation

```cpp
class Student {
public:
    string name;
    int age;
};
```

Nothing in this class prevents an empty name or invalid age.

## 22.2 Improved Initialisation

```cpp
#include <stdexcept>
#include <string>
using namespace std;

class Student {
private:
    string name;
    int age;

public:
    Student(string n, int a)
        : name(std::move(n)), age(a) {

        if (name.empty()) {
            throw invalid_argument("Name cannot be empty");
        }

        if (age < 0 || age > 120) {
            throw invalid_argument("Invalid age");
        }
    }
};
```

The constructor validates the initial state.

## 22.3 Construction Pipeline

```text
               INPUT DATA
                   |
                   v
             CONSTRUCTION
                   |
                   v
               VALIDATION
                   |
             +-----+-----+
             |           |
             v           v
          VALID        INVALID
             |           |
             v           v
          CREATE       REJECT
          OBJECT       CREATION
             |
             v
         VALID STATE
```

This is an example of validating construction inputs.

---

# 23. Construction Order and Lifecycle Preview 🔬

Object construction can involve several steps.

In C++, a simplified construction order for a derived object is:

1. Virtual base classes, where applicable.
2. Direct base classes.
3. Non-static data members in declaration order.
4. Constructor body.

This matters because members may depend on other members.

Example:

```cpp
class Example {
    int first;
    int second;

public:
    Example()
        : first(10),
          second(first + 5) {
    }
};
```

Here, `first` is initialised before `second` because of declaration order.

The value of `second` becomes `15`.

### Why This Matters

Incorrect assumptions about initialisation order can produce bugs.

We will study object destruction, resource management and lifetime more deeply in Module 10 and Stage III.

---

# 24. Practical Coding Laboratory 🧪

## Lab 01 — First Constructor

**Objective:** Create a Student class using a constructor.

Requirements:

- Name.
- Roll number.
- Age.
- Display method.

Expected conceptual output:

```text
Student Created

Name: Aman
Roll Number: 101
Age: 20
```

Implement in C++ and Java.

## Lab 02 — Constructor Overloading

Create a class called `Book`.

Support:

1. Default construction.
2. Construction using title.
3. Construction using title and author.

Explain which constructor is selected in each case.

## Lab 03 — Constructor Delegation

Create a Student class with:

- Default constructor.
- Parameterised constructor.

Make the default constructor delegate to the parameterised constructor.

Implement in C++ and Java.

## Lab 04 — Initialiser List

Create a C++ class containing:

- A `const` member.
- A reference member.
- A string member.

Initialise all of them correctly through a member initialiser list.

Explain why assigning them later in the constructor body is not equivalent.

## Lab 05 — Python Object Creation

Implement a Python class containing:

- `__new__()`.
- `__init__()`.

Print a message from each method.

Observe their execution order.

## Lab 06 — Factory Function

Create a factory function that creates a Student object after validating its input.

Implement in:

- Python.
- Go.
- Rust.

Document how each language communicates construction failure.

---

# 25. Problem-Solving and Optimisation 🧠

## Problem 01 — Incomplete Initialisation

Consider:

```cpp
class Employee {
public:
    string name;
    int salary;
};
```

Question:

What can go wrong?

**Answer:**

The object may begin with incomplete or unsuitable information.

A better design defines the required initialisation mechanism and validates important inputs.

## Problem 02 — Constructor Duplication

Consider two constructors that contain nearly identical initialisation code.

What should you do?

**Answer:**

Consider constructor delegation where supported.

This reduces duplicated logic and keeps construction behaviour consistent.

## Problem 03 — Too Many Constructor Parameters

Imagine:

```cpp
Employee(
    "Aman",
    101,
    "CSE",
    "Developer",
    50000,
    "India",
    "Active"
);
```

The caller may struggle to remember the meaning and order of parameters.

Possible improvements include:

- Named arguments where supported.
- Configuration objects.
- Builder patterns for genuinely complex construction.
- Factory functions.
- Smaller and more meaningful constructors.

Do not introduce complicated patterns when a simple constructor is sufficient.

## Problem 04 — Invalid Construction

Imagine:

```cpp
Student("", -20);
```

Should the application create this object?

Not if the domain requires a non-empty name and non-negative age.

Validation should happen at an appropriate construction or input boundary.

---

# 26. Requirements and Design Exercise 🏗️

## Project: University Student Initialisation Component

### Scenario

A university wants a reliable component for creating student records.

### Functional Requirements

- Create student objects.
- Store name.
- Store registration number.
- Store department.
- Validate required information.
- Support alternative creation forms where appropriate.

### Non-functional Requirements

- Clear construction API.
- Reliable initial state.
- Maintainable implementation.
- Appropriate error handling.
- Language-specific best practices.
- Automated tests.

### Design Sketch

```text
              STUDENT CREATION
                     |
             +-------+-------+
             |               |
             v               v
        USER INPUT       DEFAULT DATA
             |               |
             v               v
       PARAMETERISED     DEFAULT
        CONSTRUCTION   CONSTRUCTION
             |               |
             +-------+-------+
                     |
                     v
                 VALIDATION
                     |
              +------+------+
              |             |
              v             v
            VALID        INVALID
              |             |
              v             v
          STUDENT         REJECT
           OBJECT
```

### Design Questions

1. Which information is mandatory?
2. Which information can have defaults?
3. Should the constructor accept invalid data?
4. Should construction fail with an exception or an error result?
5. Would a factory function improve the interface?
6. Should the class support multiple construction forms?

Document your decisions.

---

# 27. Professional Software Development Workflow 💼

## 27.1 Internship-Style Task

**Task ID:** `STAGE-II-M09-A01`

**Task Title:** Develop a Reliable Student Creation Component.

### Task Description

Develop a component that creates student objects with valid initial information.

### Required Implementation

- Define a Student type.
- Implement appropriate construction mechanisms.
- Validate required input.
- Establish a valid initial state.
- Support multiple creation forms where justified.
- Write tests.
- Document construction behaviour.

## 27.2 Expected Project Structure

```text
student-creation-component/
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
    ├── CONSTRUCTION_DESIGN.md
    └── API_SPECIFICATION.md
```

## 27.3 Professional Workflow

```text
             RECEIVE REQUIREMENT
                     |
                     v
              IDENTIFY REQUIRED
                INFORMATION
                     |
                     v
              DESIGN CONSTRUCTION
                  INTERFACE
                     |
                     v
              DEFINE VALIDATION
                    RULES
                     |
                     v
               IMPLEMENT TYPE
                     |
                     v
              TEST CONSTRUCTION
                     |
                     v
              REVIEW ERROR CASES
                     |
                     v
               DOCUMENT DESIGN
                     |
                     v
               DELIVER FEATURE
```

## 27.4 Git Practice

Suggested commands:

```bash
git switch -c feature/student-construction

git add .

git commit -m "feat: add student construction logic"

git push -u origin feature/student-construction
```

Suggested pull request content:

- Which construction mechanisms were implemented?
- What information is mandatory?
- Which validation rules exist?
- How are construction failures handled?
- Which tests verify initialisation?

---

# 28. Testing and Quality Assurance 🧪

Object creation must be tested just like any other software behaviour.

## 28.1 Test Cases

| Test | Input | Expected Result |
|---|---|---|
| Default construction | No arguments | Valid default state |
| Valid parameterised construction | Valid values | Object created |
| Empty name | Empty string | Rejected if name is mandatory |
| Negative age | -10 | Rejected |
| Boundary age | 0 | Follows domain rules |
| Multiple instances | Different inputs | Independent object state |
| Constructor delegation | Default constructor | Correct delegated initialisation |
| Factory function | Valid input | Correct object/value returned |

## 28.2 Python Testing Example

```python
class Student:
    def __init__(self, name, age):
        if not name.strip():
            raise ValueError("Name cannot be empty")

        if age < 0 or age > 120:
            raise ValueError("Invalid age")

        self.name = name
        self.age = age


s1 = Student("Aman", 20)

assert s1.name == "Aman"
assert s1.age == 20

try:
    Student("", 20)
except ValueError:
    print("Empty name rejected")

try:
    Student("Rahul", -5)
except ValueError:
    print("Invalid age rejected")
```

Expected output:

```text
Empty name rejected
Invalid age rejected
```

## 28.3 Quality Checklist

- [ ] Required members are initialised.
- [ ] No invalid initial state is accepted.
- [ ] Constructor responsibilities are clear.
- [ ] Initialiser lists are used appropriately in C++.
- [ ] Constructor delegation avoids unnecessary duplication.
- [ ] Factory functions are used only when justified.
- [ ] Construction failures are handled correctly.
- [ ] Tests cover normal and invalid input.
- [ ] Documentation explains construction requirements.

---

# 29. Debugging and Code Review 🔧

Consider:

```cpp
class Student {
public:
    string name;
    int age;

    Student(string n, int a) {
        name = n;
        age = a;
    }
};
```

### Review Finding 1

The class does not validate the supplied information.

### Review Finding 2

It assigns members in the constructor body rather than directly initialising them.

### Review Finding 3

The data is public and can be modified without restrictions after construction.

### Improved Version

```cpp
#include <stdexcept>
#include <string>
using namespace std;

class Student {
private:
    string name;
    int age;

public:
    Student(string n, int a)
        : name(std::move(n)), age(a) {

        if (name.empty()) {
            throw invalid_argument("Name cannot be empty");
        }

        if (age < 0 || age > 120) {
            throw invalid_argument("Invalid age");
        }
    }

    string getName() const {
        return name;
    }

    int getAge() const {
        return age;
    }
};
```

This version:

- Protects internal data.
- Uses member initialisation.
- Validates input.
- Exposes controlled read operations.

### Code Review Questions

1. Are required members initialised?
2. Are construction parameters meaningful?
3. Are invalid values rejected?
4. Is constructor delegation appropriate?
5. Is the public API understandable?
6. Are exceptions or error results used consistently?
7. Does the implementation follow language conventions?

---

# 30. Industry Applications 🌐

## 30.1 Android Engineering

Android applications initialise objects such as:

- ViewModels.
- Repositories.
- Data models.
- Services.
- Application-specific components.

Kotlin's constructors, properties and `init` blocks are particularly useful.

## 30.2 Systems Programming

C++ and Rust developers must carefully consider:

- Object construction.
- Resource acquisition.
- Ownership.
- Error handling.
- Object lifetime.

Construction and destruction are particularly important for resource-safe systems.

## 30.3 AI Engineering

An AI model may require:

- Model configuration.
- Tokenizer settings.
- Weight information.
- Device selection.
- Runtime configuration.

A well-designed creation API can validate these settings before the model becomes usable.

## 30.4 Database Applications

A database connection object may require:

- Connection configuration.
- Authentication information.
- Connection options.
- Resource allocation.

Construction should handle configuration failures appropriately.

## 30.5 Game Development

A player object may require:

- Initial position.
- Health.
- Equipment.
- Player identifier.
- Game state.

A valid initial state is necessary before gameplay begins.

---

# 31. Internship-Style Assignment 🎓

## Assignment ID: STAGE-II-M09-A01

### Title: Multi-Language Student Object Factory

### Objective

Develop a reliable student creation component.

### Minimum Requirements

1. Implement a Student class or equivalent type.
2. Implement default construction where appropriate.
3. Implement parameterised construction.
4. Add input validation.
5. Support alternative construction where justified.
6. Demonstrate multiple object creation.
7. Document construction behaviour.
8. Write automated tests.

### Required Languages

**Implementation A:** C++.

Demonstrate:

- Default constructor.
- Parameterised constructor.
- Constructor overloading.
- Member initialiser list.

**Implementation B:** Python.

Demonstrate:

- `__new__()`.
- `__init__()`.
- Default arguments.
- Class method as an alternative constructor.

**Implementation C:** Choose one:

- Java.
- C#.
- Kotlin.
- TypeScript.
- Rust.
- Go.

Explain the chosen language's construction model.

### Documentation

Create:

```text
CONSTRUCTION_COMPARISON.md
```

Include:

1. Object creation mechanism.
2. Constructor or equivalent syntax.
3. Default initialisation.
4. Parameterised construction.
5. Validation.
6. Error handling.
7. Language-specific differences.

### Assessment

| Category | Marks |
|---|---:|
| Construction Fundamentals | 15 |
| Constructor Implementation | 20 |
| Initialisation Correctness | 20 |
| Input Validation | 15 |
| Multi-Language Comparison | 10 |
| Testing | 10 |
| Documentation | 10 |
| **Total** | **100** |

---

# 32. Engineering Challenge 🚀

## Challenge: Multi-Language University Object Factory

Design a component that creates:

- Students.
- Teachers.
- Courses.
- Departments.

### Requirements

- Define required construction information.
- Implement appropriate initialisation.
- Validate important inputs.
- Provide alternative construction mechanisms where justified.
- Handle construction failures.
- Test each component.
- Compare at least two language implementations.

### Advanced Challenge

Create a factory that can construct different supported university entities based on a requested entity type.

For example:

```text
createEntity("student", data)
createEntity("teacher", data)
createEntity("course", data)
```

Choose an implementation appropriate to the language.

In statically typed languages, avoid sacrificing type safety just to imitate a dynamically typed factory.

---

# 33. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Understanding

1. Define a constructor.
2. Explain object initialisation.
3. Differentiate object creation and initialisation.
4. What is a default constructor?
5. What is a parameterised constructor?
6. What is constructor overloading?
7. What is constructor delegation?
8. What is a copy constructor?
9. What is move construction?
10. What is a factory function?

### T2 — Programming

1. Create a Student class with a default constructor.
2. Create a parameterised constructor.
3. Implement constructor overloading.
4. Implement constructor delegation.
5. Implement a member initialiser list.
6. Implement a Python class using `__new__()` and `__init__()`.

### T3 — Language Comparison

1. Explain Java constructor rules.
2. Explain Python object creation.
3. Explain Kotlin primary constructors.
4. Explain Swift failable initialisers.
5. Explain Go constructor-style functions.
6. Explain Rust associated construction functions.

### T4 — Engineering Reasoning

1. Why is direct member initialisation useful in C++?
2. Why should invalid objects be rejected during construction?
3. Why might a factory function be preferable to a public constructor?
4. What is the difference between copy construction and copy assignment?
5. Does `std::move` itself move an object?

## Professional Assessment

### P1 — Requirement Analysis

Identify mandatory and optional construction information.

### P2 — Interface Design

Design a clear construction API.

### P3 — Implementation

Implement appropriate construction mechanisms.

### P4 — Testing

Verify valid and invalid creation attempts.

### P5 — Documentation

Explain the construction contract and error behaviour.

---

# 34. Mastery and Progress Tracker 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Object Creation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Object Initialisation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Default Constructors | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Parameterised Constructors | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Constructor Overloading | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Constructor Delegation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| C++ Initialiser Lists | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Copy Construction | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Move Construction | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Factory Functions | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multi-Language Construction | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Professional Delivery | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery Levels

- L0 — Not Started.
- L1 — Concepts Understood.
- L2 — Implementation Completed.
- L3 — Standard Problems Solved.
- L4 — Unfamiliar Problems Solved.
- L5 — Advanced Mastery Demonstrated.

---

# 35. Completion Criteria and Next Steps 🏁

Before moving to Module 10, verify the following.

## Technical Completion

- [ ] Explain object creation and initialisation.
- [ ] Understand constructors.
- [ ] Implement default constructors.
- [ ] Implement parameterised constructors.
- [ ] Understand constructor overloading.
- [ ] Understand constructor delegation.
- [ ] Use C++ member initialiser lists correctly.
- [ ] Understand C++ copy construction.
- [ ] Understand C++ move construction.
- [ ] Understand Python `__new__()` and `__init__()`.
- [ ] Understand Java constructor rules.
- [ ] Understand Kotlin primary and secondary constructors.
- [ ] Understand Swift initialisers.
- [ ] Understand Go constructor functions.
- [ ] Understand Rust associated construction functions.
- [ ] Implement factory functions.
- [ ] Validate object construction.
- [ ] Write construction tests.

## Professional Completion

- [ ] Identify required construction information.
- [ ] Design a clear construction interface.
- [ ] Define validation rules.
- [ ] Handle construction failures.
- [ ] Document creation behaviour.
- [ ] Compare language-specific implementations.
- [ ] Use Git and GitHub.
- [ ] Complete the internship assignment.
- [ ] Explain construction decisions during code review.

---

# 36. Final Mental Model 🧠

Let's compress everything into one picture.

```text
                 SOFTWARE REQUIREMENT
                          |
                          v
                  OBJECT TYPE DESIGN
                          |
                          v
                   CREATION REQUEST
                          |
                          v
                CONSTRUCTION MECHANISM
                          |
               +----------+----------+
               |                     |
               v                     v
          PARAMETERS             DEFAULTS
               |                     |
               +----------+----------+
                          |
                          v
                     INITIALISATION
                          |
                          v
                      VALIDATION
                          |
                    +-----+-----+
                    |           |
                    v           v
                 VALID       INVALID
                    |           |
                    v           v
              OBJECT READY    REJECTED
                    |
                    v
               USABLE OBJECT
```

Remember these central ideas:

1. Object creation establishes an object or value.
2. Initialisation establishes its starting state.
3. Constructors provide language-specific mechanisms for initialisation.
4. Constructor overloading supports different creation forms where available.
5. Constructor delegation helps reuse construction logic.
6. Copy and move construction are important C++ mechanisms.
7. Factory functions provide alternative creation interfaces.
8. Validation helps prevent invalid initial states.

**The engineering principle:** An object should not merely exist; it should be properly prepared for the responsibilities it is designed to perform. 🛡️

---

# 37. Module 09 Final Status

| Component | Status |
|---|---|
| Module Introduction | Documented |
| Object Creation | Documented |
| Object Initialisation | Documented |
| Default Constructors | Documented |
| Parameterised Constructors | Documented |
| Constructor Overloading | Documented |
| Constructor Delegation | Documented |
| C++ Initialiser Lists | Documented |
| Copy Construction | Documented |
| Move Construction | Documented |
| Python Object Creation | Documented |
| Java and C# Constructors | Documented |
| Kotlin and Swift Initialisers | Documented |
| Go and Rust Construction | Documented |
| Factory Functions | Documented |
| Construction Validation | Documented |
| Practical Laboratories | Defined |
| Professional Workflow | Defined |
| Testing and QA | Defined |
| Internship Assignment | Defined |
| Engineering Challenge | Defined |
| Assessment Framework | Defined |
| Mastery Tracker | Defined |

**Next Module: Module 10 — Destructors, Finalisation and Object Lifetime.**

In Module 10, we'll explore what happens after an object has been created: how long it exists, how resources are released, how destructors work, and how different programming languages manage object lifetime. ♻️
