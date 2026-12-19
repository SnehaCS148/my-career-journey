# Module 06 — Choosing the Right Programming Paradigm 🧠

![Module](https://img.shields.io/badge/Module-06-9b72cf)
![Stage](https://img.shields.io/badge/Stage-I%20%7C%20Foundations-e8a0bf)
![Focus](https://img.shields.io/badge/Focus-Paradigm%20Selection-6c9bcf)
![Training](https://img.shields.io/badge/Training-Technical%20%2B%20Professional-7b9acc)

> **Core philosophy:** Select a programming paradigm and language according to the problem's requirements, constraints, complexity, performance characteristics, maintainability needs and engineering context—not personal habit or popularity. 🚀

---

# 01. Module Introduction and Learning Objectives 🎯

## 1.1 The biggest question in software engineering 🤔

Imagine someone gives you five projects:

1. Build an operating system kernel. 🖥️
2. Build an AI-powered data analysis tool. 🤖
3. Build an interactive banking application. 🏦
4. Build a high-performance graphics engine. 🎮
5. Build a website that manages thousands of users. 🌐

Would you use exactly the same programming language and programming paradigm for every project?

Probably not.

Why?

Because each project has different requirements.

An operating system kernel has different constraints from an AI data analysis tool.

A graphics engine has different performance requirements from a small automation script.

A web application has different architectural concerns from a microcontroller program.

**The programming approach must fit the problem.** 🧠

## 1.2 What is programming paradigm selection?

Programming paradigm selection is the process of evaluating a software problem and choosing an appropriate programming model or combination of models for implementing its solution.

It involves understanding:

- The nature of the problem.
- The required behaviour.
- Data and state management.
- Performance requirements.
- Memory constraints.
- Maintainability.
- Team expertise.
- Language ecosystem.
- Deployment environment.

## 1.3 Learning objectives

### Technical objectives 💻

After completing this module, you should be able to:

1. Understand programming paradigm selection.
2. Compare procedural programming and OOP.
3. Understand when functional programming is useful.
4. Understand declarative programming.
5. Understand event-driven programming.
6. Understand data-oriented programming.
7. Understand multiparadigm programming.
8. Identify the strengths and limitations of different paradigms.
9. Understand language selection.
10. Compare C++, Java, Python, JavaScript, Go, Rust and other languages.
11. Evaluate performance and memory requirements.
12. Understand maintainability and scalability.
13. Understand technical trade-offs.
14. Create basic Architecture Decision Records.
15. Justify technology choices professionally.

### Professional objectives 🧑🏻‍💻

You should also be able to:

- Analyse a project before selecting its technology.
- Understand client and stakeholder constraints.
- Evaluate alternative approaches.
- Identify risks.
- Compare implementation costs.
- Explain technology decisions.
- Document architectural trade-offs.
- Avoid unnecessary technological complexity.
- Defend engineering decisions during reviews.

---

# 02. Prerequisites and Knowledge Connections 🔗

Let's connect our previous modules.

| Module | Knowledge | Connection |
|---|---|---|
| 01 | Introduction to OOP | Understand object-oriented programming |
| 02 | Programming paradigms | Understand different programming approaches |
| 03 | Objects, identity, state and behaviour | Understand object modelling |
| 04 | Four pillars of OOP | Understand OOP mechanisms |
| 05 | Object-oriented analysis and problem modelling | Understand software requirements and domain models |

We now have enough foundational knowledge to ask:

**Which programming approach should solve a particular problem?**

---

# 03. Real-World Problem and Industry Context 🌍

## 3.1 The technology-selection problem

Imagine a startup wants to build a food delivery application.

The requirements include:

- Customer registration.
- Restaurant management.
- Order processing.
- Payment processing.
- Live delivery tracking.
- Notifications.
- Analytics.

A developer proposes:

> Let's build everything in C++ because it's fast.

Another developer proposes:

> Let's use Python because it's easy.

A third developer proposes:

> Let's use JavaScript because the application needs a website.

Who is correct?

None of them has provided enough reasoning.

They are choosing technology before understanding the complete engineering requirements.

A better approach is to investigate:

- Which components need high performance?
- Which components need rapid development?
- What platform must be supported?
- What frameworks are available?
- What does the team already understand?
- What security requirements exist?
- What is the expected traffic?
- How will the application be maintained?

The answer may be a combination of languages and paradigms.

## 3.2 Technology selection is an engineering decision

A programming language is a tool.

A programming paradigm is a way of structuring computational solutions.

An architecture describes how the software components are organised.

These are related, but they are not the same thing.

### Important distinction

| Concept | Meaning | Example |
|---|---|---|
| Programming language | Language used to write software | C++, Java, Python |
| Programming paradigm | Style or model of programming | OOP, procedural, functional |
| Framework | Reusable software infrastructure | Spring, Django |
| Architecture | Organisation of software components | Layered architecture |
| Design pattern | Reusable design solution | Factory, Observer |

A project may use one programming language, multiple paradigms, several frameworks and multiple architectural patterns.

---

# 04. Conceptual Foundations 📚

# 4.1 What is a programming paradigm? 🧠

A programming paradigm is a fundamental style or model of organising and expressing computation.

Let's understand this through a simple example.

Suppose you need to calculate the total price of three products.

There are different ways to solve this problem.

### Procedural approach

Write instructions that perform the calculation.

### Object-oriented approach

Represent products and shopping carts as objects with data and behaviour.

### Functional approach

Transform a collection of product prices using functions.

### Declarative approach

Describe the result or rules you want without explicitly specifying every operational step.

The problem remains similar.

The approach changes.

## 4.1.1 One problem, multiple perspectives

```text
              SAME PROBLEM
             Calculate total
                   |
        +----------+----------+
        |          |          |
        v          v          v
    PROCEDURAL    OOP      FUNCTIONAL
        |          |          |
        v          v          v
    Instructions Objects   Functions
        |          |          |
        +----------+----------+
                   |
                   v
              SAME RESULT
```

This is why understanding paradigms matters.

---

# 4.2 Procedural programming ⚙️

## 4.2.1 What is procedural programming?

Procedural programming organises software around procedures or functions that perform operations on data.

A procedure is a sequence of instructions that performs a task.

Think of a cooking recipe.

1. Take ingredients.
2. Prepare them.
3. Cook them.
4. Serve the food.

The process is organised as a sequence of operations.

### Example

```cpp
#include <iostream>

int calculateTotal(int a, int b) {
    return a + b;
}

int main() {
    int total = calculateTotal(100, 200);

    std::cout << total;

    return 0;
}
```

Output:

```text
300
```

The program is organised around functions.

## 4.2.2 When is procedural programming useful?

- Small utilities.
- Mathematical calculations.
- Simple automation.
- Algorithms.
- Embedded applications.
- Systems programming components.
- Applications with straightforward data flows.

## 4.2.3 Limitations

In large systems, poorly organised procedural code can lead to:

- Shared-state problems.
- Repeated logic.
- Difficult maintenance.
- Excessive dependencies.
- Unclear responsibilities.

However, procedural programming is not inherently bad.

It is an appropriate approach for many problems.

---

# 4.3 Object-oriented programming 🏛️

## 4.3.1 What is OOP?

Object-oriented programming organises software around objects that combine state and behaviour.

Example:

```cpp
class BankAccount {
private:
    double balance = 0;

public:
    void deposit(double amount) {
        if (amount > 0) {
            balance += amount;
        }
    }

    double getBalance() const {
        return balance;
    }
};
```

Here:

- `balance` represents state.
- `deposit()` represents behaviour.
- The class defines the structure and operations.

## 4.3.2 When is OOP useful?

- Complex domain models.
- Enterprise applications.
- Large application systems.
- GUI applications.
- Simulation software.
- Systems with interacting entities.
- Applications requiring extensible interfaces.

## 4.3.3 Limitations

OOP can become problematic when:

- Class hierarchies become excessively deep.
- Objects contain too many responsibilities.
- Inheritance is overused.
- Simple problems receive unnecessary abstractions.
- Excessive object creation increases complexity or overhead.

OOP is a tool, not a universal solution.

---

# 4.4 Functional programming 🧩

## 4.4.1 What is functional programming?

Functional programming is a programming paradigm that emphasises functions, expressions, immutability and controlled handling of side effects.

Let's break that down.

### Functions

A function accepts input and produces output.

```python
def square(number):
    return number * number
```

### Immutability

Immutable data cannot be changed after creation.

For example, instead of modifying an existing list, create a new list containing the desired values.

### Pure functions

A pure function:

1. Produces the same output for the same input.
2. Does not produce externally observable side effects.

Example:

```python
def add(a, b):
    return a + b
```

Calling:

```python
add(10, 20)
```

always produces:

```text
30
```

### Higher-order functions

A higher-order function accepts another function as an argument or returns a function.

Example:

```python
numbers = [1, 2, 3, 4]

squares = list(map(lambda x: x * x, numbers))

print(squares)
```

Output:

```text
[1, 4, 9, 16]
```

## 4.4.2 When is functional programming useful?

- Data transformations.
- Parallel computation.
- Mathematical processing.
- Event processing.
- Distributed systems.
- Applications where predictable function behaviour is valuable.

## 4.4.3 Limitations

- Some problems naturally involve complex mutable state.
- Functional concepts can be unfamiliar to beginners.
- Purely functional approaches may require different modelling techniques.
- Poorly designed functional code can still become difficult to maintain.

---

# 4.5 Declarative programming 📝

## 4.5.1 What is declarative programming?

Declarative programming describes what result or condition is desired rather than explicitly detailing every step used to produce it.

Imagine telling someone:

> I want a list of students whose marks are greater than 80.

You describe the required result.

You don't necessarily specify the complete internal algorithm.

### SQL example

```sql
SELECT name
FROM students
WHERE marks > 80;
```

You describe which records you want.

The database engine determines how to execute the query.

## 4.5.2 Imperative versus declarative

### Imperative approach

```python
numbers = [1, 2, 3, 4, 5]

result = []

for number in numbers:
    if number > 3:
        result.append(number)

print(result)
```

### Declarative-style approach

```python
numbers = [1, 2, 3, 4, 5]

result = [n for n in numbers if n > 3]

print(result)
```

Output:

```text
[4, 5]
```

The second example expresses the desired collection more directly.

Python supports multiple styles; this example illustrates a more declarative expression, not a separate language.

---

# 4.6 Event-driven programming ⚡

## 4.6.1 What is event-driven programming?

Event-driven programming structures application behaviour around events.

An event is something that happens and may trigger a response.

Examples:

- User clicks a button.
- Keyboard key is pressed.
- File is downloaded.
- Network message arrives.
- Timer expires.
- Sensor detects movement.

### Real-world analogy

Imagine a doorbell.

Someone presses the button.

The doorbell detects the event.

The bell produces a sound.

```text
       BUTTON PRESSED
              |
              v
         EVENT DETECTED
              |
              v
        EVENT HANDLER
              |
              v
         PLAY SOUND
```

### JavaScript example

```javascript
const button = document.querySelector("#submit");

button.addEventListener("click", () => {
    console.log("Button clicked!");
});
```

The callback runs when the click event occurs.

## 4.6.2 Applications

- Web applications.
- Graphical interfaces.
- Games.
- Real-time systems.
- IoT devices.
- Notification systems.

---

# 4.7 Data-oriented programming and design 📊

## 4.7.1 What is data-oriented design?

Data-oriented design organises computation around how data is represented, accessed, transformed and processed efficiently.

It places significant emphasis on:

- Data layout.
- Memory locality.
- Cache behaviour.
- Access patterns.
- Processing large collections efficiently.

This approach is particularly relevant in performance-sensitive software.

### Object-oriented versus data-oriented perspective

Imagine processing thousands of game entities.

An object-oriented model might represent each entity as an object containing several fields.

A data-oriented design might organise frequently accessed fields into contiguous arrays.

This can improve memory access patterns in suitable workloads.

### Array of Structures

```cpp
struct Entity {
    float x;
    float y;
    float health;
};

Entity entities[1000];
```

### Structure of Arrays

```cpp
float x[1000];
float y[1000];
float health[1000];
```

These layouts have different memory-access characteristics.

Neither is automatically better for every workload.

The appropriate design depends on how the data is processed.

---

# 4.8 Multiparadigm programming 🔀

## 4.8.1 What is multiparadigm programming?

Multiparadigm programming combines multiple programming paradigms within the same language or software system.

Many modern programming languages support multiple styles.

Examples:

- C++ supports procedural, object-oriented, generic and functional techniques.
- Python supports procedural, object-oriented and functional programming.
- JavaScript supports procedural, object-oriented and functional techniques.
- Scala combines object-oriented and functional programming.

### Example

A shopping application might use:

```text
             SHOPPING APPLICATION
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
          OOP      FUNCTIONAL   EVENT-DRIVEN
          |           |           |
          v           v           v
       Products    Price       User clicks
       Orders      filtering   Notifications
       Customers   Tax rules   UI updates
```

The application does not need to use exactly one paradigm.

Different parts can use different techniques.

---

# 4.9 Choosing between programming paradigms 🔍

Now we reach the central topic.

How do we choose?

Start by understanding the problem.

## 4.9.1 Problem characteristics

| Problem characteristic | Potentially suitable approach |
|---|---|
| Simple sequential operations | Procedural |
| Complex entities and domain relationships | OOP |
| Transformations over collections | Functional |
| Event and user interaction | Event-driven |
| Querying and describing data | Declarative |
| Large-scale data processing | Data-oriented or functional techniques |
| Mixed application requirements | Multiparadigm |

These are starting points, not mandatory rules.

## 4.9.2 Decision-making questions

Ask:

1. What does the software need to accomplish?
2. Is the problem centred around data transformations or interacting entities?
3. Does the application maintain complex state?
4. Are there strict performance requirements?
5. Is memory constrained?
6. Does the application respond to events?
7. Does the team need rapid development?
8. Which libraries and frameworks are available?
9. What are the deployment requirements?
10. How will the software be maintained?

---

# 4.10 Choosing a programming language 🌐

A programming paradigm and programming language are different decisions.

After understanding the paradigm, you also need to select an appropriate language.

## 4.10.1 C++

Common uses:

- Systems programming.
- Game engines.
- Embedded software.
- High-performance applications.
- Graphics and simulation.

Important characteristics:

- Fine-grained memory and resource management.
- High-performance capabilities.
- Multiple programming paradigms.
- Native compilation.

## 4.10.2 Java

Common uses:

- Enterprise applications.
- Backend systems.
- Android development foundations.
- Large-scale business software.

Important characteristics:

- JVM ecosystem.
- Static typing.
- Garbage collection.
- Mature development tooling.

## 4.10.3 Python

Common uses:

- AI and machine learning.
- Automation.
- Data science.
- Backend applications.
- Scripting.

Important characteristics:

- Dynamic typing.
- Extensive libraries.
- Rapid development.
- Multiple programming styles.

## 4.10.4 JavaScript and TypeScript

Common uses:

- Web applications.
- Frontend development.
- Backend development.
- Interactive interfaces.

Important characteristics:

- Event-driven execution patterns.
- Dynamic JavaScript runtime.
- TypeScript static type checking.
- Large web ecosystem.

## 4.10.5 Rust

Common uses:

- Systems programming.
- Performance-sensitive software.
- Memory-safe infrastructure.
- Command-line tools.
- Embedded development.

Important characteristics:

- Ownership.
- Borrowing.
- Strong static type system.
- No traditional garbage collector requirement.

## 4.10.6 Go

Common uses:

- Cloud infrastructure.
- Network services.
- Backend systems.
- Distributed applications.

Important characteristics:

- Simplicity.
- Concurrency support.
- Garbage collection.
- Composition and interfaces.

## 4.10.7 Language comparison

| Language | Typing model | Memory model | Important strengths |
|---|---|---|---|
| C++ | Static | Manual control and RAII | Performance and systems control |
| Java | Static | Garbage collected | Enterprise ecosystem |
| Python | Dynamic | Automatic management | Productivity and libraries |
| JavaScript | Dynamic | Automatic management | Web ecosystem |
| TypeScript | Static checking over JavaScript | JavaScript runtime management | Large application maintainability |
| Rust | Static | Ownership and borrowing | Memory safety and performance |
| Go | Static | Garbage collected | Network and infrastructure software |
| Kotlin | Static | JVM or platform-dependent | Modern application development |

No language is universally best.

---

# 4.11 Performance versus productivity ⚖️

This is an important engineering trade-off.

Suppose you need to create a small automation script.

Would you spend several weeks designing a complicated C++ architecture?

Probably not.

Python may be a better choice because it provides rapid development and extensive libraries.

Now suppose you need a performance-critical component with strict memory and latency constraints.

C++ or Rust may be more appropriate candidates.

### Trade-off model

```text
        RAPID DEVELOPMENT
                |
                v
       Python / JavaScript
                |
                |
                |
       C++ / Rust
                |
                v
     LOW-LEVEL CONTROL
```

This is only an illustrative spectrum.

Performance depends on the workload, implementation, runtime, compiler, libraries and deployment environment.

Do not assume that every C++ program is faster than every Python program.

---

# 4.12 Maintainability and scalability 🏗️

## Maintainability

Maintainability describes how easily software can be understood, modified, tested and repaired.

Good maintainability requires:

- Clear responsibilities.
- Understandable code.
- Suitable abstractions.
- Consistent conventions.
- Automated tests.
- Good documentation.

## Scalability

Scalability describes a system's ability to handle increased workload or growth.

Examples:

- More users.
- More requests.
- More stored information.
- More devices.
- More services.

Choosing a programming language alone does not guarantee scalability.

Architecture, infrastructure, algorithms, database design and operational practices also matter.

---

# 4.13 Runtime, memory and deployment constraints 🖥️

Different environments impose different requirements.

Consider:

### Desktop application

May have:

- Relatively powerful hardware.
- Larger memory capacity.
- Direct user interaction.

### Embedded device

May have:

- Limited memory.
- Limited processing power.
- Strict timing requirements.
- Hardware-specific constraints.

### Mobile application

May have:

- Battery limitations.
- Memory restrictions.
- Platform-specific APIs.
- Background execution restrictions.

### Cloud service

May have:

- High concurrency.
- Network latency.
- Distributed dependencies.
- Scaling requirements.
- Operational costs.

The deployment environment can strongly influence technology selection.

---

# 4.14 When should you NOT use OOP? 🚫

This is an especially important question.

OOP is useful, but not every problem benefits from object-oriented modelling.

### Situation 1 — Simple mathematical calculation

A small function may be sufficient.

```python
def calculate_area(length, width):
    return length * width
```

Creating five classes for this simple operation may be unnecessary.

### Situation 2 — Data transformation

Functional operations may express the problem more clearly.

```python
numbers = [1, 2, 3, 4]

squares = [x * x for x in numbers]
```

### Situation 3 — Performance-sensitive data processing

A data-oriented design may provide better memory locality and processing efficiency.

### Situation 4 — Simple automation

Procedural scripts are often perfectly suitable.

### Situation 5 — Highly constrained embedded software

The design may favour straightforward data structures and predictable execution over elaborate object hierarchies.

### Engineering principle

Use the simplest approach that satisfies the requirements without compromising important quality attributes.

---

# 05. Mathematical and Logical Foundations 🧮

## 5.1 Technology selection as an optimisation problem

Imagine evaluating a language using several factors:

- Performance.
- Maintainability.
- Development speed.
- Ecosystem.
- Security.
- Deployment compatibility.

We can express an illustrative scoring model:

\[
Score(L) =
w_pP(L)+
w_mM(L)+
w_dD(L)+
w_eE(L)+
w_sS(L)
\]

Where:

- \(L\) represents a candidate language.
- \(P\) represents performance suitability.
- \(M\) represents maintainability.
- \(D\) represents development productivity.
- \(E\) represents ecosystem suitability.
- \(S\) represents security and safety suitability.
- \(w\) values represent project-specific importance weights.

The weights depend on the actual project.

### Example

For a small automation tool:

```text
Development speed: High importance
Performance:       Lower importance
Ecosystem:         High importance
```

For a real-time embedded controller:

```text
Timing predictability: High importance
Memory control:        High importance
Hardware compatibility: High importance
```

The same scoring weights should not be applied blindly to every project.

## 5.2 Constraints

Technology selection must also satisfy hard constraints.

For example:

```text
Required platform: Android
Available memory: Limited
Required language: Kotlin or Java
External dependencies: Restricted
```

A language that violates a mandatory platform requirement should be rejected regardless of its general popularity.

---

# 06. Internal Working and Architecture ⚙️

## 6.1 A practical technology-selection workflow

```text
              PROJECT IDEA
                   |
                   v
            REQUIREMENT ANALYSIS
                   |
                   v
           IDENTIFY CONSTRAINTS
                   |
                   v
          IDENTIFY PROBLEM TYPE
                   |
                   v
          EVALUATE PARADIGMS
                   |
                   v
          EVALUATE LANGUAGES
                   |
                   v
           COMPARE ALTERNATIVES
                   |
                   v
          IDENTIFY RISKS / COSTS
                   |
                   v
          DOCUMENT THE DECISION
                   |
                   v
             IMPLEMENT SYSTEM
```

## 6.2 Example: Selecting technology for an AI application

Suppose a project requires:

- Data processing.
- Machine learning.
- API development.
- A web interface.

A possible architecture:

```text
               AI APPLICATION
                     |
          +----------+----------+
          |                     |
          v                     v
       BACKEND               FRONTEND
          |                     |
          v                     v
        Python              TypeScript
          |                     |
          v                     v
      AI / ML Model          Web UI
          |
          v
      DATA PROCESSING
```

This is an illustrative architecture.

The final choice must depend on the actual deployment, performance and integration requirements.

## 6.3 Example: Selecting technology for a systems component

Suppose a component requires:

- Predictable resource ownership.
- Low-level memory access.
- High performance.
- Integration with hardware interfaces.

C++ and Rust may be suitable candidates.

The decision should compare:

- Existing codebase.
- Toolchain support.
- Platform support.
- Team expertise.
- Safety requirements.
- Runtime constraints.
- Available libraries.

The language should follow the requirements, not the other way around.

---

# 07. Multi-Language Engineering Comparison 🌐

## 7.1 Same task, different language choices

Task: Read a collection of numbers and calculate the average.

### C++

```cpp
#include <iostream>
#include <vector>

int main() {
    std::vector<double> values = {10, 20, 30};

    double sum = 0;

    for (double value : values) {
        sum += value;
    }

    double average = sum / values.size();

    std::cout << average;

    return 0;
}
```

### Python

```python
values = [10, 20, 30]

average = sum(values) / len(values)

print(average)
```

### JavaScript

```javascript
const values = [10, 20, 30];

const average =
    values.reduce((sum, value) => sum + value, 0)
    / values.length;

console.log(average);
```

The same logical problem can be solved using different language features and styles.

The best choice depends on the larger application context.

---

# 08. Practical Coding Laboratory 🧪

## Lab 01 — Implement the same problem using three paradigms

Problem:

Calculate the total price of products.

### Procedural implementation

Use functions and ordinary data structures.

### OOP implementation

Create:

- Product.
- ShoppingCart.

### Functional implementation

Use immutable transformations and functions to calculate totals.

### Comparison

Document:

- Code clarity.
- Reusability.
- Complexity.
- Testing.
- Extensibility.

## Lab 02 — Event-driven application

Build a simple counter.

Requirements:

- Display a counter.
- Increment when a button is clicked.
- Decrement when another button is clicked.
- Reset the counter.

Use JavaScript event listeners.

## Lab 03 — Data-oriented experiment

Create 100,000 records.

Compare:

- Array of Structures.
- Structure of Arrays.

Measure execution time for an identical workload.

Keep the experiment controlled and repeat it several times.

Do not assume one layout is universally faster.

## Lab 04 — Language comparison

Implement the same small feature in:

- C++.
- Java.
- Python.

Compare:

- Development effort.
- Type system.
- Memory management.
- Error handling.
- Testing.
- Available libraries.

---

# 09. Innovative Visualisation and Decision Lab 🎨

## 9.1 The paradigm selector

Imagine that programming paradigms are different tools in an engineering toolbox.

```text
              ENGINEERING TOOLBOX
                       |
        +--------------+--------------+
        |              |              |
        v              v              v
    PROCEDURAL        OOP         FUNCTIONAL
        |              |              |
     Steps and      Objects and    Functions and
     operations     relationships  transformations
        |              |              |
        +--------------+--------------+
                       |
              ADDITIONAL TOOLS
                       |
            +----------+----------+
            |          |          |
            v          v          v
        DECLARATIVE  EVENT-DRIVEN DATA-ORIENTED
```

You don't use a hammer to solve every construction problem.

Likewise, you don't use one programming paradigm for every software problem.

## 9.2 Interactive engineering decision simulator

Try selecting an engineering scenario and see which approaches deserve consideration.







---

# 10. Practical Engineering Exercises 🧪

## Exercise 01 — Select a paradigm

For each problem, identify suitable paradigms and explain why.

| Problem | Your task |
|---|---|
| Calculator | Evaluate procedural and functional approaches |
| Banking system | Evaluate OOP and functional techniques |
| Web interface | Evaluate event-driven and declarative techniques |
| Data analytics | Evaluate functional and data-oriented techniques |
| Operating system | Evaluate procedural and systems-oriented approaches |
| Game engine | Evaluate OOP and data-oriented techniques |

Do not simply write one paradigm as the answer.

Explain the trade-offs.

## Exercise 02 — Select a language

For each project, identify at least two candidate languages.

Then compare:

- Platform support.
- Ecosystem.
- Performance.
- Memory model.
- Developer productivity.
- Maintainability.
- Security.

## Exercise 03 — Build a multiparadigm application

Create a small task manager.

Use:

- OOP for task entities.
- Functional techniques for filtering and sorting.
- Event-driven programming for user interactions.
- Declarative queries for data retrieval where appropriate.

Document where each paradigm is used.

---

# 11. Problem-Solving and Optimisation 🧩

## 11.1 Avoid technology-first thinking

Incorrect approach:

```text
I know Python.
      |
      v
Use Python for everything.
```

Better approach:

```text
Understand the problem.
        |
        v
Identify constraints.
        |
        v
Compare alternatives.
        |
        v
Select suitable technology.
        |
        v
Validate the decision.
```

## 11.2 Avoid unnecessary complexity

A small script does not necessarily need:

- Multiple architectural layers.
- Complex inheritance hierarchies.
- Dependency injection frameworks.
- Distributed services.
- A complicated plugin architecture.

Use complexity only when requirements justify it.

## 11.3 Measure performance

Never select a technology based only on assumptions about speed.

Use:

- Profilers.
- Benchmarks.
- Memory analysis.
- Load testing.
- Latency measurements.

Measure the actual workload.

## 11.4 Consider total cost

Technology decisions also affect:

- Development time.
- Maintenance cost.
- Infrastructure cost.
- Training cost.
- Dependency management.
- Security updates.
- Hiring and team availability.

A technically powerful solution may still be inappropriate if it creates unreasonable operational complexity.

---

# 12. Requirements and Design Exercise 📋

## Project: Smart University Platform

### Scenario

The university wants a platform supporting:

- Student management.
- Course registration.
- Examination records.
- Notifications.
- Academic analytics.
- Web access.

### Task A — Identify constraints

Document:

- Expected user count.
- Supported platforms.
- Data sensitivity.
- Performance expectations.
- Deployment requirements.

### Task B — Identify possible paradigms

Consider:

- OOP for domain modelling.
- Functional techniques for data transformations.
- Event-driven techniques for notifications.
- Declarative queries for database access.

### Task C — Identify candidate languages

Evaluate:

- Java.
- Kotlin.
- Python.
- TypeScript.
- C++ where justified.

### Task D — Compare alternatives

Explain why a particular component should use a particular technology.

### Task E — Document risks

Identify:

- Skill gaps.
- Dependency risks.
- Performance risks.
- Integration complexity.
- Maintenance costs.

---

# 13. Software Development Workflow 🏗️

## 13.1 Professional technology-selection workflow

```text
             PROJECT REQUIREMENTS
                      |
                      v
              PROBLEM ANALYSIS
                      |
                      v
              CONSTRAINT ANALYSIS
                      |
                      v
              PARADIGM SELECTION
                      |
                      v
               LANGUAGE SELECTION
                      |
                      v
              ARCHITECTURE DESIGN
                      |
                      v
               RISK EVALUATION
                      |
                      v
              DECISION DOCUMENT
                      |
                      v
               IMPLEMENTATION
                      |
                      v
             PERFORMANCE VALIDATION
                      |
                      v
               DESIGN REVIEW
```

## 13.2 Architecture Decision Records

Professional engineering teams often document important technical decisions using Architecture Decision Records (ADRs).

An ADR captures:

- Context.
- Problem.
- Decision.
- Alternatives.
- Consequences.

### Example ADR

```markdown
# ADR-001: Select Python for the Analytics Service

## Status
Proposed

## Context
The university platform requires an analytics service
that processes academic records and generates reports.

## Decision
Use Python for the initial analytics implementation.

## Alternatives
- Java
- C++
- Python

## Reasons
- Suitable data-processing ecosystem.
- Rapid development.
- Existing team familiarity.

## Consequences
- Native dependencies must be managed.
- Performance must be measured.
- Critical workloads may require optimisation.

## Review Conditions
Revisit the decision if measured workload requirements
cannot be satisfied.
```

The decision is provisional until validated against the actual requirements.

---

# 14. Git and GitHub Practice 🐙

## 14.1 Suggested repository structure

```text
paradigm-selection-project/
│
├── README.md
│
├── requirements/
│   └── PROJECT_REQUIREMENTS.md
│
├── research/
│   ├── PARADIGM_COMPARISON.md
│   └── LANGUAGE_COMPARISON.md
│
├── architecture/
│   ├── ARCHITECTURE.md
│   └── ADR-001.md
│
├── experiments/
│   ├── procedural/
│   ├── object-oriented/
│   └── functional/
│
└── review/
    └── TECHNICAL_REVIEW.md
```

## 14.2 Git workflow

```bash
git switch -c feature/paradigm-selection-study

git add .

git commit -m "Add programming paradigm evaluation"

git push -u origin feature/paradigm-selection-study
```

Open a pull request and document the reasoning behind the selected approach.

---

# 15. Testing and Quality Assurance 🧪

Technology selection should be validated through practical evidence.

## 15.1 Correctness testing

Verify that different implementations produce the expected results.

## 15.2 Performance testing

Measure:

- Execution time.
- Memory consumption.
- Throughput.
- Latency.

## 15.3 Maintainability review

Ask:

- Is the code understandable?
- Are responsibilities clear?
- Is the architecture unnecessarily complicated?
- Can features be added safely?
- Can the system be tested independently?

## 15.4 Compatibility testing

Verify:

- Platform support.
- Runtime availability.
- Dependency compatibility.
- Build system support.
- Deployment constraints.

## 15.5 Security review

Evaluate:

- Dependency vulnerabilities.
- Memory safety.
- Input validation.
- Authentication.
- Access control.
- Data protection.

Security must be considered from the beginning.

---

# 16. Debugging and Code Review 🔍

Consider this engineering proposal:

> We should use microservices because they are modern.

Ask:

1. Does the project actually need independent deployment?
2. Are separate scaling requirements established?
3. Can the team operate distributed infrastructure?
4. Is the additional network complexity justified?
5. Would a modular monolith be simpler?

Another proposal:

> We should rewrite everything in Rust because Rust is memory-safe.

Ask:

1. What problem does the rewrite solve?
2. What are the migration costs?
3. Which dependencies must be replaced?
4. Can the current system be made safe without rewriting?
5. Is the new language compatible with the deployment environment?

These questions develop professional engineering judgement.

---

# 17. Industry Applications 🌍

## 17.1 Android and mobile engineering 📱

Language and paradigm selection depends on:

- Android platform requirements.
- Existing application architecture.
- Performance.
- UI framework.
- Interoperability.
- Team expertise.

Kotlin and Java are important Android ecosystem languages.

C++ may be appropriate for selected native components.

## 17.2 Systems engineering 🖥️

Systems software often considers:

- Memory management.
- Resource ownership.
- Hardware access.
- Execution predictability.
- Performance.
- Portability.

C, C++, and Rust are important candidates, depending on project constraints.

## 17.3 AI engineering 🤖

AI systems often combine:

- Python for experimentation and orchestration.
- C++ for selected performance-sensitive components.
- SQL for data queries.
- Event-driven services for asynchronous workloads.

The architecture may be multiparadigm and multilanguage.

## 17.4 Web engineering 🌐

Modern web applications often combine:

- TypeScript.
- Event-driven programming.
- Declarative UI techniques.
- OOP where appropriate.
- Functional data transformations.

## 17.5 Game engineering 🎮

Game development may combine:

- OOP for selected entities and interfaces.
- Data-oriented design for performance-sensitive workloads.
- Procedural techniques for algorithms.
- Event-driven systems for interactions.

---

# 18. Internship-Style Assignment 🧑🏻‍💻

## Assignment ID: STAGE-I-M06-A01

### Project: Technology Selection for a Smart University System

**Training level:** L1 — Guided Developer Training.

### Scenario

A university wants a system supporting:

- Web application.
- Mobile application.
- Academic data processing.
- Course management.
- Notifications.
- Reports.

### Your responsibilities

**Task A — Requirement analysis**

Identify the functional and non-functional requirements.

**Task B — Constraint analysis**

Identify platform, performance, security and deployment constraints.

**Task C — Paradigm evaluation**

Compare:

- OOP.
- Procedural programming.
- Functional programming.
- Event-driven programming.
- Declarative programming.

**Task D — Language evaluation**

Compare at least four candidate languages.

**Task E — Architecture proposal**

Propose a suitable technology architecture.

**Task F — Risk analysis**

Document the disadvantages of your chosen approach.

**Task G — ADR preparation**

Create at least two Architecture Decision Records.

### Deliverables

```text
PROJECT_REQUIREMENTS.md
TECHNOLOGY_CONSTRAINTS.md
PARADIGM_COMPARISON.md
LANGUAGE_COMPARISON.md
ARCHITECTURE_PROPOSAL.md
ADR-001.md
ADR-002.md
TECHNICAL_RISK_ANALYSIS.md
FINAL_TECHNOLOGY_REVIEW.md
```

### Acceptance criteria

- Requirements are understood.
- Multiple alternatives are evaluated.
- Decisions are supported by reasoning.
- Risks are documented.
- Architecture is consistent.
- Technology choices are justified.

---

# 19. Engineering Challenge 🚀

## Challenge: Design a Multi-Language Companion Platform

Imagine you are designing a personal companion application.

It needs:

- User interface.
- Personal data management.
- AI processing.
- Notifications.
- Local storage.
- Cloud synchronisation.
- Device integration.

### Your mission

Create an architecture proposal.

### Potential components

```text
             COMPANION PLATFORM
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
    FRONTEND      BACKEND       AI ENGINE
       |             |             |
       v             v             v
  TypeScript      Python       Python / C++
                     |
             +-------+-------+
             |               |
             v               v
          STORAGE         NOTIFICATIONS
```

This is a conceptual example, not a mandatory implementation.

### Questions

1. Which components need object-oriented modelling?
2. Which components benefit from functional transformations?
3. Which components are event-driven?
4. Which components need low-level performance?
5. Which language is suitable for each component?
6. How will the components communicate?
7. What are the security risks?
8. What are the deployment constraints?
9. Which decisions should be documented?
10. What evidence would justify changing the architecture?

### Advanced challenge

Compare a single-language architecture against a multi-language architecture.

Explain the trade-offs in:

- Integration complexity.
- Performance.
- Maintainability.
- Deployment.
- Team expertise.
- Operational cost.

---

# 20. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Questions

1. Define programming paradigm selection.
2. What is procedural programming?
3. What is object-oriented programming?
4. What is functional programming?
5. What is declarative programming?
6. What is event-driven programming?
7. What is data-oriented design?
8. What is multiparadigm programming?
9. What is maintainability?
10. What is scalability?

### T2 — Comparison Questions

1. Differentiate procedural and object-oriented programming.
2. Differentiate OOP and functional programming.
3. Differentiate imperative and declarative programming.
4. Compare C++ and Python.
5. Compare Java and Kotlin.
6. Compare Rust and C++.
7. Compare data-oriented and object-oriented design.

### T3 — Logical Questions

1. Why is OOP not suitable for every problem?
2. Why should language selection follow requirements?
3. Why is performance benchmarking important?
4. Why can multiple paradigms coexist in one application?
5. Why is technology popularity insufficient for making engineering decisions?

### T4 — Practical Questions

1. Implement one problem procedurally.
2. Implement the same problem using OOP.
3. Implement it using functional techniques.
4. Compare execution and maintainability.
5. Document your findings.

### T5 — Engineering Questions

Propose a complete technology stack for a software project.

Justify every major choice.

## Professional Assessment

| Assessment | Expected capability |
|---|---|
| P1 — Requirement Analysis | Understand project constraints |
| P2 — Technology Evaluation | Compare alternatives |
| P3 — Decision Making | Justify engineering choices |
| P4 — Documentation | Create ADRs |
| P5 — Presentation | Defend technical decisions |

---

# 21. Mastery and Progress Tracker 📈

| Level | Meaning |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

## Module 06 checklist

- [ ] Understand paradigm selection.
- [ ] Understand procedural programming.
- [ ] Understand OOP.
- [ ] Understand functional programming.
- [ ] Understand declarative programming.
- [ ] Understand event-driven programming.
- [ ] Understand data-oriented design.
- [ ] Understand multiparadigm programming.
- [ ] Compare programming paradigms.
- [ ] Compare programming languages.
- [ ] Understand performance trade-offs.
- [ ] Understand memory constraints.
- [ ] Understand maintainability.
- [ ] Understand scalability.
- [ ] Understand deployment constraints.
- [ ] Understand Architecture Decision Records.
- [ ] Complete paradigm comparison experiments.
- [ ] Complete the technology-selection assignment.
- [ ] Complete the companion-platform engineering challenge.

### Mastery record

```text
Module: 06

Title:
Choosing the Right Programming Paradigm

Documentation Status: Not Started

Conceptual Mastery: L0
Paradigm Analysis: L0
Language Comparison: L0
Engineering Decision Mastery: L0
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

- Explain major programming paradigms.
- Identify appropriate applications for each paradigm.
- Explain why OOP is not universally suitable.
- Compare different programming languages.
- Evaluate performance and memory requirements.
- Understand development productivity.
- Consider maintainability and scalability.
- Identify deployment constraints.
- Compare competing technical approaches.
- Create and explain Architecture Decision Records.
- Defend a technology selection using evidence.

## 22.2 Common misconceptions 🚫

| Misconception | Correct understanding |
|---|---|
| OOP is always the best paradigm | Different problems need different approaches |
| C++ is always faster than Python | Actual performance depends on workload and implementation |
| Functional programming means no state exists anywhere | It emphasises controlling state and side effects |
| One project must use one paradigm | Multiparadigm systems are common |
| Popular languages are automatically suitable | Suitability depends on requirements |
| More abstractions mean better architecture | Unnecessary abstractions increase complexity |
| Scalability comes from language choice alone | Architecture and infrastructure matter |
| Performance should be guessed | Performance should be measured |

## 22.3 Stage I completion 🎉

Congratulations! You have reached the end of the first stage of Subject 03.

### Stage I — Foundations

| Module | Title | Core achievement |
|---|---|---|
| 01 | Introduction to OOP | Understand object-oriented programming |
| 02 | Programming Paradigms | Understand different programming approaches |
| 03 | Objects, Identity, State and Behaviour | Understand object fundamentals |
| 04 | Four Pillars of OOP | Understand core OOP principles |
| 05 | OOA and Problem Modelling | Analyse and model software problems |
| 06 | Choosing the Right Programming Paradigm | Make informed engineering decisions |

### Stage I learning journey

```text
       UNDERSTAND PROGRAMMING
                 |
                 v
       UNDERSTAND PARADIGMS
                 |
                 v
        UNDERSTAND OBJECTS
                 |
                 v
       UNDERSTAND OOP PILLARS
                 |
                 v
        ANALYSE REAL PROBLEMS
                 |
                 v
       SELECT APPROPRIATE TOOLS
                 |
                 v
        READY FOR IMPLEMENTATION
```

---

# Final Mental Model 🧠

Remember these six ideas:

1. **Understand the problem.** 🎯
2. **Understand the available programming paradigms.** 🧩
3. **Identify the problem's constraints.** 🔍
4. **Evaluate suitable languages and technologies.** 💻
5. **Compare alternatives and trade-offs.** ⚖️
6. **Document and defend your decision.** 📋

The best engineer is not the person who uses the most complicated technology.

It is the person who understands the problem deeply enough to choose an appropriate solution.

---

## Module 06 — Final Reminder 💗

One last thought.

When someone asks:

> Which programming language is the best?

A beginner might answer with their favourite language.

An engineer asks:

> Best for which problem, under which constraints, for which platform and with what engineering objectives? 🧠

That question marks the beginning of professional technical judgement.

**Learn many languages. Understand multiple paradigms. Master the reasoning behind choosing them.** 🚀

# STAGE I — FOUNDATIONS COMPLETE 🎉💗
