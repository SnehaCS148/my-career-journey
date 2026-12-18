# Chapter 03 — Problem Decomposition

> **Course:** Programming Logic & Computational Thinking  
> **Training mode:** Interactive engineering session  
> **Learning tracks:** AKTU foundations · GATE CSE practice · Industry engineering  
> **Chapter objective:** Learn to break a complex problem into smaller, manageable, independently understandable parts and combine their solutions into a reliable whole.

---

## 0. Welcome to Session 03

Welcome back, engineer. 🧑‍💻 ☕ Last session, we learned how to understand a problem before writing code. 🧠 Today we take the next step: **decomposition** — turning one large, intimidating problem into smaller problems that we can reason about, design, implement and test. 🧩

A senior engineer does not stare at a giant requirement and hope the keyboard reveals the answer. 😄 They split the work, identify dependencies, define interfaces and make the complexity manageable. 🛠️

Think of decomposition as opening a complicated LEGO model's instruction booklet before throwing 4,000 pieces onto the floor. 🧱 The pieces are not the problem; the absence of a plan is. 😂

### Session outcomes

By the end, you should be able to: 🎯

- Explain problem decomposition and why it reduces cognitive complexity.
- Identify logical subproblems, modules and responsibilities.
- Apply top-down decomposition and stepwise refinement.
- Recognise functional, data and process decomposition.
- Design module boundaries, inputs, outputs and interfaces.
- Build a hierarchy chart and a simple structure diagram.
- Identify dependencies, coupling and cohesion at an introductory level.
- Decompose a real-world feature into implementable and testable tasks.

### Session map

```mermaid
flowchart TD
    A[Understand the complete problem] --> B[Identify major responsibilities]
    B --> C[Split responsibilities into subproblems]
    C --> D[Refine until tasks are manageable]
    D --> E[Define module inputs and outputs]
    E --> F[Map dependencies]
    F --> G[Implement and test modules]
    G --> H[Integrate and validate the whole solution]
```

![Animated problem decomposition workflow](assets/problem-decomposition-cycle.gif)

![Problem decomposition hierarchy](assets/problem-decomposition-hierarchy.svg)

---

## 1. What is problem decomposition?

**Problem decomposition** is the process of dividing a complex problem into smaller subproblems, each of which can be understood and solved more easily. 🧩

The smaller parts are then combined to solve the original problem. 🔗 A subproblem may itself be decomposed into even smaller tasks until each task is sufficiently clear to design or implement. 🎯

### A simple example

Suppose the task is: **Build a student result management system.** 🎓

That is too broad to implement as one giant block of logic. We can divide it into responsibilities: 📋

1. Collect student details.
2. Accept subject marks.
3. Validate the marks.
4. Calculate total and percentage.
5. Determine pass/fail status.
6. Generate and display the result.

Each responsibility is easier to understand than the complete system. 🧠 We can further split “validate the marks” into checking the number of marks, checking data types and checking the allowed range. 🔍

### Problem vs. subproblem vs. task

| Term | Meaning | Example |
|---|---|---|
| Problem | The complete goal | Build a student result system |
| Subproblem | A meaningful part of the goal | Validate subject marks |
| Task | A small, actionable unit of work | Reject a mark greater than 100 |
| Module | A program unit responsible for related behaviour | `validate_marks()` |

A subproblem is a logical piece of the solution; a module is one possible software-design representation of that piece. 🧠 They are related, but they are not automatically identical. 🎯

### Your turn 1 — Find the subproblems

A college wants an online attendance system. 🏫 Write down at least five responsibilities that would need to be handled. ✍️

<details>
<summary>Show a sample answer</summary>

- Register students and faculty.
- Create classes or course sections.
- Record attendance.
- Validate who is authorised to mark attendance.
- Calculate attendance percentages.
- Generate reports and notifications.

Your decomposition may differ depending on the system scope. 🧠 The key is to identify distinct responsibilities rather than writing one vague task called “make attendance work”. 😄
</details>

---

## 2. Why do we decompose problems?

Decomposition is not just a way to make a task look organised. 📋 It is a reasoning technique that helps control complexity. 🧠

### Major benefits

