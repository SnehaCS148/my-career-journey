# Module 31 — Amortized Analysis & Advanced Complexity 🧠

> **Understanding why an occasional expensive operation does not necessarily make an entire algorithm expensive.**

**Stage:** VII — Advanced Concepts 🚀  
**Track:** A — Advanced Algorithmic Concepts 🧮  
**Primary Language:** C++20  
**Secondary Language:** Python  
**Difficulty:** Advanced  
**Priority:** High 🔴

---

# 0. Welcome to Amortized Analysis! 🎯

Imagine you have a student who goes to school every day. 🎒

Most days, the student spends ₹10 on transportation, but on one particular day, they spend ₹100 because they need to take a different route. 🚌

Now suppose someone asks:

**"How much does transportation cost per day on average?"** 🤔

You would not look at only the most expensive day. 📊

You would calculate the total expenditure over all days and distribute it across the number of days. 🧮

This simple idea introduces us to an important concept in algorithm analysis called **Amortized Analysis**. 🚀

In programming, some operations are cheap most of the time but occasionally become expensive. ⚙️

For example:

- Inserting an element into a dynamic array is usually inexpensive. 📦
- Occasionally, the array becomes full and must allocate a larger memory block. 💾
- Existing elements must then be copied into the new block. 🔄
- That particular insertion becomes expensive, even though most insertions are cheap. 😭

The important question is:

**Does one expensive operation mean that every operation is expensive?** 🤨

Absolutely not! 😎

Amortized analysis helps us understand the total cost of a sequence of operations rather than judging an algorithm by one unusually expensive operation. 🧠

## 0.1 What You Will Learn

By the end of this module, you should be able to:

1. Explain why worst-case complexity can be misleading when analysing sequences of operations. 🧠
2. Distinguish worst-case, average-case and amortized complexity. 📊
3. Understand the Aggregate Method. 🧮
4. Understand the Accounting Method. 💰
5. Understand the Potential Method. ⚡
6. Analyse dynamic array resizing. 📦
7. Analyse stack operations using amortized analysis. 📚
8. Understand amortized complexity in Union-Find. 🌳
9. Prove amortized bounds mathematically. ✍️
10. Implement and benchmark data structures whose operations have different costs. 💻

---

# 1. The Problem: Why Do We Need Amortized Analysis? 🤔

Before understanding amortized analysis, we need to understand a limitation of ordinary complexity analysis. 🧠

## 1.1 A Simple Example

Imagine an array with a capacity of four elements. 📦

Initially:

```text
Capacity = 4
Size     = 0

Array:
[ _ ][ _ ][ _ ][ _ ]
```

Now insert four elements. 🔢

```text
Insert 10:

[ 10 ][ _ ][ _ ][ _ ]

Insert 20:

[ 10 ][ 20 ][ _ ][ _ ]

Insert 30:

[ 10 ][ 20 ][ 30 ][ _ ]

Insert 40:

[ 10 ][ 20 ][ 30 ][ 40 ]
```

Every insertion is inexpensive because free space is available. 😌

Now try inserting the fifth element. 😭

The array is full, so the system needs more memory. 💾

A common dynamic-array strategy is:

1. Allocate a new array with twice the capacity. 📦
2. Copy all existing elements into the new array. 🔄
3. Insert the new element. ➕
4. Release the old storage when appropriate. 🧹

```text
Before resizing:

[ 10 ][ 20 ][ 30 ][ 40 ]
 Capacity = 4

             ↓

Allocate new storage:

[ 10 ][ 20 ][ 30 ][ 40 ][ _ ][ _ ][ _ ][ _ ]
 Capacity = 8

             ↓

Insert 50:

[ 10 ][ 20 ][ 30 ][ 40 ][ 50 ][ _ ][ _ ][ _ ]
```

This insertion is more expensive because four existing elements must be copied. 😵

## 1.2 The Important Observation

Let's compare the costs of five insertions. 📊

Assume:

- An ordinary insertion costs 1 unit. ⚡
- Resizing from capacity 4 to capacity 8 requires copying four elements and inserting the new element. 📦

| Operation | Cost |
|---|---:|
| Insert 10 | 1 |
| Insert 20 | 1 |
| Insert 30 | 1 |
| Insert 40 | 1 |
| Insert 50 | 5 |
| **Total** | **9** |

The fifth operation costs five units, but the other four operations cost only one unit each. 🧠

Total cost:

\[
T(n)=9
\]

Number of operations:

\[
n=5
\]

Average cost per operation:

\[
\frac{T(n)}{n}=\frac{9}{5}=1.8
\]

This small example suggests that the expensive operation does not make the entire sequence equally expensive. 💡

However, ordinary arithmetic averaging of one example is not a complexity proof. 🧠

We need a mathematical method that establishes a bound for every valid sequence of operations. 📐

That is exactly what amortized analysis provides. 🚀

---

# 2. Foundations of Complexity Analysis 📚

Before learning the three amortized methods, understand three different ways of discussing algorithm performance. 🧠

## 2.1 Worst-Case Complexity

Worst-case complexity describes the maximum cost an operation or algorithm can require for an input of a particular size. 🔴

Suppose an operation has these possible costs:

```text
Case A: 1 operation
Case B: 1 operation
Case C: 1 operation
Case D: 100 operations
```

Its worst-case cost is:

\[
T(n)=O(100)
\]

Ignoring constants:

\[
T(n)=O(1)
\]

For a single operation, this is a constant bound in this simplified example. 📌

For a dynamic array insertion, however, the copying cost depends on the current number of elements. 📦

Therefore, the worst-case cost of one insertion can be:

\[
O(n)
\]

## 2.2 Average-Case Complexity

Average-case analysis studies the expected cost under a specified probability distribution over inputs or operation sequences. 🎲

For example, consider searching for an element in an unsorted array. 🔍

If the target is equally likely to appear at any position, and is guaranteed to be present, the average number of comparisons is:

\[
\frac{1+2+\cdots+n}{n}
\]

Using the arithmetic series formula:

\[
=\frac{\frac{n(n+1)}{2}}{n}
\]

\[
=\frac{n+1}{2}
\]

Therefore:

\[
T(n)=\Theta(n)
\]

Notice that average-case analysis requires assumptions about probabilities. 🎲

## 2.3 Amortized Complexity

Amortized analysis studies the total cost of a sequence of operations and distributes that total cost across the sequence. 🧠

Its important characteristic is that it does not require random input assumptions. 🚀

