# Chapter 02 — Problem Understanding & Analysis

> **Course:** Programming Logic & Computational Thinking  
> **Training mode:** Interactive engineering session  
> **Learning tracks:** AKTU foundations · GATE CSE practice · Industry engineering  
> **Chapter objective:** Before writing code, learn to turn an unclear request into a precise, testable problem.

---

## 0. Welcome to Session 02

Welcome back, engineer. ☕ Last session, we learned to think computationally. Today we practise one of the most underrated engineering skills: **understanding the problem before attempting to solve it**.

A developer who starts coding after reading only the first line of a requirement is like a chef who starts cooking after hearing “make something tasty”. Confidence is high; the result is unpredictable. 😄

This is a two-way session. At each **Your turn** checkpoint, pause and attempt the task before opening the hidden answer. The answers are there to give feedback, not to replace your thinking.

### Session outcomes

By the end, you should be able to:

- Restate a problem in your own words without changing its meaning.
- Identify inputs, expected outputs, constraints, assumptions and edge cases.
- Separate functional requirements from non-functional requirements.
- Detect ambiguity and ask useful clarification questions.
- Convert a real-world request into a testable problem specification.
- Design representative test cases before implementation.
- Explain why problem analysis reduces defects, rework and wasted development time.

### Session map

```mermaid
flowchart TD
    A[Read the request] --> B[Restate the goal]
    B --> C[Identify inputs and outputs]
    C --> D[Extract constraints]
    D --> E[Clarify assumptions]
    E --> F[Find edge cases]
    F --> G[Write acceptance criteria]
    G --> H[Create test cases]
    H --> I[Only then design the algorithm]
```

![Animated problem-analysis workflow](assets/problem-analysis-cycle.gif)

---

## 1. What is a problem?

> Senior-dev reminder: code likhne ki jaldi mein problem ko skip mat karna. Bug baad mein nahi, kabhi-kabhi misunderstanding pehle din hi paida ho jaati hai. 😏


A **problem** is a situation in which we have a goal to achieve, but the steps required to reach that goal are not yet fully known.

A programming problem usually contains:

1. **Given information** — what is already known.
2. **Goal** — what result is required.
3. **Rules or constraints** — what is allowed or not allowed.
4. **Expected output** — how success should be represented.

### Example

“Find the largest number in a list.”

That sentence looks simple, but it is not a complete specification yet.

Questions still remain:

- Can the list be empty?
- Can values be negative?
- Can values repeat?
- Are decimal values allowed?
- What should happen if the input is invalid?
- Should we return the largest value or its position?

The first sentence gives us the goal. Analysis makes the goal precise.

### Do not confuse these terms

| Term | Meaning | Example |
|---|---|---|
| Problem | What needs to be solved | Find the largest value |
| Specification | Precise description of expected behaviour | Input is a non-empty list of integers; return its maximum |
| Algorithm | Finite, ordered steps to solve it | Scan values while tracking the current maximum |
| Program | Algorithm expressed in a programming language | Python or C implementation |
| Test case | Input plus expected result | `[4, 9, 2]` → `9` |

**Key idea:** A program can correctly implement the wrong interpretation of a problem. That is still a failed solution.

---

## 2. Read, restate and scope the problem

Chhota sa rule: pehle problem ko apni language mein samjhao. Agar tum explain nahi kar paa rahe, toh abhi keyboard se dosti thodi der ke liye pause karo. 😄


Use a three-pass reading method.

### Pass 1 — Understand the story

Read the complete statement once. Do not code. Identify the real-world situation and the requested outcome.

### Pass 2 — Mark the important information

Underline or note:

- Action words: calculate, count, search, sort, validate, compare.
- Data nouns: student, marks, list, transaction, account.
- Conditions: at least, at most, exactly, distinct, positive.
- Limits: maximum size, range, time, memory, allowed operations.

### Pass 3 — Restate the task

Write one or two sentences in your own words. Preserve every condition.

**Example request:**  
“Create a program for a college that calculates a student's result from five subject marks. Each mark is out of 100. The student passes only if every subject mark is at least 33.”

**Restatement:**  
“Read exactly five subject marks, validate that each is in the range 0–100, and report PASS only when all five marks are at least 33. Otherwise report FAIL. The specification still needs to say whether invalid input should be rejected or re-entered.”

Notice the final sentence: it identifies an unanswered design decision instead of silently inventing behaviour.

