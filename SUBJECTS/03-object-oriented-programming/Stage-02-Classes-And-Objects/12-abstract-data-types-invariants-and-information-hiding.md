# Module 12 — Abstract Data Types, Invariants and Information Hiding

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage II:** Classes and Objects  
> **Module:** 12 of 48  
> **Technical Focus:** Abstract Data Types, Data Abstraction, Invariants, Information Hiding and Representation Independence  
> **Professional Focus:** API Design, Software Contracts, Encapsulation and Maintainable Software Architecture  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development

---

# 1. Module Introduction 🎯

## 1.1 Welcome to Module 12!

Imagine you use an ATM to withdraw ₹1,000. 🏧

You perform these actions:

1. Insert your card.
2. Enter your PIN.
3. Select withdrawal.
4. Enter ₹1,000.
5. Receive your money.

But have you ever wondered what happens internally?

- How does the ATM communicate with the bank?
- How does it check your balance?
- How does it verify your PIN?
- How does it update the account?
- How does it communicate with the cash dispenser?

You don't need to understand all those internal operations to withdraw money.

You only need to understand the ATM's interface.

This is an important software engineering idea.

**Users should interact with a system through a well-defined interface without depending on unnecessary internal implementation details.**

Let's translate that into programming.

Suppose we have a `BankAccount` class.

```cpp
class BankAccount {
public:
    void deposit(double amount);
    void withdraw(double amount);
    double getBalance() const;

private:
    double balance;
};
```

The user of this class can:

- Deposit money.
- Withdraw money.
- Check the balance.

But cannot directly modify `balance`.

Why?

Because the class protects its internal state.

This module explains how to design such systems correctly.

## 1.2 The Central Idea

Think of a software object as a machine.

```text
                  USER
                    |
                    v
           +------------------+
           |                  |
           |   PUBLIC API     |
           |                  |
           | deposit()        |
           | withdraw()       |
           | getBalance()     |
           |                  |
           +------------------+
                    |
                    v
           +------------------+
           |                  |
           | INTERNAL LOGIC   |
           |                  |
           | Balance          |
           | Validation       |
           | Calculations     |
           | Storage          |
           |                  |
           +------------------+
                    |
                    v
             INTERNAL STATE
```

The user interacts with the public interface.

The internal implementation remains protected.

## 1.3 Learning Objectives

By the end of this module, you should be able to:

1. Define an Abstract Data Type.
2. Understand abstraction.
3. Differentiate abstraction and encapsulation.
4. Understand information hiding.
5. Understand representation independence.
6. Understand class invariants.
7. Understand object invariants.
8. Understand preconditions and postconditions.
9. Understand design by contract.
10. Understand public interfaces.
11. Understand implementation details.
12. Understand interface-based programming.
13. Understand ADTs across programming languages.
14. Design safe classes.
15. Protect object state.
16. Identify invalid object states.
17. Understand representation exposure.
18. Design maintainable APIs.
19. Write tests for invariants and contracts.
20. Apply these concepts in professional software projects.

---

# 2. Prerequisites and Knowledge Connections 🧩

This module combines several concepts from previous modules.

| Previous Module | Connection |
|---|---|
| Module 07 — Classes and Objects | Objects encapsulate state and behaviour |
| Module 08 — Encapsulation | Control access to internal data |
| Module 09 — Constructors | Establish valid initial state |
| Module 10 — Object Lifetime | Understand how long objects and resources exist |
| Module 11 — Static and Instance Members | Understand ownership of object-level and shared state |

### Quick Revision

Consider:

```cpp
class Student {
private:
    string name;

public:
    void setName(string n) {
        name = n;
    }
};
```

The `name` variable is private.

External code cannot directly access it through ordinary member access.

But this is only the beginning.

The bigger question is:

**How do we design the class so that its internal state always remains valid?**

That is where ADTs, invariants and information hiding become important.

---

# 3. Real-World Problem: The Dangerous Bank Account 💳

Imagine a banking application with this class:

```cpp
class BankAccount {
public:
    double balance;
};
```

Usage:

```cpp
BankAccount account;

account.balance = 5000;
account.balance = -90000;
account.balance = 999999999;
```

What is wrong?

The class allows external code to assign arbitrary values.

It does not protect the account from invalid state.

A bank account should have rules.

For example:

- The balance should not become negative if the account does not support overdrafts.
- Deposits should use valid positive amounts.
- Withdrawals should not exceed the available balance.
- Financial operations should be validated.

The class should protect these rules.

A better design:

```cpp
class BankAccount {
private:
    double balance = 0;

public:
    bool deposit(double amount);
    bool withdraw(double amount);
    double getBalance() const;
};
```

Now external code interacts through controlled operations.

### Visualisation: The Security Gate 🚧

```text
       EXTERNAL PROGRAM
               |
               v
       +---------------+
       | PUBLIC METHODS|
       +---------------+
               |
               v
       +---------------+
       | VALIDATION    |
       +---------------+
               |
         +-----+-----+
         |           |
         v           v
       VALID       INVALID
         |           |
         v           v
      UPDATE      REJECT
      STATE       REQUEST
```

This is a basic example of information hiding and invariant protection.

---

# 4. What Is an Abstract Data Type (ADT)? 🧠

## 4.1 First Understand the Word Abstract

Imagine you use a television remote. 📺

You press:

- Power.
- Volume up.
- Volume down.
- Channel up.

You don't need to know the internal circuit design.

You only need to understand what each button does.

This is abstraction.

In programming, abstraction means focusing on essential behaviour while hiding unnecessary implementation details.

## 4.2 Definition of an Abstract Data Type

An Abstract Data Type (ADT) is a mathematical or conceptual model of a data structure defined by:

- The values it can represent.
- The operations supported on those values.
- The behaviour and rules of those operations.

It describes **what a data type does**, not necessarily how it is implemented.

For example, a Stack ADT provides operations such as:

- `push()`
- `pop()`
- `top()` or `peek()`
- `isEmpty()`

The stack can be implemented using:

- An array.
- A linked list.
- A dynamic array.
- Another suitable storage mechanism.

The ADT describes the behaviour independently of the implementation.

## 4.3 Stack ADT Visualisation

Imagine a stack of plates. 🍽️

```text
             PUSH
               |
               v
          +---------+
          |  Plate  |  ← TOP
          +---------+
          |  Plate  |
          +---------+
          |  Plate  |
          +---------+
          |  Plate  |
          +---------+
```