Instead, it establishes a mathematical bound over every valid operation sequence covered by the analysis. 📐

For example, dynamic-array insertion has:

| Complexity Type | Insertion Cost |
|---|---|
| Worst-case individual insertion | O(n) |
| Amortized insertion | O(1) |
| Typical average-case behaviour | Depends on the input and probability model |

The distinction is important because amortized analysis and average-case analysis are not interchangeable. ⚠️

## 2.4 Comparison

| Property | Worst Case | Average Case | Amortized |
|---|---|---|---|
| Main focus | Maximum cost | Expected cost | Total sequence cost |
| Requires probability distribution | No | Yes | No |
| Considers sequences | Not necessarily | May do so | Yes |
| Expensive operations | Directly considered | Weighted by probability | Balanced across sequence |
| Typical application | Individual operation guarantees | Randomised or probabilistic inputs | Dynamic data structures |

### Mental Model 🧠

Think of the three approaches like this:

```text
WORST CASE
"What is the maximum damage one operation can cause?"

AVERAGE CASE
"What cost should I expect under a probability model?"

AMORTIZED ANALYSIS
"What does the entire sequence cost, and what is
the guaranteed cost per operation over that sequence?"
```

---

# 3. Mathematical Foundation of Amortized Analysis 🧮

Now let's convert our intuition into mathematics. 📐

Suppose a data structure performs \(n\) operations. ⚙️

Let the actual cost of operation \(i\) be:

\[
c_i
\]

The total actual cost is:

\[
C_n=\sum_{i=1}^{n}c_i
\]

If we can prove that:

\[
C_n \leq nk
\]

for some constant \(k\), then the amortized cost per operation is bounded by:

\[
\frac{C_n}{n}\leq k
\]

Therefore:

\[
\boxed{\text{Amortized Cost}=O(1)}
\]

More generally, if:

\[
C_n=O(nf(n))
\]

then the amortized cost per operation is:

\[
O(f(n))
\]

## 3.1 Important Mathematical Distinction

Amortized analysis does not say that every individual operation costs \(O(1)\). ⚠️

It says that the total cost of the sequence is bounded appropriately. 🧠

Consider:

```text
Operation costs:

1, 1, 1, 1, 100, 1, 1, 1, 1
```

One operation is expensive, but the total cost may still be linear in the number of operations. 📊

## 3.2 The Three Main Methods

There are three standard methods for performing amortized analysis. 📚

```text
                 AMORTIZED ANALYSIS
                         |
          +--------------+--------------+
          |              |              |
          v              v              v
      AGGREGATE       ACCOUNTING      POTENTIAL
        METHOD          METHOD         METHOD
          |              |              |
      Total cost      Assign credits   Store mathematical
      divided by n    to operations    potential energy
```

We will study all three methods in detail. 🔥

---

# 4. Aggregate Method 🧮

The Aggregate Method is the simplest amortized analysis technique. 😎

Its central idea is:

**Calculate the total cost of a sequence of operations and divide it by the number of operations.** 🧠

## 4.1 General Formula

Suppose a sequence contains \(n\) operations. ⚙️

Let the total actual cost be:

\[
C(n)=\sum_{i=1}^{n}c_i
\]

Then the amortized cost per operation is:

\[
\boxed{\hat{c}=\frac{C(n)}{n}}
\]

Here:

- \(c_i\) represents actual operation cost. 📌
- \(C(n)\) represents total sequence cost. 📊
- \(\hat{c}\) represents amortized cost per operation. 🧮

## 4.2 Example 1 — Stack Operations

Consider a stack that supports:

- `PUSH(x)` — insert an element. 📥
- `POP()` — remove the top element. 📤
- `MULTIPOP(k)` — remove up to \(k\) elements. 🔄

Assume:

- PUSH costs 1. ⚡
- POP costs 1. ⚡
- MULTIPOP costs the number of elements removed. 📊

A MULTIPOP operation may remove many elements, so its individual cost can be large. 😵

### Example Sequence

```text
PUSH(10)
PUSH(20)
PUSH(30)
MULTIPOP(2)
PUSH(40)
POP()
```

Let's execute it. 🧠

| Operation | Stack After Operation | Actual Cost |
|---|---|---:|
| PUSH(10) | [10] | 1 |
| PUSH(20) | [10, 20] | 1 |
| PUSH(30) | [10, 20, 30] | 1 |
| MULTIPOP(2) | [10] | 2 |
| PUSH(40) | [10, 40] | 1 |
| POP() | [10] | 1 |
| **Total** | | **7** |

There are six operations. 📊

Therefore:

\[
C(6)=7
\]

Amortized cost:

\[
\hat{c}=\frac{7}{6}
\]

\[
\hat{c}\approx1.17
\]

This example demonstrates how a MULTIPOP operation can cost more than one unit while the overall sequence remains inexpensive. 💡

### Mathematical Proof for the Stack

Suppose the stack initially contains no elements and we perform \(n\) operations. 📚

Every element:

1. Can be pushed at most once during the sequence. 📥
2. Can be popped at most once after being pushed. 📤

Therefore:

\[
\text{Total PUSH operations}\leq n
\]

And:

\[
\text{Total POP actions}\leq \text{Total PUSH actions}
\]

Hence:

\[
C(n)\leq n+n
\]

\[
\boxed{C(n)\leq2n}
\]

Therefore:

\[
\boxed{\hat{c}\leq2=O(1)}
\]

Even though MULTIPOP can have a worst-case cost of \(O(n)\), the amortized cost of each stack operation is \(O(1)\). 🚀

## 4.3 Example 2 — Dynamic Array Resizing

Now let's analyse the dynamic array properly. 📦

Assume:

- Initial capacity = 1. 📌
- Capacity doubles whenever the array becomes full. 🔄
- Inserting an element costs 1. ➕
- Copying an existing element costs 1. 📦

Suppose we insert eight elements. 🔢

### Visual Execution

```text
Initial:

Capacity = 1
[ _ ]

Insert A:

[ A ]

Insert B:

[ A ][ B ]
Capacity = 2

Insert C:

[ A ][ B ][ C ][ _ ]
Capacity = 4

Insert D:

[ A ][ B ][ C ][ D ]

Insert E:

[ A ][ B ][ C ][ D ][ E ][ _ ][ _ ][ _ ]
Capacity = 8

Insert F:

[ A ][ B ][ C ][ D ][ E ][ F ][ _ ][ _ ]

Insert G:

[ A ][ B ][ C ][ D ][ E ][ F ][ G ][ _ ]

Insert H:

[ A ][ B ][ C ][ D ][ E ][ F ][ G ][ H ]
```

