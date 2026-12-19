# Module 27 — Dynamic Programming & Optimisation 🧠⚡

> **Stage:** V — Graph Theory & Advanced Algorithms 🌐  
> **Primary Language:** C++20 💻  
> **Secondary Language:** Python 🐍  
> **Learning Level:** Absolute Beginner → Intermediate → Advanced 🚀  
> **Prerequisites:** Recursion, Arrays, Hashing, Graphs, Trees, Sorting and Basic Mathematics.

---

# 🌟 0. Welcome to Dynamic Programming

Imagine I give you this problem:

You are standing at the bottom of a staircase with 10 steps. 🪜

You can climb either:

- 1 step at a time.
- 2 steps at a time.

How many different ways can you reach the top?

At first, this looks like a simple counting problem.

But what if I increase the staircase to 100 steps?

What if I ask you to calculate the answer for 1,000 different staircase sizes?

Would you calculate everything from scratch every time? 😭

Probably not.

You would remember previous answers and reuse them.

**That is the fundamental intuition behind Dynamic Programming.** 🧠

## 0.1 What Is Dynamic Programming?

Dynamic Programming (DP) is an algorithmic technique that solves a complex problem by dividing it into smaller overlapping subproblems, solving those subproblems and storing their results for reuse.

Let's break that definition down.

| Term | Meaning |
|---|---|
| Problem | The task we need to solve |
| Subproblem | A smaller version of the original task |
| Overlapping | The same smaller problem appears repeatedly |
| Stored Result | A previously calculated answer |
| Reuse | Using the stored answer instead of calculating again |

## 0.2 The Everyday-Life Analogy

Imagine you are solving a mathematics assignment. 📚

You calculate:

\[
12\times 15=180
\]

Later, another question requires the same multiplication.

Would you perform the entire calculation again?

No.

You remember the result.

DP applies this idea systematically to algorithms.

## 0.3 The DP Transformation

```text
              BIG PROBLEM
                   |
                   |
             Break into parts
                   |
                   v
             SUBPROBLEMS
                   |
                   |
            Solve each once
                   |
                   v
             STORE ANSWERS
                   |
                   |
             Reuse answers
                   |
                   v
             FINAL SOLUTION
```

## 0.4 What Will We Learn?

| Chapter | Topic | Main Objective |
|---|---|---|
| 01 | Introduction to Dynamic Programming | Understand the DP mindset |
| 02 | Mathematical Foundations | Understand states and recurrence relations |
| 03 | Recursion and Overlapping Subproblems | Discover repeated computation |
| 04 | Memoization | Implement Top-Down DP |
| 05 | Tabulation | Implement Bottom-Up DP |
| 06 | DP State Design | Learn how to construct DP states |
| 07 | One-Dimensional DP | Solve linear DP problems |
| 08 | Two-Dimensional DP | Solve grid and matrix DP |
| 09 | Knapsack Problems | Optimise choices under constraints |
| 10 | Subsequence DP | Solve sequence optimisation problems |
| 11 | String Dynamic Programming | Solve string transformation problems |
| 12 | Coin Change and Unbounded Knapsack | Handle unlimited selections |
| 13 | Interval DP | Optimise operations over ranges |
| 14 | Tree Dynamic Programming | Solve optimisation problems on trees |
| 15 | Graph and DAG Dynamic Programming | Combine graphs and DP |
| 16 | Bitmask Dynamic Programming | Represent subsets using bits |
| 17 | Advanced DP Optimisation | Improve state transitions |
| 18 | DP in Systems Engineering | Apply DP to real systems |
| 19 | Correctness, Complexity and Debugging | Build reliable DP solutions |
| 20 | Engineering Laboratory and Assessments | Build a DP optimisation toolkit |

---

# 📖 CHAPTER 01 — Understanding Dynamic Programming

## 1.1 Why Do We Need DP?

Let's first understand the problem with ordinary recursion.

Consider the Fibonacci sequence.

It is defined as:

\[
F(0)=0
\]

\[
F(1)=1
\]

For every \(n\geq 2\):

\[
\boxed{F(n)=F(n-1)+F(n-2)}
\]

The sequence becomes:

```text
Index:     0  1  2  3  4  5  6  7  8

Fibonacci: 0  1  1  2  3  5  8 13 21
```

To calculate F(5):

\[
F(5)=F(4)+F(3)
\]

And:

\[
F(4)=F(3)+F(2)
\]

We can represent this using recursion.

## 1.2 Recursive Fibonacci

```cpp
#include <iostream>
using namespace std;

int fibonacci(int n) {

    if (n <= 1) {
        return n;
    }

    return fibonacci(n - 1) +
           fibonacci(n - 2);
}

int main() {

    cout << fibonacci(5);

    return 0;
}
```

Output:

```text
5
```

The answer is correct.

But there is a hidden problem.

## 1.3 The Recursion Tree

Let's expand F(5).

```text
                    F(5)
                   /    \
                F(4)    F(3)
               /   \    /   \
            F(3)  F(2) F(2) F(1)
            / \
         F(2) F(1)
```

Notice something strange.

F(3) is calculated more than once.

F(2) is also calculated multiple times.

We are repeating work.

This is called **overlapping subproblems**.

## 1.4 The Wasted Computation

Imagine a student solving the same question five times because they forgot the previous answer. 😭

That's exactly what naive recursion is doing.

As n grows, repeated calculations become extremely expensive.

The time complexity of naive recursive Fibonacci is:

\[
O(2^n)
\]

This is an exponential-time upper bound.

We need a smarter approach.

## 1.5 The DP Solution

Instead of calculating F(3) repeatedly:

1. Calculate it once.
2. Store the answer.
3. Reuse it whenever required.

```text
F(3) = 2

Saved.

Need F(3) again?

Retrieve 2.

No recalculation.
```

This small change can dramatically improve performance.

---

# 📖 CHAPTER 02 — Mathematical Foundations of DP

Before writing DP code, we need to understand four important concepts.

## 2.1 State

A DP state describes a smaller problem whose answer we want to calculate.

For Fibonacci:

\[
dp[i]=F(i)
\]

This means:

**dp[i] stores the Fibonacci number at position i.**

Example:

```text
dp[0] = 0
dp[1] = 1
dp[2] = 1
dp[3] = 2
dp[4] = 3
dp[5] = 5
```

A DP array is simply a collection of stored answers.

## 2.2 State Transition

A state transition explains how one state depends on previously calculated states.

For Fibonacci:

\[
\boxed{dp[i]=dp[i-1]+dp[i-2]}
\]

This is called a recurrence relation.

In simple language:

The current answer is calculated using two previous answers.

## 2.3 Base Case

A base case is a state whose answer is already known.

For Fibonacci:

\[
dp[0]=0
\]

\[
dp[1]=1
\]

These values allow us to calculate the remaining states.

Without base cases, recursion may never reach a stopping condition.

## 2.4 State Space

The state space is the collection of all states that our algorithm may need to calculate.

For Fibonacci up to n:

```text
dp[0], dp[1], dp[2], ..., dp[n]
```

There are:

\[
n+1
\]

states.

## 2.5 The Four-Part DP Formula

Almost every basic DP problem can be approached using:

```text
1. STATE

   What does dp[...] represent?

2. BASE CASE

   What are the smallest known answers?

3. TRANSITION

   How can we calculate a state using other states?

4. COMPUTATION ORDER

   In which order should we calculate the states?
```

Remember this structure.

It is your DP problem-solving foundation. 🧠

---

# 📖 CHAPTER 03 — Two Properties of Dynamic Programming

Not every recursive problem automatically requires DP.

Two properties are especially important.

## 3.1 Overlapping Subproblems

A problem has overlapping subproblems when the same smaller problems are solved repeatedly.

Fibonacci is a classic example.

```text
F(5)
 |
 +---- F(4)
 |      |
 |      +---- F(3)
 |
 +---- F(3)
```

F(3) appears in multiple branches.

DP can store its answer and reuse it.

## 3.2 Optimal Substructure

Optimal substructure means an optimal solution to a problem can be constructed using optimal solutions to appropriate smaller subproblems.

Imagine finding the cheapest route from A to C through B.

If the optimal route is:

```text
A → B → C
```

then the portion A → B must itself be an optimal route from A to B, assuming the path problem has the usual additive cost structure.

Otherwise, we could replace it with a cheaper route and improve the overall solution.

This is an example of optimal substructure.

## 3.3 Important Difference

| Property | Meaning |
|---|---|
| Overlapping Subproblems | The same smaller problems appear repeatedly |
| Optimal Substructure | Optimal larger solutions can be built from optimal smaller solutions |

These properties help identify suitable DP formulations.

However, recognising them does not automatically prove that a proposed recurrence is correct.

The state and transition still need a correctness argument.

---