### Your turn 1 — Restate

A library wants a feature that “shows overdue books”. Write a one-sentence restatement and list three details you would clarify.

<details>
<summary>Show a sample answer</summary>

“Display books whose return deadline is earlier than the chosen reference date and which have not been returned.”

Clarify:
1. Does the feature show overdue books for one member or all members?
2. Is the due date inclusive or does a book become overdue the following day?
3. How are returned, lost or renewed books treated?

Other well-reasoned answers are possible. The important thing is to expose missing rules.
</details>

---

## 3. Identify inputs, processing and outputs

IPO ko apne dimaag ka mini checklist samjho: data kahan se aaya, uske saath karna kya hai, aur user ko milega kya? Ye teen sawaal clear hain toh aadha confusion waise hi bhaag jaata hai. 🧠


A useful first model is **IPO: Input → Processing → Output**.

| Part | Question | Student-result example |
|---|---|---|
| Input | What data enters the system? | Five marks |
| Processing | What rules are applied? | Validate range; check pass threshold |
| Output | What must the system produce? | PASS or FAIL, optionally with a reason |

```mermaid
flowchart LR
    A[Input: five marks] --> B[Validate each mark]
    B --> C{All marks valid?}
    C -- No --> D[Report invalid input]
    C -- Yes --> E{Every mark >= 33?}
    E -- Yes --> F[PASS]
    E -- No --> G[FAIL]
```

### Input inventory

For every input, record:

- Name and meaning
- Data type
- Valid range or format
- Whether it is required or optional
- Whether it can be missing or repeated

Example:

| Input | Type | Validity | Required? |
|---|---|---|---|
| `marks` | List of integers | Exactly 5 values, each 0–100 | Yes |
| `student_id` | String | Format defined by institution | Depends on scope |

### Output inventory

Be equally precise about outputs.

Weak: “Show the result.”

Better: “Return `PASS` if every valid mark is at least 33; otherwise return `FAIL`. For invalid marks, return an input-validation error and do not calculate a result.”

### Your turn 2 — IPO table

A food-delivery app calculates a delivery fee using distance and order value. List at least two inputs, one processing rule you would need clarified, and two possible outputs.

<details>
<summary>Show a sample answer</summary>

- Inputs: delivery distance, order value, delivery location.
- Processing clarification: Is the fee a flat amount, distance-based, or affected by free-delivery thresholds?
- Outputs: final delivery fee; a validation or service-area message.

The exact pricing rule cannot be assumed from the request.
</details>

---

## 4. Constraints: the boundaries of a solution

Constraints ko ignore karna aisa hai jaise 2-seater scooter par 8 log bithane ka algorithm design karna. Theoretically imagination strong hai, practically system fail hoga. 😂


A **constraint** limits the valid inputs, acceptable solution or operating environment.

Common categories:

| Constraint type | Example |
|---|---|
| Input/domain | `1 ≤ n ≤ 100000` |
| Value range | `-10^9 ≤ a[i] ≤ 10^9` |
| Format | Date must follow `YYYY-MM-DD` |
| Business rule | A user cannot book more than 5 active seats |
| Performance | Search should complete within a stated response-time target |
| Resource | Memory usage must stay within a stated limit |
| Platform | Must run on the college's existing Linux server |

### Why constraints matter

Suppose a task says “sort the numbers”:

- If `n ≤ 20`, a simple quadratic algorithm may be acceptable.
- If `n` can reach `10^6`, an `O(n²)` approach is generally unsuitable.
- If values are restricted to a small range, a counting-based approach may be possible.

The constraint influences algorithm selection. It is not decorative information.

### Constraint checklist

Before implementation, ask:

1. What is the minimum and maximum input size?
2. What is the valid value range?
3. Can values be negative, zero, duplicated or missing?
4. Are there time or memory limits?
5. Are there platform or business restrictions?

**GATE connection:** Many algorithm questions become straightforward only after reading the input bounds. Bounds help determine whether an algorithm's time and space complexity are feasible.

---

## 5. Functional and non-functional requirements

Ek system ko sirf *kya karna hai* nahi, balki *kitni achhi tarah aur kin conditions mein karna hai* ye bhi define karna padta hai. Feature chal raha hai, lekin secure nahi? Production team ki neend gayi. 😅


A **functional requirement** states what the system must do.

A **non-functional requirement (NFR)** describes a quality or operating condition under which it must do it.