| Benefit | Explanation | Engineering impact |
|---|---|---|
| Reduced complexity | Each part has a smaller scope | Easier reasoning |
| Better focus | A module has a clear responsibility | Less mental overload |
| Parallel development | Independent parts can be assigned to different people | Better team coordination |
| Easier testing | Modules can be tested separately | Defects are isolated earlier |
| Reusability | A well-designed component may serve multiple features | Less duplicated work |
| Maintainability | Changes can be localised | Lower change risk |
| Clear ownership | Responsibilities are visible | Easier code review |

### The cognitive-load connection

Imagine solving a problem with 25 interacting rules simultaneously. 🧠 It is difficult to remember every rule, dependency and exception at once. 😵

If we group those rules into five meaningful components, we can reason about one component at a time while keeping track of how the components interact. 🧩 Decomposition does not magically remove complexity; it gives us a structure for managing it. 🎯

### Important warning

More modules do not automatically mean better design. ⚠️ Splitting a tiny, simple operation into 20 microscopic functions can make the program harder to understand. 😂

Aim for **meaningful boundaries**, not the maximum possible number of files or functions. 🛠️

---

## 3. Top-down decomposition

**Top-down decomposition** starts with the complete problem and repeatedly divides it into smaller parts. ⬇️

First identify the major functions, then refine each function into smaller operations. 🔍 Continue until the parts are clear enough to implement, assign or test. 🎯

### Example: Online food ordering

```mermaid
flowchart TD
    A[Online Food Ordering System]
    A --> B[User and Restaurant]
    A --> C[Order Management]
    A --> D[Payment]
    A --> E[Delivery]
    B --> B1[Sign in]
    B --> B2[Browse restaurants]
    B --> B3[View menu]
    C --> C1[Create cart]
    C --> C2[Validate order]
    C --> C3[Track order status]
    D --> D1[Request payment]
    D --> D2[Confirm or reject payment]
    E --> E1[Assign delivery partner]
    E --> E2[Update delivery status]
```

The first level shows major areas. 🧩 The next level breaks those areas into more specific responsibilities. 🔎

### Step-by-step method

1. State the complete goal in one sentence.
2. Identify the major outcomes or responsibilities.
3. Split each responsibility into smaller operations.
4. Check whether each operation has a clear purpose.
5. Continue refining unclear or oversized operations.
6. Stop when tasks are small and specific enough for design and implementation.

### When should you stop decomposing?

A task is often ready for implementation when: ✅

- Its expected behaviour is clear.
- Its inputs and outputs are known.
- Its rules and edge cases are understood.
- It has a reasonable scope for one focused implementation task.
- It can be tested with identifiable expected results.

There is no universal “three levels deep” rule. 📏 Stop based on clarity and complexity, not an arbitrary number of boxes. 🧠

### Your turn 2 — Top-down breakdown

Decompose “Create a personal expense tracker” into three major modules, then split each module into at least two smaller responsibilities. 💸

<details>
<summary>Show a sample decomposition</summary>

**1. Transaction management**
- Add an income or expense.
- Edit or delete a transaction.
- Validate amount, date and category.

**2. Budget management**
- Create a monthly budget.
- Assign category limits.
- Compare spending against limits.

**3. Reporting**
- Calculate totals.
- Group transactions by category.
- Display monthly summaries.

A real product may also need authentication, data storage, backups and privacy controls. 🔐 Those may be separate modules depending on the scope. 🎯
</details>

---

## 4. Stepwise refinement

**Stepwise refinement** is the gradual expansion of a high-level description into more detailed steps. 🔬 It is commonly used with top-down design. 🧠

At first, we describe *what* must happen at a broad level. Then we repeatedly add detail until the operations are precise enough to implement. 🛠️

### Example: Calculate a class average

**Level 0 — High-level statement**

```text
Calculate and display the class average.
```

**Level 1 — Refined steps**

```text
1. Read the students' marks.
2. Validate the marks.
3. Calculate the sum.
4. Divide by the number of valid marks.
5. Display the average.
```

**Level 2 — More precise refinement**