The last plate placed on the stack is removed first.

This is called:

**LIFO — Last In, First Out.**

The Stack ADT defines this behaviour.

It does not require a particular storage implementation.

## 4.4 ADT vs Data Structure

These concepts are related but different.

| Abstract Data Type | Data Structure |
|---|---|
| Describes behaviour and operations | Describes a concrete organisation of data |
| Defines what operations mean | Defines how data is stored and manipulated |
| Independent of a particular implementation | Has an actual implementation |
| Example: Stack ADT | Example: Array-based Stack |

### Example

Stack ADT:

```text
push(x)
pop()
peek()
isEmpty()
```

Possible implementation A:

```text
ARRAY
[10, 20, 30]
```

Possible implementation B:

```text
LINKED LIST

30 → 20 → 10 → NULL
```

Both can implement the same Stack ADT.

## 4.5 Another Example: Queue ADT

A queue follows:

**FIFO — First In, First Out.**

Example: people standing in a ticket queue. 🎟️

```text
ENQUEUE
   |
   v

FRONT                         REAR
  |                             |
  v                             v
[10] → [20] → [30] → [40]

  |
  v
DEQUEUE
```

The Queue ADT defines:

- `enqueue()`
- `dequeue()`
- `front()`
- `isEmpty()`

Its implementation may use an array, linked list or circular buffer.

## 4.6 Other Common ADTs

| ADT | Common Operations | Typical Application |
|---|---|---|
| Stack | Push, Pop, Peek | Undo, function calls |
| Queue | Enqueue, Dequeue | Scheduling |
| List | Insert, Remove, Get | Collections |
| Set | Add, Remove, Contains | Unique values |
| Map | Put, Get, Remove | Key-value lookup |
| Priority Queue | Insert, Extract Min/Max | Scheduling |
| Deque | Add/remove at both ends | Sliding-window algorithms |

**Important:** An ADT is a behavioural contract, not necessarily an OOP class.

It can be implemented through classes, modules, functions, interfaces or other language constructs.

---

# 5. Abstract Data Types and OOP 🔗

How do ADTs connect to OOP?

A class can provide an implementation of an ADT.

Consider a Stack.

```cpp
class Stack {
public:
    void push(int value);
    void pop();
    int peek() const;
    bool isEmpty() const;

private:
    int data[100];
    int topIndex = -1;
};
```

The public methods define the supported interface.

The private array and index represent one implementation.

The user does not need to know how the elements are stored.

### Architecture

```text
                  STACK ADT
                      |
                      v
              PUBLIC OPERATIONS
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
         PUSH        POP         PEEK
                      |
                      v
              IMPLEMENTATION
                      |
             +--------+--------+
             |                 |
             v                 v
            ARRAY         TOP INDEX
```

A different implementation could replace the array with a linked list without changing the intended Stack ADT behaviour.

That is an important form of implementation independence.

---

# 6. Abstraction vs Encapsulation vs Information Hiding 🔍

These concepts are often confused.

Let's separate them properly.

## 6.1 Abstraction

Abstraction focuses on essential behaviour and hides unnecessary details.

Example:

A user knows that `withdraw(1000)` requests a withdrawal.

The user does not need to know every internal calculation.

## 6.2 Encapsulation

Encapsulation groups related data and behaviour into a unit and controls access to that unit's internal state.

Example:

```cpp
class BankAccount {
private:
    double balance;

public:
    void deposit(double amount);
};
```

The data and operations are organised inside one class.

## 6.3 Information Hiding

Information hiding is a design principle in which implementation decisions are kept behind a stable interface.

The goal is to prevent external code from depending unnecessarily on internal details.

Example:

A bank account may internally store balance as:

```cpp
double balance;
```

A future implementation might store monetary amounts as integer minor units:

```cpp
long long balanceInPaise;
```

External users should not need to change their code if the public interface remains compatible.

## 6.4 Comparison

| Concept | Main Question | Purpose |
|---|---|---|
| Abstraction | What does this system do? | Expose essential behaviour |
| Encapsulation | How are data and behaviour organised and access-controlled? | Maintain controlled access |
| Information Hiding | Which internal decisions should remain hidden? | Reduce dependencies |
| Data Hiding | How is internal data access restricted? | Protect internal representation |

### Visualisation

```text
                   SOFTWARE OBJECT
                          |
             +------------+------------+
             |                         |
             v                         v
         PUBLIC API              IMPLEMENTATION
             |                         |
             v                         v
        ABSTRACTION            INFORMATION HIDING
             |
             v
       CONTROLLED ACCESS
             |
             v
        ENCAPSULATION
```

These concepts complement each other, but they are not interchangeable definitions.

---

# 7. Public Interface vs Internal Implementation 🏛️

## 7.1 What Is a Public Interface?

A public interface is the set of operations or properties that external code is allowed and expected to use.

Example:

```cpp
class BankAccount {
public:
    bool deposit(double amount);
    bool withdraw(double amount);
    double getBalance() const;
};
```

These are public operations.

## 7.2 What Is an Implementation Detail?

An implementation detail is an internal decision about how the class performs its work.

Examples:

- Whether balance is stored as a floating-point number or integer minor units.
- Whether transactions are stored in a vector or another container.
- How validation is organised.
- How internal calculations are performed.

These details should not be exposed unnecessarily.

## 7.3 Visualisation: The Software Iceberg 🧊

```text
                 WHAT USERS SEE
              +-------------------+
              |                   |
              |    PUBLIC API     |
              |                   |
--------------+-------------------+--------------
              |                   |
              | INTERNAL LOGIC    |
              |                   |
              | DATA STORAGE      |
              | VALIDATION        |
              | ALGORITHMS        |
              | ERROR HANDLING    |
              |                   |
              +-------------------+
                 WHAT USERS
                DO NOT NEED TO
                  DEPEND ON
```

The public interface is the visible part.

The implementation is behind it.

## 7.4 Why Does This Matter?

Suppose you have 50 different programs using your `BankAccount` class.

If you expose internal fields directly, changing your implementation may require modifying all 50 programs.

If you provide a stable public interface, you can change the internal representation while preserving the external contract.

This reduces coupling.

---

# 8. Representation Independence 🔄

This is one of the most important advanced concepts in this module.

## 8.1 What Is Representation?

Representation means how information is internally stored.

