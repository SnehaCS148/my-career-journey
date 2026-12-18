# ⚖️ Chapter 16 — Algorithm Correctness & Termination
## ✅ Preconditions, Postconditions, Assertions, Loop Invariants, Partial Correctness & Total Correctness

> 📚 **Subject:** Programming Fundamentals & Multi-Language Foundations  
> 📦 **Module:** 02 — Algorithms, Pseudocode & Flowcharts  
> 🎯 **Level:** Beginner → Intermediate  
> ⏳ **Estimated Time:** 3–4 Hours  
> 🧠 **Prerequisites:** Algorithm Design, Pseudocode, Decision-Based Algorithms, Iterative Algorithms, Modular Pseudocode, Dry Runs & Tracing  
> 💻 **Practical Focus:** Logical verification, correctness reasoning and termination analysis  
> 🎓 **Academic Focus:** AKTU Semester Examinations + GATE CSE Foundations

---

# 🎬 1. BROOOOO!!! KYA TUMHARA ALGORITHM REALLY CORRECT HAI??? 😭

Bhaiiiii!!! ❤️

Ek situation imagine karo.

Tumne ek algorithm banaya jo do numbers ka maximum find karta hai.

```text
INPUT A, B

IF A > B THEN
    PRINT A
ELSE
    PRINT B
END IF
```

Test cases:

| A | B | Output | Expected |
|---:|---:|---:|---:|
| 10 | 5 | 10 | 10 |
| 20 | 15 | 20 | 20 |
| 7 | 3 | 7 | 7 |
| 2 | 9 | 9 | 9 |

Bhai, sab test cases pass ho gaye! 😎🔥

Ab tum confidently bol sakte ho ki algorithm correct hai?

**RUK JA MERE SHER!!!** 😭✋

Ek aur test case:

```text
A = 10
B = 10
```

Condition:

```text
10 > 10
```

FALSE!

ELSE execute hoga aur output 10 aayega.

Is example mein output correct hai, lekin abhi bhi humein ye samajhna hai ki algorithm ki correctness ko systematically kaise justify karein.

Aur agar tumhara algorithm kisi aur problem mein boundary case miss kar raha ho, toh?

Wahi pakadne ke liye correctness reasoning use hoti hai.

## 🧠 Real-Life Analogy — Lift Safety System

Imagine karo ek lift system develop kar rahe ho. 🛗

Requirements:

- Lift ka door properly close hona chahiye.
- Lift tabhi move kare jab required safety conditions satisfied hon.
- Lift ko valid floor par stop karna chahiye.
- Safety condition fail ho toh movement prevent honi chahiye.

Ab socho...

Agar lift 10 baar correctly operate kar gayi, toh kya iska matlab system mathematically safe prove ho gaya?

Bilkul nahi!

System ke rules aur possible execution states ko systematically verify karna padega.

Programming mein bhi exactly yahi mindset chahiye.

**Correctness means sirf expected output dekhna nahi, balki logically justify karna ki algorithm specified requirements satisfy karta hai.** 🧠

---

# 🎯 2. Learning Outcomes — Aaj Kya Seekhne Wale Hain?

Chapter complete karne ke baad tum:

- ✅ Algorithm correctness define kar paoge.
- 📌 Preconditions aur postconditions explain kar paoge.
- 🔍 Assertions ka purpose samajh paoge.
- 🔁 Loop invariants identify aur construct kar paoge.
- ⚖️ Partial correctness aur total correctness differentiate kar paoge.
- 🛑 Algorithm termination reason kar paoge.
- 🧠 Correctness reasoning perform kar paoge.
- 🐛 Logical defects identify kar paoge.
- 📊 Loop-based algorithms ki correctness justify kar paoge.
- 💻 C programs mein assertions aur validation ka basic connection samajh paoge.

Aur sabse important...

**Tum algorithm ke output ko sirf predict nahi karoge, tum logically explain karoge ki output correct kyun hai!** 🔥

---

# ✅ 3. What Is Algorithm Correctness?

Sabse pehle definition.

### 📘 Definition

Algorithm correctness is the property of an algorithm that ensures it produces the required result for every input satisfying its specified assumptions and preconditions, provided its execution completes as required.

Simple Hinglish mein:

Agar algorithm ko valid input diya jaaye, toh usse problem specification ke according correct result produce karna chahiye.

### 🧠 Example: Addition Algorithm

Problem:

Calculate the sum of two integers.

Algorithm:

```text
INPUT A, B

SUM = A + B

PRINT SUM
```

Suppose:

```text
A = 10
B = 20
```

Output:

```text
30
```

Lekin correctness sirf itna nahi hai ki 10 + 20 = 30.

Humein ye justify karna hai:

- Input values correctly receive hui.
- Addition operation correctly perform hua.
- Result correct variable mein store hua.
- Output correct result represent karta hai.

### 🎯 Correctness Depends on Three Things

| Component | Meaning |
|---|---|
| Problem Specification | Algorithm ko kya achieve karna hai |
| Input Conditions | Kaunse inputs valid hain |
| Algorithm Logic | Required result kaise produce hoga |

### ⚠️ Important Distinction

An algorithm can be:

- Logically correct but implemented incorrectly.
- Correct for some inputs but incorrect for others.
- Correct but non-terminating for certain inputs.
- Incorrect because it does not satisfy the specification.

Bhai, isi liye correctness aur termination dono important hain! 🤝

---

# 📌 4. Preconditions — Algorithm Start Hone Se Pehle Kya True Hona Chahiye?

BROOO!!! 😭

Ab ek important concept.

Suppose tumhare paas ek algorithm hai:

```text
average = total / count
```

Question:

Agar `count = 0` hua toh?

Division by zero! 💀

Toh algorithm ko execute karne se pehle humein ensure karna hoga ki `count` zero nahi hai.

Isi tarah ki starting requirements ko preconditions kehte hain.

## 📘 Definition

A precondition is a condition that must be true before an algorithm or operation begins execution for its specified behaviour to be valid.

Simple Hinglish:

**Algorithm start hone se pehle jo conditions true honi zaroori hain, woh preconditions hain.**

### 🎯 Example 1 — Division

Algorithm:

```text
INPUT A, B

RESULT = A / B

PRINT RESULT
```

Precondition:

```text
B != 0
```

Why?

Because denominator zero nahi hona chahiye.

### 🎯 Example 2 — Square Root

Algorithm:

```text
INPUT N

RESULT = SQRT(N)

PRINT RESULT
```

For real-number square root:

Precondition:

```text
N >= 0
```

### 🎯 Example 3 — Array Access

Suppose array mein 10 elements hain.

Valid indexes:

```text
0 to 9
```

Agar array access karna hai:

```text
A[index]
```

Toh precondition:

```text
0 <= index < 10
```

### 📊 Common Preconditions

| Operation | Example Precondition |
|---|---|
| Division | Denominator is non-zero |
| Square Root | Input is non-negative for real results |
| Array Access | Index is within valid bounds |
| Average | Number of values is greater than zero |
| Binary Search | Input array is sorted |
| Factorial | Input is a non-negative integer |
| Bank Withdrawal | Requested amount satisfies transaction rules |

### 🧠 Senior Challenge

Suppose algorithm:

```text
INPUT marks

percentage = marks / 500 * 100
```

What precondition would you specify if marks represent total marks obtained out of 500?

<details>
<summary>👀 Answer reveal karo</summary>

At minimum:

```text
0 <= marks <= 500
```

We also assume the maximum possible marks are 500 and the input is numeric.

</details>

### ⚠️ Engineering Warning

Preconditions are not necessarily checked automatically.

A specification may assume a precondition, or the implementation may explicitly validate it.

For user-facing software, validating untrusted input is generally important.

---

# 🎯 5. Postconditions — Algorithm Complete Hone Ke Baad Kya True Hona Chahiye?

Bhai, precondition samajh aa gaya?

Ab uska partner aata hai! 😂❤️

Precondition = Start hone se pehle.

Postcondition = Successfully complete hone ke baad.

## 📘 Definition

A postcondition is a condition that must be true after an algorithm or operation completes successfully, assuming its preconditions were satisfied.

Simple Hinglish:

**Algorithm execute hone ke baad jo result ya state guarantee honi chahiye, woh postcondition hai.**

### 🎯 Example 1 — Addition

Algorithm:

```text
INPUT A, B

SUM = A + B
```

Precondition:

```text
A and B are valid integers.
```

Postcondition:

```text
SUM = A + B
```

### 🎯 Example 2 — Square of a Number

Algorithm:

```text
INPUT N

SQUARE = N * N
```

Precondition:

```text
N is a valid integer.
```

Postcondition:

```text
SQUARE = N²
```

### 🎯 Example 3 — Find Maximum

Algorithm:

```text
INPUT A, B

IF A >= B THEN
    MAX = A
ELSE
    MAX = B
END IF
```

Precondition:

```text
A and B are valid comparable values.
```

Postcondition:

```text
MAX >= A AND MAX >= B
```

Additionally:

```text
MAX = A OR MAX = B
```

### 📊 Precondition vs Postcondition

| Precondition | Postcondition |
|---|---|
| True before execution | True after successful execution |
| Describes starting requirements | Describes expected final result |
| Defines valid initial state | Defines required final state |
| Example: B != 0 | Example: RESULT = A / B |

### 🎨 Visual Understanding

```mermaid
flowchart LR
    A["Precondition<br/>Starting requirements"] --> B["Algorithm Execution<br/>Processing"]
    B --> C["Postcondition<br/>Expected final state"]
```

### 😈 Your Turn

Algorithm:

```text
INPUT N

SQUARE = N * N
```

Which is the correct postcondition?

A. `SQUARE = N + N`

B. `SQUARE = N * N`

C. `N = 0`

<details>
<summary>🔥 Reveal Answer</summary>

**Correct Answer: B**

The postcondition states that the calculated square must equal the square of the input.

</details>

---

# ⚖️ 6. Hoare Logic — Precondition, Algorithm & Postcondition

BROOOOO!!! 😭🔥

Ab ek interesting formal reasoning concept!

Computer Science mein preconditions aur postconditions ko formally represent karne ka ek popular method hai:

**Hoare Logic.**

## 📘 Definition

Hoare Logic is a formal system for reasoning about the correctness of programs using assertions about program states before and after execution.

Ismein ek important notation use hoti hai:

### Hoare Triple

```text
{P} C {Q}
```

Where:

| Symbol | Meaning |
|---|---|
| P | Precondition |
| C | Command or Program |
| Q | Postcondition |

Simple language:

- `{P}` — Program start hone se pehle kya true hai?
- `C` — Kaunsa algorithm execute hoga?
- `{Q}` — Successful execution ke baad kya true hona chahiye?

### 🎯 Example: Addition

```text
{A and B are integers}

SUM = A + B

{SUM = A + B}
```

Hoare Triple:

```text
{A, B ∈ Integers}
SUM = A + B
{SUM = A + B}
```

### 🧠 Example: Increment

Program:

```text
x = x + 1
```

Suppose precondition:

```text
x = 5
```

After execution:

```text
x = 6
```

Hoare Triple:

```text
{x = 5}
x = x + 1
{x = 6}
```

### 🎨 Visual Representation

```mermaid
flowchart TD
    A["Precondition P<br/>x = 5"] --> B["Execute Command<br/>x = x + 1"]
    B --> C["Postcondition Q<br/>x = 6"]
```

### 🧠 Important Concept

A Hoare triple is called valid when, for every initial state satisfying P, if command C terminates, the resulting state satisfies Q.

Notice that phrase:

**If command C terminates.**

Bhai, yahin se partial correctness ka concept aata hai! 😈

---

# 🔍 7. Assertions — Program Ke Beech Mein Conditions Verify Karna

Ab ek aur important concept.

Suppose program mein multiple operations execute ho rahi hain.

Tum kaise verify karoge ki kisi particular point par variable expected state mein hai?

Assertions ki help se!

## 📘 Definition

An assertion is a logical statement about the program state that is expected to be true at a particular point during execution.

Simple Hinglish:

Program ke kisi point par hum ek condition specify karte hain jo true honi chahiye.

### Example

```text
x = 10

ASSERT x > 0

y = x * 2
```

Assertion:

```text
x > 0
```

Since `x = 10`, assertion TRUE hai.

### 🎯 Another Example — Array Index

Suppose:

```text
index = 4
```

Array size:

```text
size = 10
```

Assertion:

```text
0 <= index < size
```

TRUE!

Index valid hai.

### 🎯 Assertion vs Precondition vs Postcondition

| Concept | Purpose |
|---|---|
| Precondition | Starting requirement |
| Assertion | Condition expected to hold at a specific program point |
| Postcondition | Expected final condition |