# 📖 CHAPTER 04 — Memoization: Top-Down Dynamic Programming

## 4.1 What Is Memoization?

Memoization is a DP technique that combines recursion with stored answers.

The idea is simple:

```text
Need answer for state n?
       |
       v
Already calculated?
       |
   +---+---+
   |       |
  YES      NO
   |       |
   v       v
Return   Calculate
saved    recursively
answer      |
            v
         Store it
            |
            v
         Return it
```

## 4.2 Fibonacci with Memoization

```cpp
#include <iostream>
#include <vector>
using namespace std;

long long fibonacci(
    int n,
    vector<long long>& dp
) {

    if (n <= 1) {
        return n;
    }

    if (dp[n] != -1) {
        return dp[n];
    }

    dp[n] =
        fibonacci(n - 1, dp) +
        fibonacci(n - 2, dp);

    return dp[n];
}

int main() {

    int n = 10;

    vector<long long> dp(n + 1, -1);

    cout << fibonacci(n, dp);

    return 0;
}
```

Output:

```text
55
```

## 4.3 Understanding the Code

### Step 1 — Create Storage

```cpp
vector<long long> dp(n + 1, -1);
```

Every state initially contains -1.

We use -1 to indicate that the state has not been calculated.

### Step 2 — Check Stored Answers

```cpp
if (dp[n] != -1) {
    return dp[n];
}
```

If the answer already exists, return it immediately.

### Step 3 — Calculate Missing State

```cpp
dp[n] =
    fibonacci(n - 1, dp) +
    fibonacci(n - 2, dp);
```

Calculate using smaller states.

### Step 4 — Store the Answer

The result is saved in:

```cpp
dp[n]
```

## 4.4 Complexity

Each Fibonacci state is calculated once.

Number of states:

\[
n+1
\]

Work per state:

\[
O(1)
\]

Therefore:

\[
\boxed{O(n)\text{ time}}
\]

Storage:

\[
O(n)
\]

Recursive call-stack space:

\[
O(n)
\]

## 4.5 Important Implementation Detail

Using -1 as an uncomputed marker works here because Fibonacci values are non-negative.

In other problems, -1 might be a valid answer.

In that situation, use a separate visited array or a suitable optional-state representation.

---

# 📖 CHAPTER 05 — Tabulation: Bottom-Up Dynamic Programming

## 5.1 What Is Tabulation?

Tabulation solves smaller states first and gradually builds larger states.

Instead of asking recursion to calculate the answers, we explicitly fill a table.

Visualise it as building a staircase from the bottom. 🪜

```text
Start with known answers.

       dp[0]
       dp[1]

Calculate:

       dp[2]

Then:

       dp[3]

Then:

       dp[4]

Continue until dp[n].
```

## 5.2 Fibonacci Using Tabulation

```cpp
#include <iostream>
#include <vector>
using namespace std;

long long fibonacci(int n) {

    if (n <= 1) {
        return n;
    }

    vector<long long> dp(n + 1, 0);

    dp[0] = 0;

    dp[1] = 1;

    for (int i = 2; i <= n; i++) {

        dp[i] =
            dp[i - 1] +
            dp[i - 2];
    }

    return dp[n];
}

int main() {

    cout << fibonacci(10);

    return 0;
}
```

## 5.3 Dry Run

Calculate F(6).

Initial table:

```text
Index:  0  1  2  3  4  5  6

dp:     0  1  0  0  0  0  0
```

Calculate dp[2]:

\[
dp[2]=dp[1]+dp[0]
\]

\[
=1+0=1
\]

Calculate dp[3]:

\[
dp[3]=dp[2]+dp[1]
\]

\[
=1+1=2
\]

Calculate dp[4]:

\[
dp[4]=dp[3]+dp[2]
\]

\[
=2+1=3
\]

Calculate dp[5]:

\[
dp[5]=dp[4]+dp[3]
\]

\[
=3+2=5
\]

Calculate dp[6]:

\[
dp[6]=dp[5]+dp[4]
\]

\[
=5+3=8
\]

Final table:

```text
Index:  0  1  2  3  4  5  6

dp:     0  1  1  2  3  5  8
```

Answer:

\[
\boxed{8}
\]

## 5.4 Complexity

Time:

\[
O(n)
\]

Space:

\[
O(n)
\]

## 5.5 Memoization vs Tabulation

| Feature | Memoization | Tabulation |
|---|---|---|
| Approach | Top-Down | Bottom-Up |
| Uses Recursion | Yes | Usually no |
| State Calculation | On demand | Usually all required states |
| Storage | DP array/map | DP array/table |
| Stack Usage | Usually required | Usually avoided |
| Common Risk | Recursion depth | Incorrect iteration order |

Neither approach is universally better.

Choose based on the problem structure and constraints.

---

# 📖 CHAPTER 06 — Space Optimisation in DP

## 6.1 Do We Always Need the Entire DP Array?

Consider Fibonacci again.

To calculate:

\[
dp[i]=dp[i-1]+dp[i-2]
\]

We only need the previous two values.

We do not need the entire array.

That means we can reduce space.

## 6.2 Space-Optimised Fibonacci

```cpp
#include <iostream>
using namespace std;

long long fibonacci(int n) {

    if (n <= 1) {
        return n;
    }

    long long previous2 = 0;

    long long previous1 = 1;

    for (int i = 2; i <= n; i++) {

        long long current =
            previous1 + previous2;

        previous2 = previous1;

        previous1 = current;
    }

    return previous1;
}

int main() {

    cout << fibonacci(10);

    return 0;
}
```

Space:

\[
\boxed{O(1)}
\]

Time:

\[
\boxed{O(n)}
\]

## 6.3 Visualisation

```text
Before calculating F(5):

previous2 = F(3)

previous1 = F(4)


Calculate:

current = F(3) + F(4)

current = F(5)


Shift:

previous2 = F(4)

previous1 = F(5)
```

Only two previous answers are retained.

## 6.4 Important Warning

Space optimisation is not always possible.

If future states need many previous states, we may need to retain more information.

Also, an in-place DP update must preserve the values needed by later transitions.

For example, 0/1 Knapsack requires iterating capacity backwards when using one array.

We will derive that later.

---

# 📖 CHAPTER 07 — One-Dimensional Dynamic Programming

## 7.1 What Is 1D DP?

One-dimensional DP stores answers using one changing index.

Typical form:

\[
dp[i]
\]

Examples:

- Fibonacci.
- Climbing Stairs.
- Minimum Cost Climbing Stairs.
- House Robber.
- Maximum Sum Subarray Variants.
- Certain path-counting problems.

## 7.2 Problem 1 — Climbing Stairs

### Problem

You have n stairs.

You can climb either one or two stairs at a time.

Find the total number of different ways to reach the top.

### Example

For n = 3:

Possible ways:

```text
1 + 1 + 1

1 + 2

2 + 1
```

Total:

\[
\boxed{3}
\]

### Step 1 — Define State

Let:

\[
dp[i]
\]

represent the number of ways to reach stair i.

### Step 2 — Find the Last Move

To reach stair i, the previous position must be:

- i−1, followed by a one-step move.
- i−2, followed by a two-step move.

Therefore:

\[
\boxed{dp[i]=dp[i-1]+dp[i-2]}
\]

### Step 3 — Base Cases

\[
dp[0]=1
\]

There is one way to stand at the starting position: do nothing.

\[
dp[1]=1
\]

There is one way to reach stair 1.

### Step 4 — C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

long long climbStairs(int n) {

    if (n == 0) {
        return 1;
    }

    vector<long long> dp(n + 1, 0);

    dp[0] = 1;

    dp[1] = 1;

    for (int i = 2; i <= n; i++) {

        dp[i] =
            dp[i - 1] +
            dp[i - 2];
    }

    return dp[n];
}
```

### Complexity

\[
O(n)\text{ time}
\]

\[
O(n)\text{ space}
\]

For large n, use a suitable integer type or modular arithmetic if the problem requires it.

## 7.3 Problem 2 — Minimum Cost Climbing Stairs

### Problem

Each stair has a cost.

You can climb one or two steps.

Find the minimum total cost needed to reach the top.

Example:

```text
Cost = [10, 15, 20]
```

You may start at step 0 or step 1.

The optimal choice is to start at step 1 and jump directly to the top.

Answer:

\[
\boxed{15}
\]

### State

Let:

\[
dp[i]
\]

be the minimum cost required to reach position i.

The top is at index n.

### Transition

\[
dp[i]=\min(
dp[i-1]+cost[i-1],
dp[i-2]+cost[i-2]
)
\]

for appropriate valid positions.

### C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int minCostClimbingStairs(
    const vector<int>& cost
) {

    int n = static_cast<int>(cost.size());

    vector<int> dp(n + 1, 0);

    for (int i = 2; i <= n; i++) {

        dp[i] = min(
            dp[i - 1] + cost[i - 1],
            dp[i - 2] + cost[i - 2]
        );
    }

    return dp[n];
}
```