| Functional requirement | Non-functional requirement |
|---|---|
| A user can search for a book by title | Search results should appear within the agreed response-time target |
| The system calculates a delivery fee | Fee calculation must be reliable and auditable |
| A student can view marks | Only authorised users may access the result |
| A user can reset a password | Reset tokens must be protected and expire according to policy |

### Common NFR categories

- Performance
- Security
- Reliability and availability
- Usability and accessibility
- Maintainability
- Scalability
- Compatibility
- Privacy

An NFR should be measurable where possible.

Weak: “The app should be fast.”

Better: “For the agreed workload and test environment, 95% of search requests should complete within 500 ms.”

The numerical target is an example, not a universal standard. Real targets must be agreed with stakeholders and validated against the deployment environment.

### Your turn 3 — Classify

Classify each statement as functional (F) or non-functional (NF):

1. A customer can download an invoice.
2. The invoice page must be usable with a keyboard.
3. An administrator can deactivate an account.
4. Account deactivation must be recorded in an audit log.

<details>
<summary>Show answers and reasoning</summary>

1. F — defines a system capability.
2. NF — describes accessibility/usability quality.
3. F — defines an administrator capability.
4. Usually F as written because it requires a specific system behaviour (recording an event). The audit-log quality may also have NFRs such as retention, integrity and availability.

Classification can depend on how a requirement is decomposed. Explain your reasoning, not just the label.
</details>

---

## 6. Ambiguity, assumptions and clarification

Professional engineer woh nahi jo har blank jagah apni taraf se rule bhar de. Professional engineer woh hai jo sahi waqt par sahi clarification maange. “Mujhe sab samajh aa gaya” bolkar galat feature ship karna koi achievement nahi. 🙃


An **ambiguous requirement** has more than one reasonable interpretation.

Examples:

- “Show recent orders.” Recent means last 7 days, last 30 days or latest 10?
- “Allow large files.” How large?
- “Calculate average marks.” Arithmetic mean? Include absent subjects? Ignore invalid marks?
- “Send a reminder before the deadline.” How long before, and in which time zone?

### The clarification loop

```mermaid
flowchart TD
    A[Requirement received] --> B[Identify unclear terms]
    B --> C[Write focused questions]
    C --> D[Ask stakeholder]
    D --> E[Record agreed decision]
    E --> F[Update specification and tests]
```

### Assumption log

When a decision cannot be obtained immediately, document the assumption explicitly.

| ID | Unresolved point | Temporary assumption | Risk | Owner/status |
|---|---|---|---|---|
| A-01 | Meaning of recent | Latest 10 orders | Medium | Confirm with product owner |
| A-02 | Empty search query | Show validation message | Low | Proposed |

Do not hide assumptions inside code. Hidden assumptions become unexpected behaviour.

### Asking better questions

Weak: “What do you mean?”

Better:
- “Should ‘recent’ mean the latest 10 records or records from the last 30 days?”
- “Should an order exactly at the minimum value qualify for the discount?”
- “If a user submits the form twice, should the second submission create another record?”

Good clarification questions are specific, neutral and answerable.

---

## 7. Edge cases and boundary analysis

Happy path sabko pasand hai. Lekin software ki asli personality tab saamne aati hai jab input `0`, empty, duplicate ya unexpected ho. Edge cases ko ignore mat karna, ye chhote detectives hain. 🔍


An **edge case** is an unusual, extreme or boundary situation that may expose a defect.

For a function that accepts marks from 0 to 100:

| Case | Example | Expected behaviour |
|---|---:|---|
| Minimum valid | 0 | Accept |
| Maximum valid | 100 | Accept |
| Just below minimum | -1 | Reject |
| Just above maximum | 101 | Reject |
| Missing input | No mark supplied | Reject or request input |
| Wrong type | `"eighty"` | Reject |
| Boundary pass | 33 | Pass that subject |
| Just below pass | 32 | Fail that subject |

### Boundary-value analysis

For a valid range `[min, max]`, useful tests often include:

- `min`
- `min - 1`
- `min + 1`
- `max - 1`
- `max`
- `max + 1`

This is a test-design technique, not a guarantee that these are the only cases required.

### Other edge-case families

- Empty collection
- One-element collection
- Duplicate values
- Negative and zero values
- Very large values
- Invalid formats
- Missing fields
- Repeated requests
- Network interruption or partial failure
- Time-zone and date-boundary behaviour

### Your turn 4 — Find edge cases