### 🧠 Example: All Three Together

```text
PRECONDITION:
    B != 0

RESULT = A / B

ASSERT:
    RESULT is defined

POSTCONDITION:
    RESULT = A / B
```

### 💻 C Programming Connection — assert()

C language mein `<assert.h>` header ke through `assert()` macro use kar sakte hain.

```c
#include <stdio.h>
#include <assert.h>

int main(void) {
    int age = 20;

    assert(age >= 0);

    printf("Age: %d\n", age);

    return 0;
}
```

If assertion condition is false while assertions are enabled, the program reports an assertion failure and terminates.

### ⚠️ Important Engineering Warning

Assertions ko user-input validation ka replacement mat samajhna!

Assertions generally programmer ke internal assumptions ya invariants check karne ke liye useful hoti hain.

External input ko separately validate karna chahiye.

Also, C mein `NDEBUG` defined hone par assertions disabled ho sakti hain.

---

# 🔁 8. Loop Invariants — Loop Correctness Ka Secret Weapon!!! 😭🔥

BROOOOO!!! Ab chapter ka sabse important topic!

Dhyaan se padhna.

Suppose algorithm 1 se N tak numbers ka sum calculate karta hai.

```text
sum = 0
i = 1

WHILE i <= N

    sum = sum + i
    i = i + 1

END WHILE
```

Humein kaise pata chalega ki har iteration ke baad `sum` correct hai?

Yahan loop invariant help karta hai.

## 📘 Definition

A loop invariant is a logical condition that remains true at a specified point in every iteration of a loop, provided it is initially established and preserved by the loop body.

Simple Hinglish:

**Loop invariant ek aisi logical property hai jo loop ki har relevant iteration mein true rehti hai.**

### 🧠 Real-Life Analogy — Running Score

Imagine tum cricket match ka score maintain kar rahe ho. 🏏

Har ball ke baad tum total score update karte ho.

Suppose:

```text
score = total runs scored so far
```

Har ball ke baad score ka meaning same rehna chahiye:

"Ab tak jitne runs bane hain, unka total."

Score badal sakta hai, lekin uska logical meaning maintain rehna chahiye.

Ye invariant jaisa idea hai.

### 🎯 Example: Sum of First N Natural Numbers

Algorithm:

```text
sum = 0
i = 1

WHILE i <= N

    sum = sum + i
    i = i + 1

END WHILE
```

A useful invariant at the start of each iteration is:

```text
sum = 1 + 2 + 3 + ... + (i - 1)
```

In mathematical notation:

```text
sum = i(i - 1) / 2
```

For `i >= 1`.

Bhai, iska matlab kya hai?

Current iteration start hone se pehle `sum` mein previous numbers ka total stored hai.

### Example: N = 4

Initially:

```text
i = 1
sum = 0
```

Invariant:

```text
sum = 1 * 0 / 2 = 0
```

TRUE!

After first iteration:

```text
sum = 1
i = 2
```

Check:

```text
sum = 2 * 1 / 2
sum = 1
```

TRUE!

After second iteration:

```text
sum = 3
i = 3
```

Check:

```text
sum = 3 * 2 / 2
sum = 3
```

TRUE!

After third iteration:

```text
sum = 6
i = 4
```

Check:

```text
sum = 4 * 3 / 2
sum = 6
```

TRUE!

After fourth iteration:

```text
sum = 10
i = 5
```

Check:

```text
sum = 5 * 4 / 2
sum = 10
```

TRUE!

### 📊 Trace Table

| Loop Start | i | sum | Invariant: sum = i(i-1)/2 |
|---|---:|---:|---|
| Initial | 1 | 0 | TRUE |
| Iteration 2 | 2 | 1 | TRUE |
| Iteration 3 | 3 | 3 | TRUE |
| Iteration 4 | 4 | 6 | TRUE |
| After loop | 5 | 10 | TRUE |

### 🎨 Loop Invariant Visual

```mermaid
flowchart TD
    A["Initialize<br/>i = 1, sum = 0"] --> B["Invariant holds<br/>sum = i(i-1)/2"]
    B --> C{"i <= N?"}
    C -- Yes --> D["sum = sum + i"]
    D --> E["i = i + 1"]
    E --> F["Invariant is preserved"]
    F --> C
    C -- No --> G["Loop terminates"]
    G --> H["sum = N(N+1)/2"]
```

### 😈 Senior Question

Loop invariant ka matlab kya ye hai ki variable ki value kabhi change nahi hogi?

<details>
<summary>👀 Answer</summary>

Bilkul nahi! 😂

Variables change ho sakte hain.

Invariant ka meaning hai ki ek specified logical property maintain hoti rahegi.

Example mein `sum` aur `i` dono change hote hain, lekin:

```text
sum = i(i-1)/2
```

Loop ke har iteration start par true rehta hai.

</details>

---

# 🧠 9. Three Steps of Loop Invariant Proof

Bhai, loop invariant ko prove karne ke liye commonly three steps use hote hain.

Ye bahut important hai! 📚🔥

## Step 1 — Initialization

Show karo ki loop start hone se pehle invariant TRUE hai.

Example:

```text
i = 1
sum = 0
```

Invariant:

```text
sum = i(i - 1) / 2
```

Substitute:

```text
0 = 1(1 - 1) / 2
0 = 0
```

TRUE! ✅

## Step 2 — Maintenance

Assume karo ki invariant current iteration ke start par true hai.

Ab prove karo ki loop body execute hone ke baad, next iteration ke start par bhi invariant true rahega.

Current invariant:

```text
sum = i(i - 1) / 2
```

Loop body:

```text
sum = sum + i
i = i + 1
```

Let new values be:

```text
sum' = sum + i
i' = i + 1
```

Using the invariant:

```text
sum' = i(i - 1)/2 + i
```

Simplify:

```text
sum' = [i(i - 1) + 2i] / 2
```

```text
sum' = [i² - i + 2i] / 2
```

```text
sum' = [i² + i] / 2
```

```text
sum' = i(i + 1)/2
```

Since:

```text
i' = i + 1
```

Therefore:

```text
sum' = i'(i' - 1)/2
```

Invariant next iteration ke start par bhi true hai! 🔥

## Step 3 — Termination

Ab show karna hai ki loop terminate hone par invariant required postcondition establish karta hai.

Loop condition:

```text
i <= N
```

Loop terminate hota hai jab:

```text
i > N
```