For example, a Stack ADT can use:

- An array.
- A linked list.
- A dynamic array.

The internal representation changes.

But the external behaviour can remain the same.

## 8.2 Visualisation

```text
                   STACK ADT
                       |
             +---------+---------+
             |                   |
             v                   v
        IMPLEMENTATION A    IMPLEMENTATION B
             |                   |
             v                   v
            ARRAY           LINKED LIST
             |                   |
             +---------+---------+
                       |
                       v
                SAME BEHAVIOUR
                       |
                       v
               push(), pop(), peek()
```

## 8.3 Example: Two Stack Implementations

### Implementation A — Array

```cpp
class Stack {
private:
    int data[100];
    int topIndex = -1;

public:
    void push(int value) {
        if (topIndex < 99) {
            data[++topIndex] = value;
        }
    }

    void pop() {
        if (topIndex >= 0) {
            topIndex--;
        }
    }

    int peek() const {
        if (topIndex >= 0) {
            return data[topIndex];
        }

        return -1;
    }
};
```

### Implementation B — Linked List

```cpp
#include <memory>

class Stack {
private:
    struct Node {
        int value;
        std::unique_ptr<Node> next;

        explicit Node(int v) : value(v) {}
    };

    std::unique_ptr<Node> head;

public:
    void push(int value) {
        auto node = std::make_unique<Node>(value);

        node->next = std::move(head);
        head = std::move(node);
    }

    void pop() {
        if (head) {
            head = std::move(head->next);
        }
    }

    int peek() const {
        if (head) {
            return head->value;
        }

        return -1;
    }
};
```

Both provide the core Stack operations.

However, the implementations differ in:

- Storage.
- Memory allocation.
- Capacity.
- Performance characteristics.
- Error-handling details.

The second implementation also uses RAII through `unique_ptr`.

For a production API, we would normally define explicit empty-stack and capacity behaviour rather than silently returning `-1` or ignoring a full stack.

## 8.4 Why Representation Independence Is Useful

Imagine changing a software component internally without breaking the applications using it.

That is a major engineering advantage.

It helps with:

- Maintenance.
- Performance improvements.
- Refactoring.
- Testing.
- Platform migration.
- Long-term compatibility.

---

# 9. What Is an Invariant? 🛡️

Now we reach another major concept.

## 9.1 Everyday Analogy

Imagine a classroom has a rule:

> The number of students cannot be negative.

This is an invariant-like condition.

An invariant is a condition that must remain true throughout the relevant lifetime or operation boundaries of a system.

In programming, an invariant expresses a rule about valid state.

## 9.2 Class Invariant

A class invariant is a condition that must hold for every valid externally observable state of an object, according to the class's contract.

Example:

A bank account that does not permit overdrafts may require:

```text
balance >= 0
```

This is a class invariant.

## 9.3 Visualisation: The Validity Guard

```text
                OBJECT STATE
                     |
                     v
              CHECK INVARIANT
                     |
              +------+------+
              |             |
              v             v
            VALID         INVALID
              |             |
              v             v
          ACCEPT STATE   REJECT CHANGE
```

## 9.4 Example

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
};
```

The method rejects non-positive deposit amounts.

This helps preserve the account's rules.

However, a production financial system needs stronger monetary representation, overflow handling, transaction consistency and validation than this introductory example.

---

# 10. Object Invariants and Their Lifecycle

An invariant must be maintained across relevant object operations.

Consider:

```cpp
class Rectangle {
private:
    double width;
    double height;
};
```

Suppose the class requires:

```text
width > 0
height > 0
```

These are object validity conditions.

The constructor must establish them.

Every public operation that modifies these values must preserve them.

### Lifecycle

```text
              CONSTRUCTION
                    |
                    v
            ESTABLISH INVARIANT
                    |
                    v
               VALID OBJECT
                    |
                    v
              PUBLIC METHOD
                    |
                    v
             CHECK OPERATION
                    |
              +-----+-----+
              |           |
              v           v
            VALID       INVALID
              |           |
              v           v
          UPDATE       REJECT
              |
              v
          VALID OBJECT
```

## 10.1 Constructor Responsibility

A constructor should establish the object's required initial invariant.

Example:

```cpp
class Rectangle {
private:
    double width;
    double height;

public:
    Rectangle(double w, double h)
        : width(w), height(h) {

        if (w <= 0 || h <= 0) {
            throw std::invalid_argument(
                "Dimensions must be positive"
            );
        }
    }
};
```

## 10.2 Method Responsibility

A method should preserve the invariant.

```cpp
void setWidth(double newWidth) {
    if (newWidth <= 0) {
        throw std::invalid_argument(
            "Width must be positive"
        );
    }

    width = newWidth;
}
```

The object should not enter an invalid state after a successful operation.

## 10.3 Important Nuance

Class invariants are normally expected at public operation boundaries.

An implementation may temporarily use intermediate states internally while executing an operation, provided it restores the required invariant before returning control to external callers and handles failures safely.

---

# 11. Preconditions, Postconditions and Invariants 📜

These are important parts of contract-based programming.

## 11.1 Preconditions

A precondition is something that must be true before an operation is performed.

Example:

For withdrawing money:

```text
amount > 0
```

And, for an account without overdraft:

```text
amount <= balance
```

These are conditions required for a successful withdrawal.

## 11.2 Postconditions

A postcondition describes what must be true after an operation completes successfully.

For withdrawal:

```text
newBalance = oldBalance - amount
```

## 11.3 Invariant

An invariant describes a condition that must remain true across valid object states.

For example:

```text
balance >= 0
```

## 11.4 Complete Example

Consider:

```cpp
bool withdraw(double amount);
```

Contract:

**Preconditions:**

- Amount must be positive.
- Amount must not exceed the available balance.

**Postconditions on success:**

- The balance decreases by the requested amount.
- The resulting balance remains non-negative.

**Invariant:**

- The account balance remains non-negative.

### Visualisation

```text
             OPERATION REQUEST
                     |
                     v
               PRECONDITIONS
                     |
                     v
                EXECUTION
                     |
                     v
               POSTCONDITIONS
                     |
                     v
                INVARIANTS
                     |
                     v
                VALID STATE