```text
1. Read the number of students n.
2. Check that n is valid and greater than zero.
3. Initialise sum = 0.
4. Repeat n times:
   a. Read one mark.
   b. Check its type and permitted range.
   c. If valid, add it to sum; otherwise handle the invalid entry.
5. Calculate average = sum / n, using the agreed invalid-entry policy.
6. Display the result.
```

Notice an important engineering detail: “handle the invalid entry” still needs a defined policy. 📋 We must decide whether to reject the whole input, ask again or exclude the invalid mark. 🧠

### Refinement is not premature coding

Refinement adds precision to the solution design. ✍️ It does not require choosing a programming language or writing syntax immediately. 💻

### Your turn 3 — Refine a step

Take the high-level step **“Process a user login”** and refine it into at least five smaller steps. 🔐

<details>
<summary>Show a sample answer</summary>

1. Receive the submitted identifier and password.
2. Validate that required fields are present.
3. Locate the account using the identifier.
4. Verify the submitted password using the system's approved password-verification mechanism.
5. Apply account status and authentication policy checks.
6. Return a success response or a safe, appropriate failure response.
7. Record relevant security events without logging the password.

This is a conceptual decomposition, not a complete authentication security specification. 🔐 Real systems need additional threat modelling and controls. 🛡️
</details>

---

## 5. Common ways to decompose a problem

There is more than one useful decomposition lens. 🧭 Choose the one that best exposes the structure of the problem. 🎯

### 5.1 Functional decomposition

Break the system according to **what it does**. ⚙️

Example — library system: 📚

- Search catalogue
- Borrow a book
- Return a book
- Calculate overdue charges
- Generate reports

This is useful when the main responsibilities are behaviours or operations. 🧠

### 5.2 Data-oriented decomposition

Break the problem around the important data entities and the operations performed on them. 🗃️

Example — library system: 📚

| Data entity | Example operations |
|---|---|
| Book | Add, update, search, mark unavailable |
| Member | Register, update, suspend |
| Loan | Create, renew, close |
| Fine | Calculate, record, settle |

Data-oriented decomposition helps reveal which information must be stored and how entities relate. 🔗 It should not lead to uncontrolled duplication of the same data. ⚠️

### 5.3 Process-oriented decomposition

Break the problem according to the sequence or workflow of activities. 🔄

Example — order fulfilment: 📦

```text
Order placed
    ↓
Payment checked
    ↓
Restaurant accepts order
    ↓
Food prepared
    ↓
Delivery assigned
    ↓
Order delivered
```

This is useful when the order of events, state transitions or hand-offs matters. ⏱️

### Compare the approaches

| Approach | Main question | Useful for |
|---|---|---|
| Functional | What operations are required? | Features and responsibilities |
| Data-oriented | What information and entities are involved? | Data models and CRUD-heavy systems |
| Process-oriented | What happens, and in what order? | Workflows and state transitions |

These approaches can be combined. 🧩 A production system commonly needs all three perspectives. 🏗️

---

## 6. Modules, interfaces and responsibility boundaries

A **module** is a separately identifiable unit of a program or system that groups related responsibilities. 🧱 It may be a function, class, package, service or another unit depending on the programming language and architecture. 💻

A good module should have a clear responsibility and a well-defined interface. 🎯

### What is an interface?

An **interface** describes how one module communicates with another: what information it accepts, what it provides and what rules apply. 🔌

Example: a function that calculates a percentage might have this conceptual contract: 📐

| Contract element | Definition |
|---|---|
| Name | `calculate_percentage` |
| Input | Obtained marks and maximum possible marks |
| Output | Percentage value |
| Preconditions | Maximum possible marks must be greater than zero; inputs must follow the agreed numeric rules |
| Postcondition | Returns the calculated percentage according to the defined precision policy |

A contract makes the module easier to use and test. 🧪 It also prevents callers from guessing what a function expects. 😄

### Example in Python

```python
def calculate_percentage(obtained_marks, maximum_marks):
    """Return percentage after validating the denominator."""
    if maximum_marks <= 0:
        raise ValueError("maximum_marks must be greater than zero")

    return (obtained_marks / maximum_marks) * 100


percentage = calculate_percentage(420, 500)
print(f"Percentage: {percentage:.2f}%")
```

**Expected output:**