### Cost Analysis

| Insertion | Existing Elements Copied | Insertion Cost | Total Cost |
|---|---:|---:|---:|
| A | 0 | 1 | 1 |
| B | 1 | 1 | 2 |
| C | 2 | 1 | 3 |
| D | 0 | 1 | 1 |
| E | 4 | 1 | 5 |
| F | 0 | 1 | 1 |
| G | 0 | 1 | 1 |
| H | 0 | 1 | 1 |
| **Total** | **7** | **8** | **15** |

Notice something interesting. 👀

The number of copied elements is:

\[
1+2+4
\]

\[
=7
\]

The total number of inserted elements is:

\[
8
\]

Therefore:

\[
C(8)=7+8=15
\]

Amortized cost:

\[
\hat{c}=\frac{15}{8}
\]

\[
\hat{c}=1.875
\]

This is less than two units per insertion. 😎

### General Mathematical Proof

For \(n\) insertions, with initial capacity 1 and doubling growth, resizing copies:

\[
1,2,4,8,\ldots
\]

The largest copied capacity is less than \(n\). 📐

The total number of copied elements is bounded by:

\[
1+2+4+\cdots+2^k
\]

Using the geometric series formula:

\[
S=2^{k+1}-1
\]

Since the final capacity is at most approximately \(2n\):

\[
S<2n
\]

Therefore, total cost is bounded by:

\[
C(n)<n+2n
\]

\[
\boxed{C(n)<3n}
\]

Thus:

\[
\boxed{\hat{c}<3=O(1)}
\]

So dynamic-array insertion has amortized complexity:

\[
\boxed{O(1)}
\]

But remember:

\[
\boxed{\text{Worst-case individual insertion}=O(n)}
\]

Both statements are correct because they describe different things. 🧠

## 4.4 Advantages of Aggregate Method

- Easy to understand. 😊
- Simple mathematical calculations. 🧮
- Useful for dynamic arrays. 📦
- Useful for stack operation sequences. 📚
- Provides a direct total-cost bound. 📊

## 4.5 Limitations

- Does not explicitly show how cheap operations compensate for expensive ones. ⚠️
- Can become difficult for complicated data structures. 🧩
- May not provide enough insight into the internal cost distribution. 🔍

For that, we have the Accounting Method. 💰

---

# 5. Accounting Method 💰

Imagine you are managing a bank account. 🏦

Some operations are cheap, while others are expensive. 📊

Instead of paying the actual cost every time, you assign a different amount of money to each operation. 💵

When an operation is cheap, you may charge slightly more than its actual cost and save the extra amount as credit. 🪙

When an expensive operation occurs, you use the saved credit to pay for it. 💡

This is the basic idea behind the Accounting Method. 🚀

## 5.1 Basic Principle

The Accounting Method assigns an amortized cost to every operation. 🧠

The difference between amortized cost and actual cost becomes stored credit. 💰

The formula is:

\[
\boxed{\hat{c_i}=c_i+\Delta_i}
\]

Where:

- \(\hat{c_i}\) = amortized cost. 📌
- \(c_i\) = actual cost. 📌
- \(\Delta_i\) = change in stored credit. 📌

If amortized cost is greater than actual cost, we save credit. 🪙

If amortized cost is less than actual cost, we spend previously saved credit. 💸

The essential rule is:

\[
\boxed{\text{Stored Credit}\geq0}
\]

for every prefix of the operation sequence. ⚠️

We must never spend money that we have not saved. 😭

## 5.2 Visual Model

```text
           CHEAP OPERATION
                  |
                  v
        Charge more than actual cost
                  |
                  v
            SAVE CREDIT
                  |
                  v
        +-------------------+
        |   CREDIT BANK     |
        |  +1  +1  +1  +1   |
        +-------------------+
                  |
                  v
          EXPENSIVE OPERATION
                  |
                  v
           SPEND SAVED CREDIT
                  |
                  v
        Pay for expensive work
```

## 5.3 Example — Dynamic Array

Consider a dynamic array whose capacity doubles when full. 📦

We will use a slightly different accounting scheme to demonstrate the method. 🧮

Assume each insertion is charged three units. 💰

The actual insertion always costs one unit. ➕

When resizing occurs, the additional two units of amortized charge per insertion can provide enough saved credit to cover the copying work. 📊

### Credit Assignment

For each insertion:

- Pay 1 unit for the actual insertion. ⚡
- Save 2 units as credit. 🪙

After inserting \(n\) elements:

\[
\text{Saved Credit}=2n-\text{Credit Spent}
\]

A useful way to visualise this is to assign saved credits to elements. 💡

When an array grows from capacity \(m\) to \(2m\), the \(m\) old elements are copied. 🔄

We can use one saved credit from each old element to pay for its copying. 📦

The new elements also accumulate credits for future resizing. 🪙

This accounting scheme maintains non-negative credit across the sequence. 🧠

Therefore:

\[
\boxed{\text{Amortized Insertion Cost}\leq3}
\]

And:

\[
\boxed{O(1)}
\]

## 5.4 Example — Stack with MULTIPOP

Let's revisit the stack. 📚

We can assign:

| Operation | Actual Cost | Amortized Charge |
|---|---:|---:|
| PUSH | 1 | 2 |
| POP | 1 | 0 |
| MULTIPOP | k | 0 |

Why can POP and MULTIPOP have an amortized charge of zero? 🤔

Because every element that may be removed must first have been inserted. 🧠

When an element is pushed, we charge two units:

- One unit pays for PUSH. ⚡
- One unit is saved to pay for its future removal. 🪙

When the element is removed, its saved credit pays the removal cost. 💰

Each element can be removed only once. 📌

Therefore, the accounting method maintains enough credit to pay for all removals. 🚀

The total amortized cost is:

\[
C_{\text{amortized}}\leq2P
\]

where \(P\) is the number of PUSH operations. 📊

Since:

\[
P\leq n
\]

we obtain:

\[
\boxed{C_{\text{amortized}}\leq2n}
\]

Thus, stack operations have \(O(1)\) amortized cost. 🎯

## 5.5 Advantages

- Makes the distribution of costs understandable. 💰
- Helps explain why cheap operations can pay for future expensive work. 🧠
- Useful for designing data structures. ⚙️
- Provides an intuitive way to establish an amortized bound. 📊

## 5.6 Limitations