Counter integer hai aur normal algorithm mein one-by-one increase ho raha hai.

At termination, `i = N + 1`.

Invariant:

```text
sum = i(i - 1)/2
```

Substitute:

```text
sum = (N + 1)N / 2
```

Therefore:

```text
sum = N(N + 1)/2
```

This is the required sum of the first N natural numbers.

### 🎯 Summary

| Step | What Must Be Proven? |
|---|---|
| Initialization | Invariant initially TRUE hai |
| Maintenance | Each iteration invariant preserve karti hai |
| Termination | Invariant + exit condition required result establish karte hain |

BROOOOO!!! 😭🔥

Ye teen steps yaad rakhna.

**Initialization → Maintenance → Termination**

---

# ⚖️ 10. Partial Correctness vs Total Correctness

Ab aate hain ek very important theoretical concept par.

Bhai, agar algorithm correct output produce karta hai, toh kya woh definitely correct algorithm hai?

Ek condition aur hai...

**Usko terminate bhi hona chahiye!**

Isi basis par correctness ke do important concepts hain.

## 10.1 Partial Correctness

### 📘 Definition

An algorithm is partially correct if, whenever it terminates after starting from an input satisfying its precondition, its final state satisfies the required postcondition.

Simple language:

Agar algorithm terminate ho gaya, toh uska output correct hona chahiye.

Lekin partial correctness alone termination guarantee nahi karti.

### Example

```text
INPUT A, B

RESULT = A + B

PRINT RESULT
```

Assuming valid integer inputs and no arithmetic overflow, agar algorithm complete hota hai, result correct hai.

This establishes the basic idea of partial correctness.

## 10.2 Total Correctness

### 📘 Definition

An algorithm is totally correct if it is partially correct and it terminates for every input satisfying its precondition.

Simple language:

Do cheezein required hain:

1. Correct output.
2. Guaranteed termination.

### 📊 Comparison

| Partial Correctness | Total Correctness |
|---|---|
| Focuses on correctness if execution terminates | Focuses on correctness and termination |
| Termination is not guaranteed | Termination must be established |
| Postcondition must hold on completion | Postcondition must hold and execution must finish |
| Insufficient alone for total correctness | Stronger correctness property |

### 🧠 Real-Life Analogy

Imagine tumne food delivery algorithm banaya. 🍕

Algorithm ka objective:

Correct customer ko correct order deliver karna.

Case 1:

Order correct customer tak pahunchta hai, lekin algorithm kuch cases mein kabhi finish hi nahi hota.

Case 2:

Order correct customer tak pahunchta hai aur process guaranteed complete hota hai.

Obviously, second behaviour stronger hai.

### 😈 Senior Challenge

An algorithm:

```text
WHILE TRUE
    PRINT "Hello"
END WHILE
```

Is it partially correct or totally correct?

<details>
<summary>💀 Answer</summary>

It never terminates.

A suitable postcondition about successful completion cannot be established through normal termination because execution never finishes.

For a specification requiring the algorithm to print and then terminate, it is not totally correct.

</details>

---

# 🛑 11. Algorithm Termination — Kya Algorithm Rukega Bhi?

BROOOOO!!! 😭

Ab hum termination ko deeply samajhte hain.

### 📘 Definition

Termination is the property of an algorithm that ensures its execution eventually finishes after a finite number of steps for every input within the specified domain.

Simple Hinglish:

Algorithm infinite time tak execute nahi hona chahiye.

Usko required task complete karke rukna chahiye.

### Example: Correct Termination

```text
i = 1

WHILE i <= 5

    PRINT i
    i = i + 1

END WHILE
```

Execution:

```text
1
2
3
4
5
```

Next:

```text
i = 6
```

Condition:

```text
6 <= 5
```

FALSE.

Algorithm terminates.

### Example: Non-Terminating Loop

```text
i = 1

WHILE i <= 5

    PRINT i

END WHILE
```

Bhai, update missing hai! 😭💀

`i` remains 1.

Condition always TRUE.

Algorithm does not terminate.

### 🎯 What Helps Establish Termination?

- A loop-control variable changes appropriately.
- The exit condition can eventually become true or false as required.
- Repeated operations make measurable progress.
- The number of remaining steps decreases.
- There is a valid path to termination.

But merely seeing an update statement is not enough.

Update direction and condition ka relationship bhi verify karna padta hai.

---

# 📉 12. Loop Variant — Proving That a Loop Will Finish

Ab ek aur powerful formal reasoning concept.

Loop invariant batata hai ki ek property maintain hoti hai.

Lekin termination prove karne ke liye hum ek additional idea use kar sakte hain:

**Loop Variant.**

## 📘 Definition

A loop variant is a quantity that changes during loop execution in a way that guarantees progress toward termination, typically by decreasing within a well-founded set such as the non-negative integers.

Simple Hinglish:

Ek aisi quantity track karo jo har iteration mein termination ki taraf progress show kare.

### 🎯 Example: Countdown

```text
i = 5

WHILE i > 0

    PRINT i
    i = i - 1

END WHILE
```

Possible loop variant:

```text
V = i
```

Values:

```text
5
4
3
2
1
```

Every iteration mein:

- `V` decrease hota hai.
- `V` non-negative integer rehta hai while loop executes.
- Eventually `V = 0`.
- Condition `i > 0` FALSE ho jaati hai.

Thus, the loop terminates.

### 📊 Trace Table

| Iteration | i | Condition `i > 0` | Variant |
|---|---:|---|---:|
| 1 | 5 | TRUE | 5 |
| 2 | 4 | TRUE | 4 |
| 3 | 3 | TRUE | 3 |
| 4 | 2 | TRUE | 2 |
| 5 | 1 | TRUE | 1 |
| Exit | 0 | FALSE | 0 |

### 🎨 Visual Representation

```mermaid
flowchart TD
    A["Initialize i = 5"] --> B{"i > 0?"}
    B -- Yes --> C["Print i"]
    C --> D["Decrease i by 1"]
    D --> E["Variant decreases"]
    E --> B
    B -- No --> F["STOP"]
```

### ⚠️ Important

A loop variant should not simply decrease in an arbitrary way.

For a valid termination argument, it must:

1. Belong to a well-founded set.
2. Decrease strictly on each relevant iteration.
3. Be unable to decrease forever.

For beginner examples, non-negative integers are commonly used.

### 😈 Senior Challenge

Consider:

```text
i = 1

WHILE i < 100

    i = i * 2

END WHILE
```

Will it terminate?

<details>
<summary>🔥 Answer</summary>

Yes.

Values:

```text
1, 2, 4, 8, 16, 32, 64, 128
```

At 128:

```text
128 < 100
```

FALSE.

A suitable termination argument is that the value grows and eventually exceeds 100.

For a formal proof, one can use a suitable measure or reason from the finite bound and positive growth.

</details>

---

# 🧮 13. Correctness Proof of a Simple Algorithm

Bhai, ab ek complete example karte hain.

Problem:

Find the maximum of two numbers.

Algorithm:

```text
INPUT A, B

IF A >= B THEN
    MAX = A
ELSE
    MAX = B
END IF

PRINT MAX
```

### Step 1 — Specification

Input:

```text
A, B
```

Output:

```text
Maximum of A and B
```

### Step 2 — Precondition

```text
A and B are valid comparable values.
```

For this example, assume they are integers.

### Step 3 — Postcondition

```text
MAX >= A
MAX >= B
```

And:

```text
MAX = A OR MAX = B
```

### Step 4 — Correctness Reasoning

There are two possible cases.

**Case 1: A >= B**

The IF branch executes.

```text
MAX = A
```

Because `A >= B`:

- `MAX >= A` is true because `MAX = A`.
- `MAX >= B` is true because `A >= B`.
- `MAX` equals one of the input values.

Therefore, the postcondition holds.

**Case 2: A < B**

The ELSE branch executes.

```text
MAX = B
```

Because `A < B`:

- `MAX >= B` is true because `MAX = B`.
- `MAX >= A` is true because `B > A`.
- `MAX` equals one of the input values.

Therefore, the postcondition holds.

### Step 5 — Termination

The algorithm performs a finite number of operations:

- One condition evaluation.
- One assignment.
- One output operation.

Therefore, it terminates under the assumed execution model.

### 🎯 Conclusion

Both possible execution paths satisfy the postcondition.

The algorithm is partially correct, and because its execution is finite, it is totally correct under the stated assumptions.

BROOOOO!!! 😭🔥

Ye hota hai correctness reasoning.

Sirf output nahi — proper logical justification!

---

# 🔍 14. Correctness of Binary Search — A Practical Engineering Connection

Bhai, ab ek interesting DSA connection!

Binary Search ka naam suna hai na? 👀

Binary Search sorted array mein element search karne ka algorithm hai.

### 📘 Important Preconditions

- Array sorted hona chahiye.
- Search range valid honi chahiye.
- Array elements comparable hone chahiye.

### Basic Algorithm

```text
low = 0
high = n - 1

WHILE low <= high

    mid = floor((low + high) / 2)

    IF A[mid] = target
        RETURN mid

    ELSE IF A[mid] < target
        low = mid + 1

    ELSE
        high = mid - 1

    END IF

END WHILE

RETURN NOT FOUND
```

### 🧠 Loop Invariant — Conceptual Understanding

A useful invariant is:

**If the target exists in the original array, then it remains within the current search interval.**

At every iteration:

- Middle element check hota hai.
- Agar target middle se bada hai, left portion eliminate hota hai.
- Agar target middle se chhota hai, right portion eliminate hota hai.
- Search interval shrink hota hai.

### 🎯 Why Does It Terminate?

Each iteration reduces the size of the search interval.

A suitable variant is:

```text
V = high - low + 1
```

While the loop condition is true, this is the current interval size.

The interval becomes smaller after each unsuccessful comparison.

Eventually:

```text
low > high
```

And loop terminates.

### ⚠️ Important Engineering Note

Binary Search correctness depends on its preconditions and careful interval handling.

If the array is not sorted, its correctness guarantee does not apply.

Also, real implementations should avoid potential integer overflow in midpoint calculation by using a safer expression such as:

```text
mid = low + (high - low) / 2
```

### 😈 Senior Question

If the input array is unsorted, can we still claim ordinary Binary Search is correct?

<details>
<summary>👀 Answer</summary>

No.

Sorted input is a required precondition for the standard Binary Search algorithm.

</details>

---

# 🐛 15. Logical Defects — Jab Algorithm Requirement Fail Kar De

Ab baat karte hain defects ki.

### 📘 Definition

A logical defect is an error in an algorithm or program's logic that causes it to behave differently from the intended specification.

Simple language:

Program execute ho raha hai, crash bhi nahi ho raha, lekin result galat aa raha hai.

### Example 1 — Wrong Comparison

Requirement:

Find maximum of two numbers.

Incorrect:

```text
IF A > B THEN
    MAX = A
ELSE
    MAX = B
END IF
```

For equality:

```text
A = 10
B = 10
```

Output 10 hi aayega, so this specific case is still correct.

But agar requirement maximum ke saath specific tie-handling behaviour bhi define karti hai, toh equality branch matter kar sakti hai.

### Example 2 — Incorrect Loop Boundary

Requirement:

Print 1 to 10 inclusive.

Incorrect:

```text
i = 1

WHILE i < 10
    PRINT i
    i = i + 1
END WHILE
```

Output:

```text
1 2 3 4 5 6 7 8 9
```

10 missing!

Correct:

```text
WHILE i <= 10
```

### Example 3 — Wrong Accumulator Initialization

Requirement:

Calculate sum from 1 to N.

Incorrect:

```text
sum = 1
```

Correct:

```text
sum = 0
```

Because zero is the additive identity.

### 📊 Common Logical Defects

| Defect | Example |
|---|---|
| Wrong initialization | Incorrect starting accumulator |
| Incorrect comparison | `>` instead of `>=` |
| Wrong update | Increment instead of decrement |
| Missing termination | Infinite loop |
| Missing boundary case | Last element ignored |
| Incorrect formula | Wrong mathematical expression |
| Invalid assumption | Binary Search on unsorted input |
| Incorrect return | Function returns wrong variable |

### 🧠 Engineering Lesson

A program may compile successfully and still be logically incorrect.

Compilation success is not proof of algorithm correctness.

---

# 🧪 16. Practical Verification Workflow

Ab ek professional approach samajhte hain.

Suppose tumne koi algorithm develop kiya hai.

Usko verify kaise karoge?

### Step 1 — Define the Specification

Clearly describe:

- Input.
- Output.
- Constraints.
- Expected behaviour.

### Step 2 — Define Preconditions

Identify what must be true before execution.

### Step 3 — Define Postconditions