A function accepts an integer age from 18 through 60, inclusive. Write six test values that cover both boundaries and invalid neighbours.

<details>
<summary>Show a sample test set</summary>

`17, 18, 19, 59, 60, 61`

Expected: 18 and 60 are valid; 17 and 61 are invalid. The values 19 and 59 test just inside the boundaries.
</details>

---

## 8. Convert requirements into acceptance criteria

An **acceptance criterion** is a condition that must be satisfied for a feature to be accepted.

A useful format is:

**Given** a starting context, **when** an action occurs, **then** an observable result should follow.

Example:

- Given five valid marks are entered,
- when every mark is at least 33,
- then the system reports `PASS`.

Another:

- Given one mark is 101,
- when the result is submitted,
- then the system reports a validation error and does not produce a pass/fail result.

Acceptance criteria should be observable and testable. Avoid words such as “nice”, “good” or “user-friendly” without measurable clarification.

---

## 9. Build a test-case table before coding

A test case connects an input situation to an expected outcome.

| ID | Scenario | Input | Expected result |
|---|---|---|---|
| TC-01 | All subjects pass | `[45, 50, 33, 70, 80]` | PASS |
| TC-02 | One subject below threshold | `[45, 50, 32, 70, 80]` | FAIL |
| TC-03 | Minimum marks everywhere | `[0, 0, 0, 0, 0]` | FAIL |
| TC-04 | Maximum marks everywhere | `[100, 100, 100, 100, 100]` | PASS |
| TC-05 | Out-of-range value | `[45, 50, 101, 70, 80]` | Validation error |
| TC-06 | Wrong number of marks | `[45, 50, 70]` | Validation error |

A good test suite includes normal cases, boundary cases, invalid cases and cases that challenge assumptions.

### Testing vocabulary

- **Test input:** Data supplied to the system.
- **Expected result:** Correct behaviour defined by the specification.
- **Actual result:** What the implementation produces.
- **Defect:** A difference caused by an error in the product.
- **Regression test:** A test rerun to check that a change did not break existing behaviour.

---

## 10. Engineering case study — Food delivery fee

Ab student exercise se thoda real product-team mode mein aate hain. Imagine karo product manager ne Slack par ye request bheji hai aur kal demo hai. Panic nahi karna; pehle requirements ko interrogate karna hai. 😎


A product manager sends this request:

> “Calculate delivery charges fairly. Nearby orders should be cheaper, large orders may get free delivery, and unavailable locations should be handled.”

Do not jump into Python yet. This is intentionally incomplete.

### Step A — Identify what is known

- Delivery fee depends on distance.
- Order value may affect the fee.
- Service availability depends on location.

### Step B — Identify what is missing

- How is distance measured: straight-line, road distance or delivery-zone band?
- What counts as nearby?
- What is the free-delivery threshold?
- Is the threshold inclusive?
- Are taxes or surge charges included?
- What happens outside the service area?
- Can a promotional offer override the standard fee?

### Step C — Draft a specification

A possible *proposal for stakeholder approval*:

1. Input: destination, road distance, order subtotal and applicable promotion.
2. Validate that the destination is serviceable.
3. Apply the agreed distance-based fee schedule.
4. Apply free delivery only when the approved threshold and promotion rules are satisfied.
5. Return the fee breakdown or a clear serviceability error.

This is not the final business rule. The actual fee bands and thresholds must come from the product owner.

### Step D — Draft acceptance criteria

- A non-serviceable destination produces a clear unavailable-location result.
- A serviceable destination receives a fee calculated from the approved fee schedule.
- An order exactly at the approved free-delivery threshold follows the agreed inclusive/exclusive rule.
- The response explains the fee components.

### Engineering lesson

Requirements analysis is a collaboration activity. Developers should expose missing decisions, not invent business policy.

---

## 11. Guided practical lab — Student Result Specification

Ab tumhari turn hai, engineer. Is lab mein marks se zyada important tumhari reasoning hai. Code 10 minute late likh lena; unclear requirement ko 10 din tak debug karna pad sakta hai. ☕


**Objective:** Produce a precise specification and test plan before writing the program.

### Given brief

Build a console-based student result calculator. It accepts marks for five subjects, each out of 100. A student passes only when every subject mark is at least 33.

### Tasks