- Choosing a correct amortized charge may require creativity. 🧩
- Credit must never become negative. ⚠️
- An incorrect credit assignment can invalidate the proof. ❌

---

# 6. Potential Method ⚡

Now we reach the most mathematical of the three classical amortized analysis methods. 🧠

Don't worry, we will build it slowly. 😊

Imagine a battery. 🔋

When a device is charging, its stored energy increases. ⚡

When the device performs expensive work, it can use the energy stored earlier. 🔌

The Potential Method uses a similar idea. 💡

Instead of storing physical money as in the Accounting Method, we define a mathematical quantity called **Potential**. 🧮

This potential represents stored capacity to pay for future operations. 📊

## 6.1 What Is Potential?

Potential is a mathematical function that assigns a value to the current state of a data structure. 🧠

We write:

\[
\Phi(D)
\]

where \(D\) represents the current state of the data structure. 📌

For example, in a stack, the number of elements currently stored can represent its potential. 📚

\[
\boxed{\Phi(D)=\text{Number of elements in the stack}}
\]

The potential increases when elements are pushed and decreases when elements are popped. 🔄

## 6.2 The Main Formula

Suppose:

- \(c_i\) = actual cost of operation \(i\). 📌
- \(\Phi_i\) = potential after operation \(i\). 📌
- \(\Phi_{i-1}\) = potential before operation \(i\). 📌

Then the amortized cost is:

\[
\boxed{\hat{c_i}=c_i+\Phi_i-\Phi_{i-1}}
\]

This is the central formula of the Potential Method. ⭐

In simple words:

\[
\text{Amortized Cost}
=
\text{Actual Cost}
+
\text{Change in Potential}
\]

If potential increases, the operation stores energy. 🔋

If potential decreases, the operation spends previously stored energy. ⚡

## 6.3 Why Does This Formula Work?

Consider \(n\) operations. 🧮

The total amortized cost is:

\[
\sum_{i=1}^{n}\hat{c_i}
\]

Substitute the formula:

\[
=\sum_{i=1}^{n}(c_i+\Phi_i-\Phi_{i-1})
\]

Separate the sums:

\[
=\sum_{i=1}^{n}c_i+
\sum_{i=1}^{n}(\Phi_i-\Phi_{i-1})
\]

The potential terms cancel like this:

\[
(\Phi_1-\Phi_0)
+
(\Phi_2-\Phi_1)
+
\cdots
+
(\Phi_n-\Phi_{n-1})
\]

Everything in the middle cancels. 😎

We are left with:

\[
\boxed{
\sum_{i=1}^{n}\hat{c_i}
=
\sum_{i=1}^{n}c_i+\Phi_n-\Phi_0
}
\]

This is called a telescoping sum. 🧮

If we choose the potential function so that:

\[
\Phi_n\geq\Phi_0
\]

then:

\[
\sum_{i=1}^{n}c_i
\leq
\sum_{i=1}^{n}\hat{c_i}
\]

Therefore, the total amortized cost provides an upper bound on total actual cost. 🎯

A common sufficient condition is:

\[
\Phi(D)\geq0
\]

for every reachable state, with initial potential:

\[
\Phi(D_0)=0
\]

## 6.4 Example — Stack Using Potential Method

Define:

\[
\Phi(D)=\text{Number of elements in the stack}
\]

Let's analyse three operations. 📚

### Operation 1 — PUSH

Actual cost:

\[
c_i=1
\]

Potential increases by one:

\[
\Delta\Phi=1
\]

Therefore:

\[
\hat{c_i}=1+1
\]

\[
\boxed{\hat{c_i}=2}
\]

### Operation 2 — POP

Actual cost:

\[
c_i=1
\]

Potential decreases by one:

\[
\Delta\Phi=-1
\]

Therefore:

\[
\hat{c_i}=1-1
\]

\[
\boxed{\hat{c_i}=0}
\]

### Operation 3 — MULTIPOP(k)

Suppose \(k\) elements are removed. 📤

Actual cost:

\[
c_i=k
\]

Potential decreases by \(k\):

\[
\Delta\Phi=-k
\]

Therefore:

\[
\hat{c_i}=k-k
\]

\[
\boxed{\hat{c_i}=0}
\]

### Final Result

| Operation | Actual Cost | Potential Change | Amortized Cost |
|---|---:|---:|---:|
| PUSH | 1 | +1 | 2 |
| POP | 1 | -1 | 0 |
| MULTIPOP(k) | k | -k | 0 |

Every amortized cost is bounded by two. 🎯

Therefore:

\[
\boxed{O(1)\text{ amortized per stack operation}}
\]

---

# 7. Comparing the Three Methods 🔬

All three methods can establish amortized bounds, but they approach the problem differently. 🧠

| Feature | Aggregate | Accounting | Potential |
|---|---|---|---|
| Main idea | Analyse total cost | Assign saved credits | Define mathematical potential |
| Analogy | Sharing total expenses | Bank account | Battery |
| Mathematical tool | Summation | Credits | Potential function |
| Operation-specific charges | Not necessary | Yes | Yes |
| Stored value | Implicit | Explicit credits | Mathematical function |
| Difficulty | Usually simplest | Moderate | Often most mathematical |

## 7.1 One Concept, Three Interpretations

Consider the dynamic array. 📦

**Aggregate Method:** Calculate all insertion and copying costs together, then derive a linear total bound. 🧮

**Accounting Method:** Charge extra during inexpensive insertions and save credits to pay for future copying. 💰

**Potential Method:** Define a potential function that measures stored capacity to pay for future resizing. 🔋

The methods differ in explanation, but their objective is the same. 🎯

---

# 8. Dynamic Arrays — Deeper Amortized Analysis 📦

Dynamic arrays are one of the most important examples of amortized complexity. 🚀

They appear in many programming languages and libraries. 💻

Examples include:

- C++ `std::vector`. 🧩
- Python `list`. 🐍
- Java `ArrayList`. ☕
- Other resizable array implementations. 📦

## 8.1 Static Array vs Dynamic Array

A static array has a fixed capacity. 📌

```cpp
int arr[5];
```

Its size cannot automatically increase when it becomes full. ⚠️

A dynamic array can grow when necessary. 🔄

```cpp
std::vector<int> values;
```

When more capacity is required, a new memory allocation may happen. 💾

## 8.2 Capacity and Size

These two concepts are different. 🧠

**Size:** Number of elements currently stored. 📊

**Capacity:** Number of elements that can be stored before reallocation is needed. 📦