## 7.4 Problem 3 — House Robber

Imagine a thief wants to rob houses along a street. 🏠

Each house contains some money.

However, neighbouring houses have security systems connected.

Robbing two adjacent houses triggers an alarm.

Find the maximum amount of money that can be collected without robbing adjacent houses.

Example:

```text
House:  1   2   3   4

Money:  2   7   9   3
```

Possible choices:

```text
Rob houses 1 and 3:

2 + 9 = 11
```

Another choice:

```text
Rob houses 2 and 4:

7 + 3 = 10
```

Optimal answer:

\[
\boxed{11}
\]

### State

Let:

\[
dp[i]
\]

be the maximum money obtainable from the first i houses.

### Two Choices

At every house:

**Choice A — Skip the current house**

\[
dp[i-1]
\]

**Choice B — Rob the current house**

\[
money[i-1]+dp[i-2]
\]

Therefore:

\[
\boxed{
dp[i]=\max(
dp[i-1],
money[i-1]+dp[i-2]
)
}
\]

### C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

long long houseRobber(
    const vector<int>& money
) {

    int n = static_cast<int>(money.size());

    if (n == 0) {
        return 0;
    }

    vector<long long> dp(n + 1, 0);

    dp[0] = 0;

    dp[1] = money[0];

    for (int i = 2; i <= n; i++) {

        long long skip = dp[i - 1];

        long long rob =
            money[i - 1] + dp[i - 2];

        dp[i] = max(skip, rob);
    }

    return dp[n];
}
```

This implementation assumes house values are non-negative.

## 7.5 Recognising 1D DP

Look for problems where:

- The answer depends on earlier positions.
- The problem can be divided by index.
- Each position has a small number of possible choices.
- Previous answers can be reused.

---

# 📖 CHAPTER 08 — Two-Dimensional Dynamic Programming

## 8.1 Why Do We Need 2D DP?

Some problems require tracking two changing variables.

For example:

- Current row and column.
- Current item and remaining capacity.
- Two string positions.
- Two sequence positions.

We represent these states using:

\[
dp[i][j]
\]

## 8.2 Grid DP

Imagine a robot travelling through a grid.

It starts at the top-left corner.

It can move:

- Right.
- Down.

Find the number of ways to reach the bottom-right corner.

Example:

```text
S → → 
↓ ↓ ↓
↓ → E
```

The robot cannot move upwards or backwards.

## 8.3 State Definition

\[
dp[i][j]
\]

represents the number of ways to reach cell (i,j).

To enter a cell, the robot can come from:

- Above.
- Left.

Therefore:

\[
\boxed{
dp[i][j]=dp[i-1][j]+dp[i][j-1]
}
\]

## 8.4 Base Case

The starting cell has one way to reach it:

\[
dp[0][0]=1
\]

The first row can only be reached from the left.

The first column can only be reached from above.

## 8.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

long long uniquePaths(
    int rows,
    int cols
) {

    vector<vector<long long>> dp(
        rows,
        vector<long long>(cols, 0)
    );

    dp[0][0] = 1;

    for (int i = 0; i < rows; i++) {

        for (int j = 0; j < cols; j++) {

            if (i == 0 && j == 0) {
                continue;
            }

            if (i > 0) {

                dp[i][j] += dp[i - 1][j];
            }

            if (j > 0) {

                dp[i][j] += dp[i][j - 1];
            }
        }
    }

    return dp[rows - 1][cols - 1];
}
```

This version assumes positive row and column counts.

## 8.6 Complexity

For an R × C grid:

Time:

\[
O(RC)
\]

Space:

\[
O(RC)
\]

## 8.7 Obstacles in a Grid

What if some cells are blocked?

Example:

```text
S → X
↓ ↓ ↓
↓ → E
```

The robot cannot enter X.

For an obstacle cell:

\[
dp[i][j]=0
\]

For an available cell:

\[
dp[i][j]=dp[i-1][j]+dp[i][j-1]
\]

This demonstrates how a small change in the transition handles a new constraint.

## 8.8 Minimum Path Sum

Suppose every cell contains a cost.

Find the minimum total cost from top-left to bottom-right.

State:

\[
dp[i][j]
\]

means minimum cost to reach cell (i,j).

Transition:

\[
\boxed{
dp[i][j]=grid[i][j]+\min(
dp[i-1][j],
dp[i][j-1]
)
}
\]

Handle the first row, first column and blocked/unreachable cases separately where applicable.

---

# 📖 CHAPTER 09 — Knapsack Problems

This chapter is extremely important. 🎒

Knapsack problems teach us how to make choices under limited resources.

## 9.1 The Real-Life Problem

Imagine you are going on a trip.

Your bag can carry at most 10 kg.

You have several items.

| Item | Weight | Value |
|---|---:|---:|
| A | 2 kg | 30 |
| B | 3 kg | 40 |
| C | 5 kg | 60 |
| D | 6 kg | 70 |

You want maximum total value without exceeding the weight limit.

This is a Knapsack problem.

## 9.2 What Is 0/1 Knapsack?

Each item can be selected:

- Zero times.
- One time.

You cannot take half an item.

You cannot select the same item repeatedly.

This is called 0/1 Knapsack.

## 9.3 Mathematical Formulation

Given:

- n items.
- Weight \(w_i\).
- Value \(v_i\).
- Capacity W.

Maximise:

\[
\sum_{i=1}^{n}v_i x_i
\]

Subject to:

\[
\sum_{i=1}^{n}w_i x_i\le W
\]

Where:

\[
x_i\in\{0,1\}
\]

## 9.4 DP State

Define:

\[
dp[i][w]
\]

as the maximum value obtainable using the first i items with capacity w.

## 9.5 Two Choices

For each item:

**Choice 1 — Do not select it**

\[
dp[i-1][w]
\]

**Choice 2 — Select it**

This is possible only if:

\[
w_i\le w
\]

Value:

\[
v_i+dp[i-1][w-w_i]
\]

Therefore:

\[
\boxed{
dp[i][w]=
\max(
dp[i-1][w],
v_i+dp[i-1][w-w_i]
)
}
\]

When the item does not fit:

\[
dp[i][w]=dp[i-1][w]
\]

## 9.6 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int knapsack(
    int capacity,
    const vector<int>& weight,
    const vector<int>& value
) {

    int n = static_cast<int>(weight.size());

    vector<vector<int>> dp(
        n + 1,
        vector<int>(capacity + 1, 0)
    );

    for (int i = 1; i <= n; i++) {

        for (int w = 0; w <= capacity; w++) {

            // Option 1: Skip the item.

            dp[i][w] = dp[i - 1][w];

            // Option 2: Take the item.

            if (weight[i - 1] <= w) {

                dp[i][w] = max(
                    dp[i][w],

                    value[i - 1] +
                    dp[i - 1][w - weight[i - 1]]
                );
            }
        }
    }

    return dp[n][capacity];
}
```

## 9.7 Complexity

Time:

\[
O(nW)
\]

Space:

\[
O(nW)
\]

This is called pseudo-polynomial time because it depends on the numeric capacity W, not just the number of bits required to represent W.

## 9.8 Space-Optimised 0/1 Knapsack

We can reduce the DP table to one dimension.

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int knapsack(
    int capacity,
    const vector<int>& weight,
    const vector<int>& value
) {

    int n = static_cast<int>(weight.size());

    vector<int> dp(capacity + 1, 0);

    for (int i = 0; i < n; i++) {

        for (
            int w = capacity;
            w >= weight[i];
            w--
        ) {

            dp[w] = max(
                dp[w],

                value[i] +
                dp[w - weight[i]]
            );
        }
    }

    return dp[capacity];
}
```

### Why Iterate Backwards?

Because every item may be used only once.

When we iterate backwards, the value:

\[
dp[w-weight[i]]
\]

still represents the result before the current item was processed.

If we iterate forwards, the current item may accidentally be reused multiple times.

This is one of the most important details in 0/1 Knapsack.

---

# 📖 CHAPTER 10 — Unbounded Knapsack

## 10.1 What Is Unbounded Knapsack?

Unlike 0/1 Knapsack, each item can be selected unlimited times.

Imagine a shop selling packets of different sizes.

You can buy the same packet repeatedly.

The objective is still to maximise value without exceeding capacity.

## 10.2 Main Difference

| Property | 0/1 Knapsack | Unbounded Knapsack |
|---|---|---|
| Item Usage | At most once | Unlimited |
| State Transition | Previous item row | Current item row can be reused |
| 1D Iteration | Backwards | Forwards |