Describe the required final state.

### Step 4 — Identify Important Assertions

Choose important intermediate properties that should remain true.

### Step 5 — Perform Dry Runs

Use representative input values and trace tables.

### Step 6 — Analyze Loops

Check:

- Initialization.
- Invariant.
- Update.
- Termination.
- Exit condition.

### Step 7 — Test Boundary Cases

Try:

- Minimum valid value.
- Maximum valid value.
- Values immediately outside the valid range.
- Special cases.

### Step 8 — Review Correctness

Determine whether the algorithm satisfies its specification.

### 🎨 Verification Workflow

```mermaid
flowchart TD
    A([START]) --> B[Define Problem Specification]
    B --> C[Identify Preconditions]
    C --> D[Define Postconditions]
    D --> E[Design Algorithm]
    E --> F[Identify Assertions and Invariants]
    F --> G[Perform Dry Runs]
    G --> H[Test Boundary Cases]
    H --> I{Correctness Conditions Satisfied?}
    I -- No --> J[Analyze Defects]
    J --> E
    I -- Yes --> K[Analyze Termination]
    K --> L{Termination Established?}
    L -- No --> J
    L -- Yes --> M[Verification Complete]
    M --> N([STOP])
```

### ⚠️ Important Distinction

Testing can reveal defects, but testing a finite set of inputs does not generally prove correctness for all possible inputs.

Formal reasoning provides stronger guarantees when its assumptions and proof are valid.

---

# ⚠️ 17. Common Mistakes Students Make

BROOOO!!! 😭

Ye mistakes avoid karna.

| Mistake | Why It Is Wrong | Correct Approach |
|---|---|---|
| Assuming passing tests proves correctness | Only tested inputs are covered | Use logical reasoning and broader testing |
| Confusing precondition and postcondition | Starting and ending requirements differ | Identify execution state |
| Ignoring termination | Correctness alone may not ensure completion | Analyze termination separately |
| Misunderstanding invariant | Variables need not remain unchanged | Logical property must remain true |
| Incorrect invariant | Property does not describe actual loop state | Derive it from algorithm behaviour |
| Skipping initialization proof | Invariant may not initially hold | Prove initialization |
| Skipping maintenance proof | Invariant may break during iteration | Prove preservation |
| Ignoring exit condition | Required result may not follow | Combine invariant and termination condition |
| Treating assertions as input validation | Assertions may be disabled | Validate external inputs separately |
| Assuming update guarantees termination | Update direction may be wrong | Use a valid termination argument |

### 🚨 Senior's Golden Rules

1. Understand the specification first.
2. Write preconditions explicitly.
3. Define the required postcondition.
4. Track important intermediate properties.
5. Prove loop invariant initialization.
6. Prove loop invariant maintenance.
7. Use the exit condition to establish the final result.
8. Establish termination separately.
9. Test boundary cases.
10. Never confuse successful compilation with correctness.

---

# 🛠️ 18. Practical Lab — Prove Your Algorithm!

Bhai, ab practice time! 😈💻

Har problem ke liye:

- Problem specification.
- Preconditions.
- Postconditions.
- Algorithm.
- Dry run.
- Correctness reasoning.
- Termination argument.

Prepare karna hai.

## 🧪 Lab 01 — Addition Algorithm

Write an algorithm to add two integers.

Task:

Identify preconditions and postconditions.

## 🧪 Lab 02 — Division Algorithm

Write an algorithm to divide A by B.

Task:

Identify the precondition required to avoid division by zero.

## 🧪 Lab 03 — Maximum of Three Numbers

Design an algorithm to find the maximum of three numbers.

Task:

Prove correctness using cases.

## 🧪 Lab 04 — Sum of N Natural Numbers

Write a loop-based algorithm.

Task:

Identify and prove a loop invariant.

## 🧪 Lab 05 — Factorial

Write an iterative factorial algorithm.

Task:

- Define the invariant.
- Prove initialization.
- Prove maintenance.
- Establish the final result.
- Discuss termination.

## 🧪 Lab 06 — Countdown

Design an algorithm that prints N down to 1.

Task:

Use a loop variant to justify termination.

## 🧪 Lab 07 — Linear Search

Design a Linear Search algorithm.

Task:

Identify its precondition, postcondition and termination argument.

## 🧪 Lab 08 — Binary Search

Design Binary Search for a sorted array.

Task:

Explain why sorted input is required and how the search interval shrinks.

## 🧪 Lab 09 — Input Validation

Keep accepting input until a value within a specified range is entered.

Task:

Explain termination assumptions and input validation.

## 🧪 Lab 10 — Debugging Challenge

Given an incorrect algorithm, identify:

- Incorrect assumptions.
- Failed assertions.
- Broken invariants.
- Termination defects.

---

# 🧠 19. Interactive Knowledge Check

BROOOOO!!! 😭🔥

Ab dekhte hain correctness ka concept kitna clear hua.

Try answering without scrolling back.

### Q1. What is algorithm correctness?

<details>
<summary>💡 Reveal Answer</summary>

It is the property of an algorithm that ensures it satisfies the specified requirements for valid inputs under the stated assumptions.

</details>

### Q2. What is a precondition?

<details>
<summary>💡 Reveal Answer</summary>

A condition that must be true before an algorithm begins execution for its specified behaviour to be valid.

</details>

### Q3. What is a postcondition?

<details>
<summary>💡 Reveal Answer</summary>

A condition that must be true after successful completion of an algorithm.

</details>

### Q4. What is a Hoare Triple?

<details>
<summary>💡 Reveal Answer</summary>

A formal representation:

```text
{P} C {Q}
```

Where P is precondition, C is the command and Q is postcondition.

</details>

### Q5. What is an assertion?

<details>
<summary>💡 Reveal Answer</summary>

A logical condition expected to hold at a specific point during program execution.

</details>

### Q6. What is a loop invariant?

<details>
<summary>💡 Reveal Answer</summary>

A logical property that remains true at a specified point in every iteration of a loop.

</details>

### Q7. Name the three steps of loop invariant proof.

<details>
<summary>💡 Reveal Answer</summary>

1. Initialization.
2. Maintenance.
3. Termination.

</details>

### Q8. What is partial correctness?

<details>
<summary>💡 Reveal Answer</summary>

If the algorithm terminates from a valid initial state, its final state satisfies the postcondition.

</details>

### Q9. What is total correctness?

<details>
<summary>💡 Reveal Answer</summary>