Example:

```text
Size     = 3
Capacity = 8

[ 10 ][ 20 ][ 30 ][ _ ][ _ ][ _ ][ _ ][ _ ]
```

The array contains three elements but has space for eight. 💡

## 8.3 Why Doubling Works

Suppose capacity doubles:

\[
1\rightarrow2\rightarrow4\rightarrow8\rightarrow16
\]

The expensive copying operations happen at geometrically increasing capacities. 📈

The total copying cost is:

\[
1+2+4+8+\cdots
\]

A geometric series has a total dominated by its largest term. 🧮

Therefore, total copying cost across \(n\) insertions is \(O(n)\). 🎯

Since inserting \(n\) elements itself requires \(O(n)\) work:

\[
T(n)=O(n)+O(n)
\]

\[
\boxed{T(n)=O(n)}
\]

Amortized cost per insertion:

\[
\frac{O(n)}{n}
\]

\[
\boxed{O(1)}
\]

## 8.4 What If Capacity Grows by a Fixed Amount?

Suppose the capacity increases by one each time it becomes full. 😵

```text
1 → 2 → 3 → 4 → 5 → 6 → ...
```

The number of copied elements becomes:

\[
1+2+3+\cdots+(n-1)
\]

Using the arithmetic series formula:

\[
=\frac{n(n-1)}{2}
\]

Therefore:

\[
\boxed{T(n)=\Theta(n^2)}
\]

Amortized cost:

\[
\boxed{\Theta(n)}
\]

This is why geometric growth is useful. 🚀

## 8.5 Different Growth Factors

Suppose capacity grows by a factor \(g>1\). 📊

The capacities approximately become:

\[
1,g,g^2,g^3,\ldots
\]

The sum of copied elements is bounded by a geometric series. 🧮

For a fixed growth factor greater than one, total copying cost is linear in the number of insertions. 🎯

Therefore:

\[
\boxed{\text{Amortized insertion}=O(1)}
\]

The constant factors and memory overhead differ depending on the growth policy. ⚙️

---

# 9. Amortized Analysis in Union-Find 🌳

Union-Find is also called Disjoint Set Union (DSU). 🔗

It manages a collection of disjoint sets and supports two fundamental operations. 🧠

- `find(x)` determines the representative of the set containing `x`. 🔍
- `union(a,b)` merges the sets containing `a` and `b`. 🔗

You studied its foundations in the earlier DSA curriculum, but now we will examine its complexity from an advanced perspective. 🚀

## 9.1 Basic Representation

Each element stores a parent pointer. 🌳

Initially, every element is its own parent. 📌

```text
Elements:

1   2   3   4   5

Parent:

1   2   3   4   5
```

Each element forms its own set. 🧩

## 9.2 The Problem with Naive Union

Suppose we repeatedly connect elements in a way that creates a long chain. 🔗

```text
1 → 2 → 3 → 4 → 5 → 6
```

Finding the representative of element 1 requires following multiple parent pointers. 😵

The worst-case cost can become:

\[
O(n)
\]

## 9.3 Path Compression

Path compression makes every visited node point directly to the root during `find`. ⚡

Before:

```text
1 → 2 → 3 → 4 → 5
```

After finding the representative:

```text
1 ─┐
2 ─┤
3 ─┼──→ 5
4 ─┤
5 ─┘
```

Future searches become much shorter. 🚀

## 9.4 Union by Size or Rank

Instead of attaching one tree arbitrarily beneath another, attach the smaller or shallower tree beneath the larger or taller tree. 🌳

This helps prevent unnecessarily tall structures. 📏

## 9.5 Combined Complexity

When path compression is combined with union by rank or union by size, a sequence of \(m\) operations on \(n\) elements has an almost-linear bound. 🧮

A commonly stated bound is:

\[
O(m\alpha(n))
\]

Here:

\[
\alpha(n)
\]

is the inverse Ackermann function. 📐

It grows extraordinarily slowly. 🐢

For practical input sizes, it is extremely small. 😎

Therefore, DSU operations are commonly described as nearly constant amortized time. 🚀

**Important:** This bound is a sequence-level amortized guarantee, not a claim that every individual operation has a strict worst-case constant bound. ⚠️

---

# 10. C++20 Implementation Laboratory 💻

Now let's implement the concepts rather than only reading about them. 🧪

## 10.1 Dynamic Array with Geometric Growth

This educational implementation uses manual dynamic allocation to make resizing visible. 📦

```cpp
#include <iostream>
#include <stdexcept>
#include <algorithm>

class DynamicArray {
private:
    int* data;
    std::size_t size;
    std::size_t capacity;

    void grow() {
        std::size_t newCapacity =
            (capacity == 0) ? 1 : capacity * 2;

        int* newData = new int[newCapacity];

        for (std::size_t i = 0; i < size; ++i) {
            newData[i] = data[i];
        }

        delete[] data;

        data = newData;
        capacity = newCapacity;
    }

public:
    DynamicArray()
        : data(nullptr), size(0), capacity(0) {}

    ~DynamicArray() {
        delete[] data;
    }

    DynamicArray(const DynamicArray&) = delete;
    DynamicArray& operator=(const DynamicArray&) = delete;

    void push_back(int value) {
        if (size == capacity) {
            grow();
        }

        data[size++] = value;
    }

    int get(std::size_t index) const {
        if (index >= size) {
            throw std::out_of_range("Invalid index");
        }

        return data[index];
    }

    std::size_t getSize() const {
        return size;
    }

    std::size_t getCapacity() const {
        return capacity;
    }

    void display() const {
        for (std::size_t i = 0; i < size; ++i) {
            std::cout << data[i] << " ";
        }

        std::cout << '\n';
    }
};

int main() {
    DynamicArray arr;

    for (int i = 1; i <= 10; ++i) {
        arr.push_back(i);

        std::cout
            << "Inserted: " << i
            << " | Size: " << arr.getSize()
            << " | Capacity: " << arr.getCapacity()
            << '\n';
    }

    std::cout << "Array: ";
    arr.display();

    return 0;
}
```

### Expected Behaviour

```text
Inserted: 1  | Size: 1  | Capacity: 1
Inserted: 2  | Size: 2  | Capacity: 2
Inserted: 3  | Size: 3  | Capacity: 4
Inserted: 4  | Size: 4  | Capacity: 4
Inserted: 5  | Size: 5  | Capacity: 8
Inserted: 6  | Size: 6  | Capacity: 8
Inserted: 7  | Size: 7  | Capacity: 8
Inserted: 8  | Size: 8  | Capacity: 8
Inserted: 9  | Size: 9  | Capacity: 16
Inserted: 10 | Size: 10 | Capacity: 16
```