```text
Percentage: 84.00%
```

The function performs one focused calculation. 🧠 Input collection, user-interface formatting and database access are intentionally outside its responsibility. 🧩

### A module responsibility checklist

Before creating a module, ask: 🔍

- What single, coherent responsibility does it own?
- What inputs does it need?
- What output or observable effect does it produce?
- Which rules belong inside it?
- Which decisions belong to another module?
- How can it be tested independently?

---

## 7. Cohesion and coupling — the first design-quality lens

Two foundational software-design concepts help us evaluate decomposition: **cohesion** and **coupling**. 🏗️

### Cohesion

**Cohesion** describes how strongly the responsibilities inside one module belong together. 🧩

- **High cohesion:** a module's operations support one clear purpose.
- **Low cohesion:** unrelated responsibilities are grouped together.

Example of high cohesion: a `MarkValidator` component that checks mark count, type and range. 🎓

Example of low cohesion: one function that validates marks, sends emails, changes themes and exports PDF reports. 😅 That function needs a holiday and a redesign. 😂

### Coupling

**Coupling** describes the degree of dependency between modules. 🔗

- **Low coupling:** modules depend on one another through small, stable interfaces.
- **High coupling:** a change inside one module forces many other modules to change.

### Design objective

A common design goal is **high cohesion and low coupling**. 🎯 This supports maintainability, testability and controlled change. 🛠️

```mermaid
flowchart LR
    subgraph Good[Prefer]
      A[Focused Module A] -->|Small clear interface| B[Focused Module B]
      B -->|Small clear interface| C[Focused Module C]
    end
```

### Important nuance

Low coupling does not mean zero communication or zero dependencies. 🔌 Modules must collaborate to deliver system behaviour. The goal is to keep dependencies explicit, limited and stable. 🧠

### Your turn 4 — Design diagnosis

A single function reads student records, validates marks, calculates grades, writes to a database and sends result emails. 📩 Identify two design risks and suggest a better decomposition. 🧩

<details>
<summary>Show a sample answer</summary>

Risks: 😵
1. Low cohesion because unrelated responsibilities are bundled together.
2. Harder testing and maintenance because database and email failures are mixed with grade calculation.

Possible decomposition: 🎯
- `validate_student_record()`
- `calculate_grade()`
- `save_result()`
- `send_result_notification()`
- A coordinating workflow that invokes these modules in the correct order.

The coordinator should handle workflow decisions; each module should own its own responsibility. 🧠
</details>

---

## 8. Dependencies and execution order

A **dependency** exists when one task needs the result or availability of another task. 🔗

For example, a result report cannot be generated reliably until marks have been validated and the result has been calculated. 🎓

```mermaid
flowchart TD
    A[Collect marks] --> B[Validate marks]
    B --> C[Calculate result]
    C --> D[Store result]
    D --> E[Generate report]
```

### Dependency types in practical planning

- **Sequential dependency:** task B must wait for task A.
- **Independent tasks:** tasks can proceed without waiting for each other.
- **Shared dependency:** multiple tasks require the same component or information.

Example: user-interface design and API implementation may proceed in parallel after the API contract and user workflows are agreed. 🤝 If both teams invent different field names, integration day becomes a comedy show nobody bought tickets for. 😂

### Dependency checklist

1. What must happen first?
2. Which tasks can run in parallel?
3. Which shared decisions or interfaces must be agreed early?
4. What happens if a dependency fails or is delayed?
5. How will integrated behaviour be tested?

---

## 9. Industry case study — Decompose a food-delivery checkout

A product team gives you this requirement: 📋

> “Allow a customer to place an order, pay for it and receive delivery updates.”

This is a feature request, not an implementation plan. 🧠 We need to expose its responsibilities, rules and dependencies. 🔍

### Step A — Define the feature boundary

The checkout flow begins when a customer proceeds with a prepared cart and ends when the order is either accepted into the fulfilment workflow or rejected with a clear reason. 🎯 The exact business rules must be confirmed with the product owner. 📋

### Step B — Decompose into major modules