Partial correctness plus guaranteed termination for every input satisfying the precondition.

</details>

### Q10. What is a loop variant?

<details>
<summary>💡 Reveal Answer</summary>

A quantity that demonstrates progress toward termination by strictly decreasing within a well-founded set, or by satisfying an equivalent termination argument.

</details>

---

# 🎓 20. AKTU Examination Preparation

Bhai, ab university mode ON! 📚🔥

Exam mein definitions, differences, examples aur logical reasoning clearly present karna.

**Note:** These are AKTU-oriented practice questions, not verified official previous-year questions.

## Section A — Short Answer Questions

### Q1. Define algorithm correctness.

**Answer:**

Algorithm correctness is the property of an algorithm that ensures it produces the required result for all inputs satisfying its specified preconditions, assuming the execution completes as required.

### Q2. What is a precondition?

**Answer:**

A precondition is a logical condition that must hold before an algorithm or operation begins execution.

### Q3. What is a postcondition?

**Answer:**

A postcondition is a logical condition that must hold after successful completion of an algorithm or operation.

### Q4. Define assertion.

**Answer:**

An assertion is a logical statement about the program state that is expected to be true at a particular point during execution.

### Q5. What is a loop invariant?

**Answer:**

A loop invariant is a logical property that remains true at a specified point in every iteration of a loop.

### Q6. Define termination.

**Answer:**

Termination is the property of an algorithm that ensures its execution finishes after a finite number of steps for inputs within its specified domain.

## Section B — Descriptive Questions

1. Explain algorithm correctness with a suitable example.
2. Differentiate between preconditions and postconditions.
3. Explain Hoare Logic and Hoare Triples.
4. Discuss assertions and their role in program verification.
5. Explain loop invariants with an example.
6. Describe the three steps used to prove a loop invariant.
7. Differentiate between partial correctness and total correctness.
8. Explain algorithm termination.
9. What is a loop variant? Explain with an example.
10. Discuss logical defects and their effect on algorithm correctness.

## Section C — Long Answer / Proof-Based Practice

1. Prove the correctness of an algorithm that finds the maximum of two numbers.
2. Prove the loop invariant for calculating the sum of the first N natural numbers.
3. Explain partial and total correctness with suitable examples.
4. Demonstrate termination of a countdown loop using a loop variant.
5. Explain the correctness of Binary Search using its loop invariant.

### ✍️ AKTU Answer-Writing Strategy

For a long descriptive answer:

| Component | Suggested Marks Allocation |
|---|---:|
| Definition | 1 |
| Explanation | 2 |
| Suitable example | 1 |
| Diagram / formal notation | 1 |
| Working / proof | 2 |

Actual marking distribution depends on the question and evaluation scheme.

---

# 🧠 21. GATE CSE Practice — Correctness & Termination

BROOOOO!!! 😈🔥

Ab thoda serious logical reasoning.

These are original GATE-style practice questions, not official GATE PYQs.

## Question 1 — MCQ

Which of the following is necessary for total correctness?

A. Partial correctness only.  
B. Termination only.  
C. Partial correctness and termination.  
D. Successful compilation only.

<details>
<summary>🔥 Reveal Answer</summary>

**Correct Answer: C**

Total correctness requires partial correctness and guaranteed termination.

</details>

## Question 2 — MCQ

Which of the following is the correct sequence for proving a loop invariant?

A. Termination, Initialization, Maintenance.  
B. Initialization, Maintenance, Termination.  
C. Maintenance, Termination, Initialization.  
D. Initialization, Termination, Maintenance.

<details>
<summary>🔥 Reveal Answer</summary>

**Correct Answer: B**

The three steps are Initialization, Maintenance and Termination.

</details>

## Question 3 — NAT

Consider:

```text
i = 5

WHILE i > 0
    i = i - 1
END WHILE
```

How many times does the loop body execute?

<details>
<summary>🔥 Reveal Answer</summary>

5 times.

Values:

```text
5 → 4 → 3 → 2 → 1 → 0
```

</details>

## Question 4 — Conceptual MCQ

An algorithm satisfies its postcondition whenever it terminates, but termination is not established.

Which property has been established?

A. Total correctness.  
B. Partial correctness.  
C. Termination.  
D. Neither.

<details>
<summary>🔥 Reveal Answer</summary>

**Correct Answer: B — Partial correctness.**

</details>

## Question 5 — Loop Invariant

Consider:

```text
sum = 0
i = 1

WHILE i <= N
    sum = sum + i
    i = i + 1
END WHILE
```

Which invariant is suitable at the beginning of each iteration?

A. `sum = i`

B. `sum = i(i-1)/2`

C. `sum = N`

D. `sum = i + N`

<details>
<summary>🔥 Reveal Answer</summary>

**Correct Answer: B**

At the beginning of each iteration:

```text
sum = 1 + 2 + ... + (i - 1)
```

Therefore:

```text
sum = i(i - 1)/2
```

</details>

## Question 6 — Termination Reasoning

Consider:

```text
i = 1

WHILE i < 50
    i = i + 3
END WHILE
```

Will the loop terminate?

<details>
<summary>🔥 Reveal Answer</summary>

Yes.

`i` increases by 3 every iteration and eventually becomes at least 50.

</details>

---

# 🏗️ 22. Professional Engineering Assignment

## Project: Algorithm Correctness Verification Framework ⚖️💻

BROOOOO!!! 😭🔥

Ab tumhe ek proper engineering assignment diya ja raha hai.

Tumhara objective hai ek small verification framework design karna jo algorithms ki correctness aur termination reasoning document kar sake.

### 🎯 Project Requirements

Design the following modules:

#### Module 1 — Specification Manager

- Define problem requirements.
- Identify valid inputs.
- Define expected outputs.
- Record constraints.

#### Module 2 — Precondition and Postcondition Manager

- Record preconditions.
- Record postconditions.
- Associate them with algorithm operations.

#### Module 3 — Assertion Checker

- Identify important intermediate conditions.
- Verify them against sample execution states.

#### Module 4 — Loop Invariant Analyzer

- Identify candidate invariants.
- Document initialization.
- Document maintenance.
- Document termination reasoning.

#### Module 5 — Termination Analyzer

- Identify loop-control variables.
- Identify termination conditions.
- Propose a loop variant where appropriate.
- Explain why execution should terminate.

#### Module 6 — Verification Report