### Complexity

| Operation | Complexity |
|---|---|
| Access by index | O(1) |
| Insertion without resizing | O(1) |
| Insertion with resizing | O(n) |
| Append amortized | O(1) |
| Total n append operations | O(n) |

This is an educational implementation, not a complete replacement for `std::vector`. ⚠️

A production-quality generic dynamic array must also consider object construction, destruction, exception safety, move semantics, allocator behaviour and iterator invalidation. 🔧

## 10.2 Stack with MULTIPOP

```cpp
#include <iostream>
#include <vector>
#include <algorithm>

class Stack {
private:
    std::vector<int> data;

public:
    void push(int value) {
        data.push_back(value);
    }

    void pop() {
        if (!data.empty()) {
            data.pop_back();
        }
    }

    void multiPop(int k) {
        while (k > 0 && !data.empty()) {
            data.pop_back();
            --k;
        }
    }

    void display() const {
        for (int value : data) {
            std::cout << value << " ";
        }

        std::cout << '\n';
    }
};

int main() {
    Stack st;

    st.push(10);
    st.push(20);
    st.push(30);

    st.display();

    st.multiPop(2);

    st.display();

    return 0;
}
```

Expected output:

```text
10 20 30
10
```

The implementation uses a vector as storage, whose append operation itself has amortized constant complexity. 📦

The stack's logical PUSH and POP operations are constant-time amortized, and MULTIPOP has cost proportional to the number of removed elements. 📊

## 10.3 Union-Find with Path Compression and Union by Size

```cpp
#include <iostream>
#include <vector>
#include <numeric>

class DSU {
private:
    std::vector<int> parent;
    std::vector<int> sz;

public:
    explicit DSU(int n)
        : parent(n), sz(n, 1) {
        std::iota(parent.begin(), parent.end(), 0);
    }

    int find(int x) {
        if (parent[x] != x) {
            parent[x] = find(parent[x]);
        }

        return parent[x];
    }

    bool unite(int a, int b) {
        a = find(a);
        b = find(b);

        if (a == b) {
            return false;
        }

        if (sz[a] < sz[b]) {
            std::swap(a, b);
        }

        parent[b] = a;
        sz[a] += sz[b];

        return true;
    }

    bool connected(int a, int b) {
        return find(a) == find(b);
    }
};

int main() {
    DSU dsu(6);

    dsu.unite(0, 1);
    dsu.unite(1, 2);
    dsu.unite(3, 4);

    std::cout << std::boolalpha;

    std::cout << dsu.connected(0, 2) << '\n';
    std::cout << dsu.connected(0, 4) << '\n';

    dsu.unite(2, 4);

    std::cout << dsu.connected(0, 4) << '\n';

    return 0;
}
```

Expected output:

```text
true
false
true
```

The implementation uses:

- Path compression during `find`. 🔄
- Union by size during `unite`. 🌳
- Nearly constant amortized complexity for a sequence of operations. ⚡

For production code, validate input indices before accessing the vectors. 🔐

---

# 11. Python Reference Implementations 🐍

Python is useful for checking algorithmic ideas quickly. 💡

## 11.1 Dynamic Array Behaviour

Python's `list` is a dynamic array-like structure. 📦

```python
arr = []

for i in range(10):
    arr.append(i)

    print(
        "Inserted:", i,
        "| Size:", len(arr)
    )
```

Python does not expose the list's internal capacity through its ordinary public interface. 📌

Its append operation has amortized \(O(1)\) complexity under the standard dynamic-array growth model. 🧠

## 11.2 Stack with MULTIPOP

```python
class Stack:
    def __init__(self):
        self.data = []

    def push(self, value):
        self.data.append(value)

    def pop(self):
        if self.data:
            return self.data.pop()

        return None

    def multi_pop(self, k):
        removed = []

        while k > 0 and self.data:
            removed.append(self.data.pop())
            k -= 1

        return removed


stack = Stack()

stack.push(10)
stack.push(20)
stack.push(30)

print(stack.data)

stack.multi_pop(2)

print(stack.data)
```

Expected output:

```text
[10, 20, 30]
[10]
```

---

# 12. Common Mistakes and Misconceptions ⚠️

These mistakes are particularly important in examinations and technical interviews. 🧠

### Mistake 1 — Amortized Means Average Case

Incorrect. ❌

Amortized analysis does not require a probability distribution. 📌

It establishes a bound over operation sequences. 🧮

### Mistake 2 — Every Operation Becomes O(1)

Incorrect. ❌

An individual operation may still cost \(O(n)\). ⚠️

The amortized cost over the sequence can nevertheless be \(O(1)\). 🚀

### Mistake 3 — Potential Can Become Negative Without Restriction

Not automatically. ⚠️

For the standard potential-method upper-bound proof, ensure:

\[
\Phi(D_n)\geq\Phi(D_0)
\]

for every sequence prefix considered. 📐

Non-negative potential with zero initial potential is a common sufficient condition. 🎯

### Mistake 4 — Dynamic Array Resizing Always Copies Every Element

Incorrect. ❌

Copying happens only when resizing is required. 📦

Ordinary insertions do not require copying the entire array. ⚡

### Mistake 5 — Fixed-Increment Growth Is Equally Efficient

Incorrect. ❌

Growing by one element can produce quadratic total copying cost. 😵

Geometric growth produces linear total copying cost. 🚀

### Mistake 6 — Amortized O(1) Means No Performance Spikes

Incorrect. ❌

An expensive individual operation may still cause a noticeable latency spike. ⚠️

Amortized complexity describes aggregate algorithmic cost, not a guarantee about every operation's latency. 🧠

---

# 13. Real-World Applications 🌍

Amortized analysis is not merely a mathematical examination topic. 💡

It is important when designing data structures and software libraries. 💻

| Application | Amortized Analysis Connection |
|---|---|
| Dynamic Arrays | Capacity growth and element copying |
| Hash Tables | Resizing and rehashing |
| Stack Implementations | PUSH, POP and MULTIPOP |
| Union-Find | Path compression and union heuristics |
| Dynamic Memory Structures | Growth and allocation strategies |
| String Builders | Buffer expansion |
| Incremental Data Processing | Occasional expensive restructuring |
| Resizable Buffers | Reallocation and data movement |