| Module | Responsibility | Example output |
|---|---|---|
| Cart validation | Check items, quantities and availability | Valid cart or validation errors |
| Price calculation | Calculate item totals, taxes and approved fees | Price breakdown |
| Payment orchestration | Request and verify payment outcome | Payment status/reference |
| Order management | Create and track the order state | Order identifier and status |
| Notification | Communicate relevant status changes | Notification result |

### Step C — Identify dependencies

```mermaid
flowchart TD
    A[Customer submits checkout] --> B[Validate cart]
    B --> C[Calculate final amount]
    C --> D[Request payment]
    D --> E{Payment successful?}
    E -- No --> F[Show payment failure]
    E -- Yes --> G[Create or confirm order]
    G --> H[Start fulfilment workflow]
    H --> I[Send status updates]
```

This is a simplified conceptual workflow. 🧠 Real payment and order systems need carefully designed handling for retries, duplicate requests, delayed confirmations and partial failures. 🔐

### Step D — Define module contracts

For example, `calculate_total(cart, pricing_rules)` should receive a validated cart and approved pricing rules, then return a transparent price breakdown. 📐 It should not secretly send a notification or change an order's delivery status. 🎯

### Step E — Identify failure scenarios

- An item becomes unavailable during checkout.
- A pricing rule is missing or invalid.
- Payment is declined.
- Payment confirmation is delayed.
- A customer retries after a timeout.
- Notification delivery fails after the order is confirmed.

These cases show why decomposition must include failure behaviour, not just the happy path. 🧪

### Engineering lesson

A feature is not decomposed properly until responsibilities, interfaces, dependencies and important failure paths are visible. 🏗️ A list of file names alone is not a design. 😄

---

## 10. Guided practical lab — Student Result System Decomposition

**Objective:** Create a decomposition plan before implementing a student result system. 🎓

### Given brief

Build a console-based program that accepts a student's details and marks in five subjects, validates the data, calculates the total and percentage, determines pass/fail status and displays a result summary. 📋

### Part A — Top-level decomposition

Break the system into at least these responsibilities, improving them where needed: 🧩

1. Collect student information.
2. Collect subject marks.
3. Validate all inputs.
4. Calculate total and percentage.
5. Determine result status.
6. Format and display the summary.

### Part B — Refine one module

Choose `validate_marks()` and decompose it into smaller checks. 🔍 Consider mark count, numeric type, allowed range and missing values. 🧪

### Part C — Define interfaces

Complete a contract table: 📐

| Module/function | Inputs | Outputs | Responsibility |
|---|---|---|---|
| `collect_student()` | User input | Student data | Collect required details |
| `validate_marks(marks)` | Marks collection | Valid/invalid result and details | Enforce mark rules |
| `calculate_total(marks)` | Valid marks | Total | Sum marks |
| `calculate_percentage(total, maximum)` | Total and maximum | Percentage | Calculate percentage |
| `determine_result(marks)` | Valid marks | PASS/FAIL | Apply pass rule |
| `display_result(data)` | Result data | Console output | Present summary |

You may change the interfaces if you can explain why. 🧠 Keep each module's responsibility clear. 🎯

### Part D — Dependency plan

Draw or describe the order in which the modules should be called. 📋 Decide which operations must complete before the next one begins. 🔗

### Part E — Implementation challenge

Implement the system in C or Python. 💻 Requirements: 🎯

- Use separate functions for meaningful responsibilities.
- Validate data before calculating the result.
- Avoid repeating the same validation logic in multiple places.
- Handle invalid input clearly.
- Test each function independently where practical.
- Test the complete program after integration.

### Starter Python skeleton

```python
def collect_student():
    """Collect and return student information."""
    pass


def validate_marks(marks):
    """Return whether the supplied marks satisfy the specification."""
    pass


def calculate_total(marks):
    """Return the sum of valid marks."""
    pass


def calculate_percentage(total, maximum):
    """Return the percentage after validating the denominator."""
    pass


def determine_result(marks):
    """Return PASS only when every subject satisfies the pass rule."""
    pass


def display_result(student, marks, total, percentage, status):
    """Display the final result summary."""
    pass


def main():
    """Coordinate the complete workflow."""
    pass


if __name__ == "__main__":
    main()
```