## 10.3 C++ Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int unboundedKnapsack(
    int capacity,
    const vector<int>& weight,
    const vector<int>& value
) {

    int n = static_cast<int>(weight.size());

    vector<int> dp(capacity + 1, 0);

    for (int i = 0; i < n; i++) {

        for (
            int w = weight[i];
            w <= capacity;
            w++
        ) {

            dp[w] = max(
                dp[w],

                value[i] +
                dp[w - weight[i]]
            );
        }
    }

    return dp[capacity];
}
```

The forward iteration allows the current item to contribute repeatedly.

---

# 📖 CHAPTER 11 — Coin Change Problems

## 11.1 The Problem

Suppose you have coins:

```text
1, 2, 5
```

You need to create an amount of 5.

Possible combinations:

```text
1 + 1 + 1 + 1 + 1

1 + 1 + 1 + 2

1 + 2 + 2

5
```

We can ask two different questions:

1. How many combinations exist?
2. What is the minimum number of coins required?

These are different DP problems.

## 11.2 Problem A — Minimum Coins

Given coin denominations and an amount, find the minimum number of coins needed.

State:

\[
dp[x]
\]

means the minimum number of coins needed to create amount x.

Transition:

\[
\boxed{
dp[x]=\min_{coin\le x}
(1+dp[x-coin])
}
\]

Base case:

\[
dp[0]=0
\]

## 11.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int coinChange(
    const vector<int>& coins,
    int amount
) {

    const int INF = amount + 1;

    vector<int> dp(amount + 1, INF);

    dp[0] = 0;

    for (int current = 1;
         current <= amount;
         current++) {

        for (int coin : coins) {

            if (coin <= current) {

                dp[current] = min(
                    dp[current],

                    dp[current - coin] + 1
                );
            }
        }
    }

    if (dp[amount] == INF) {
        return -1;
    }

    return dp[amount];
}
```

## 11.4 Problem B — Number of Combinations

Now count the number of different combinations.

For coins:

```text
1, 2, 5
```

And amount:

```text
5
```

We want the number of combinations, not permutations.

Therefore:

```text
1 + 2 + 2

2 + 1 + 2
```

represent the same combination.

## 11.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
using namespace std;

long long countCombinations(
    const vector<int>& coins,
    int amount
) {

    vector<long long> dp(amount + 1, 0);

    dp[0] = 1;

    for (int coin : coins) {

        for (
            int current = coin;
            current <= amount;
            current++
        ) {

            dp[current] +=
                dp[current - coin];
        }
    }

    return dp[amount];
}
```

## 11.6 Why Is the Loop Order Important?

For combinations, process each coin first.

Then process amounts in increasing order.

This prevents different orders of the same coin selection from being counted as separate combinations.

---

# 📖 CHAPTER 12 — Subsequence Dynamic Programming

Now we enter a very important area of interview problem-solving. 🔥

## 12.1 What Is a Subsequence?

A subsequence is formed by deleting zero or more elements without changing the relative order of the remaining elements.

Consider:

```text
Original:

A B C D E
```

Possible subsequence:

```text
A C E
```

Another:

```text
B D
```

But:

```text
E A
```

is not a subsequence because the original order is changed.

## 12.2 Longest Increasing Subsequence

Given an array, find the length of the longest strictly increasing subsequence.

Example:

```text
Array:

10, 9, 2, 5, 3, 7, 101, 18
```

One longest increasing subsequence:

```text
2, 3, 7, 18
```

Length:

\[
\boxed{4}
\]

## 12.3 DP State

Let:

\[
dp[i]
\]

represent the length of the longest increasing subsequence ending at index i.

Every state initially equals 1 because an individual element is an increasing subsequence of length one.

## 12.4 Transition

For every previous index j:

If:

\[
j<i
\]

and:

\[
arr[j]<arr[i]
\]

we can extend the subsequence ending at j.

Therefore:

\[
\boxed{
dp[i]=
\max(
dp[i],
dp[j]+1
)
}
\]

## 12.5 C++20 Implementation — O(n²)

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int longestIncreasingSubsequence(
    const vector<int>& arr
) {

    int n = static_cast<int>(arr.size());

    if (n == 0) {
        return 0;
    }

    vector<int> dp(n, 1);

    int answer = 1;

    for (int i = 0; i < n; i++) {

        for (int j = 0; j < i; j++) {

            if (arr[j] < arr[i]) {

                dp[i] = max(
                    dp[i],
                    dp[j] + 1
                );
            }
        }

        answer = max(answer, dp[i]);
    }

    return answer;
}
```

## 12.6 Complexity

Time:

\[
O(n^2)
\]

Space:

\[
O(n)
\]

## 12.7 Advanced LIS — O(n log n)

A faster approach maintains a vector called tails.

For each number:

- Find the first tail value greater than or equal to the number.
- Replace it with the current number.
- If no such position exists, append the number.

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int lisFast(const vector<int>& arr) {

    vector<int> tails;

    for (int x : arr) {

        auto it = lower_bound(
            tails.begin(),
            tails.end(),
            x
        );

        if (it == tails.end()) {

            tails.push_back(x);

        } else {

            *it = x;
        }
    }

    return static_cast<int>(tails.size());
}
```

Complexity:

\[
O(n\log n)
\]

Important: `tails` does not necessarily contain an actual longest increasing subsequence.

It stores minimum possible tail values for subsequences of different lengths.

To reconstruct an actual LIS, maintain predecessor information and the indices of the current tail elements.

---

# 📖 CHAPTER 13 — Longest Common Subsequence

## 13.1 What Is a Common Subsequence?

Consider two strings:

```text
A = ABCDGH

B = AEDFHR
```

A common subsequence is:

```text
ADH
```

It appears in both strings in the same relative order.

The Longest Common Subsequence (LCS) problem asks for the maximum possible length.

## 13.2 State

Let:

\[
dp[i][j]
\]

represent the LCS length between:

- First i characters of string A.
- First j characters of string B.

## 13.3 Transition

If the last characters match:

\[
A[i-1]=B[j-1]
\]

Then:

\[
dp[i][j]=1+dp[i-1][j-1]
\]

Otherwise:

\[
dp[i][j]=
\max(
dp[i-1][j],
dp[i][j-1]
)
\]

## 13.4 Base Cases

An empty string has an LCS of length zero with any string.

Therefore:

\[
dp[0][j]=0
\]

\[
dp[i][0]=0
\]

## 13.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
using namespace std;

int longestCommonSubsequence(
    const string& a,
    const string& b
) {

    int n = static_cast<int>(a.size());

    int m = static_cast<int>(b.size());

    vector<vector<int>> dp(
        n + 1,
        vector<int>(m + 1, 0)
    );

    for (int i = 1; i <= n; i++) {

        for (int j = 1; j <= m; j++) {

            if (a[i - 1] == b[j - 1]) {

                dp[i][j] =
                    1 + dp[i - 1][j - 1];

            } else {

                dp[i][j] = max(
                    dp[i - 1][j],
                    dp[i][j - 1]
                );
            }
        }
    }

    return dp[n][m];
}
```

## 13.6 Complexity

Time:

\[
O(nm)
\]

Space:

\[
O(nm)
\]

## 13.7 Where Is LCS Used?

- Version comparison.
- Text similarity.
- File comparison.
- Sequence analysis.
- Bioinformatics.
- Diff tools.

---

# 📖 CHAPTER 14 — String Dynamic Programming

String DP is used when the relationship between two or more strings matters.

## 14.1 Edit Distance

Suppose you want to transform:

```text
horse
```

into:

```text
ros
```

You can perform:

- Insertion.
- Deletion.
- Replacement.

Find the minimum number of operations.

This is the Edit Distance problem, also known as Levenshtein Distance.

## 14.2 State

Let:

\[
dp[i][j]
\]

represent the minimum operations needed to transform the first i characters of A into the first j characters of B.

## 14.3 Base Cases

Transforming a string of length i into an empty string requires i deletions.

Therefore:

\[
dp[i][0]=i
\]

Transforming an empty string into a string of length j requires j insertions.

Therefore:

\[
dp[0][j]=j
\]

## 14.4 Transition

If the current characters match:

\[
A[i-1]=B[j-1]
\]

Then:

\[
dp[i][j]=dp[i-1][j-1]
\]

Otherwise, consider three operations:

### Insertion

\[
dp[i][j-1]+1
\]

### Deletion

\[
dp[i-1][j]+1
\]

### Replacement

\[
dp[i-1][j-1]+1
\]

Therefore:

\[
\boxed{
dp[i][j]=1+\min(
dp[i-1][j],
dp[i][j-1],
dp[i-1][j-1]
)
}
\]

## 14.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
using namespace std;