```

## 11.5 Comparison

| Concept | When Does It Apply? | Example |
|---|---|---|
| Precondition | Before an operation | Amount > 0 |
| Postcondition | After successful operation | Balance decreases |
| Invariant | Across valid object states | Balance ≥ 0 |

---

# 12. Design by Contract 🤝

Design by Contract is a software design approach that specifies the obligations of software components.

It uses concepts such as:

- Preconditions.
- Postconditions.
- Invariants.

Think of it like a formal agreement between a caller and a component.

### Caller

The caller must satisfy the operation's preconditions.

### Component

The component must fulfil its documented postconditions when the operation succeeds.

### Object

The object must preserve its invariants.

## 12.1 Contract Example

Operation:

```cpp
bool withdraw(double amount);
```

Contract:

```text
PRECONDITION:
    amount > 0
    amount <= balance

POSTCONDITION:
    balance == oldBalance - amount

INVARIANT:
    balance >= 0
```

This is a simplified mathematical contract.

Real systems must also define behaviour when preconditions fail, when operations fail, and whether state remains unchanged.

## 12.2 Why Contracts Matter

They make software components easier to:

- Understand.
- Test.
- Review.
- Integrate.
- Maintain.
- Reuse.

They also clarify the responsibilities of callers and implementations.

---

# 13. Information Hiding in Different Programming Languages 🌍

Different languages provide different mechanisms for controlling access and exposing interfaces.

## 13.1 C++

```cpp
class Student {
private:
    int rollNumber;

public:
    void setRollNumber(int value) {
        if (value > 0) {
            rollNumber = value;
        }
    }

    int getRollNumber() const {
        return rollNumber;
    }
};
```

Private members restrict ordinary external access.

Public methods provide controlled operations.

## 13.2 Java

```java
class Student {
    private int rollNumber;

    public void setRollNumber(int value) {
        if (value > 0) {
            rollNumber = value;
        }
    }

    public int getRollNumber() {
        return rollNumber;
    }
}
```

Java uses access modifiers such as:

- `private`
- `protected`
- `public`

It also has package-private access.

## 13.3 Python

```python
class Student:
    def __init__(self, roll_number):
        if roll_number <= 0:
            raise ValueError("Invalid roll number")

        self.__roll_number = roll_number

    @property
    def roll_number(self):
        return self.__roll_number
```

Python does not enforce private instance variables in exactly the same way as C++ or Java.

The double underscore triggers name mangling.

It is not a security boundary.

## 13.4 C#

```csharp
class Student {
    private int rollNumber;

    public int RollNumber {
        get {
            return rollNumber;
        }
    }

    public Student(int value) {
        if (value <= 0) {
            throw new ArgumentException();
        }

        rollNumber = value;
    }
}
```

Properties provide a language-supported interface for accessing data.

## 13.5 JavaScript

```javascript
class Student {
    #rollNumber;

    constructor(value) {
        if (value <= 0) {
            throw new Error("Invalid roll number");
        }

        this.#rollNumber = value;
    }

    get rollNumber() {
        return this.#rollNumber;
    }
}
```

JavaScript private fields use the `#` syntax and have runtime privacy semantics.

## 13.6 TypeScript

```typescript
class Student {
    private rollNumber: number;

    constructor(value: number) {
        if (value <= 0) {
            throw new Error("Invalid roll number");
        }

        this.rollNumber = value;
    }

    getRollNumber(): number {
        return this.rollNumber;
    }
}
```

TypeScript's `private` is primarily enforced by its type system.

It differs from JavaScript's runtime `#private` fields.

## 13.7 Kotlin

```kotlin
class Student(rollNumber: Int) {

    val rollNumber: Int

    init {
        require(rollNumber > 0)
        this.rollNumber = rollNumber
    }
}
```

Kotlin provides visibility modifiers and properties.

## 13.8 Swift

```swift
class Student {
    private let rollNumber: Int

    init(rollNumber: Int) {
        precondition(rollNumber > 0)
        self.rollNumber = rollNumber
    }

    func getRollNumber() -> Int {
        return rollNumber
    }
}
```

Swift supports access control and property-based interfaces.

## 13.9 Go

Go uses identifier capitalisation for package visibility.

- Uppercase initial letter: exported.
- Lowercase initial letter: unexported within the package.

Example:

```go
package student

type Student struct {
    rollNumber int
}

func NewStudent(value int) *Student {
    if value <= 0 {
        return nil
    }

    return &Student{
        rollNumber: value,
    }
}

func (s *Student) RollNumber() int {
    return s.rollNumber
}
```

The unexported field cannot be accessed directly from another package.

## 13.10 Rust

Rust uses module-based visibility.

```rust
pub struct Student {
    roll_number: i32,
}

impl Student {
    pub fn new(value: i32) -> Result<Self, &'static str> {
        if value <= 0 {
            return Err("Invalid roll number");
        }

        Ok(Self {
            roll_number: value,
        })
    }

    pub fn roll_number(&self) -> i32 {
        self.roll_number
    }
}
```

The field is private to its defining module by default, while the constructor and accessor are public.

---

# 14. Interface-Based Programming 🔌

An interface describes a set of operations that an implementation must provide.

The key idea is that external code can depend on the required behaviour rather than a particular concrete implementation.

## 14.1 Real-World Analogy

Imagine different phone chargers.

They may have different internal electronics.

But if they implement the same connector and charging protocol, compatible devices can use them.

This is similar to interface-based programming.

## 14.2 Java Interface Example

```java
interface PaymentProcessor {
    boolean pay(double amount);
}
```

Two implementations:

```java
class CardPayment implements PaymentProcessor {
    public boolean pay(double amount) {
        System.out.println("Card payment");
        return true;
    }
}
```

```java
class UpiPayment implements PaymentProcessor {
    public boolean pay(double amount) {
        System.out.println("UPI payment");
        return true;
    }
}
```

A caller can depend on the interface:

```java
class Checkout {
    private final PaymentProcessor processor;

    Checkout(PaymentProcessor processor) {
        this.processor = processor;
    }

    boolean complete(double amount) {
        return processor.pay(amount);
    }
}
```

The checkout component does not need to know which concrete payment implementation it receives.

This supports loose coupling.

## 14.3 Visualisation

```text
                 CHECKOUT
                    |
                    v
           PAYMENT INTERFACE
                    |
           +--------+--------+
           |                 |
           v                 v
       CARD PAYMENT       UPI PAYMENT
           |                 |
           v                 v
       IMPLEMENTATION     IMPLEMENTATION
```

## 14.4 Important Distinction

An interface is not automatically the same thing as an ADT.