Do not put the entire program inside `main()` just because it is convenient. 😄 `main()` should coordinate the workflow, not become the office where every department works from one chair. 😂

---

## 11. AKTU examination preparation

### Important theory questions

1. Define problem decomposition. Explain its importance in problem solving.
2. Explain top-down design with a suitable example.
3. What is stepwise refinement? Explain with an example.
4. Differentiate between a problem, subproblem and module.
5. Explain functional, data-oriented and process-oriented decomposition.
6. Define module and interface. Why should module responsibilities be clear?
7. Explain cohesion and coupling. State the desirable design characteristics.
8. How does decomposition support testing and maintenance?
9. Explain dependency between tasks with a suitable diagram.
10. Decompose a student result management system into modules.

### Short-answer revision points

- **Decomposition:** Breaking a complex problem into smaller subproblems.
- **Top-down approach:** Start with the complete problem and repeatedly split it.
- **Stepwise refinement:** Add detail gradually to a high-level solution.
- **Module:** A program unit with a defined responsibility.
- **Interface:** The defined way modules exchange information or request behaviour.
- **Cohesion:** How closely related the responsibilities inside a module are.
- **Coupling:** How strongly one module depends on other modules.
- **Preferred design tendency:** High cohesion and low coupling.

### Exam-writing structure

For a 7-mark answer on top-down decomposition: 📝

1. Write a precise definition.
2. Explain the top-down sequence.
3. Draw a hierarchy diagram.
4. Explain one practical example.
5. State two or three advantages.
6. Conclude with its role in modular design and testing.

A labelled diagram plus a clear example usually communicates the method better than a page of repeated definitions. 🎯

---

## 12. GATE CSE practice — Original questions

The following are **original GATE-style practice questions**, not claimed to be official previous-year questions. 🎓 Read each question carefully and justify your reasoning. 🧠

### Q1 — MCQ

A complex problem is divided into smaller subproblems, each with a clearly defined responsibility. Which design tendency is generally desirable for the resulting modules?

A. Low cohesion and high coupling  
B. High cohesion and low coupling  
C. High cohesion and high coupling  
D. No interfaces between modules

<details>
<summary>Reveal answer</summary>

**Answer: B.** High cohesion keeps related responsibilities together; low coupling limits unnecessary dependencies between modules. 🎯
</details>

### Q2 — MSQ

Which statements about top-down decomposition are correct?

A. It begins with the overall problem.  
B. It repeatedly refines major tasks into smaller tasks.  
C. It requires every subproblem to be implemented in a separate programming language.  
D. It can help identify module responsibilities.

<details>
<summary>Reveal answer</summary>

**Answers: A, B and D.** Separate programming languages are not a requirement of top-down decomposition. 🧠
</details>

### Q3 — NAT-style

A system has 4 major modules. Each major module is refined into 3 submodules. Assuming no submodule is shared between major modules, how many submodules are present at the second level?

<details>
<summary>Reveal answer</summary>

`4 × 3 = 12` submodules. 🎯 This is a simple counting exercise based on the stated hierarchy. 🧮
</details>

### Q4 — Conceptual analysis

A module performs input validation, report generation and email delivery. Explain why this may indicate poor cohesion and propose a decomposition.

<details>
<summary>Reveal a sample answer</summary>

The module combines distinct responsibilities. Separate validation, report generation and notification into focused modules, then coordinate them through a workflow. 🧩 The exact boundaries depend on shared data and change patterns. 🎯
</details>

---

## 13. Debugging, code review and engineering judgement

### Review this design

```python
def process_student(student, marks):
    # validates marks
    # calculates total
    # calculates percentage
    # decides pass/fail
    # writes to database
    # sends email
    # prints report
    pass
```

This function may be doing too much. 🔍 Before changing it, ask what each responsibility needs, what it returns and which other responsibilities depend on it. 🧠

### Review checklist

- Does each module have a clear purpose?
- Are names meaningful and specific?
- Are inputs and outputs documented?
- Are business rules implemented in one appropriate place?
- Can calculation logic be tested without a database or network?
- Are failures handled at the correct boundary?
- Are dependencies explicit rather than hidden in global state?

### Common decomposition mistakes