1. Restate the problem.
2. List inputs, outputs and data types.
3. Define valid ranges and input-count constraints.
4. Write functional requirements.
5. Write at least two non-functional requirements.
6. List at least five edge cases.
7. Write four acceptance criteria.
8. Create at least eight test cases.
9. List unresolved questions and assumptions.
10. Only after completing the specification, implement the program in C or Python.

### Starter Python implementation

This starter checks the basic rules. Extend it with clear error handling and tests.

```python
def calculate_result(marks):
    if len(marks) != 5:
        raise ValueError("Exactly five marks are required.")

    if any(not isinstance(mark, int) or isinstance(mark, bool)
           for mark in marks):
        raise ValueError("Every mark must be an integer.")

    if any(mark < 0 or mark > 100 for mark in marks):
        raise ValueError("Marks must be between 0 and 100.")

    return "PASS" if all(mark >= 33 for mark in marks) else "FAIL"


print(calculate_result([45, 50, 33, 70, 80]))
```

Expected output:

```text
PASS
```

**Think like an engineer:** Should decimal marks be accepted? What about `33.5`? The current implementation rejects floats. That is a specification choice and should be confirmed, not silently changed.

### Practical deliverables

Submit these files in your repository or lab folder:

- `problem-restatement.md`
- `requirements.md`
- `assumptions-log.md`
- `test-cases.md`
- `student_result.py` or `student_result.c`
- `README.md` explaining how to run and test the solution

### Suggested review rubric

| Criterion | Marks |
|---|---:|
| Correct restatement and scope | 10 |
| Complete input/output analysis | 15 |
| Constraints and assumptions | 15 |
| Functional and non-functional requirements | 10 |
| Edge-case coverage | 15 |
| Acceptance criteria | 10 |
| Test-case quality | 15 |
| Clear implementation and documentation | 10 |
| **Total** | **100** |

---

## 12. Coding practice — analyse before implementing

Har problem ke saamne seedha code mat khol dena. Pehle 5 cheezein likho: input, output, constraints, assumptions aur edge cases. Haan, pata hai code likhne ka mann kar raha hai — patience, young developer. 😄


For each problem, first write: inputs, outputs, constraints, assumptions and at least three edge cases. Then implement.

### Beginner

1. **Even or odd:** Given an integer, determine whether it is even or odd. Clarify how negative values are handled.
2. **Largest of three:** Find the largest of three integers. Include ties.
3. **Count vowels:** Given a string, count vowels. Decide how uppercase letters and spaces are handled.

### Intermediate

4. **Second largest distinct value:** Given an array, return the second-largest distinct value. What if fewer than two distinct values exist?
5. **Valid password checker:** Define length, character and security rules before implementation. Do not invent a security policy.
6. **Library fine calculator:** Identify due date, return date, grace period, fee bands and maximum fine. Ask for missing policy details.

### Engineering challenge

7. **Duplicate payment submission:** A user taps “Pay” twice because the screen appears frozen. Write the problem specification. Identify the risks, expected system behaviour, edge cases and acceptance criteria. Do not implement a payment system; focus on requirements and safe handling of duplicate requests.

---

## 13. AKTU exam preparation

### Important theory questions

1. Define a problem and explain the importance of problem analysis in programming.
2. Explain the Input–Process–Output model with a suitable example.
3. Differentiate between an algorithm, a program and a problem specification.
4. What are constraints? Explain their role in algorithm design.
5. Differentiate between functional and non-functional requirements.
6. Define edge cases and explain boundary-value analysis.
7. What is ambiguity in a problem statement? How can it be resolved?
8. Explain how test cases are derived from requirements.

### Short-answer practice

**Q1.** What is the purpose of restating a problem?  
**Answer:** To confirm the goal and conditions in precise language before designing a solution.

**Q2.** Is “the application should be fast” a measurable NFR?  
**Answer:** Not yet. It needs a defined workload, environment and response-time target.

**Q3.** For an allowed range of 1 to 50 inclusive, name the two immediately invalid boundary neighbours.  
**Answer:** 0 and 51.

These are chapter practice questions, not claimed AKTU previous-year questions.

---

## 14. GATE CSE practice

Problem understanding supports GATE topics such as Programming and Data Structures, Algorithms, Discrete Mathematics and Computer Organization. This section contains **original GATE-style practice questions**, not verified previous-year questions.

### MCQ 1 — Boundary condition

An integer input `x` is valid when `10 ≤ x ≤ 20`. Which value is invalid?

A. 10  
B. 15  
C. 20  
D. 21