An ADT specifies abstract values and operations.

An interface is one possible language mechanism for expressing an operation contract.

A class or other implementation can implement an interface.

---

# 15. Representation Exposure ⚠️

This is a subtle but important design problem.

Consider:

```cpp
class Student {
public:
    vector<int> marks;
};
```

External code can directly modify the collection.

```cpp
student.marks.clear();
student.marks.push_back(-999);
```

The class has exposed its internal representation.

This may allow invalid states.

## 15.1 A Safer Design

```cpp
#include <vector>
#include <stdexcept>

class Student {
private:
    std::vector<int> marks;

public:
    void addMark(int value) {
        if (value < 0 || value > 100) {
            throw std::invalid_argument("Invalid mark");
        }

        marks.push_back(value);
    }

    double average() const {
        if (marks.empty()) {
            return 0.0;
        }

        double total = 0;

        for (int mark : marks) {
            total += mark;
        }

        return total / marks.size();
    }
};
```

Now external code cannot directly modify the internal vector through ordinary public access.

It must use the class's controlled operations.

## 15.2 Why This Matters

Exposing internal collections can create:

- Invalid values.
- Unexpected mutations.
- Tight coupling.
- Broken invariants.
- Difficult maintenance.

## 15.3 Returning Internal References

Even a private field can become indirectly exposed if a public method returns a mutable reference to it.

Example:

```cpp
std::vector<int>& getMarks() {
    return marks;
}
```

External code can now modify the internal collection.

A safer interface may return:

- A value copy.
- A read-only view.
- A const reference.
- A carefully designed iterator or range.

Choose according to performance and API requirements.

---

# 16. Getters and Setters Are Not Automatically Good Encapsulation

A common beginner design is:

```cpp
class BankAccount {
private:
    double balance;

public:
    double getBalance() {
        return balance;
    }

    void setBalance(double value) {
        balance = value;
    }
};
```

Technically, the field is private.

But what can the caller do?

```cpp
account.setBalance(-50000);
```

The setter allows invalid state.

This is an important lesson:

**Encapsulation is not simply making fields private and creating unrestricted getters and setters.**

Good encapsulation protects meaningful rules.

A better design:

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

This exposes meaningful domain operations instead of unrestricted state modification.

For production financial software, use an appropriate fixed-point or integer monetary representation rather than relying on binary floating-point for currency.

---

# 17. Abstraction Through Interfaces and Implementation Replacement 🔄

Imagine an application initially stores data in memory.

Later, it needs database storage.

If the application depends directly on every internal storage detail, replacing the storage mechanism becomes difficult.

Instead, define an abstraction.

Example:

```java
interface UserRepository {
    void save(User user);
    User findById(int id);
}
```

Possible implementations:

```text
               USER REPOSITORY
                      |
             +--------+--------+
             |                 |
             v                 v
        MEMORY REPOSITORY   DATABASE REPOSITORY
             |                 |
             v                 v
          In-Memory          SQL Database
           Storage            Storage
```

The rest of the application can depend on `UserRepository`.

The implementation can change without forcing every caller to understand storage details.

This is a practical application of abstraction and information hiding.

---

# 18. Invariants in Different Domains 🌍

Invariants are not limited to bank accounts.

## 18.1 Student Management

Possible invariant:

```text
rollNumber > 0
```

A student must have a valid roll number.

## 18.2 E-Commerce

Possible invariant:

```text
quantity >= 0
```

A product's available quantity cannot become negative under the chosen inventory model.

## 18.3 Banking

Possible invariant:

```text
balance >= 0
```

For an account type that does not permit overdrafts.

## 18.4 Rectangle

Possible invariant:

```text
width > 0
height > 0
```

## 18.5 Date

Possible invariant:

```text
1 <= month <= 12
```

Additional rules are needed for valid day values and leap years.

## 18.6 Shopping Cart

Possible invariant:

```text
Every cart item has a valid product and positive quantity.
```

The exact rules depend on the system's domain.

---

# 19. Mathematical and Logical Foundations 🔬

Let's understand how software contracts can be represented logically.

## 19.1 Boolean Conditions

An invariant can be represented as a logical condition.

For a non-negative balance:

```text
I(balance) = balance >= 0
```

Here:

- `I` represents the invariant.
- `balance` is the object state.
- `>= 0` is the condition.

The invariant is true when the balance is non-negative.

## 19.2 State Transition

Let:

```text
S0 = Initial object state
```

An operation transforms the state:

```text
S1 = T(S0, Input)
```

For a successful withdrawal:

```text
S1.balance = S0.balance - amount
```

The operation must preserve:

```text
S1.balance >= 0
```

## 19.3 Preconditions and Postconditions

We can express a withdrawal operation using Hoare-style notation:

```text
{ balance >= 0 AND amount > 0 AND amount <= balance }

withdraw(amount)

{ newBalance = oldBalance - amount AND newBalance >= 0 }
```

This notation expresses a relationship between:

- Conditions before execution.
- The operation.
- Conditions after successful execution.

## 19.4 Why Mathematical Thinking Helps

It allows developers to:

- Define exact rules.
- Reason about correctness.
- Identify invalid states.
- Write meaningful tests.
- Verify state transitions.

---

# 20. Practical Coding Laboratories 🧪

## Lab 01 — Design a Stack ADT

Implement a stack using an array.

Required operations:

- `push()`
- `pop()`
- `peek()`
- `isEmpty()`

Rules:

- Do not expose the internal array.
- Prevent overflow.
- Prevent underflow.
- Define clear error behaviour.

## Lab 02 — Implement the Same Stack Using a Linked List

Keep the same external operation contract.

Change only the internal representation.

Compare the two implementations.

## Lab 03 — Bank Account Invariants

Implement a `BankAccount`.

Rules:

- Initial balance cannot be negative.
- Deposits must be positive.
- Withdrawals must be positive.
- Withdrawals cannot exceed the balance.

Test all invalid operations.

## Lab 04 — Student Class

Create a class with:

- Private roll number.
- Private name.
- Controlled methods.
- Constructor validation.
- Read-only access where appropriate.

## Lab 05 — Representation Independence

Create two implementations of a queue.

Use the same external operations.

Verify that callers can use both implementations without depending on their internal storage.

## Lab 06 — Interface-Based Payment System

Create:

- Payment interface.
- Card implementation.
- UPI implementation.
- Checkout service.