int editDistance(
    const string& a,
    const string& b
) {

    int n = static_cast<int>(a.size());

    int m = static_cast<int>(b.size());

    vector<vector<int>> dp(
        n + 1,
        vector<int>(m + 1, 0)
    );

    for (int i = 0; i <= n; i++) {

        dp[i][0] = i;
    }

    for (int j = 0; j <= m; j++) {

        dp[0][j] = j;
    }

    for (int i = 1; i <= n; i++) {

        for (int j = 1; j <= m; j++) {

            if (a[i - 1] == b[j - 1]) {

                dp[i][j] =
                    dp[i - 1][j - 1];

            } else {

                dp[i][j] = 1 + min({
                    dp[i - 1][j],
                    dp[i][j - 1],
                    dp[i - 1][j - 1]
                });
            }
        }
    }

    return dp[n][m];
}
```

## 14.6 Complexity

Time:

\[
O(nm)
\]

Space:

\[
O(nm)
\]

---

# 📖 CHAPTER 15 — Interval Dynamic Programming

## 15.1 What Is Interval DP?

Some problems ask us to optimise operations over a continuous range of elements.

Instead of representing a state with one index, we represent it with two:

\[
dp[l][r]
\]

This means:

The optimal answer for the interval starting at l and ending at r.

## 15.2 Example — Matrix Chain Multiplication

Suppose we have matrices:

```text
A: 10 × 30

B: 30 × 5

C: 5 × 60
```

We want to multiply them.

There are two possible parenthesisations:

```text
(A × B) × C
```

or:

```text
A × (B × C)
```

The final mathematical result is the same.

But the number of scalar multiplications can be very different.

## 15.3 Cost of Matrix Multiplication

If:

\[
A_{p\times q}
\]

and:

\[
B_{q\times r}
\]

are multiplied, the scalar multiplication cost is:

\[
pqr
\]

For:

\[
(A\times B)\times C
\]

First:

\[
10\times30\times5=1500
\]

The result has dimensions 10 × 5.

Then multiply by C:

\[
10\times5\times60=3000
\]

Total:

\[
1500+3000=4500
\]

For:

\[
A\times(B\times C)
\]

First:

\[
30\times5\times60=9000
\]

Then:

\[
10\times30\times60=18000
\]

Total:

\[
27000
\]

The first arrangement is much cheaper.

## 15.4 State Definition

Let:

\[
dp[i][j]
\]

represent the minimum multiplication cost of multiplying matrices from i to j.

## 15.5 Transition

Try every possible split k:

\[
\boxed{
dp[i][j]=
\min_{i\le k<j}
\left(
dp[i][k]
+
dp[k+1][j]
+
p_{i-1}p_kp_j
\right)
}
\]

Base case:

\[
dp[i][i]=0
\]

A single matrix requires no multiplication.

## 15.6 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <limits>
using namespace std;

long long matrixChain(
    const vector<int>& dimensions
) {

    int n =
        static_cast<int>(dimensions.size()) - 1;

    const long long INF =
        numeric_limits<long long>::max() / 4;

    vector<vector<long long>> dp(
        n + 1,
        vector<long long>(n + 1, 0)
    );

    for (int length = 2; length <= n; length++) {

        for (int i = 1;
             i + length - 1 <= n;
             i++) {

            int j = i + length - 1;

            dp[i][j] = INF;

            for (int k = i; k < j; k++) {

                long long cost =
                    dp[i][k] +
                    dp[k + 1][j] +
                    1LL *
                    dimensions[i - 1] *
                    dimensions[k] *
                    dimensions[j];

                dp[i][j] = min(
                    dp[i][j],
                    cost
                );
            }
        }
    }

    return dp[1][n];
}
```

## 15.7 Complexity

Time:

\[
O(n^3)
\]

Space:

\[
O(n^2)
\]

## 15.8 Other Interval DP Problems

- Burst Balloons.
- Optimal Binary Search Tree.
- Palindrome Partitioning.
- Minimum Cost to Merge Files.
- Certain game strategy problems.

---

# 📖 CHAPTER 16 — Tree Dynamic Programming

## 16.1 Why DP on Trees?

Trees have a recursive structure.

Every node has a subtree.

The answer for a node may depend on answers calculated for its children.

This makes trees suitable for DP.

## 16.2 Example — Maximum Independent Set on a Tree

An independent set is a collection of vertices where no two selected vertices are directly connected.

We want to select the maximum number of vertices.

Consider:

```text
        A
       / \
      B   C
     / \
    D   E
```

If we select A, we cannot select B or C.

If we skip A, we may select B and C.

This creates two possible states.

## 16.3 State Definition

For every node u:

\[
take[u]
\]

means the maximum independent-set size in its subtree when u is selected.

\[
skip[u]
\]

means the maximum independent-set size in its subtree when u is not selected.

## 16.4 Transition

If we select u:

We cannot select its children.

\[
take[u]=1+\sum_{v\in children(u)}skip[v]
\]

If we skip u:

Each child can either be selected or skipped.

\[
skip[u]=
\sum_{v\in children(u)}
\max(take[v],skip[v])
\]

Final answer:

\[
\boxed{
\max(take[root],skip[root])
}
\]

## 16.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

pair<int, int> dfs(
    int u,
    int parent,
    const vector<vector<int>>& adj
) {

    int take = 1;

    int skip = 0;

    for (int v : adj[u]) {

        if (v == parent) {
            continue;
        }

        auto [childTake, childSkip] =
            dfs(v, u, adj);

        take += childSkip;

        skip += max(
            childTake,
            childSkip
        );
    }

    return {take, skip};
}

int maximumIndependentSet(
    int n,
    const vector<vector<int>>& adj
) {

    if (n == 0) {
        return 0;
    }

    auto [take, skip] = dfs(0, -1, adj);

    return max(take, skip);
}
```

This implementation assumes the input is a connected undirected tree rooted at vertex 0.

## 16.6 Complexity

Time:

\[
O(V)
\]

Space:

\[
O(V)
\]

including the recursion stack and tree representation.

---

# 📖 CHAPTER 17 — Graph and DAG Dynamic Programming

Module 26 introduced DAG shortest paths.

Now let's understand why this is also a form of DP.

## 17.1 Why DAGs Are Special

A Directed Acyclic Graph contains no directed cycles.

Therefore, we can process vertices in topological order.

Every predecessor is processed before the vertex that depends on it.

This creates a natural DP computation order.

## 17.2 Longest Path in a DAG

Unlike general graphs, the longest path problem is efficiently solvable in a DAG.

Why?

Because a DAG cannot contain a directed cycle that can be repeatedly traversed.

## 17.3 State

Let:

\[
dp[v]
\]

represent the maximum path weight from the source to vertex v.

## 17.4 Transition

For every edge:

\[
u\rightarrow v
\]

with weight w:

\[
\boxed{
dp[v]=\max(dp[v],dp[u]+w)
}
\]

Process vertices in topological order.

## 17.5 Complexity

\[
O(V+E)
\]

This is an example of combining:

- Graph theory.
- Topological sorting.
- Dynamic programming.

---

# 📖 CHAPTER 18 — Bitmask Dynamic Programming

Now we move into a more advanced technique. 🚀

## 18.1 The Problem with Tracking Subsets

Suppose we have four objects:

```text
A, B, C, D
```

We want to represent which objects have already been selected.

A normal boolean array could store:

```text
[true, false, true, false]
```

But we can represent the same information using bits.

## 18.2 Binary Representation

For four objects:

```text
A B C D

1 0 1 0
```

This means:

- A selected.
- B not selected.
- C selected.
- D not selected.

The binary number:

\[
1010_2
\]

is decimal 10.

This is called a bitmask.

## 18.3 Bitmask State

For n objects, a mask can represent a subset.

The number of possible masks is:

\[
\boxed{2^n}
\]

For n = 4:

```text
0000
0001
0010
0011
0100
...
1111
```

There are 16 possible subsets.

## 18.4 Important Bit Operations

Check whether bit i is set:

```cpp
(mask & (1 << i)) != 0
```

Set bit i:

```cpp
mask | (1 << i)
```

Clear bit i:

```cpp
mask & ~(1 << i)
```

Toggle bit i:

```cpp
mask ^ (1 << i)
```

Number of selected bits:

```cpp
__builtin_popcount(mask)
```

For C++20, `std::popcount` from `<bit>` is also available for unsigned integer types.

## 18.5 Example — Assignment Problem

Suppose we have n workers and n tasks.

Each worker has a cost for completing each task.

We want to assign exactly one task to every worker, minimising total cost.

## 18.6 State Definition

Let:

\[
dp[mask]
\]

represent the minimum cost of assigning the first k workers to the tasks represented by mask.

Where:

\[
k=popcount(mask)
\]

This works because exactly k tasks have been assigned to k workers.

## 18.7 Transition

Suppose the next worker is k.

For every unassigned task j:

\[
dp[mask\cup\{j\}]
=
\min(
dp[mask\cup\{j\}],
dp[mask]+cost[k][j]
)
\]

## 18.8 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <limits>
#include <bit>
using namespace std;

int minimumAssignmentCost(
    const vector<vector<int>>& cost
) {

    int n = static_cast<int>(cost.size());

    int totalMasks = 1 << n;

    const int INF =
        numeric_limits<int>::max() / 4;

    vector<int> dp(totalMasks, INF);

    dp[0] = 0;

    for (int mask = 0;
         mask < totalMasks;
         mask++) {

        int worker = popcount(
            static_cast<unsigned int>(mask)
        );

        if (worker >= n) {
            continue;
        }

        for (int task = 0; task < n; task++) {

            if ((mask & (1 << task)) == 0) {

                int nextMask =
                    mask | (1 << task);

                dp[nextMask] = min(
                    dp[nextMask],

                    dp[mask] + cost[worker][task]
                );
            }
        }
    }

    return dp[totalMasks - 1];
}
```