<details>
<summary>Reveal answer</summary>

**Correct: D (21).** The interval is inclusive, so 10 and 20 are valid. 21 exceeds the upper bound.
</details>

### MSQ 2 — Test design

A function accepts a non-empty array of integers. Which inputs are useful when designing tests?

A. One-element array  
B. Array containing duplicate values  
C. Array containing negative values  
D. Empty array, as a valid input

<details>
<summary>Reveal answer</summary>

**Correct: A, B and C.** They explore useful input characteristics. D is not a valid input under the stated precondition, but it can still be tested as an invalid-input/robustness test if the implementation is expected to reject it. The question asks which are useful test inputs, so D is also useful for robustness testing; however, it is not a valid-domain test. Read the wording carefully.
</details>

### NAT 3 — Test count

A function accepts integers in the inclusive range `[1, 100]`. A boundary-focused test set contains:

`0, 1, 2, 99, 100, 101`

How many values in this set are valid?

<details>
<summary>Reveal answer</summary>

**Answer: 4.** The valid values are 1, 2, 99 and 100.
</details>

### GATE-style reasoning prompt

Why can input constraints change the choice of algorithm even when the required output remains the same?

<details>
<summary>Reveal a sample explanation</summary>

Constraints determine the maximum workload and value domain. An algorithm with high asymptotic time complexity may be acceptable for tiny inputs but infeasible for large inputs. Value restrictions may also enable specialised algorithms. Therefore, algorithm selection must consider input bounds and resource limits.
</details>

---

## 15. Debugging and code-review mindset

When a solution fails, do not immediately patch the line that appears suspicious.

Use this sequence:

1. Re-read the specification.
2. Reproduce the failure with a minimal test.
3. Compare actual and expected behaviour.
4. Check whether the test exposes a code defect or an unclear requirement.
5. Fix the root cause.
6. Add a regression test.

### Review checklist

- Does the code implement the agreed specification?
- Are all input constraints validated?
- Are boundary values handled?
- Are error messages useful?
- Are assumptions documented?
- Are tests independent and repeatable?
- Does the implementation reject invalid data safely?

---

## 16. Knowledge check — close the session

Try answering before opening each reveal.

<details>
<summary>1. Why is coding before requirement analysis risky?</summary>

Because the developer may implement an incorrect interpretation, overlook constraints or miss important cases. This creates defects and rework.
</details>

<details>
<summary>2. What is the difference between a constraint and an assumption?</summary>

A constraint is a rule or limit that governs the solution. An assumption is a provisional belief used when information is missing; it should be recorded and confirmed.
</details>

<details>
<summary>3. Is “user can reset password” functional or non-functional?</summary>

Functional. It describes a capability. Security and response-time expectations around the reset process are quality requirements.
</details>

<details>
<summary>4. Why test values immediately below and above a valid range?</summary>

They help reveal off-by-one errors in boundary checks.
</details>

<details>
<summary>5. What should happen when a requirement is ambiguous?</summary>

Identify the ambiguity, ask a focused clarification question, record the agreed decision and update acceptance criteria and tests.
</details>

---

## 17. Chapter completion checklist

Aakhri checkpoint. Checklist ko formality samajhkar tick mat karna. Agar tum kisi point ko bina notes dekhe explain kar sakte ho aur example de sakte ho, tabhi usse mastered mano. Proud mentor moment tabhi milega. 🥹


Mark this chapter complete only when you can:

- [ ] Restate an unfamiliar problem accurately.
- [ ] Identify inputs, outputs and processing.
- [ ] Extract domain and performance constraints.
- [ ] Distinguish functional and non-functional requirements.
- [ ] Record assumptions and ask clarification questions.
- [ ] Identify edge cases and boundary values.
- [ ] Write acceptance criteria.
- [ ] Build a test-case table before coding.
- [ ] Complete the Student Result Specification lab.
- [ ] Solve at least five coding-practice problems.

### Reflection — your engineering log

Write short answers in your learning journal:

1. Which requirement did you initially assume without evidence?
2. Which edge case changed your understanding of the problem?
3. What would you ask a stakeholder before implementation?
4. What will you do differently before writing code next time?

### Chapter 02 complete

You have practised a professional habit: **understand, clarify, specify, test — then implement.**

Next session: **Chapter 03 — Problem Decomposition.** We will learn how to split a complex problem into smaller, manageable subproblems without losing the overall goal.