Test both implementations through the same interface.

---

# 21. Problem-Solving and Optimisation 🧠

## Problem 01 — ADT or Data Structure?

Is a Stack an ADT or a data structure?

**Answer:**

A stack is an ADT when we describe its behaviour and supported operations.

An array-based stack is a concrete data structure implementation of that ADT.

## Problem 02 — Identify the Invariant

Consider:

```cpp
class Rectangle {
private:
    double width;
    double height;
};
```

The class requires both dimensions to be positive.

What is its invariant?

**Answer:**

```text
width > 0 AND height > 0
```

## Problem 03 — Identify the Precondition

For:

```cpp
withdraw(double amount);
```

What is a reasonable precondition?

**Answer:**

```text
amount > 0
amount <= balance
```

For an account that does not allow overdrafts.

## Problem 04 — Identify the Postcondition

If the initial balance is ₹5,000 and ₹1,000 is successfully withdrawn, what should the final balance be?

**Answer:**

```text
newBalance = 5000 - 1000

newBalance = 4000
```

## Problem 05 — Find the Design Problem

```cpp
class Student {
public:
    vector<int> marks;
};
```

What is wrong?

**Answer:**

The internal collection is exposed.

External code can modify it without going through validation.

## Problem 06 — Identify Information Hiding

Suppose a Stack changes from an array implementation to a linked-list implementation without changing its public operations.

Which concept does this demonstrate?

**Answer:**

Representation independence supported by information hiding.

---

# 22. Requirements and Design Exercise 🏗️

## Project: Secure Student Records Component

### Scenario

A university needs a student records component.

The component must maintain valid student information and protect internal data.

### Functional Requirements

1. Register students.
2. Store student names.
3. Store roll numbers.
4. Add academic marks.
5. Calculate average marks.
6. Retrieve student information.
7. Reject invalid input.

### Invariants

```text
rollNumber > 0

0 <= mark <= 100
```

Additional domain-specific invariants should be documented.

### Public Interface

```text
registerStudent()
addMark()
getStudentName()
getRollNumber()
calculateAverage()
```

### Hidden Implementation

```text
Internal student storage
Internal marks collection
Validation logic
Average calculation details
```

### Expected Deliverables

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
ADT_SPECIFICATION.md
CLASS_INVARIANTS.md
PUBLIC_API.md
IMPLEMENTATION_DESIGN.md
TEST_PLAN.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

---

# 23. Professional Engineering Workflow 💼

## Internship-Style Assignment

**Task ID:** `STAGE-II-M12-A01`

**Title:** Design and Implement an Encapsulated Abstract Data Type.

### Objective

Design an ADT and implement it while protecting its internal representation.

### Requirements

1. Define the abstract behaviour.
2. Specify supported operations.
3. Define preconditions.
4. Define postconditions.
5. Define invariants.
6. Implement a concrete representation.
7. Hide internal storage.
8. Validate operations.
9. Write tests.
10. Document the public API.

### Required Implementations

**Implementation A — C++**

Implement a Stack ADT using a class.

Demonstrate:

- Private storage.
- Public operations.
- Invariants.
- Error handling.
- Representation independence.

**Implementation B — Python**

Implement a Stack abstraction using a class.

Demonstrate:

- Controlled access.
- Private-by-convention internal state.
- Validation.
- Clear operation contracts.

**Implementation C — Choose One**

- Java interface and implementation.
- C# interface and implementation.
- TypeScript interface and class.
- Kotlin interface and implementation.
- Rust module and public API.

### Required Documentation

```text
ADT_SPECIFICATION.md
CLASS_INVARIANTS.md
PUBLIC_API.md
REPRESENTATION_DESIGN.md
LANGUAGE_COMPARISON.md
TEST_REPORT.md
```

## Professional Development Workflow

```text
             REQUIREMENT
                  |
                  v
             DEFINE ADT
                  |
                  v
           DEFINE OPERATIONS
                  |
                  v
           DEFINE CONTRACTS
                  |
                  v
          DEFINE INVARIANTS
                  |
                  v
        DESIGN IMPLEMENTATION
                  |
                  v
          HIDE REPRESENTATION
                  |
                  v
              TESTING
                  |
                  v
            CODE REVIEW
                  |
                  v
              DELIVERY
```

## Git Practice

```bash
git switch -c feature/adt-information-hiding

git add .

git commit -m "feat: implement encapsulated abstract data type"

git push -u origin feature/adt-information-hiding
```

Suggested pull request questions:

- What ADT does this implementation provide?
- What operations are supported?
- What invariants are maintained?
- Which implementation details are hidden?
- Can the internal representation be replaced?
- What tests verify the contract?

---

# 24. Testing and Quality Assurance 🧪

A class should not only compile.

Its behaviour must satisfy its documented contract.

## 24.1 Invariant Testing

For a BankAccount:

| Test | Expected Result |
|---|---|
| Initial balance is zero | Valid |
| Deposit ₹1,000 | Balance becomes ₹1,000 |
| Deposit negative amount | Rejected |
| Withdraw ₹500 | Balance becomes ₹500 |
| Withdraw ₹1,000 | Rejected |
| Balance after failed withdrawal | Remains unchanged |

## 24.2 ADT Testing

For a Stack:

| Operation | Expected Behaviour |
|---|---|
| Push 10 | Stack contains 10 |
| Push 20 | 20 becomes top |
| Peek | Returns 20 |
| Pop | Removes 20 |
| Peek | Returns 10 |
| Pop repeatedly | Removes remaining elements |
| Pop empty stack | Defined underflow behaviour |

## 24.3 Quality Checklist

- [ ] Public interface is documented.
- [ ] Internal representation is hidden.
- [ ] Class invariants are defined.
- [ ] Constructors establish valid state.
- [ ] Operations preserve invariants.
- [ ] Preconditions are documented.
- [ ] Postconditions are documented.
- [ ] Invalid input is handled.
- [ ] Representation exposure is avoided.
- [ ] Tests cover success and failure cases.
- [ ] Implementation can be replaced without unnecessary caller changes.

---

# 25. Debugging and Code Review 🔧

Consider:

```cpp
class BankAccount {
private:
    double balance;

public:
    void setBalance(double value) {
        balance = value;
    }
};
```

The field is private.

But the setter accepts any value.

This is not sufficient to maintain the intended invariant.