| Mistake | Why it hurts | Better approach |
|---|---|---|
| One giant function | Too many responsibilities | Split by coherent behaviour |
| Too many tiny modules | Navigation overhead and fragmented logic | Keep meaningful boundaries |
| Duplicate business rules | Inconsistent behaviour | Centralise the rule in an appropriate component |
| Hidden dependencies | Difficult testing and change | Pass required dependencies explicitly |
| Decomposing only by files | File structure may not reflect responsibilities | Design responsibilities first |
| Ignoring failure paths | Incomplete system behaviour | Include error and recovery flows |

A clean folder structure cannot rescue a confused design. 😄 First organise the thinking; then organise the files. 🧠

---

## 14. Knowledge checkpoints

Try these without looking back. 🧠 Answers are hidden so you can test your understanding honestly. 🎯

<details>
<summary>1. What is the main purpose of problem decomposition?</summary>

To divide a complex problem into smaller, understandable and manageable subproblems that can be solved and combined systematically. 🧩
</details>

<details>
<summary>2. What is the difference between top-down decomposition and stepwise refinement?</summary>

Top-down decomposition describes the direction of breaking the overall problem into parts. Stepwise refinement describes the gradual addition of detail to those parts until they are implementable. 🔍
</details>

<details>
<summary>3. Can two modules be independent and still work together?</summary>

Yes. They can collaborate through explicit interfaces while keeping their internal implementation details separate. 🔌
</details>

<details>
<summary>4. What is the preferred relationship between cohesion and coupling?</summary>

Generally, high cohesion within modules and low coupling between modules. 🎯
</details>

<details>
<summary>5. Why should a developer identify dependencies?</summary>

To determine execution order, integration points, parallel work opportunities and the effect of failures or changes. 🔗
</details>

<details>
<summary>6. Is every subproblem required to become a separate function?</summary>

No. A subproblem is a logical part of the solution. Its implementation boundary depends on complexity, reuse, testing needs and design context. 🧠
</details>

---

## 15. Professional assignment — Decomposition design brief

**Scenario:** A campus event registration platform must allow students to browse events, register, cancel registration and receive event updates. 🎟️

Prepare a short engineering design brief containing: 📋

1. A one-sentence system objective and explicit scope.
2. At least five top-level responsibilities.
3. A hierarchy chart with at least two refinement levels.
4. A module contract for three important modules.
5. A dependency diagram for the registration workflow.
6. At least five failure or edge scenarios.
7. A short explanation of how your design promotes high cohesion and low coupling.
8. A proposed unit-testing strategy and integration-testing strategy.

### Suggested assessment rubric

| Criterion | Marks |
|---|---:|
| Correct problem boundary and scope | 10 |
| Meaningful decomposition and hierarchy | 20 |
| Clear module responsibilities and interfaces | 20 |
| Dependency and workflow reasoning | 15 |
| Edge cases and failure behaviour | 15 |
| Cohesion/coupling explanation | 10 |
| Testing strategy and presentation | 10 |
| **Total** | **100** |

This rubric is a learning assessment, not an official AKTU marking scheme. 🎓 Explain your design decisions; a diagram without reasoning is only decoration. 😄

---

## 16. Mastery checklist

Before moving to Chapter 04, confirm that you can: ✅

- [ ] Define problem decomposition in your own words.
- [ ] Explain why decomposition helps manage complexity.
- [ ] Apply top-down decomposition to a real problem.
- [ ] Refine a high-level task into precise smaller steps.
- [ ] Compare functional, data-oriented and process-oriented decomposition.
- [ ] Define modules and interfaces.
- [ ] Explain cohesion and coupling.
- [ ] Identify task dependencies and execution order.
- [ ] Decompose a feature and define testable module contracts.
- [ ] Explain your design choices in an engineering review.

### Final thought

A complex problem rarely becomes simple because we stare at it harder. 🧠 It becomes manageable when we reveal its structure, separate its responsibilities and solve the parts with discipline. 🧩

And remember: if your entire application is one 900-line function named `final_final_latest_fixed()`, the compiler may accept it, but your future self is filing a formal complaint. 😂💻

**Next chapter:** Chapter 04 — Pattern Recognition. 🔎