### Systems Engineering Connection 🐧

In Linux and Android development, understanding amortized behaviour helps when evaluating:

- Dynamic buffers in system components. 💾
- Container growth in C++ applications. ⚙️
- Memory allocation strategies. 🧠
- Hash-table rehashing. 🔄
- Data structure performance under sustained workloads. 📊

Remember that amortized complexity does not automatically guarantee low latency. 🛑

For real-time or latency-sensitive systems, worst-case operation cost, allocation behaviour, cache effects and scheduling delays must also be considered. ⏱️

---

# 14. AKTU Examination Preparation 🎓

Although this is an advanced module, amortized analysis is also useful for strengthening fundamental algorithm-analysis knowledge. 📚

## Important Theory Questions

1. Define amortized analysis and explain its importance. 📝
2. Differentiate worst-case, average-case and amortized complexity. 📊
3. Explain the Aggregate Method with an example. 🧮
4. Explain the Accounting Method with an example. 💰
5. Explain the Potential Method and derive its formula. ⚡
6. Analyse stack operations using amortized analysis. 📚
7. Explain dynamic array resizing and its amortized insertion complexity. 📦
8. Compare the three amortized analysis methods. 🔍

## Important Mathematical Questions

1. Derive the total cost of dynamic-array insertion when capacity doubles. 📐
2. Show that a sequence of stack operations has linear total cost. 🧮
3. Calculate amortized costs using a given potential function. ⚡
4. Explain why fixed-increment dynamic-array growth can cause quadratic total copying cost. 📊

## Examination Tip

For a mathematical amortized-analysis question, always show:

1. Operation definition. 📝
2. Actual cost. 📊
3. Mathematical model or potential function. 🧮
4. Total-cost derivation. ✍️
5. Final complexity. 🎯

---

# 15. GATE and Advanced Algorithm Preparation 🧠

The following concepts are particularly useful for advanced algorithm analysis. 📚

| Topic | What to Master |
|---|---|
| Aggregate Method | Total operation cost and summation |
| Accounting Method | Credit assignment and non-negative balance |
| Potential Method | Potential functions and telescoping sums |
| Dynamic Arrays | Geometric growth and total copying |
| Stack Operations | PUSH, POP and MULTIPOP |
| Union-Find | Path compression and union by rank/size |

### Mathematical Practice

Make sure you can derive these results without memorising them blindly. 🧮

**Geometric Series:**

\[
1+2+4+\cdots+2^k=2^{k+1}-1
\]

**Arithmetic Series:**

\[
1+2+\cdots+n=\frac{n(n+1)}{2}
\]

**Potential Method:**

\[
\hat{c_i}=c_i+\Phi_i-\Phi_{i-1}
\]

**Total Potential Identity:**

\[
\sum_{i=1}^{n}\hat{c_i}
=
\sum_{i=1}^{n}c_i+\Phi_n-\Phi_0
\]

---

# 16. Problem Bank and Practice Laboratory 🧪

The goal is not to memorise formulas but to become comfortable deriving amortized bounds independently. 🧠

## Level 1 — Conceptual Foundation

1. Explain why worst-case complexity can be misleading for a sequence of operations. 💡
2. Differentiate average-case and amortized analysis. 📊
3. Explain the difference between actual cost and amortized cost. 🧮
4. Describe the purpose of a potential function. ⚡
5. Explain why the Accounting Method cannot use negative stored credit. 💰

## Level 2 — Mathematical Practice

6. Calculate the sum of copying costs for an array whose capacity doubles from 1. 📦
7. Prove that total copying cost is \(O(n)\). 🧮
8. Calculate the amortized cost of PUSH and MULTIPOP operations. 📚
9. Derive the potential-method formula. 📐
10. Analyse an array that increases capacity by three elements each time. 🔍

## Level 3 — Implementation

11. Implement a dynamic array with doubling capacity. 💻
12. Implement a stack with MULTIPOP. 📚
13. Instrument a dynamic array to count element copies. 📊
14. Implement Union-Find with path compression. 🌳
15. Implement Union-Find with union by size. 🔗

## Level 4 — Advanced Analysis

16. Compare doubling and tripling growth policies. 📈
17. Analyse a dynamic array that grows by a factor of 1.5. 🧮
18. Design a potential function for a given data structure. ⚡
19. Prove the amortized complexity of a sequence containing several operation types. ✍️
20. Explain the limitations of amortized guarantees in latency-sensitive systems. ⏱️

## Level 5 — Engineering Challenges

21. Build a dynamic array that records the number of allocations and copied elements. 💾
22. Benchmark multiple growth policies. 📊
23. Compare a custom dynamic array against `std::vector`. ⚙️
24. Design a stack that supports PUSH, POP and MULTIPOP while reporting operation costs. 📚
25. Analyse the behaviour of your data structures under large workloads. 🚀

---

# 17. Thinking Skills Laboratory 🧠

These challenges are designed to train your reasoning rather than test memorisation. 🔥

### Challenge 1 — The Expensive Student

A student studies for 1 hour on six days but studies for 10 hours on the seventh day. 📚

What is the average study time per day? 🤔

**Answer:**

\[
\frac{6(1)+10}{7}
=
\frac{16}{7}
\]

\[
\approx2.29\text{ hours}
\]

One expensive day does not mean every day costs ten hours. 💡

This is an analogy for sequence-based cost analysis, not a formal amortized proof. 🧠

### Challenge 2 — The Dynamic Array

A dynamic array starts with capacity 2 and doubles whenever full. 📦

How many elements are copied when inserting eight elements? 🔍

**Answer:**

Resizing occurs at capacities:

\[
2\rightarrow4\rightarrow8
\]

The copying costs are:

\[
2+4=6
\]

Therefore:

\[
\boxed{6\text{ copied elements}}
\]

### Challenge 3 — The Stack

Suppose we execute:

```text
PUSH
PUSH
PUSH
PUSH
MULTIPOP(3)
```

What is the total actual cost? 📊

**Answer:**

\[
1+1+1+1+3=7
\]

The total number of operations is five. 🧮

Therefore:

\[
\text{Average cost}=\frac{7}{5}=1.4
\]

The sequence has a linear total cost. 🚀

### Challenge 4 — Potential Function

Suppose the potential before an operation is 8 and after it is 5. 📉

The actual operation cost is 4. ⚙️

Calculate the amortized cost. 🧠

**Answer:**

\[
\hat{c}=c+\Phi_{\text{after}}-\Phi_{\text{before}}
\]

