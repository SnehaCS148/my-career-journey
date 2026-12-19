# Module 02 — Programming Paradigms: Procedural, Object-Oriented and Functional 🧠

![Module](https://img.shields.io/badge/Module-02-9b72cf)
![Stage](https://img.shields.io/badge/Stage-I%20%7C%20Foundations-e8a0bf)
![Focus](https://img.shields.io/badge/Focus-Programming%20Paradigms-6c9bcf)
![Approach](https://img.shields.io/badge/Approach-Technical%20%2B%20Professional-7b9acc)

> **Core philosophy:** A programming language is a tool, but a programming paradigm is a way of thinking. Learn how to think about a problem before deciding how to write its code. 🚀

---

# 01. Module Introduction and Learning Objectives 🎯

## 1.1 The problem we're going to solve 🤔

Imagine that your university asks you to build a student management application. 🎓

The application should:

- Store student information.
- Calculate examination results.
- Register students for courses.
- Maintain attendance.
- Generate reports.

Now, here's an interesting question.

**Can the same problem be solved in different ways using programming?**

Absolutely! 😭

You could:

1. Write a sequence of instructions.
2. Organise the program around functions.
3. Organise the program around objects.
4. Express calculations using functions and transformations.
5. Describe the desired result and let a framework or system determine how to obtain it.

All these approaches represent different ways of organising computation.

They are connected to the concept of programming paradigms.

## 1.2 Learning objectives

### Technical objectives 💻

After completing this module, you should be able to:

1. Define a programming paradigm.
2. Understand why programming paradigms exist.
3. Explain imperative and declarative programming.
4. Understand procedural programming.
5. Understand structured programming.
6. Explain Object-Oriented Programming.
7. Understand functional programming.
8. Understand event-driven programming.
9. Recognise logic and data-oriented programming.
10. Understand multi-paradigm programming.
11. Compare different programming approaches.
12. Implement the same problem using different paradigms.
13. Identify the advantages and limitations of each approach.
14. Select an appropriate programming paradigm based on requirements.

### Professional objectives 🧑🏻‍💻

You should also be able to:

1. Analyse a software requirement.
2. Identify the nature of a computational problem.
3. Compare alternative implementation approaches.
4. Explain technical trade-offs.
5. Select an appropriate programming model.
6. Document design decisions.
7. Understand maintainability and scalability.
8. Participate in technical design discussions.

---

# 02. Prerequisites and Knowledge Connections 🔗

Before starting, let's quickly revise some concepts from Module 01.

| Concept | Meaning |
|---|---|
| Program | Instructions executed by a computer |
| Programming language | Language used to express computational instructions |
| Variable | Named storage for information |
| Function | Reusable block of code |
| Object | Software entity containing state and associated behaviour |
| Class | Type or blueprint defining objects |
| Algorithm | Step-by-step computational procedure |
| Data | Information processed by a program |

## 2.1 What is an algorithm? 🧩

An algorithm is a finite, well-defined sequence of steps used to solve a problem or perform a computation.

Imagine making tea. ☕

```text
1. Take a pan.
2. Add water.
3. Heat the water.
4. Add tea leaves.
5. Add milk and sugar.
6. Boil.
7. Serve.
```

This is a simple real-world algorithm.

A computer algorithm follows the same general idea, but its instructions must be expressed precisely enough for the computer to execute.

## 2.2 Algorithm versus program

These two concepts are related, but not identical.

| Algorithm | Program |
|---|---|
| Describes a solution | Implements a solution |
| Language-independent in principle | Written in a programming language |
| Focuses on computational logic | Includes executable instructions |
| Can be represented using pseudocode | Can be compiled or interpreted |

Example:

**Algorithm:**

```text
Read two numbers.
Add them.
Display the result.
```

**C++ implementation:**

```cpp
#include <iostream>

int main() {
    int a = 10;
    int b = 20;

    int sum = a + b;

    std::cout << sum;

    return 0;
}
```

Output:

```text
30
```

The algorithm describes what needs to happen, while the program implements it.

---

# 03. Real-World Problem and Industry Context 🌍

## 3.1 Why do programming paradigms exist?

Imagine that you're constructing a building. 🏢

You need to organise:

- Materials.
- Workers.
- Equipment.
- Construction activities.
- Safety procedures.
- Different responsibilities.

You could organise the work in multiple ways.

One approach might focus on a sequence of activities.

Another might assign responsibilities to specialised teams.

Another might focus on the final construction requirements.

The building is the same, but the organisational approach differs.

Programming paradigms work similarly.

They provide different conceptual models for structuring computational solutions.

## 3.2 The problem of software complexity

Consider a small calculator.

It performs:

- Addition.
- Subtraction.
- Multiplication.
- Division.

A few functions may be enough.

Now consider an operating system.

It manages:

- Processes.
- Memory.
- Filesystems.
- Devices.
- Security.
- Scheduling.
- Networking.

The complexity is dramatically different.

As software grows, the way we organise code becomes increasingly important.

Programming paradigms help engineers reason about:

- Responsibilities.
- Data.
- Operations.
- Dependencies.
- State changes.
- Control flow.
- Reusability.
- Correctness.

## 3.3 Different problems need different approaches

Consider these examples:

| Problem | Potentially suitable approach |
|---|---|
| Simple numerical calculation | Procedural |
| Banking domain model | Object-oriented |
| Data transformation pipeline | Functional |
| User interface interactions | Event-driven |
| Database query | Declarative |
| Rules and constraint solving | Logic programming |
| High-performance data processing | Data-oriented techniques |

These are examples, not mandatory rules.

A real application may combine several paradigms.

---

# 04. Conceptual Foundations 📚

# 4.1 What exactly is a programming paradigm? 🧠

A programming paradigm is a general conceptual approach to organising and expressing computation.

Let's divide this definition.

**Programming:** Creating instructions for computers.

**Paradigm:** A general model, pattern or approach to thinking.

Therefore:

A programming paradigm describes how we approach the organisation and execution of a computational solution.

Think of it as a programming mindset.

## 4.2 The programming paradigm family tree 🌳

Let's visualise the major categories.

```text
                 PROGRAMMING PARADIGMS
                          |
             +------------+------------+
             |                         |
             v                         v
        IMPERATIVE                 DECLARATIVE
             |                         |
      +------+------+           +------+------+
      |             |           |             |
      v             v           v             v
  Procedural    Object-      Functional    Logic
                Oriented
             |
             v
       Event-driven
```

This is a simplified teaching diagram, not a strict universal classification.

Event-driven programming, for example, can be implemented using imperative, object-oriented and functional techniques.

## 4.3 Imperative programming

Imperative programming focuses on describing **how a computer should perform a task**.

You provide instructions and control the sequence of operations.

Example:

```cpp
int a = 10;
int b = 20;

int sum = a + b;
```

The program explicitly describes the operations.

Its central idea is:

**Tell the computer what steps to execute.**

## 4.4 Declarative programming

Declarative programming focuses on describing **what result is required**, rather than specifying every operational step.

Example using SQL:

```sql
SELECT name
FROM students
WHERE age >= 18;
```

You describe the records you want.

The database engine determines how to execute the query.

### Visual comparison

```text
IMPERATIVE
"Do these steps."

    Step 1
       |
    Step 2
       |
    Step 3
       |
    Result


DECLARATIVE
"I want this result."

    Requirement
         |
         v
    Execution System
         |
         v
       Result
```

Declarative systems still have execution mechanisms internally.

The difference is the level of operational detail expressed by the programmer.

---

# 4.5 Procedural Programming 🔧

## What is procedural programming?

Procedural programming is an imperative programming approach in which a program is organised into procedures or functions.

A procedure is a named sequence of instructions that performs a particular task.

Let's understand through a restaurant. 🍽️

Imagine the restaurant follows these steps:

1. Receive an order.
2. Prepare food.
3. Calculate the bill.
4. Receive payment.
5. Deliver the order.

We can organise these activities into separate procedures.

```text
       RESTAURANT PROGRAM
              |
       +------+------+
       |      |      |
       v      v      v
    Receive Prepare Calculate
     Order    Food    Bill
       |       |       |
       +-------+-------+
               |
               v
            Payment
               |
               v
            Delivery
```

Each procedure performs a defined task.

## Example in C

```c
#include <stdio.h>

void greet() {
    printf("Welcome!\n");
}

void calculateTotal(int price, int quantity) {
    int total = price * quantity;

    printf("Total: %d\n", total);
}

int main() {
    greet();

    calculateTotal(100, 3);

    return 0;
}
```

Output:

```text
Welcome!
Total: 300
```

### Explanation

`greet()` handles the greeting.

`calculateTotal()` performs a calculation.

`main()` coordinates the execution.

The program is organised around procedures.

## Characteristics of procedural programming

1. Functions or procedures organise operations.
2. Execution generally follows explicit instructions.
3. Data and operations can be represented separately.
4. Functions can be reused.
5. Control structures determine execution flow.
6. State may be stored in local or global variables.

## Advantages

- Simple for small programs.
- Easy to understand initially.
- Suitable for algorithmic problems.
- Often straightforward to implement in C.
- Supports modularisation through functions.

## Limitations

- Large programs can become difficult to organise.
- Shared mutable state can create bugs.
- Data protection may require additional discipline.
- Responsibilities can become scattered.
- Changes can affect multiple functions.

**Important:** Procedural programming does not automatically mean poorly organised programming. Well-designed procedural systems can be modular, maintainable and reliable.

---

# 4.6 Structured Programming 🧱

Structured programming is an approach that organises programs using clear control structures and avoids unnecessary unstructured jumps.

Its major building blocks are:

### 1. Sequence

Instructions execute one after another.

```text
Start
  |
  v
Read Number
  |
  v
Calculate Square
  |
  v
Display Result
  |
  v
End
```

### 2. Selection

The program chooses between alternatives.

Example:

```cpp
int age = 20;

if (age >= 18) {
    std::cout << "Adult";
} else {
    std::cout << "Minor";
}
```

### 3. Iteration

The program repeats instructions.

```cpp
for (int i = 1; i <= 5; i++) {
    std::cout << i << '\n';
}
```

Output:

```text
1
2
3
4
5
```

### Visual model

```text
         STRUCTURED PROGRAMMING
                   |
          +--------+--------+
          |        |        |
          v        v        v
       Sequence Selection Iteration
          |        |        |
       Execute   Decide   Repeat
```

Structured programming improves clarity and control-flow reasoning.

It is not a completely separate competitor to procedural programming.

Procedural programs commonly use structured programming principles.

---

# 4.7 Object-Oriented Programming 🏭

Now let's connect this to Module 01.

OOP organises software around objects that combine state and associated behaviour.

Consider a university application.

Instead of thinking only about procedures:

```text
Register Student
Update Student
Delete Student
Display Student
```

We identify meaningful entities:

```text
Student
Course
Department
Faculty
```

Each entity can have associated information and operations.

### Visual model

```text
               UNIVERSITY SYSTEM
                       |
          +------------+------------+
          |            |            |
          v            v            v
       STUDENT       COURSE      FACULTY
          |            |            |
       State         State        State
       Methods       Methods      Methods
```

### C++ example

```cpp
#include <iostream>
#include <string>

class Student {
public:
    std::string name;
    int age;

    void introduce() {
        std::cout << "I am " << name
                  << ", age " << age;
    }
};

int main() {
    Student student;

    student.name = "Aman";
    student.age = 20;

    student.introduce();

    return 0;
}
```

### When is OOP useful?

It can be particularly useful when software contains:

- Meaningful domain entities.
- Complex relationships.
- Independent component responsibilities.
- Long-lived application state.
- Multiple interacting components.
- Extensible business logic.

### Limitations

- Can introduce unnecessary abstraction.
- Inheritance can create tightly coupled hierarchies.
- Excessive object creation can add overhead.
- Poorly designed classes can become difficult to maintain.
- It may be unnecessarily complex for simple calculations.

OOP is a tool, not a requirement for every program.

---

# 4.8 Functional Programming 🧬

Now we enter a very interesting paradigm.

Functional programming treats computation primarily through functions and expressions.

It draws on mathematical function concepts.

Let's begin with something simple.

## What is a function?

Imagine a machine.

You provide input.

The machine processes the input.

It produces output.

```text
       INPUT
         |
         v
    +----------+
    | FUNCTION |
    +----------+
         |
         v
       OUTPUT
```

For example:

```text
Input: 5

Function: Square

Output: 25
```

Mathematically:

```text
f(x) = x × x
```

Therefore:

```text
f(5) = 25
```

This is the foundation of functional reasoning.

## 4.8.1 Pure functions

A pure function has two important properties:

1. Its output depends only on its inputs.
2. Calling it does not produce observable side effects.

Example:

```python
def square(number):
    return number * number
```

Consider:

```python
square(5)
```

It always produces:

```text
25
```

The result does not depend on an external variable or hidden state.

### Pure function mental model

```text
Input: 5
    |
    v
 square()
    |
    v
Output: 25
```

Same input, same output.

## 4.8.2 Impure functions

Consider:

```python
total = 0

def add_to_total(number):
    global total

    total += number

    return total
```

Now the result depends on the previous value of `total`.

Calling the function changes external state.

This is an example of an impure function.

Not every impure function is bad.

Real applications must interact with files, databases, networks and users.

The goal is to manage side effects carefully.

## 4.8.3 Immutability

Immutability means that a value is not modified after creation.

Consider:

```python
numbers = [1, 2, 3]

new_numbers = numbers + [4]
```

The expression creates a new list rather than modifying the original list.

```text
Original:
[1, 2, 3]

New:
[1, 2, 3, 4]
```

The original value remains unchanged.

Immutability can make state changes easier to reason about, although copying large data structures can have performance costs.

## 4.8.4 Higher-order functions

A higher-order function is a function that accepts another function as an argument, returns a function, or both.

Example:

```python
numbers = [1, 2, 3, 4, 5]

result = list(map(lambda x: x * 2, numbers))

print(result)
```

Output:

```text
[2, 4, 6, 8, 10]
```

Here:

- `map()` processes elements.
- `lambda` defines a small function.
- The function is supplied as an argument.

## 4.8.5 Filter operation

Suppose we want only even numbers.

```python
numbers = [1, 2, 3, 4, 5, 6]

even_numbers = list(
    filter(lambda x: x % 2 == 0, numbers)
)

print(even_numbers)
```

Output:

```text
[2, 4, 6]
```

## 4.8.6 Reduce operation

Suppose we want to calculate the sum of all numbers.

```python
from functools import reduce

numbers = [1, 2, 3, 4]

result = reduce(
    lambda a, b: a + b,
    numbers
)

print(result)
```

Output:

```text
10
```

Conceptually:

```text
1 + 2 = 3
3 + 3 = 6
6 + 4 = 10
```

## Functional programming characteristics

- Pure functions.
- Immutability.
- Function composition.
- Higher-order functions.
- Expressions.
- Reduced reliance on shared mutable state.
- Declarative data transformations.

## Advantages

- Easier reasoning about pure computations.
- Useful for data transformation.
- Can reduce accidental state-related bugs.
- Supports function composition.
- Useful in concurrent and distributed systems when combined with suitable execution models.

## Limitations

- Can be unfamiliar to beginners.
- Some functional abstractions can be difficult to read.
- Excessive immutable copying can be expensive.
- Real-world side effects still need to be handled.
- Not every language or framework uses a purely functional model.

---

# 4.9 Event-Driven Programming ⚡

Event-driven programming organises application behaviour around events.

An event is something that happens and can trigger a response.

Examples:

- User clicks a button.
- Keyboard key is pressed.
- File download finishes.
- Network message arrives.
- Timer expires.
- Sensor detects movement.

Imagine using a mobile application.

You click the login button.

The application responds.

```text
       USER ACTION
            |
            v
       BUTTON CLICK
            |
            v
        EVENT FIRED
            |
            v
       EVENT HANDLER
            |
            v
       APPLICATION
        RESPONSE
```

### JavaScript example

```javascript
const button = document.querySelector("#login");

button.addEventListener("click", () => {
    console.log("Login button clicked!");
});
```

Here:

- `addEventListener()` registers an event handler.
- `"click"` identifies the event.
- The function executes when the event occurs.

### Where is it used?

- Web applications.
- Android applications.
- Desktop interfaces.
- Game engines.
- Network services.
- Embedded systems.

### Important distinction

Event-driven programming is an architectural approach that can be combined with OOP and functional programming.

For example, an Android application can use:

- Objects for UI components.
- Events for user interactions.
- Functional callbacks for event handling.

One application, multiple paradigms.

---

# 4.10 Logic Programming 🧠

Logic programming represents problems using facts, rules and queries.

Instead of describing every computational step, you express relationships and logical conditions.

Consider:

```text
Fact:
Aman is a student.

Fact:
A student is a learner.

Rule:
If someone is a student, that person is a learner.
```

A logic system can use these relationships to infer information.

A popular logic programming language is Prolog.

Example:

```prolog
student(aman).
student(riya).

learner(X) :- student(X).
```

Query:

```prolog
learner(aman).
```

Expected result:

```text
true
```

Logic programming is used in areas such as:

- Knowledge representation.
- Rule-based systems.
- Constraint solving.
- Symbolic reasoning.
- Some artificial intelligence applications.

---

# 4.11 Data-Oriented Programming and Design 📦

Data-oriented design focuses on how data is represented, organised, accessed and processed efficiently.

It is particularly important in performance-sensitive systems.

Let's understand using a game.

Imagine a game with 100,000 particles.

Each particle contains:

```text
Position
Velocity
Mass
```

A traditional object-oriented approach might represent every particle as a separate object.

A data-oriented design may store positions, velocities and masses in separate contiguous arrays.

```text
OBJECT-CENTRIC IDEA

Particle 1
  Position
  Velocity
  Mass

Particle 2
  Position
  Velocity
  Mass


DATA-ORIENTED IDEA

Positions:
[P1, P2, P3, P4, ...]

Velocities:
[V1, V2, V3, V4, ...]

Masses:
[M1, M2, M3, M4, ...]
```

Why might this matter?

Modern processors use caches.

A cache stores recently or frequently accessed data close to the processor.

When data is arranged in a way that matches the operations being performed, the system may achieve better cache locality and processing efficiency.

This is especially relevant in:

- Game engines.
- Simulations.
- Graphics.
- Scientific computing.
- High-performance systems.

Data-oriented design is not simply another traditional programming paradigm. It is often discussed as a software design philosophy or performance-oriented approach.

---

# 05. Mathematical and Logical Foundations 🧮

## 5.1 Function composition

Functional programming frequently uses function composition.

Suppose:

```text
f(x) = x + 2

g(x) = x × 3
```

We can compose them:

```text
g(f(x))
```

For `x = 4`:

```text
f(4) = 4 + 2 = 6

g(6) = 6 × 3 = 18
```

Therefore:

```text
g(f(4)) = 18
```

Visual model:

```text
       Input: 4
           |
           v
       f(x) = x + 2
           |
           v
        Output: 6
           |
           v
       g(x) = x × 3
           |
           v
        Output: 18
```

This creates a pipeline of transformations.

## 5.2 State and state transitions

Imperative and object-oriented programs frequently model state changes explicitly.

Suppose:

```text
Balance = 1000
```

After a deposit:

```text
Balance = 1000 + 500
```

The new state becomes:

```text
1500
```

A state transition can be represented as:

```text
S(next) = T(S(current), Input)
```

Where:

- `S(current)` is the current state.
- `T` is a transformation or operation.
- `Input` is additional information.
- `S(next)` is the resulting state.

This notation is a conceptual model.

## 5.3 Mathematical comparison

| Concept | Procedural | OOP | Functional |
|---|---|---|---|
| Main organisation | Procedures | Objects | Functions and expressions |
| Data handling | Variables and structures | Object state | Values and transformations |
| State changes | Explicit instructions | Object operations | Often minimised or isolated |
| Reuse | Functions | Classes, components and functions | Function composition |
| Main focus | Sequence of operations | Entities and responsibilities | Computation and transformations |

---

# 06. Internal Working and Architecture ⚙️

## 6.1 How do these paradigms affect program architecture?

Consider a student result calculation system.

The requirement is:

> Calculate the average marks of a student and determine the result category.

Let's see how different approaches organise the solution.

### Procedural architecture

```text
          MAIN PROGRAM
                |
        +-------+-------+
        |               |
        v               v
   Calculate        Determine
    Average          Result
        |               |
        +-------+-------+
                |
                v
             OUTPUT
```

### Object-oriented architecture

```text
          STUDENT RESULT
                 |
        +--------+--------+
        |                 |
        v                 v
      STATE            BEHAVIOUR
        |                 |
      Marks          CalculateAverage()
                     DetermineResult()
```

### Functional architecture

```text
       INPUT MARKS
            |
            v
      Calculate Average
            |
            v
      Determine Category
            |
            v
          RESULT
```

Each design can produce the same output.

However, their organisation and reasoning models differ.

## 6.2 What about memory?

Programming paradigms do not automatically determine one universal memory layout.

For example:

- A procedural program can allocate dynamic memory.
- An OOP program can use stack and heap storage.
- A functional program can use mutable or immutable data structures.
- A data-oriented program can optimise storage for access patterns.

Actual memory behaviour depends on the language, runtime, implementation and design.

We will study object memory and lifecycle in Stage III.

---

# 07. Multi-Language Concept Comparison 🌐

Different languages support different combinations of paradigms.

## 7.1 C

C is primarily procedural and imperative.

It supports:

- Functions.
- Structures.
- Pointers.
- Manual memory management.
- Modular programming.

It does not provide conventional built-in class-based OOP.

However, programmers can implement object-oriented patterns using structures and functions.

## 7.2 C++

C++ is a multi-paradigm language.

It supports:

- Procedural programming.
- Object-oriented programming.
- Generic programming.
- Functional-style programming.
- Low-level systems programming.

Example:

```cpp
#include <iostream>

int square(int x) {
    return x * x;
}

int main() {
    std::cout << square(5);
}
```

This is a function-based approach.

C++ also supports classes and objects.

## 7.3 Java

Java is primarily class-based and object-oriented, but it also supports functional programming features.

Example:

```java
import java.util.List;

public class Main {
    public static void main(String[] args) {
        List<Integer> numbers = List.of(1, 2, 3, 4);

        numbers.stream()
               .map(n -> n * 2)
               .forEach(System.out::println);
    }
}
```

This demonstrates functional-style data processing.

## 7.4 Python

Python is multi-paradigm.

It supports:

- Procedural programming.
- Object-oriented programming.
- Functional programming.
- Imperative programming.

Example:

```python
numbers = [1, 2, 3, 4]

result = [n * 2 for n in numbers]

print(result)
```

## 7.5 JavaScript

JavaScript supports:

- Imperative programming.
- Functional programming.
- Prototype-based object-oriented programming.
- Event-driven programming.

Example:

```javascript
const numbers = [1, 2, 3, 4];

const result = numbers.map(n => n * 2);

console.log(result);
```

## 7.6 Rust

Rust supports multiple programming techniques, including:

- Imperative programming.
- Functional-style programming.
- Trait-based abstractions.
- Data-oriented design.

It uses ownership and borrowing to enforce important memory-safety rules.

## 7.7 Go

Go supports:

- Imperative programming.
- Procedural programming.
- Composition-oriented design.
- Concurrent programming.
- Functional-style techniques through functions and closures.

Its design does not rely on traditional class inheritance.

## 7.8 Kotlin

Kotlin supports:

- Object-oriented programming.
- Functional programming.
- Imperative programming.
- Declarative UI approaches in frameworks such as Jetpack Compose.

## 7.9 Language comparison table

| Language | Procedural | OOP | Functional | Other important approaches |
|---|---|---|---|---|
| C | Yes | Manual patterns | Limited functional-style features | Imperative |
| C++ | Yes | Yes | Yes | Generic, systems |
| Java | Yes, through methods | Yes | Yes | Declarative APIs |
| Python | Yes | Yes | Yes | Dynamic, scripting |
| JavaScript | Yes | Yes | Yes | Prototype-based, event-driven |
| TypeScript | Yes | Yes | Yes | Static typing, structural typing |
| C# | Yes | Yes | Yes | Declarative LINQ, event-driven |
| Kotlin | Yes | Yes | Yes | Declarative UI |
| Rust | Yes | Trait-based design | Yes | Ownership-oriented |
| Go | Yes | Composition-based design | Some functional-style techniques | Concurrent |

**Important:** These categories describe supported techniques, not a guarantee that every language supports every paradigm equally or idiomatically.

---

# 08. Language-Specific Implementation Laboratory 💻

Now we're going to solve the same problem using three different approaches.

## Problem: Calculate the sum of numbers from 1 to 5

Expected output:

```text
15
```

## 8.1 Procedural implementation in C

```c
#include <stdio.h>

int calculateSum(int numbers[], int size) {
    int sum = 0;

    for (int i = 0; i < size; i++) {
        sum += numbers[i];
    }

    return sum;
}

int main() {
    int numbers[] = {1, 2, 3, 4, 5};

    int result = calculateSum(
        numbers,
        5
    );

    printf("%d", result);

    return 0;
}
```

The program uses a function to calculate the sum.

## 8.2 Object-oriented implementation in C++

```cpp
#include <iostream>
#include <vector>

class Calculator {
public:
    int calculateSum(const std::vector<int>& numbers) {
        int sum = 0;

        for (int number : numbers) {
            sum += number;
        }

        return sum;
    }
};

int main() {
    Calculator calculator;

    std::vector<int> numbers = {
        1, 2, 3, 4, 5
    };

    std::cout << calculator.calculateSum(numbers);

    return 0;
}
```

The calculation is represented through an object with an associated operation.

Notice that this example is intentionally simple. A class is not necessarily needed for a single stateless calculation.

## 8.3 Functional-style implementation in Python

```python
from functools import reduce

numbers = [1, 2, 3, 4, 5]

result = reduce(
    lambda a, b: a + b,
    numbers,
    0
)

print(result)
```

The computation is expressed through a reduction operation.

## 8.4 What did we learn?

All three implementations produce:

```text
15
```

But their organisation differs.

| Question | C | C++ | Python |
|---|---|---|---|
| Main organisation | Function | Object and method | Function transformation |
| State | Local variable | Local variable | Reduction accumulator |
| Main idea | Procedure | Object responsibility | Functional-style operation |

The important point is not that one implementation is always superior.

The important point is understanding why different designs exist.

---

# 09. Visualisation and Worked Examples 🎨

## 9.1 The same problem, three mental models

Imagine we want to prepare a meal.

### Procedural thinking 🍳

"What steps should I perform?"

```text
Wash ingredients
      |
      v
Cut ingredients
      |
      v
Cook ingredients
      |
      v
Serve food
```

### Object-oriented thinking 🧑🏻‍🍳

"What entities are involved, and what responsibilities do they have?"

```text
          KITCHEN SYSTEM
                |
       +--------+--------+
       |        |        |
       v        v        v
      Chef   Ingredients Recipe
       |        |        |
    Cook()    State    Instructions
```

### Functional thinking 🧬

"What transformations turn the input into the required output?"

```text
Raw ingredients
       |
       v
Clean ingredients
       |
       v
Prepared ingredients
       |
       v
Cooked food
       |
       v
Finished meal
```

These are different ways to reason about the same broad task.

## 9.2 Interactive paradigm selector

Explore how the same task can be approached using different programming paradigms. 🧠







## 9.3 Key observation

When choosing a paradigm, ask:

- What is the problem?
- What information must be maintained?
- What operations are required?
- How does the system change state?
- What components need to communicate?
- What performance constraints exist?
- How will the software be maintained?

These questions are more useful than simply asking which paradigm is fashionable.

---

# 10. Practical Coding Laboratory 🧪

## Lab 01 — Student Marks Calculator

### Objective

Implement the same problem using procedural, object-oriented and functional-style approaches.

### Requirements

Input:

```text
Marks = 80, 70, 90
```

Expected average:

```text
80
```

### Part A — Procedural

Create:

```text
calculateTotal()
calculateAverage()
displayResult()
```

### Part B — Object-oriented

Create a class:

```text
StudentResult
```

Possible operations:

```text
addMarks()
calculateAverage()
displayResult()
```

### Part C — Functional

Implement a calculation using functions that accept values and return results without changing external state.

### Deliverables

```text
procedural_solution.c
oop_solution.cpp
functional_solution.py
COMPARISON.md
```

---

## Lab 02 — Product Price Processing

Given:

```python
prices = [100, 250, 300, 150, 500]
```

Perform:

1. Calculate the total.
2. Find prices greater than ₹200.
3. Calculate the average.
4. Apply a 10% discount.
5. Display the final values.

Implement the solution in two ways:

- Procedural.
- Functional-style Python.

Compare the readability and organisation.

---

## Lab 03 — Event-Driven Counter

Create a simple web page with:

- Increment button.
- Decrement button.
- Reset button.
- Current counter value.

Use JavaScript event listeners.

Your program should respond to user interactions rather than executing all actions immediately.

---

# 11. Problem-Solving and Optimisation 🧩

## 11.1 Paradigm selection is a design decision

Imagine three software requirements.

### Problem A — Mathematical calculator

The application performs numerical operations.

Potential choice:

Procedural programming or functional-style programming.

Reason:

The main requirement is computation rather than managing a large domain of interacting entities.

### Problem B — Banking application

The application manages:

- Customers.
- Accounts.
- Transactions.
- Payments.

Potential choice:

Object-oriented domain modelling combined with transactional and functional techniques.

Reason:

The system has meaningful entities, responsibilities and relationships.

### Problem C — Live stock-price dashboard

The application responds to incoming market updates.

Potential choice:

Event-driven architecture combined with functional transformations and appropriate state management.

Reason:

Incoming events drive the application's behaviour.

These are initial design recommendations, not complete architecture decisions.

## 11.2 Optimisation is not just reducing lines of code

Compare:

```python
numbers = [1, 2, 3, 4, 5]

result = []

for number in numbers:
    result.append(number * 2)
```

With:

```python
numbers = [1, 2, 3, 4, 5]

result = [number * 2 for number in numbers]
```

The second is more concise.

But fewer lines do not automatically mean faster execution or better architecture.

Performance must be measured.

Maintainability must be evaluated.

Correctness must be verified.

## 11.3 Common design mistakes

| Mistake | Why it is problematic |
|---|---|
| Using OOP everywhere | Creates unnecessary abstractions |
| Writing everything in one function | Makes large systems difficult to maintain |
| Sharing mutable global state excessively | Can introduce hidden dependencies |
| Overusing inheritance | Can create rigid class hierarchies |
| Applying functional abstractions without understanding them | Can reduce readability |
| Choosing a paradigm based only on popularity | Ignores actual requirements |

---

# 12. Requirements and Design Exercise 📋

## Exercise — Online Shopping Application

### Scenario

A company wants to develop an online shopping application.

Users should be able to:

- Browse products.
- Add products to a cart.
- Remove products.
- Calculate totals.
- Place orders.
- Receive order updates.

### Step 1 — Identify system entities

Possible entities:

```text
Customer
Product
ShoppingCart
Order
Payment
Notification
```

### Step 2 — Identify computational activities

Examples:

- Calculate total.
- Apply discounts.
- Validate payment.
- Update inventory.
- Generate notifications.

### Step 3 — Identify suitable approaches

| Requirement | Potential approach |
|---|---|
| Customer and order modelling | OOP |
| Price calculations | Functional-style functions |
| Inventory updates | Transactional state management |
| User interactions | Event-driven |
| Database retrieval | Declarative SQL |

### Step 4 — Document your decision

Create:

```text
PARADIGM_ANALYSIS.md
ARCHITECTURE_DECISION.md
REQUIREMENT_ANALYSIS.md
```

Your documentation should explain why you selected each approach.

---

# 13. Software Development Workflow 🏗️

## 13.1 Professional paradigm selection process

When an engineer receives a new requirement, they should not immediately start writing classes or functions.

A better process is:

```text
       RECEIVE REQUIREMENT
                |
                v
        UNDERSTAND THE PROBLEM
                |
                v
         IDENTIFY DATA AND
          COMPUTATIONAL NEEDS
                |
                v
         ANALYSE COMPLEXITY
                |
                v
       EVALUATE APPROACHES
                |
                v
       COMPARE TRADE-OFFS
                |
                v
        SELECT DESIGN MODEL
                |
                v
        DOCUMENT DECISION
                |
                v
          IMPLEMENT AND TEST
```

## 13.2 Architecture Decision Record

An Architecture Decision Record, or ADR, documents an important technical decision.

Example:

```markdown
# ADR-001: Selecting a Programming Approach

## Context

The application must manage customers,
products, shopping carts and orders.

## Decision

Use object-oriented domain modelling
for the main business entities.

Use functional-style operations for
independent calculations where appropriate.

Use event-driven mechanisms for
user interaction and notifications.

## Alternatives Considered

- Entirely procedural design.
- Entirely object-oriented design.
- Functional-oriented design.

## Reasoning

The application contains persistent
business entities, independent calculations
and event-driven interactions.

A combination of approaches is appropriate.

## Consequences

The system requires clear boundaries
between components and careful state management.
```

An ADR makes technical reasoning visible to other engineers.

---

# 14. Git and GitHub Practice 🐙

## 14.1 Repository structure

Suggested exercise repository:

```text
programming-paradigms-lab/
│
├── README.md
│
├── procedural/
│   └── student_calculator.c
│
├── object-oriented/
│   └── student_calculator.cpp
│
├── functional/
│   └── student_calculator.py
│
├── event-driven/
│   └── counter.js
│
└── documentation/
    ├── PARADIGM_ANALYSIS.md
    └── ARCHITECTURE_DECISION.md
```

## 14.2 Git workflow

```bash
git init

git switch -c feature/paradigm-comparison

git add .

git commit -m "Add comparative programming paradigm examples"

git push -u origin feature/paradigm-comparison
```

Create a pull request.

Explain:

- Which paradigms were implemented.
- What problem was solved.
- How the implementations differ.
- Which approach you recommend.
- Why you recommend it.

## 14.3 Code review questions

A reviewer should consider:

1. Does the implementation satisfy the requirement?
2. Is the selected approach appropriate?
3. Is the code readable?
4. Are responsibilities clearly organised?
5. Is state managed safely?
6. Are tests included?
7. Are alternative approaches documented?

---

# 15. Testing and Quality Assurance 🧪

Different paradigms require testing just as much as any other software.

## 15.1 Procedural testing

Test individual functions.

Example:

```python
def add(a, b):
    return a + b

assert add(2, 3) == 5
assert add(-1, 1) == 0
```

## 15.2 Object-oriented testing

Test object state and behaviour.

```python
class Counter:
    def __init__(self):
        self.value = 0

    def increment(self):
        self.value += 1


counter = Counter()

counter.increment()

assert counter.value == 1
```

## 15.3 Functional testing

Pure functions are often particularly easy to test.

```python
def square(number):
    return number * number


assert square(5) == 25
assert square(0) == 0
assert square(-3) == 9
```

## 15.4 Event-driven testing

Test:

- Whether the event handler is registered.
- Whether the correct event triggers it.
- Whether the expected state changes.
- Whether repeated events behave correctly.
- Whether errors are handled.

## 15.5 Quality comparison

| Quality factor | Important consideration |
|---|---|
| Correctness | Does the implementation produce correct results? |
| Readability | Can developers understand it? |
| Maintainability | Can it be modified safely? |
| Performance | Does it meet performance requirements? |
| Testability | Can behaviour be verified? |
| Modularity | Are responsibilities clearly separated? |
| Reliability | Does it behave consistently? |

---

# 16. Debugging and Code Review 🔍

## 16.1 Debugging paradigm-related problems

Consider a procedural program that uses global variables.

```python
balance = 1000

def withdraw(amount):
    global balance
    balance -= amount
```

Potential problem:

Another function may modify `balance` unexpectedly.

This creates hidden dependencies.

An object-oriented implementation might group account state and operations.

A functional-style implementation might calculate a new balance and return it.

Each approach changes how state is managed.

## 16.2 Review exercise

Review this code:

```python
total = 0

def calculate(numbers):
    global total

    for number in numbers:
        total += number

    return total
```

Questions:

1. What happens if the function is called twice?
2. Does the function depend only on its input?
3. Does it modify external state?
4. How could you make it easier to test?

A possible improvement:

```python
def calculate(numbers):
    total = 0

    for number in numbers:
        total += number

    return total
```

Now the function has local state and does not modify the external `total`.

This is easier to reason about.

---

# 17. Industry Applications 🌍

## 17.1 Systems programming

Systems software often uses procedural and data-oriented techniques.

Examples:

- Operating-system components.
- Device drivers.
- Memory allocators.
- Embedded software.

C and C++ are particularly relevant.

## 17.2 Android development

Android applications frequently combine:

- OOP for application components.
- Event-driven programming for interactions.
- Functional-style transformations.
- Declarative UI approaches.

Kotlin is especially relevant.

## 17.3 Artificial intelligence

AI software may combine:

- Functional data transformations.
- Object-oriented model abstractions.
- Procedural numerical computation.
- Declarative configuration.
- Data-oriented optimisation.

Python is widely used, while C++ and other languages can be important in performance-sensitive components.

## 17.4 Web development

Modern web systems often combine:

- Event-driven interfaces.
- Functional state transformations.
- OOP in backend components.
- Declarative database queries.
- Asynchronous programming.

## 17.5 Game development

Games may combine:

- OOP for high-level entities.
- Event-driven interaction.
- Data-oriented processing.
- Functional transformations.
- Procedural algorithms.

A game engine is a particularly good example of why knowing only one paradigm is insufficient.

---

# 18. Internship-Style Assignment 🧑🏻‍💻

## Assignment ID: STAGE-I-M02-A01

### Project: Multi-Paradigm Student Result System

**Training level:** L1 — Guided Developer Training.

### Scenario

Your team needs a student result processing application.

It must:

1. Accept student marks.
2. Calculate total marks.
3. Calculate average marks.
4. Determine a result category.
5. Display the result.

### Task A — Requirement analysis

Identify:

- Inputs.
- Outputs.
- Computational operations.
- Validation requirements.
- Possible failure conditions.

### Task B — Procedural implementation

Create the system using functions.

### Task C — Object-oriented implementation

Create a `StudentResult` abstraction with appropriate data and operations.

### Task D — Functional implementation

Implement independent transformations using functions.

### Task E — Comparative analysis

Compare:

- Code organisation.
- Readability.
- State management.
- Reusability.
- Testing.
- Extensibility.

### Task F — Professional documentation

Create:

```text
PROJECT_REQUIREMENTS.md
PROCEDURAL_DESIGN.md
OOP_DESIGN.md
FUNCTIONAL_DESIGN.md
PARADIGM_COMPARISON.md
FINAL_RECOMMENDATION.md
```

### Acceptance criteria

- All implementations produce correct results.
- Invalid inputs are handled.
- The comparison is based on evidence.
- Design decisions are justified.
- Another developer can understand the documentation.

---

# 19. Engineering Challenge 🚀

## Challenge: Design a Multi-Paradigm Smart University System

This is your larger engineering exercise.

### Scenario

A university wants one application that manages:

- Students.
- Courses.
- Attendance.
- Examination results.
- Notifications.
- Academic reports.

### Your mission

Design an architecture that uses multiple programming approaches where appropriate.

### Suggested architecture

```text
              UNIVERSITY SYSTEM
                      |
        +-------------+-------------+
        |             |             |
        v             v             v
      DOMAIN       PROCESSING     EVENTS
       MODEL          ENGINE        |
        |             |             |
        v             v             v
      OOP          Functional    Event-driven
        |             |             |
        +-------------+-------------+
                      |
                      v
                DATA STORAGE
                      |
                      v
                  DATABASE
```

This is an illustrative architecture, not a prescribed implementation.

### Advanced questions

1. Which components should be represented using objects?
2. Which operations should be implemented as independent functions?
3. Which activities should respond to events?
4. Where should shared state be maintained?
5. How should concurrent updates be handled?
6. Which operations should be transactional?
7. How should the system be tested?
8. How would you measure performance?
9. How would you document architectural decisions?
10. Could a purely OOP architecture be unnecessarily complicated?

### Final deliverable

Produce a technical architecture document that justifies your chosen programming approaches.

---

# 20. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Questions

1. Define a programming paradigm.
2. Explain imperative programming.
3. Explain declarative programming.
4. What is procedural programming?
5. What is structured programming?
6. Define Object-Oriented Programming.
7. Explain functional programming.
8. What is event-driven programming?
9. What is logic programming?
10. What is data-oriented design?

### T2 — Comparison Questions

1. Differentiate between procedural and OOP.
2. Differentiate between imperative and declarative programming.
3. Explain pure and impure functions.
4. What is immutability?
5. Differentiate between OOP and functional programming.
6. Explain why C++ is considered multi-paradigm.
7. Why is event-driven programming useful in interactive applications?

### T3 — Logical Questions

1. Can a program combine multiple paradigms?
2. Can OOP use functional techniques?
3. Can a procedural program be well structured?
4. Does functional programming prohibit all state?
5. Is data-oriented design identical to procedural programming?

### T4 — Programming Questions

1. Implement a sum calculator procedurally.
2. Implement a student result calculator using OOP.
3. Implement a list transformation using functional-style Python.
4. Create an event-driven counter using JavaScript.

### T5 — Engineering Questions

Given an online shopping application:

- Analyse its requirements.
- Identify computational responsibilities.
- Select appropriate programming approaches.
- Justify your decisions.
- Identify possible trade-offs.

## Professional Assessment

| Assessment | Expected capability |
|---|---|
| P1 — Requirements | Understand software requirements |
| P2 — Analysis | Identify computational needs |
| P3 — Design | Compare alternative approaches |
| P4 — Documentation | Explain technical decisions |
| P5 — Presentation | Defend design choices |

---

# 21. Mastery and Progress Tracker 📈

Documentation completion and actual learning mastery must be tracked independently.

| Level | Meaning |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

## Module 02 checklist

- [ ] Understand programming paradigms.
- [ ] Understand imperative programming.
- [ ] Understand declarative programming.
- [ ] Understand procedural programming.
- [ ] Understand structured programming.
- [ ] Understand OOP.
- [ ] Understand functional programming.
- [ ] Understand pure functions.
- [ ] Understand immutability.
- [ ] Understand higher-order functions.
- [ ] Understand event-driven programming.
- [ ] Understand logic programming.
- [ ] Understand data-oriented design.
- [ ] Compare multiple paradigms.
- [ ] Implement comparative examples.
- [ ] Complete the student result laboratory.
- [ ] Complete the professional assignment.
- [ ] Complete the engineering challenge.
- [ ] Justify a paradigm-selection decision.

### Mastery record

```text
Module: 02

Title:
Programming Paradigms — Procedural,
Object-Oriented and Functional

Documentation Status: Not Started

Conceptual Mastery: L0
Implementation Mastery: L0
Problem-Solving Mastery: L0
Professional Mastery: L0

Technical Assessment: Pending
Professional Assessment: Pending

Engineering Evidence: Pending

Overall Mastery: L0
```

---

# 22. Completion Criteria and Next Steps 🏁

## 22.1 When is this module complete?

You should be able to:

- Explain what a programming paradigm is.
- Explain why different paradigms exist.
- Distinguish imperative and declarative approaches.
- Explain procedural programming.
- Explain structured programming.
- Explain object-oriented programming.
- Explain functional programming.
- Understand event-driven programming.
- Recognise logic programming.
- Understand data-oriented design.
- Compare programming approaches.
- Implement the same problem using different approaches.
- Select a suitable approach based on requirements.
- Document your technical decisions.

## 22.2 Common misconceptions 🚫

| Misconception | Correct understanding |
|---|---|
| Every program must use OOP | Paradigm selection depends on the problem |
| Procedural programming is outdated | It remains useful in many domains |
| Functional programming means no variables | It emphasises controlled state and expressions |
| Declarative programming means no execution steps | The execution engine still performs operations |
| Event-driven programming is only JavaScript | It exists across many languages and systems |
| Every language supports paradigms identically | Language capabilities and idioms differ |
| More paradigms mean better software | Appropriate use matters more than quantity |
| Functional and OOP techniques cannot coexist | They can be combined effectively |

## 22.3 Next module ➡️

**Module 03 — Objects, Identity, State and Behaviour.**

We will go deeper into the fundamental structure of objects.

You will understand:

- What makes an object an object?
- How is object identity different from object equality?
- How does object state change?
- How do objects interact?
- What happens when multiple references point to an object?
- How do different languages represent object identity and behaviour?

---

# Final Mental Model 🧠

Remember the entire module through this model:

```text
                A PROBLEM
                    |
                    v
           HOW SHOULD WE THINK?
                    |
          +---------+---------+
          |                   |
          v                   v
       IMPERATIVE          DECLARATIVE
          |                   |
     +----+----+         +----+----+
     |         |         |         |
     v         v         v         v
 Procedural   OOP    Functional  Logic
     |
     v
 Structured control


       OTHER IMPORTANT APPROACHES

       Event-driven
       Data-oriented
       Multi-paradigm
```

Different approaches provide different ways to organise computation.

The best solution is the one that satisfies the requirements while remaining correct, understandable, maintainable and appropriate for its operating environment.

---

## Module 02 — Final Reminder ❤️

Here's the mindset I want you to develop:

Don't become the developer who asks:

"How can I use OOP here?"

Become the developer who asks:

"What is this problem actually asking me to solve, and which programming approach will solve it most effectively?"

That small difference separates someone who merely knows programming syntax from someone who is developing real software-engineering judgement. 🧑🏻‍💻

**Understand the problem. Choose the paradigm. Design the solution. Implement it. Test it. Defend your decision.** 🚀