### Better Design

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
};
```

### Code Review Questions

1. Can external code violate an invariant?
2. Is the internal representation exposed?
3. Are preconditions documented?
4. Are postconditions tested?
5. Does the constructor establish a valid state?
6. Can internal implementation change without breaking callers?
7. Are interfaces focused and meaningful?
8. Are errors handled consistently?

---

# 26. Industry Applications 🌐

## 26.1 Operating Systems

Operating systems expose system-call interfaces while hiding many internal kernel implementation details.

Applications request operations without needing to understand the full internal implementation.

## 26.2 Database Systems

Database APIs expose operations such as:

- Connect.
- Query.
- Insert.
- Update.
- Delete.
- Commit.
- Rollback.

The internal storage engine can change while the external interface remains compatible, subject to the API contract.

## 26.3 Android Development

Android provides APIs that hide many internal platform details.

For example, application developers use framework interfaces to interact with:

- Camera.
- Location.
- Notifications.
- Storage.
- Networking.

The application does not need to implement the entire operating-system subsystem.

## 26.4 AI Systems

An AI inference interface may expose:

```text
loadModel()
generate()
embed()
close()
```

The internal implementation might use:

- CPU execution.
- GPU execution.
- Different model formats.
- Different inference engines.

A stable abstraction can allow implementation replacement.

## 26.5 Networking

A network connection abstraction may expose:

```text
connect()
send()
receive()
close()
```

Its implementation can use different protocols or transport mechanisms.

---

# 27. Advanced Engineering Concepts 🔬

## 27.1 Representation Invariant vs Class Invariant

These concepts are related but not identical.

A class invariant describes a condition required for valid object states.

A representation invariant describes conditions that must hold for the object's internal representation to correctly implement the abstract model.

Example:

A stack backed by an array might require:

```text
-1 <= topIndex < capacity
```

The abstract Stack ADT may require only that the stack obey LIFO behaviour.

The representation invariant describes an implementation-specific condition.

## 27.2 Abstraction Function

An abstraction function explains how a concrete internal representation corresponds to the abstract value represented by an object.

For example:

```text
Concrete representation:
    array = [10, 20, 30, ?, ?]
    topIndex = 2

Abstract Stack:
    [10, 20, 30]
```

The abstraction function maps the internal representation to the abstract stack value.

Different implementations can map to the same abstract value.

## 27.3 Representation Independence

If two implementations provide the same specified abstract behaviour, callers should not need to know which representation is used.

This allows internal replacement without changing the external contract.

## 27.4 Defensive Copying

Suppose a class stores a list internally.

Returning the actual mutable list may allow external code to change internal state.

Defensive copying can help:

```java
public List<Integer> getMarks() {
    return new ArrayList<>(marks);
}
```

The caller receives a separate collection.

However, copying has performance costs and may not be appropriate for every API.

## 27.5 Immutability

An immutable object cannot have its observable state changed after construction.

Example:

```java
final class StudentId {
    private final int value;

    StudentId(int value) {
        if (value <= 0) {
            throw new IllegalArgumentException();
        }

        this.value = value;
    }

    public int getValue() {
        return value;
    }
}
```

Immutability can simplify:

- Reasoning.
- Testing.
- Thread safety.
- Sharing.
- Caching.

But immutability and information hiding are separate concepts.

An object can hide its data while still being mutable.

---

# 28. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Understanding

1. Define Abstract Data Type.
2. Differentiate ADT and data structure.
3. Define abstraction.
4. Define encapsulation.
5. Define information hiding.
6. Explain representation independence.
7. Define class invariant.
8. Differentiate precondition and postcondition.
9. Explain design by contract.
10. Explain representation exposure.

### T2 — Programming

1. Implement a Stack ADT.
2. Implement a Queue ADT.
3. Protect internal data using access control.
4. Implement a BankAccount invariant.
5. Implement a public interface.
6. Test invalid operations.
7. Demonstrate defensive copying.

### T3 — Language Comparison

1. Compare C++ private members and Python name mangling.
2. Compare Java interfaces and C++ abstract classes.
3. Explain Go package visibility.
4. Explain Rust module visibility.
5. Explain JavaScript private fields.

### T4 — Engineering Reasoning

1. Why should implementation details be hidden?
2. Why is a private field with an unrestricted setter insufficient?
3. How does representation independence support maintenance?
4. Why must constructors establish invariants?
5. Why should public methods preserve invariants?
6. What is the difference between a class invariant and a representation invariant?

## Professional Assessment

| Assessment | Objective |
|---|---|
| P1 — Requirements | Define ADT behaviour |
| P2 — Design | Define contracts and invariants |
| P3 — Implementation | Protect internal representation |
| P4 — Quality | Test invariants |
| P5 — Delivery | Document public APIs |

---

# 29. Mastery and Progress Tracker 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Abstract Data Types | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| ADT vs Data Structure | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Abstraction | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Encapsulation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Information Hiding | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Representation Independence | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Class Invariants | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Preconditions | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Postconditions | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Design by Contract | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Public API Design | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Interface-Based Programming | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Representation Exposure | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Defensive Copying | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Immutability | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Professional API Design | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery Levels

- L0 — Not Started.
- L1 — Concepts Understood.
- L2 — Implementation Completed.
- L3 — Standard Problems Solved.
- L4 — Unfamiliar Problems Solved.
- L5 — Advanced Mastery Demonstrated.

---

# 30. Completion Criteria and Next Steps 🏁

## Technical Completion

- [ ] Understand Abstract Data Types.
- [ ] Differentiate ADT and data structure.
- [ ] Understand abstraction.
- [ ] Understand encapsulation.
- [ ] Understand information hiding.
- [ ] Understand representation independence.
- [ ] Define class invariants.
- [ ] Define representation invariants.
- [ ] Understand preconditions.
- [ ] Understand postconditions.
- [ ] Understand design by contract.
- [ ] Design public interfaces.
- [ ] Protect internal representation.
- [ ] Understand defensive copying.
- [ ] Understand immutability.
- [ ] Implement an ADT in C++.
- [ ] Implement an ADT in Python.
- [ ] Compare language-specific information-hiding mechanisms.
- [ ] Write tests for invariants and contracts.

## Professional Completion

- [ ] Analyse requirements.
- [ ] Define ADT behaviour.
- [ ] Specify public operations.
- [ ] Define invariants.
- [ ] Document preconditions and postconditions.
- [ ] Design implementation independently of the public API.
- [ ] Perform code review.
- [ ] Complete the internship assignment.
- [ ] Document the engineering decisions.

---

# 31. Final Mental Model 🧠

Let's connect everything.

```text
                   SOFTWARE COMPONENT
                           |
                           v
                  ABSTRACT DATA TYPE
                           |
                           v
                   DEFINE OPERATIONS
                           |
                           v
                    PUBLIC INTERFACE
                           |
                           v
                   ENCAPSULATED CLASS
                           |
                 +---------+---------+
                 |                   |
                 v                   v
            PUBLIC API         INTERNAL STATE
                 |                   |
                 v                   v
             ABSTRACTION       INFORMATION HIDING
                                     |
                                     v
                             REPRESENTATION RULES
                                     |
                                     v
                                INVARIANTS
                                     |
                                     v
                          VALID OBJECT BEHAVIOUR
                                     |
                                     v
                            CONTRACT-BASED DESIGN