\[
=4+5-8
\]

\[
\boxed{1}
\]

The operation spent three units of previously stored potential. 🔋

### Challenge 5 — Growth Policy

Why is doubling usually better than increasing capacity by one element each time? 🤔

**Answer:**

Doubling produces a geometric sequence of copying costs:

\[
1+2+4+8+\cdots=O(n)
\]

Increasing by one produces an arithmetic sequence:

\[
1+2+3+\cdots+(n-1)=O(n^2)
\]

Therefore, geometric growth gives amortized \(O(1)\) insertion. 🚀

---

# 18. Mini Assessment 📝

Try these questions without looking at the previous sections. 😎

### Q1

What is the primary objective of amortized analysis? 🎯

A. Find the fastest possible individual operation.  
B. Analyse the total cost of a sequence of operations.  
C. Calculate only the average input size.  
D. Eliminate all expensive operations.

### Q2

Which method uses stored credits? 💰

A. Aggregate Method  
B. Accounting Method  
C. Potential Method  
D. Master Theorem

### Q3

What is the amortized insertion complexity of a dynamic array that doubles its capacity? 📦

A. O(n)  
B. O(log n)  
C. O(1)  
D. O(n²)

### Q4

Which formula belongs to the Potential Method? ⚡

A. \(\hat{c_i}=c_i+\Phi_i-\Phi_{i-1}\)  
B. \(T(n)=n^2\)  
C. \(T(n)=\log n\)  
D. \(c_i=n!\)

### Q5

What is the total copying cost of inserting \(n\) elements into a dynamic array that starts at capacity 1 and doubles? 🧮

A. O(log n)  
B. O(n)  
C. O(n²)  
D. O(1)

### Answer Key

| Question | Answer | Explanation |
|---|---|---|
| Q1 | B | Amortized analysis bounds sequence cost |
| Q2 | B | Accounting Method uses credits |
| Q3 | C | Geometric resizing gives O(1) amortized insertion |
| Q4 | A | This is the potential-method equation |
| Q5 | B | Geometric copying costs sum to O(n) |

---

# 19. Engineering Challenge — Amortized Analysis Laboratory 🔬

Your final task is to create a small engineering project that demonstrates all three amortized analysis methods. 🚀

## Project Name

**Amortized Analysis Laboratory**

## Objective

Build a C++20 program that performs operations on different data structures and measures their actual and amortized costs. 💻

## Required Features

### Feature 1 — Dynamic Array Simulator

- Support insertion. ➕
- Support capacity doubling. 📦
- Count copied elements. 🔢
- Count memory allocations. 💾
- Display size and capacity. 📊

### Feature 2 — Stack Simulator

- Support PUSH. 📥
- Support POP. 📤
- Support MULTIPOP. 🔄
- Track actual operation costs. 🧮

### Feature 3 — Aggregate Analysis

- Calculate total actual cost. 📊
- Calculate the sequence's amortized cost. 🧮
- Display the operation count. 🔢

### Feature 4 — Accounting Analysis

- Assign amortized charges. 💰
- Track stored credits. 🪙
- Verify that credits never become negative. 🔍

### Feature 5 — Potential Analysis

- Define a potential function. ⚡
- Calculate potential before and after operations. 🔋
- Calculate amortized operation costs. 🧮
- Verify the total potential identity. 📐

## Expected Project Output

```text
====================================
     AMORTIZED ANALYSIS LAB
====================================

Data Structure: Dynamic Array

Total Insertions: 1000
Total Allocations: ...
Total Copied Elements: ...

Total Actual Cost: ...
Total Amortized Cost: ...

Amortized Cost Per Insertion: ...

====================================
```

The exact values should be calculated by your implementation rather than hardcoded. 🧠

## Engineering Evaluation

| Component | Evaluation |
|---|---|
| Correctness | 25% |
| Amortized Analysis | 25% |
| Implementation Quality | 20% |
| Testing | 15% |
| Documentation | 15% |

---

# 20. Module 31 Completion Checklist ✅

### Conceptual Understanding

- [ ] Understand the motivation behind amortized analysis.
- [ ] Differentiate worst-case, average-case and amortized complexity.
- [ ] Understand actual and amortized costs.
- [ ] Understand the three amortized analysis methods.

### Mathematical Understanding

- [ ] Derive geometric series.
- [ ] Apply the Aggregate Method.
- [ ] Apply the Accounting Method.
- [ ] Construct a valid potential function.
- [ ] Derive amortized complexity mathematically.

### Implementation

- [ ] Implement a dynamic array.
- [ ] Implement stack operations.
- [ ] Implement MULTIPOP.
- [ ] Implement Union-Find with path compression.
- [ ] Implement Union-Find with union by size.

### Problem Solving

- [ ] Solve basic amortized-analysis problems.
- [ ] Prove dynamic-array amortized insertion.
- [ ] Analyse stack operations.
- [ ] Compare different growth policies.
- [ ] Solve unfamiliar amortized-analysis problems.

### Engineering

- [ ] Complete Amortized Analysis Laboratory.
- [ ] Measure actual operation costs.
- [ ] Compare predicted and measured costs.
- [ ] Document assumptions and limitations.
- [ ] Explain why amortized bounds do not eliminate individual latency spikes.

---

# 21. Final Mental Model 🧠

Let's summarise the entire module using one simple idea. 💡

An algorithm can have operations with different costs. ⚙️

Some operations are inexpensive. ⚡

Some operations are expensive. 😵

But judging an entire data structure by its most expensive individual operation can hide its actual sequence-level efficiency. 📊

Amortized analysis solves this problem by studying the total cost of operations. 🧮

Remember the three methods:

| Method | Remember It As |
|---|---|
| Aggregate Method | Add everything and divide |
| Accounting Method | Save credits for expensive work |
| Potential Method | Store mathematical energy |

And remember the most important result from this module:

\[
\boxed{
\text{Dynamic Array Append}
=
O(1)\text{ Amortized}
}
\]

Even though:

\[
\boxed{
\text{Worst-Case Individual Append}
=
O(n)
}
\]

Both are correct. 🧠

**The real lesson:** Never confuse the cost of one operation with the cost of an entire sequence. 🚀

---

## Module 31 — Advanced Complexity Begins Here 🔥

**Next Module:** Module 32 — Advanced String Algorithms 🔤

**Your new engineering mindset:** Don't just ask how expensive an operation can become; understand how much the complete system pays over time. 🧠