This implementation assumes a small n, a square cost matrix and costs that fit within the selected integer type.

## 18.9 Complexity

There are:

\[
2^n
\]

states.

For each state, we may examine n tasks.

Therefore:

\[
\boxed{O(n2^n)}
\]

Space:

\[
O(2^n)
\]

## 18.10 Common Bitmask DP Problems

- Travelling Salesperson Problem.
- Assignment Problem.
- Hamiltonian path variants.
- Subset partition.
- Scheduling with small n.
- Small-state graph problems.

Bitmask DP is powerful, but the exponential number of states makes it suitable mainly for small n.

---

# 📖 CHAPTER 19 — Advanced DP Optimisation

Basic DP may still be too slow for large inputs.

Advanced optimisation techniques reduce time or space.

## 19.1 Rolling Arrays

When the current row depends only on the previous row, retain only those two rows.

Example:

A two-dimensional DP table may use:

\[
O(nm)
\]

space.

A rolling-array implementation may reduce this to:

\[
O(m)
\]

The exact update order depends on the transition.

## 19.2 Monotonic Queue Optimisation

Some transitions require finding a minimum or maximum over a moving window.

A monotonic deque can maintain useful candidates efficiently.

A naive transition may require:

\[
O(nk)
\]

A monotonic queue can sometimes reduce it to:

\[
O(n)
\]

This optimisation is problem-specific and requires a suitable window structure.

## 19.3 Divide and Conquer DP Optimisation

Some DP transitions have the form:

\[
dp[i]=\min_{j<i}(dp[j]+C(j,i))
\]

If the optimal transition points have a suitable monotonicity property, divide-and-conquer optimisation may reduce the computation cost.

A common target complexity is:

\[
O(n\log n)
\]

per suitable layer instead of:

\[
O(n^2)
\]

The required monotonicity condition must be proved; it cannot simply be assumed.

## 19.4 Convex Hull Trick

The Convex Hull Trick can optimise certain transitions involving linear functions.

For example:

\[
dp[i]=\min_j(m_jx_i+b_j)
\]

Instead of evaluating every previous line for every state, maintain a structure that finds the minimum efficiently.

Depending on the constraints and implementation, queries and insertions may be supported in logarithmic or amortised constant time.

## 19.5 Bitset Optimisation

Some subset and reachability DP problems can use machine-word bit operations to process many boolean states simultaneously.

This can substantially improve performance when the state structure allows it.

---

# 📖 CHAPTER 20 — DP Problem-Solving Methodology

This is arguably the most important chapter in the module. 🧠

Knowing code is useful.

Knowing how to invent the DP state yourself is much more valuable.

## 20.1 The Seven-Step DP Framework

```text
                GIVEN PROBLEM
                      |
                      v
             UNDERSTAND CONSTRAINTS
                      |
                      v
              FIND SUBPROBLEMS
                      |
                      v
                DEFINE STATE
                      |
                      v
              WRITE TRANSITION
                      |
                      v
             IDENTIFY BASE CASES
                      |
                      v
            CHOOSE COMPUTATION ORDER
                      |
                      v
              PROVE CORRECTNESS
                      |
                      v
               OPTIMISE SPACE/TIME
```

## 20.2 Step 1 — Understand the Problem

Ask:

- What is given?
- What must be calculated?
- Are we maximising or minimising?
- Are we counting possibilities?
- Are there constraints?
- Can an element be selected more than once?

## 20.3 Step 2 — Find the Choices

Most DP problems contain decisions.

Examples:

- Take or skip an item.
- Move right or down.
- Match or skip a character.
- Split an interval at k.
- Select one of several previous states.

List these choices explicitly.

## 20.4 Step 3 — Define the State

Ask:

**What information must I remember so that the remaining problem can be solved correctly?**

Examples:

| Problem | Possible State |
|---|---|
| Fibonacci | dp[i] |
| Knapsack | dp[i][capacity] |
| Grid Paths | dp[row][column] |
| LCS | dp[i][j] |
| Tree DP | take[u], skip[u] |
| Bitmask DP | dp[mask] |

A good state contains enough information to determine the future decisions.

## 20.5 Step 4 — Write the Transition

Convert every possible decision into a mathematical expression.

For a maximum-value problem:

\[
dp[state]=\max(\text{possible choices})
\]

For a minimum-cost problem:

\[
dp[state]=\min(\text{possible choices})
\]

For a counting problem:

\[
dp[state]=\sum(\text{valid possibilities})
\]

## 20.6 Step 5 — Define Base Cases

Find the smallest states that can be answered directly.

Examples:

```text
Fibonacci:

dp[0] = 0
dp[1] = 1
```

```text
LCS:

dp[0][j] = 0
dp[i][0] = 0
```

```text
Knapsack:

dp[0][w] = 0
```

## 20.7 Step 6 — Determine Computation Order

A state must be calculated only after its dependencies are available.

For example:

\[
dp[i]=dp[i-1]+dp[i-2]
\]

Therefore, calculate i in increasing order.

For a DAG, use topological order.

For interval DP, calculate shorter intervals before longer intervals.

## 20.8 Step 7 — Verify and Optimise

Check:

- Does the recurrence match every possible decision?
- Are all base cases correct?
- Are array indices valid?
- Is the computation order correct?
- Can states be compressed?
- Does the complexity fit the constraints?

---

# 📖 CHAPTER 21 — Recognising DP Patterns

## 21.1 Common Problem Signals

| Problem Description | Possible DP Pattern |
|---|---|
| Number of ways to reach a destination | Counting DP |
| Minimum cost to reach a destination | Minimise DP |
| Maximum profit under constraints | Optimisation DP |
| Choose or skip items | Knapsack DP |
| Two strings or sequences | Two-dimensional DP |
| Continuous ranges | Interval DP |
| Tree nodes and their children | Tree DP |
| Small set of objects | Bitmask DP |
| Repeated recursive subproblems | Memoization |

These are clues, not automatic proofs that DP is appropriate.

## 21.2 DP vs Greedy

Consider 0/1 Knapsack.

A greedy algorithm that chooses the highest value-to-weight ratio does not always find the optimal solution.

DP considers combinations of choices and can solve the general problem for integer capacities.

| Feature | Greedy | Dynamic Programming |
|---|---|---|
| Decision | Often commits to a locally best choice | Combines subproblem solutions |
| Reconsideration | Usually no | Represented through alternative states |
| Stored Subproblem Answers | Not required in basic greedy | Central to DP |
| Proof | Greedy-choice property | Recurrence and optimal substructure |
| Example | Fractional Knapsack | 0/1 Knapsack |

## 21.3 DP vs Backtracking

| Feature | Backtracking | DP |
|---|---|---|
| Main Goal | Explore possible solutions | Reuse subproblem results |
| Repeated States | May be recomputed | Stored and reused |
| Search | Often explores branches | Computes required states |
| Typical Use | Constraint satisfaction | Optimisation and counting |
| Example | N-Queens | Knapsack |

Backtracking and DP can also be combined when a problem has repeated states and requires constrained search.

## 21.4 DP vs Divide and Conquer

Divide and conquer divides a problem into smaller subproblems that are commonly independent.

Dynamic Programming is especially useful when subproblems overlap and their answers can be reused.

Merge Sort is a classic divide-and-conquer algorithm.

Fibonacci with memoization is a classic DP example.

---

# 📖 CHAPTER 22 — Dynamic Programming in Systems Engineering

Dynamic Programming is not limited to coding interviews.

It appears in many real systems.

## 22.1 Text Processing

Algorithms:

- Edit Distance.
- LCS.
- Sequence alignment.

Applications:

- File comparison.
- Text similarity.
- Version-control diff algorithms.
- Biological sequence analysis.

## 22.2 Compilers

DP-style optimisation can appear in:

- Instruction selection.
- Parsing.
- Register allocation formulations.
- Code-generation cost optimisation.

The exact techniques depend on the compiler architecture.

## 22.3 Operating Systems and Scheduling