- Summarize assumptions.
- Record correctness reasoning.
- Document test cases.
- Identify unresolved proof obligations.

### 📦 Required Deliverables

- [ ] Problem specification.
- [ ] Preconditions.
- [ ] Postconditions.
- [ ] Algorithms.
- [ ] Pseudocode.
- [ ] Flowcharts.
- [ ] Assertions.
- [ ] Loop invariants.
- [ ] Initialization proofs.
- [ ] Maintenance proofs.
- [ ] Termination arguments.
- [ ] Dry-run tables.
- [ ] Boundary test cases.
- [ ] Final verification report.

### 🏆 Evaluation Rubric

| Criteria | Marks |
|---|---:|
| Problem Specification | 10 |
| Preconditions and Postconditions | 10 |
| Algorithm Design | 10 |
| Assertions | 10 |
| Loop Invariants | 15 |
| Correctness Reasoning | 15 |
| Termination Analysis | 15 |
| Testing and Documentation | 10 |
| Presentation | 5 |
| **Total** | **100** |

### 🚀 Bonus Challenge

Choose one algorithm:

- Linear Search.
- Binary Search.
- Factorial.
- Sum of N Numbers.
- Maximum of an Array.

For your selected algorithm, prepare a complete correctness argument.

Your report must answer:

1. What are the preconditions?
2. What is the postcondition?
3. What invariant is maintained?
4. Why does the invariant hold initially?
5. Why is it preserved?
6. How does termination establish the required result?
7. Why does the algorithm terminate?

**Bhai, ye assignment complete kar liya toh tum algorithm verification ki foundation genuinely understand karne lagoge!** 🔥

---

# 🏁 23. Chapter Mastery Checklist

AREYYYY MERE BHAI!!! ❤️

Ab honestly check karo ki tum kya-kya independently kar sakte ho.

- [ ] Define algorithm correctness.
- [ ] Explain preconditions.
- [ ] Explain postconditions.
- [ ] Differentiate between preconditions and postconditions.
- [ ] Understand Hoare Triples.
- [ ] Explain assertions.
- [ ] Differentiate assertions and input validation.
- [ ] Define loop invariants.
- [ ] Construct a simple loop invariant.
- [ ] Prove initialization.
- [ ] Prove maintenance.
- [ ] Establish postcondition at termination.
- [ ] Explain partial correctness.
- [ ] Explain total correctness.
- [ ] Differentiate partial and total correctness.
- [ ] Define termination.
- [ ] Explain loop variants.
- [ ] Identify logical defects.
- [ ] Verify simple loop-based algorithms.
- [ ] Explain why testing alone does not prove correctness.

### 🎯 Self-Assessment

| Score | Your Level |
|---|---|
| 0–5 | 😭 Fundamentals revise karo |
| 6–10 | 🧠 Basic correctness understanding |
| 11–14 | 💪 Good logical reasoning |
| 15–17 | 🔥 Strong verification foundation |
| 18–20 | 🚀 Ready for algorithm evaluation |

---

# ❤️ 24. Senior Ki Last Baat — Ye Concept Kabhi Mat Bhoolna!

BROOOOOOOOO!!! 😭❤️🔥

Aaj tumne ek important transition complete kiya.

Pehle tum algorithms likhte the.

Phir tumne algorithms ka dry run karna seekha.

Ab tum algorithms ki correctness reason karna seekh rahe ho.

Ye progression bahut important hai.

Kyunki professional software engineering mein sirf code likhna sufficient nahi hota.

Tumhe ye bhi understand karna hota hai:

- System ko kya guarantee karni hai?
- Kaunse inputs valid hain?
- Execution ke beech kaunsi properties true rehni chahiye?
- Algorithm correct result produce karega ya nahi?
- Algorithm terminate karega ya nahi?
- Failure cases ko kaise handle karna hai?

### 🧠 Five Golden Principles

1. **Precondition:** Start hone se pehle kya true hona chahiye? 📌
2. **Postcondition:** Complete hone ke baad kya true hona chahiye? 🎯
3. **Invariant:** Execution ke dauraan kaunsi property maintain honi chahiye? 🔁
4. **Partial Correctness:** Agar terminate hua toh result correct hai? ✅
5. **Total Correctness:** Result correct bhi hai aur termination guaranteed bhi? 🏁

Aur bhai, ek line dil mein bithaa le:

> A program that produces the correct answer for a few examples is not automatically proven correct. Strong correctness reasoning requires a clear specification, valid assumptions and a logical argument about every relevant execution path.

Bhaiiiii!!! 🤝❤️

Ab tum algorithm ko sirf likhne wale student nahi reh gaye.

Tum uski correctness ko justify karna seekh rahe ho.

**THAT'S THE ENGINEERING MINDSET!!!** 🚀🔥

---

# 🔮 25. NEXT CHAPTER — Algorithm Evaluation & Comparison

BROOOOO!!! 😭🔥

Ab hum Module 02 ke final conceptual chapter ki taraf badh rahe hain!

## Chapter 17 — Algorithm Evaluation & Comparison 📊⚡

Abhi tak humne algorithms design kiye, execute kiye aur correctness reason ki.

Lekin ek aur important question:

**Agar same problem solve karne ke liye do correct algorithms available hain, toh better kaunsa hai?** 👀

Suppose:

- Algorithm A takes 10 steps.
- Algorithm B takes 1000 steps.

Dono correct hain.

Lekin kya dono equally efficient hain?

Obviously nahi! 😂

Next chapter mein hum seekhenge:

- 📊 Algorithm evaluation.
- ⚖️ Comparing alternative algorithms.
- 🔢 Basic operation counting.
- ⏳ Introductory time complexity.
- 💾 Introductory space complexity.
- 📈 Input-size dependence.
- 🏁 Best, average and worst-case intuition.
- 🔍 Introductory asymptotic notation.
- 🧠 Performance trade-offs.

Aur haan...

Ab hum sirf ye nahi poochhenge ki algorithm correct hai ya nahi.

Hum ye bhi poochhenge:

**Kitna time lega? Kitni memory use karega? Aur kya isse better approach possible hai?** 😈🔥

Tab tak:

☕ Chai ready rakhna.  
💻 Labs complete karna.  
🧠 Loop invariant ka proof khud likhna.  
⚖️ Partial aur total correctness ka difference revise karna.  
🚀 Aur apne logic ko strong banana!

**SEE YOU IN CHAPTER 17, MERE BHAI!!!** 😭🤝❤️🔥