```

Remember:

1. An ADT defines behaviour independently of a particular implementation.
2. A data structure provides a concrete organisation of data.
3. Abstraction exposes essential behaviour.
4. Encapsulation organises state and behaviour with controlled access.
5. Information hiding prevents unnecessary dependencies on internal details.
6. Representation independence makes implementation replacement easier.
7. Invariants define conditions that valid object states must satisfy.
8. Preconditions define requirements before operations.
9. Postconditions define guarantees after successful operations.
10. Good APIs expose meaningful operations rather than unrestricted internal state.

**The engineering principle:** A well-designed class does not merely store data; it protects its rules, exposes meaningful behaviour and hides implementation decisions that external code should not depend on. 🔐

---

# 32. Stage II — Final Completion Review 🎉

Congratulations! You have reached the final module of Stage II.

## Stage II Architecture

| Module | Title | Main Technical Focus |
|---|---|---|
| 07 | Classes and Objects Across Programming Languages | Class and object models |
| 08 | Attributes, Methods, Access Control and Encapsulation | Controlled object access |
| 09 | Constructors, Initialisation and Object Creation | Object construction |
| 10 | Destructors, Finalisation and Object Lifetime | Object lifecycle |
| 11 | Static Members, Class Members and Instance Members | Shared and individual state |
| 12 | Abstract Data Types, Invariants and Information Hiding | Contracts and representation independence |

## Stage II Technical Outcome

You have now covered:

- Classes and objects.
- Instance attributes and methods.
- Access control.
- Encapsulation.
- Constructors.
- Initialisation.
- Destructors.
- Object lifetime.
- Resource management.
- Static members.
- Class-level state.
- Abstract Data Types.
- Information hiding.
- Invariants.
- Contract-based design.

## Stage II Professional Outcome

You have studied how to:

- Design class responsibilities.
- Define object state.
- Control access.
- Design lifecycle-safe objects.
- Manage shared state.
- Define public interfaces.
- Protect internal representation.
- Document invariants.
- Write meaningful tests.
- Compare implementations across languages.
- Review object-oriented designs.

## Important Completion Distinction

Documentation completion does not automatically mean technical mastery.

To complete Stage II in practice, you still need to:

1. Implement the coding laboratories.
2. Complete the internship-style assignments.
3. Solve the technical assessments.
4. Build the Stage II engineering project.
5. Review your code.
6. Demonstrate mastery through working implementations.

## Stage II Final Engineering Project

**Project ID:** `STAGE-II-P01`

**Project Title:** University Management Core System.

### Objective

Develop a maintainable university management component using the concepts from all six modules.

### Required Capabilities

- Student registration.
- Student information management.
- Faculty management.
- Department management.
- Course management.
- Controlled student enrolment.
- Valid object construction.
- Safe object lifecycle.
- Appropriate shared configuration.
- Encapsulated data structures.
- Defined invariants.
- Documented public interfaces.

### Expected Deliverables

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
CLASS_DIAGRAM.md
OBJECT_LIFECYCLE_DESIGN.md
MEMBER_OWNERSHIP.md
ADT_SPECIFICATION.md
CLASS_INVARIANTS.md
PUBLIC_API.md
DESIGN_DECISIONS.md
TEST_PLAN.md
PROJECT_REVIEW.md
```

### Recommended Implementation Languages

- C++ — Core object model and resource-management implementation.
- Java — Class-based enterprise-style implementation.
- Python — Rapid implementation and conceptual comparison.

These implementations should demonstrate the same domain requirements using idiomatic language features, not force identical internal architectures.

---

# 33. Stage III Preview — Lifecycle and Memory 🚀

Your next stage is:

**Stage III — Lifecycle and Memory (Modules 13–18).**

| Module | Title |
|---|---|
| 13 | Object Memory Layout and Storage Duration |
| 14 | Copying, Assignment and Object Cloning |
| 15 | Shallow Copy, Deep Copy and Ownership |
| 16 | Resource Management, RAII and Garbage Collection |
| 17 | Move Semantics, References and Object Ownership Models |
| 18 | Smart Pointers, Memory Safety and Lifetime Management |

The next stage goes deeper into how objects occupy memory, how copying works internally, how ownership is transferred and how programming languages manage resources.

This is particularly important for systems programming, modern C++, Android internals and operating-system engineering.

---

# 34. Module 12 Final Status

| Component | Status |
|---|---|
| Module Introduction | Documented |
| Abstract Data Types | Documented |
| ADT vs Data Structure | Documented |
| Abstraction | Documented |
| Encapsulation | Documented |
| Information Hiding | Documented |
| Representation Independence | Documented |
| Public Interfaces | Documented |
| Class Invariants | Documented |
| Representation Invariants | Introduced |
| Preconditions | Documented |
| Postconditions | Documented |
| Design by Contract | Documented |
| Multi-Language Implementations | Documented |
| Interface-Based Programming | Documented |
| Representation Exposure | Documented |
| Defensive Copying | Introduced |
| Immutability | Introduced |
| Mathematical Foundations | Documented |
| Practical Coding Laboratories | Defined |
| Professional Workflow | Defined |
| Testing and QA | Defined |
| Internship Assignment | Defined |
| Engineering Project | Defined |
| Technical Assessment | Defined |
| Mastery Tracker | Defined |
| Stage II Completion Review | Documented |

**Stage II documentation: COMPLETE.** 🎉

**Next: Stage III — Lifecycle and Memory.** 🧠