DP can model certain scheduling and resource-allocation problems.

Examples:

- Selecting compatible jobs.
- Optimising resource usage.
- Scheduling under structured constraints.

Not every real-world scheduler uses DP; many use specialised heuristics or other optimisation methods because practical scheduling problems can be very large.

## 22.4 Android and Device Engineering

Potential applications include:

- Optimising resource allocation.
- Planning task sequences.
- Comparing configuration states.
- Solving constrained selection problems.
- Analysing dependency-aware execution plans.

These are useful problem-solving models when the system constraints can be represented as DP states.

## 22.5 Network Engineering

DP can support:

- DAG path optimisation.
- Routing problems with suitable state models.
- Resource-constrained path planning.
- Certain network scheduling problems.

---

# 📖 CHAPTER 23 — Correctness, Complexity and Debugging

## 23.1 Correctness of a DP Algorithm

To establish correctness, we need to show:

1. The state represents the intended subproblem.
2. The transition considers all valid possibilities.
3. Every transition produces a valid candidate.
4. Base cases are correct.
5. The computation order ensures dependencies are already solved.
6. The final state represents the original problem.

## 23.2 Induction-Based Reasoning

For Fibonacci:

Base cases:

\[
dp[0]=0
\]

\[
dp[1]=1
\]

Inductive assumption:

Suppose dp[i−1] and dp[i−2] are correct.

Transition:

\[
dp[i]=dp[i-1]+dp[i-2]
\]

By the Fibonacci definition, this is correct.

Therefore, dp[i] is correct.

By induction, all calculated states are correct.

## 23.3 Common DP Mistakes

- Incorrect state definition.
- Missing base cases.
- Incorrect transition.
- Wrong loop direction.
- Using stale values during space optimisation.
- Confusing combinations and permutations.
- Confusing subsequences and substrings.
- Using `int` when values may overflow.
- Forgetting unreachable states.
- Incorrect initialisation for minimisation problems.
- Incorrect array dimensions.
- Treating a greedy solution as DP without a valid recurrence.
- Applying a DP optimisation without proving its assumptions.

## 23.4 Infinity Initialisation

For minimisation problems, we often initialise states with a large value.

```cpp
const long long INF =
    numeric_limits<long long>::max() / 4;
```

For maximisation problems, we may initialise with a sufficiently small value.

However, choose values based on the problem's constraints.

Never add arbitrary infinity values without checking reachability and overflow.

## 23.5 Debugging Strategy

When a DP solution fails:

1. Print the DP table.
2. Verify the state meaning.
3. Check base cases.
4. Test the smallest possible input.
5. Test one-element input.
6. Test repeated values.
7. Test impossible cases.
8. Verify loop direction.
9. Compare with brute force on small random inputs.
10. Check integer overflow.

A DP table is often the best debugging tool.

---

# 🧪 24. Engineering Laboratory — Dynamic Programming Toolkit

## Project Name

**DP Optimisation Laboratory**

## Objective

Build a reusable C++20 project containing several DP algorithms with automated testing and performance comparison.

## Core Features

### Basic DP

- Fibonacci.
- Climbing Stairs.
- House Robber.
- Minimum Cost Climbing Stairs.

### Knapsack

- 0/1 Knapsack.
- Unbounded Knapsack.
- Coin Change.
- Subset Sum.

### Sequence DP

- LIS.
- LCS.
- Edit Distance.

### Advanced DP

- Matrix Chain Multiplication.
- Tree Independent Set.
- DAG Longest Path.
- Bitmask Assignment.

## Suggested Project Structure

```text
DP-Optimisation-Lab/
│
├── include/
│   ├── BasicDP.hpp
│   ├── Knapsack.hpp
│   ├── SequenceDP.hpp
│   ├── StringDP.hpp
│   ├── IntervalDP.hpp
│   ├── TreeDP.hpp
│   └── BitmaskDP.hpp
│
├── src/
│   ├── BasicDP.cpp
│   ├── Knapsack.cpp
│   ├── SequenceDP.cpp
│   ├── StringDP.cpp
│   ├── IntervalDP.cpp
│   ├── TreeDP.cpp
│   ├── BitmaskDP.cpp
│   └── main.cpp
│
├── tests/
│   ├── test_basic_dp.cpp
│   ├── test_knapsack.cpp
│   ├── test_sequence_dp.cpp
│   └── test_advanced_dp.cpp
│
├── benchmarks/
│   └── benchmark.cpp
│
├── README.md
└── CMakeLists.txt
```

## Advanced Engineering Extensions

- Compare recursion and memoization.
- Compare memoization and tabulation.
- Measure execution time.
- Measure memory usage.
- Generate random test cases.
- Visualise DP tables.
- Reconstruct selected items.
- Reconstruct optimal sequences.
- Compare optimised and unoptimised algorithms.

---

# 🧩 25. Coding Problem Bank

## Level 1 — Foundation

1. Fibonacci Number.
2. Climbing Stairs.
3. Min Cost Climbing Stairs.
4. N-th Tribonacci Number.
5. House Robber.
6. House Robber II.
7. Maximum Subarray.
8. Decode Ways.
9. Unique Paths.
10. Minimum Path Sum.

## Level 2 — Knapsack and Counting

11. 0/1 Knapsack.
12. Subset Sum.
13. Equal Sum Partition.
14. Target Sum.
15. Coin Change.
16. Coin Change II.
17. Unbounded Knapsack.
18. Rod Cutting.
19. Perfect Sum Problem.
20. Combination Sum IV.

## Level 3 — Sequence and String DP

21. Longest Increasing Subsequence.
22. Longest Common Subsequence.
23. Edit Distance.
24. Longest Palindromic Subsequence.
25. Longest Palindromic Substring.
26. Distinct Subsequences.
27. Word Break.
28. Shortest Common Supersequence.
29. Maximum Length of Repeated Subarray.
30. Wildcard Matching.

## Level 4 — Advanced DP

31. Matrix Chain Multiplication.
32. Burst Balloons.
33. Minimum Cost to Cut a Stick.
34. Tree Independent Set.
35. House Robber III.
36. Longest Path in a DAG.
37. Travelling Salesperson Problem.
38. Assignment Problem.
39. Minimum Cost to Merge Stones.
40. Palindrome Partitioning II.

## Level 5 — Engineering Challenges

41. Build a resource-allocation optimiser.
42. Implement a scheduling optimiser.
43. Create a text-difference engine.
44. Build a sequence-alignment tool.
45. Implement a DP table visualiser.
46. Compare DP algorithms through benchmarking.
47. Implement a bitmask assignment solver.
48. Build a dependency-aware task planner.
49. Implement a memory-constrained selection engine.
50. Complete the DP Optimisation Laboratory.

---

# 🎓 26. AKTU Examination Preparation

## Important Theory Questions

1. Define Dynamic Programming.
2. Explain the principle of optimality and optimal substructure.
3. Explain overlapping subproblems.
4. Differentiate memoization and tabulation.
5. Explain the Fibonacci problem using DP.
6. Explain the 0/1 Knapsack problem.
7. Explain the Longest Common Subsequence problem.
8. Explain Matrix Chain Multiplication.
9. Explain the Coin Change problem.
10. Explain the Longest Increasing Subsequence problem.
11. Explain DP on trees.
12. Explain bitmask DP.

## Important Algorithm Dry Runs

Practise these manually:

- Fibonacci table construction.
- Climbing Stairs.
- House Robber.
- Grid path counting.
- 0/1 Knapsack table.
- Coin Change.
- LCS matrix.
- Edit Distance matrix.
- Matrix Chain Multiplication.
- LIS state transitions.

## Examination Answer Structure

For a DP problem, write:

1. Problem definition.
2. DP state definition.
3. Base cases.
4. Recurrence relation.
5. Algorithm or pseudocode.
6. DP table or dry run.
7. Final result.
8. Time complexity.
9. Space complexity.

The exact topic weightage should be checked against the applicable AKTU syllabus and previous-year papers.

---

# 🧠 27. GATE Preparation

Focus on mathematical reasoning and recurrence construction.

## Important Areas

- Recurrence relations.
- Memoization.
- Tabulation.
- Optimal substructure.
- Overlapping subproblems.
- Knapsack.
- LCS.
- LIS.
- Matrix Chain Multiplication.
- Tree DP.
- DAG DP.
- Complexity analysis.

## GATE-Style Questions

### Q1. What is the time complexity of Fibonacci using memoization?

Each state is calculated once.

There are O(n) states.

Therefore:

\[
\boxed{O(n)}
\]

### Q2. What is the time complexity of standard 0/1 Knapsack DP?

For n items and capacity W:

\[
\boxed{O(nW)}
\]

### Q3. What is the space complexity of standard LCS DP?

For strings of lengths n and m:

\[
\boxed{O(nm)}
\]

### Q4. How many possible subsets exist for n elements?

\[
\boxed{2^n}
\]

### Q5. What is the time complexity of standard Matrix Chain Multiplication DP?

\[
\boxed{O(n^3)}
\]

### Q6. Why is the standard knapsack DP called pseudo-polynomial?

Because its complexity depends on the numeric capacity W, which may be exponentially larger than the number of bits needed to represent W.

---

# 💻 28. Industry and Interview Preparation

## Important Patterns

| Pattern | Representative Problems |
|---|---|
| Linear DP | Fibonacci, Climbing Stairs |
| Take/Skip DP | House Robber |
| Grid DP | Unique Paths, Minimum Path Sum |
| Knapsack DP | 0/1 Knapsack, Subset Sum |
| Sequence DP | LIS |
| Two-String DP | LCS, Edit Distance |
| Interval DP | Matrix Chain Multiplication |
| Tree DP | House Robber III |
| Bitmask DP | Assignment, TSP |

## How to Approach an Unfamiliar DP Problem

Ask yourself:

1. What is the smallest subproblem?
2. What does the state represent?
3. What decisions can be made?
4. What information must be remembered?
5. What are the base cases?
6. Can the state be computed from smaller states?
7. What is the correct calculation order?
8. Can the answer be reconstructed?
9. Can memory be reduced?
10. Can the algorithm meet the constraints?

The objective is to become capable of designing DP, not just recognising familiar problem names.

---

# 📊 29. Dynamic Programming Complexity Reference

| Problem / Algorithm | Time Complexity | Space Complexity |
|---|---:|---:|
| Fibonacci with Memoization | O(n) | O(n) |
| Fibonacci with Tabulation | O(n) | O(n) |
| Space-Optimised Fibonacci | O(n) | O(1) |
| Climbing Stairs | O(n) | O(n) |
| House Robber | O(n) | O(n) |
| Unique Paths | O(RC) | O(RC) |
| 0/1 Knapsack | O(nW) | O(nW) |
| Space-Optimised Knapsack | O(nW) | O(W) |
| Unbounded Knapsack | O(nW) | O(W) |
| Minimum Coin Change | O(nA) | O(A) |
| LIS — Basic DP | O(n²) | O(n) |
| LIS — Optimised | O(n log n) | O(n) |
| LCS | O(nm) | O(nm) |
| Edit Distance | O(nm) | O(nm) |
| Matrix Chain Multiplication | O(n³) | O(n²) |
| Tree Independent Set | O(V) | O(V) |
| Bitmask Assignment | O(n2ⁿ) | O(2ⁿ) |

Here:

- n = number of items or sequence length.
- W = Knapsack capacity.
- A = Target amount.
- R = Grid rows.
- C = Grid columns.
- V = Number of tree vertices.

These are standard bounds for the implementations discussed above.

---

# 🧪 30. Assessment Framework

| Assessment | Objective | Status |
|---|---|---|
| A1 — Concept Test | Understand DP fundamentals | Not Started |
| A2 — Mathematical Test | Derive recurrence relations | Not Started |
| A3 — Implementation Test | Implement DP algorithms | Not Started |
| A4 — Problem-Solving Test | Design states independently | Not Started |
| A5 — Engineering Challenge | Build DP Optimisation Laboratory | Not Started |

## Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

Documentation completion and learner mastery must be tracked independently.

---

# 🏁 31. Module Completion Checklist

## Conceptual Understanding

- [ ] Understand Dynamic Programming.
- [ ] Understand overlapping subproblems.
- [ ] Understand optimal substructure.
- [ ] Understand DP states.
- [ ] Understand state transitions.
- [ ] Understand memoization.
- [ ] Understand tabulation.
- [ ] Understand space optimisation.
- [ ] Understand one-dimensional DP.
- [ ] Understand two-dimensional DP.
- [ ] Understand knapsack variants.
- [ ] Understand subsequence DP.
- [ ] Understand string DP.
- [ ] Understand interval DP.
- [ ] Understand tree DP.
- [ ] Understand graph DP.
- [ ] Understand bitmask DP.

## Mathematical Understanding

- [ ] Derive Fibonacci recurrence.
- [ ] Derive Climbing Stairs recurrence.
- [ ] Derive House Robber recurrence.
- [ ] Derive grid path recurrence.
- [ ] Derive 0/1 Knapsack recurrence.
- [ ] Derive LCS recurrence.
- [ ] Derive Edit Distance recurrence.
- [ ] Derive Matrix Chain Multiplication recurrence.
- [ ] Understand bitmask state representation.
- [ ] Analyse DP complexity.

## Implementation

- [ ] Implement Fibonacci using recursion.
- [ ] Implement Fibonacci using memoization.
- [ ] Implement Fibonacci using tabulation.
- [ ] Implement space-optimised Fibonacci.
- [ ] Implement Climbing Stairs.
- [ ] Implement House Robber.
- [ ] Implement Unique Paths.
- [ ] Implement 0/1 Knapsack.
- [ ] Implement Unbounded Knapsack.
- [ ] Implement Coin Change.
- [ ] Implement LIS.
- [ ] Implement LCS.
- [ ] Implement Edit Distance.
- [ ] Implement Matrix Chain Multiplication.
- [ ] Implement Tree DP.
- [ ] Implement Bitmask DP.

## Problem-Solving

- [ ] Identify DP problems independently.
- [ ] Design states without looking at solutions.
- [ ] Derive recurrence relations.
- [ ] Identify correct base cases.
- [ ] Select calculation order.
- [ ] Reconstruct optimal solutions where required.
- [ ] Optimise memory.
- [ ] Prove correctness.
- [ ] Analyse complexity.

## Engineering

- [ ] Build DP Optimisation Laboratory.
- [ ] Compare recursive and DP implementations.
- [ ] Benchmark different approaches.
- [ ] Test edge cases.
- [ ] Check integer overflow.
- [ ] Document algorithm assumptions.
- [ ] Build a reusable testing framework.

---

# 🌌 32. Final Mental Map

```text
                 DYNAMIC PROGRAMMING
                         |
              +----------+----------+
              |                     |
          TOP-DOWN               BOTTOM-UP
              |                     |
          Memoization             Tabulation
              |                     |
              +----------+----------+
                         |
                    DP PATTERNS
                         |
       +-----------------+------------------+
       |                 |                  |
     1D DP             2D DP             ADVANCED DP
       |                 |                  |
    Fibonacci          Grid DP          Interval DP
    Stairs             Knapsack         Tree DP
    House Robber       LCS              Graph DP
                       Edit Distance    Bitmask DP
       |                 |                  |
       +-----------------+------------------+
                         |
                   OPTIMISATION
                         |
                Rolling Arrays
                Monotonic Queue
                Divide & Conquer
                Convex Hull Trick
                         |
                         v
                 ENGINEERING SYSTEMS
```

## The 12 Rules to Remember

1. DP stores answers to smaller problems. 🧠
2. Overlapping subproblems create repeated work. 🔁
3. Optimal substructure connects smaller optimal answers to larger ones. 🧩
4. A state must have a clear meaning. 📌
5. A transition explains how states depend on one another. 🔗
6. Base cases provide the starting answers. 🏁
7. Memoization is Top-Down DP. ⬇️
8. Tabulation is Bottom-Up DP. ⬆️
9. Computation order must respect dependencies. ⚙️
10. Space optimisation requires understanding which previous states are still needed. 💾
11. Every recurrence needs a correctness argument. 🔍
12. The best DP solution begins with a well-designed state, not with code. 🚀

---

# 🎉 MODULE 27 — DYNAMIC PROGRAMMING & OPTIMISATION COMPLETE!

You have now learned how to transform repeated computation into organised, reusable solutions. 🧠

You can:

- Recognise overlapping subproblems.
- Design DP states.
- Derive recurrence relations.
- Implement memoization.
- Implement tabulation.
- Optimise memory.
- Solve knapsack problems.
- Solve sequence and string problems.
- Optimise operations over intervals.
- Solve problems on trees and DAGs.
- Represent subsets using bitmasks.

But remember one thing:

**The real skill in Dynamic Programming is not filling an array; it is discovering what the array should represent.** ✨

# 🔜 NEXT MODULE — MODULE 28

**Advanced Algorithmic Techniques** 🚀

The next module will connect and extend the techniques learned throughout DSA.

Expected areas include:

- Divide and Conquer.
- Advanced Binary Search.
- Meet in the Middle.
- Randomised Algorithms.
- Offline Query Processing.
- Mo's Algorithm.
- Square Root Decomposition.
- Advanced String Algorithms.
- Mathematical and Number-Theoretic Techniques.
- Algorithmic Optimisation and Engineering.

Module 27 taught us how to remember and reuse answers.

Module 28 will teach us how to approach problems that require more specialised algorithmic thinking. 😎
