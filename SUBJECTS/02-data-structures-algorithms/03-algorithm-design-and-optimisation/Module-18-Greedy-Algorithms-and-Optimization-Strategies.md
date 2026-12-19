# 📘 Module 18 — Greedy Algorithms & Optimisation Strategies

> **Stage III — Algorithm Design & Optimisation** ⚙️  
> **Module Number:** 18  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand greedy algorithms, optimisation problems, local and global optimality, greedy correctness, classic greedy techniques and their applications in real-world systems.

---

# 🧠 1. Welcome to the World of Greedy Algorithms

Imagine you have ₹100.

You enter a shop and see:

| Item | Price | Value |
|---|---:|---:|
| A | ₹20 | 30 |
| B | ₹40 | 50 |
| C | ₹30 | 45 |
| D | ₹50 | 70 |

You want to purchase items worth as much as possible without spending more than ₹100.

What would you choose? 🤔

You might choose the item with the highest value.

Or the cheapest item.

Or the item that gives the most value per rupee.

These are different decision strategies.

The interesting question is:

**Can we make the best overall decision by repeatedly choosing the best available option at each step?** 🧠

This is the central question behind Greedy Algorithms.

## 1.1 What Is an Algorithm?

An algorithm is a sequence of well-defined steps used to solve a problem.

For example, suppose you want to find the largest number:

```text
Numbers:

10, 40, 20, 70, 30
```

You compare the numbers and keep track of the largest one.

Final answer:

```text
70
```

An algorithm tells us exactly how to perform this task.

## 1.2 What Is Optimisation?

Optimisation means finding the best possible solution according to a particular objective.

Examples:

- Maximise profit. 💰
- Minimise travel distance. 🚗
- Minimise execution time. ⚡
- Maximise the number of completed activities. 📅
- Minimise resource consumption. 🔋
- Maximise network efficiency. 🌐

Every optimisation problem needs an objective.

For example:

\[
\text{Maximise Profit}
\]

or:

\[
\text{Minimise Cost}
\]

Without knowing the objective, we cannot decide which solution is better.

## 1.3 What Is a Greedy Algorithm?

A Greedy Algorithm constructs a solution by repeatedly making a locally optimal choice.

In simple words:

**At every step, choose the option that looks best according to the current decision rule.**

Then continue until the solution is complete.

For example:

Imagine you want to reach a destination through several cities.

At every city, you choose the road that appears shortest.

That is a greedy-style decision strategy.

But here's the catch. 👀

The locally shortest road does not necessarily lead to the globally shortest journey.

This is why greedy algorithms need mathematical justification.

## 1.4 Local Optimum Versus Global Optimum

These two terms are extremely important.

### Local Optimum

The best choice according to the current step or local situation.

### Global Optimum

The best solution among all possible valid complete solutions.

A greedy algorithm repeatedly makes local decisions.

For it to produce an optimal answer, those decisions must be compatible with a globally optimal solution.

**A locally optimal decision is not automatically globally optimal.**

Remember this sentence. It will save you from many wrong solutions. 😭

---

# 🎯 2. Complete Chapter Roadmap

This module contains 18 chapters.

## 📖 Chapter 01 — Introduction to Greedy Algorithms and Optimisation

**Objective:** Understand the basic philosophy of greedy problem-solving.

Topics:

1. Introduction to algorithms.
2. Introduction to optimisation.
3. Decision-making problems.
4. Maximisation problems.
5. Minimisation problems.
6. Feasible solutions.
7. Optimal solutions.
8. Local optimum.
9. Global optimum.
10. Greedy-choice strategy.
11. Greedy decision-making.
12. Greedy versus brute force.
13. Greedy versus dynamic programming.
14. Advantages and limitations.
15. Real-world applications.

**Conceptual milestone:** Explain what greedy algorithms do and why locally optimal decisions may or may not produce globally optimal results.

## 📖 Chapter 02 — Mathematical Foundations of Optimisation

**Objective:** Understand the mathematical language used to describe optimisation problems.

Topics:

1. Variables and constraints.
2. Objective functions.
3. Maximisation.
4. Minimisation.
5. Feasible regions.
6. Feasible solutions.
7. Optimal solutions.
8. Decision variables.
9. Mathematical inequalities.
10. Resource constraints.
11. Cost functions.
12. Profit functions.
13. Mathematical modelling.
14. Optimisation examples.
15. Complexity considerations.

**Conceptual milestone:** Convert a real-world optimisation problem into a mathematical formulation.

## 📖 Chapter 03 — Greedy Algorithm Design Fundamentals

**Objective:** Learn how greedy algorithms are constructed.

Topics:

1. Greedy strategy.
2. Candidate selection.
3. Decision rules.
4. Selection functions.
5. Feasibility checks.
6. Solution construction.
7. Local decisions.
8. Greedy invariants.
9. Sorting-based greedy algorithms.
10. Priority Queue-based greedy algorithms.
11. Greedy implementation.
12. Complexity analysis.
13. Common mistakes.
14. Recognising greedy problems.

**Conceptual milestone:** Design a basic greedy algorithm from a problem's objective and constraints.

## 📖 Chapter 04 — Greedy-Choice Property and Optimal Substructure

**Objective:** Understand the mathematical properties that make greedy algorithms successful.

Topics:

1. Greedy-choice property.
2. Optimal substructure.
3. Local versus global optimality.
4. Optimal solution construction.
5. Exchange arguments.
6. Greedy-choice proof.
7. Inductive reasoning.
8. Counterexamples.
9. Greedy correctness.
10. Greedy versus Dynamic Programming.
11. Problem classification.
12. Proof strategies.

**Conceptual milestone:** Determine whether a greedy strategy has a valid mathematical justification.

## 📖 Chapter 05 — Activity Selection and Interval-Based Greedy Algorithms

**Objective:** Master one of the most important greedy applications.

Topics:

1. Activity-selection problem.
2. Compatible activities.
3. Conflicting activities.
4. Sorting by finishing time.
5. Earliest-finish-time strategy.
6. Greedy activity selection.
7. Exchange argument.
8. Correctness proof.
9. Maximum compatible activities.
10. Activity-selection variations.
11. C++20 implementation.
12. Complexity analysis.

**Conceptual milestone:** Understand and prove the optimal greedy strategy for standard unweighted Activity Selection.

## 📖 Chapter 06 — Fractional Knapsack Problem

**Objective:** Understand value-based resource allocation.

Imagine you have a bag with limited capacity.

You have different objects with different weights and values.

You can take fractions of objects.

Topics:

1. Knapsack problem.
2. Capacity constraints.
3. Item weight.
4. Item value.
5. Value-to-weight ratio.
6. Greedy item selection.
7. Fractional selection.
8. Sorting by ratio.
9. Remaining capacity.
10. Profit calculation.
11. C++20 implementation.
12. Complexity analysis.
13. Fractional versus 0/1 Knapsack.
14. Greedy correctness.

Important ratio:

\[
\boxed{Ratio=\frac{Value}{Weight}}
\]

**Conceptual milestone:** Solve the Fractional Knapsack problem using a value-density greedy strategy.

## 📖 Chapter 07 — Coin Change and Greedy Limitations

**Objective:** Understand when greedy decisions work and when they fail.

Topics:

1. Coin Change problem.
2. Minimum number of coins.
3. Greedy denomination selection.
4. Largest-coin strategy.
5. Canonical coin systems.
6. Non-canonical coin systems.
7. Greedy counterexamples.
8. Dynamic Programming alternative.
9. Greedy correctness conditions.
10. Comparing solution strategies.
11. Complexity analysis.

Example:

```text
Coins:

1, 3, 4

Target:

6
```

Greedy selection:

```text
4 + 1 + 1
```

Number of coins:

\[
3
\]

Optimal selection:

```text
3 + 3
```

Number of coins:

\[
2
\]

Therefore, the largest-coin greedy strategy fails for this denomination system.

**Conceptual milestone:** Recognise that a plausible greedy rule must be proven rather than assumed correct.

## 📖 Chapter 08 — Job Sequencing and Deadline-Based Greedy Scheduling

**Objective:** Learn how to schedule jobs to maximise rewards.

Topics:

1. Job sequencing.
2. Job deadlines.
3. Job profits.
4. Unit-time jobs.
5. Available time slots.
6. Sorting by profit.
7. Latest available slot.
8. Greedy job placement.
9. Brute-force approach.
10. Disjoint Set Union optimisation.
11. Correctness reasoning.
12. Complexity analysis.
13. Real-world applications.

**Conceptual milestone:** Solve the standard unit-time job sequencing problem with deadlines and profits.

## 📖 Chapter 09 — Minimum Spanning Tree and Greedy Graph Algorithms

**Objective:** Understand greedy strategies in graph optimisation.

Topics:

1. Graph fundamentals.
2. Weighted graphs.
3. Connected graphs.
4. Spanning trees.
5. Minimum Spanning Tree.
6. Edge selection.
7. Cycle formation.
8. Cut property.
9. Kruskal's Algorithm.
10. Prim's Algorithm.
11. Disjoint Set Union.
12. Priority Queues.
13. Complexity analysis.
14. Correctness reasoning.

**Conceptual milestone:** Understand why Kruskal's and Prim's algorithms use greedy edge-selection strategies.

## 📖 Chapter 10 — Huffman Coding and Greedy Compression

**Objective:** Understand how greedy algorithms can build efficient prefix codes.

Topics:

1. Data compression.
2. Character frequencies.
3. Fixed-length encoding.
4. Variable-length encoding.
5. Prefix codes.
6. Huffman Tree.
7. Frequency-based selection.
8. Min Heap.
9. Tree construction.
10. Binary code generation.
11. Encoding.
12. Decoding.
13. Correctness intuition.
14. Complexity analysis.

**Conceptual milestone:** Construct a Huffman Tree using repeated selection of the two lowest-frequency nodes.

## 📖 Chapter 11 — Greedy Algorithms Using Priority Queues and Heaps

**Objective:** Understand efficient greedy selection using dynamic candidate structures.

Topics:

1. Priority Queue.
2. Min Heap.
3. Max Heap.
4. Candidate management.
5. Repeated minimum selection.
6. Repeated maximum selection.
7. Greedy scheduling.
8. Resource allocation.
9. Heap-based optimisation.
10. Event processing.
11. C++ STL Priority Queue.
12. Complexity analysis.

**Conceptual milestone:** Recognise problems where the best available candidate must be selected repeatedly and efficiently.

## 📖 Chapter 12 — Greedy Algorithms for Graph Problems

**Objective:** Explore additional graph-related greedy techniques.

Topics:

1. Dijkstra's Algorithm.
2. Non-negative edge weights.
3. Shortest-path relaxation.
4. Greedy vertex selection.
5. Priority Queue optimisation.
6. Graph traversal connections.
7. Shortest-path correctness intuition.
8. Greedy limitations.
9. Negative edge weights.
10. Applications.
11. Complexity analysis.

**Conceptual milestone:** Understand Dijkstra's greedy strategy and its non-negative edge-weight requirement.

## 📖 Chapter 13 — Advanced Greedy Techniques

**Objective:** Develop more advanced greedy problem-solving patterns.

Topics:

1. Sorting-based greedy strategies.
2. Two-pointer greedy.
3. Heap-based greedy.
4. Exchange arguments.
5. Greedy with Binary Search.
6. Greedy with Disjoint Set Union.
7. Greedy with intervals.
8. Greedy with graphs.
9. Greedy with mathematical observations.
10. Greedy with multiple constraints.
11. Greedy with priority ordering.
12. Algorithm selection.

**Conceptual milestone:** Recognise and combine different greedy patterns in unfamiliar problems.

## 📖 Chapter 14 — Greedy Algorithms and Dynamic Programming

**Objective:** Understand the relationship between two major optimisation approaches.

Topics:

1. Greedy versus Dynamic Programming.
2. Local decision-making.
3. Global optimisation.
4. Optimal substructure.
5. Greedy-choice property.
6. Overlapping subproblems.
7. Memoisation.
8. Tabulation.
9. Counterexamples.
10. Weighted interval scheduling.
11. 0/1 Knapsack.
12. Fractional Knapsack.
13. Algorithm selection.
14. Proof-based classification.

**Conceptual milestone:** Decide whether a problem requires greedy selection or Dynamic Programming.

## 📖 Chapter 15 — Approximation Algorithms and Heuristics

**Objective:** Understand optimisation when finding an exact solution is expensive.

Topics:

1. Exact algorithms.
2. Approximation algorithms.
3. Heuristics.
4. Optimality gap.
5. Approximation ratio.
6. NP-hard optimisation introduction.
7. Travelling Salesperson Problem.
8. Vertex Cover introduction.
9. Scheduling approximations.
10. Greedy approximations.
11. Performance evaluation.
12. Practical trade-offs.

**Conceptual milestone:** Distinguish exact optimisation from approximate or heuristic solutions.

## 📖 Chapter 16 — Greedy Algorithms in Systems Engineering

**Objective:** Connect greedy optimisation with real computer systems.

Topics:

1. CPU resource allocation.
2. Memory allocation.
3. Task scheduling.
4. Network routing.
5. Bandwidth allocation.
6. Storage management.
7. Data compression.
8. Load balancing.
9. Resource prioritisation.
10. Operating-system applications.
11. Cloud computing.
12. Open-source engineering applications.

**Conceptual milestone:** Identify optimisation strategies in real systems and understand their limitations.

## 📖 Chapter 17 — Greedy Correctness, Complexity and Debugging

**Objective:** Develop the ability to prove and evaluate greedy algorithms.

Topics:

1. Correctness conditions.
2. Greedy-choice property.
3. Optimal substructure.
4. Exchange argument.
5. Inductive proof.
6. Cut property.
7. Counterexample construction.
8. Feasibility invariants.
9. Time complexity.
10. Space complexity.
11. Sorting costs.
12. Priority Queue costs.
13. Integer overflow.
14. Edge cases.
15. Stress testing.
16. Differential testing.

**Conceptual milestone:** Prove why a greedy strategy works or construct a counterexample when it fails.

## 📖 Chapter 18 — Greedy Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent greedy problem-solving.

Activities:

1. Basic greedy selection.
2. Activity Selection.
3. Fractional Knapsack.
4. Coin Change.
5. Job Sequencing.
6. Kruskal's Algorithm.
7. Prim's Algorithm.
8. Huffman Coding.
9. Dijkstra's Algorithm.
10. Heap-based optimisation.
11. Approximation problems.
12. Greedy versus DP comparisons.
13. Correctness proofs.
14. Complexity derivation.
15. AKTU-style questions.
16. GATE-style questions.
17. Coding interview problems.
18. Engineering challenge.

**Conceptual milestone:** Independently identify, justify and implement greedy strategies.

---

# 🧩 3. Fundamental Concepts — Understand Before Coding

## 3.1 What Is a Decision?

A decision means selecting one option from multiple available possibilities.

Imagine:

```text
You have ₹100.

Option A: Buy a book.

Option B: Buy headphones.

Option C: Buy a keyboard.
```

You must choose according to your objective.

Perhaps your objective is to maximise educational value.

Perhaps your objective is to maximise entertainment.

The best decision depends on the goal.

In algorithm design, this goal is called the objective function.

## 3.2 What Is a Constraint?

A constraint is a condition that a solution must satisfy.

Example:

```text
Available Money = ₹100
```

You cannot purchase items costing ₹150.

Therefore:

\[
TotalCost\leq100
\]

This is a constraint.

Other constraints might include:

- Maximum execution time.
- Maximum memory.
- Maximum number of selected activities.
- Limited storage capacity.
- Job deadlines.
- Network bandwidth.

## 3.3 What Is a Feasible Solution?

A feasible solution satisfies all constraints.

Suppose:

\[
Budget=100
\]

Purchases:

```text
A = 30

B = 40

C = 50
```

Selecting A and B costs:

\[
30+40=70
\]

This is feasible.

Selecting all three costs:

\[
30+40+50=120
\]

This is not feasible.

## 3.4 What Is an Optimal Solution?

An optimal solution is the best feasible solution according to the objective.

If the objective is maximising value, the optimal solution has the highest possible value.

If the objective is minimising cost, the optimal solution has the lowest possible cost.

**Feasible means valid. Optimal means best among valid solutions.**

---

# ⚡ 4. How a Greedy Algorithm Thinks

Let's understand the general working process.

A greedy algorithm usually follows these steps:

1. Identify available candidates.
2. Define a selection rule.
3. Choose the best candidate according to that rule.
4. Check whether the choice is feasible.
5. Accept or reject the candidate.
6. Update the remaining problem.
7. Repeat until the solution is complete.

General pseudocode:

```text
GREEDY(candidates):

    solution = empty

    while candidates remain:

        candidate = select_best_candidate()

        remove candidate from candidates

        if candidate keeps solution feasible:

            add candidate to solution

    return solution
```

Notice that the algorithm does not normally reconsider earlier decisions.

That is what makes greedy methods attractive.

They can be simpler and faster than exploring every possible combination.

But the selection rule must be justified.

---

# 🧠 5. Greedy Versus Brute Force

Suppose you have:

```text
Items:

A, B, C, D
```

You want to choose the best combination.

A brute-force algorithm may examine every subset.

For \(n\) items, the number of subsets is:

\[
2^n
\]

For example:

\[
n=4
\]

Number of subsets:

\[
2^4=16
\]

For larger inputs, exhaustive exploration becomes expensive.

A greedy algorithm may sort the candidates and process them in a single pass.

For example:

\[
O(n\log n)
\]

However, the faster algorithm is useful only if it produces the correct answer for the problem.

A greedy algorithm is not a universal replacement for brute force or Dynamic Programming.

---

# 📐 6. Greedy-Choice Property

This is one of the most important concepts in the module.

A problem has the Greedy-Choice Property when there exists an optimal solution that begins with the greedy algorithm's selected choice.

In simple words:

**Making the greedy choice first does not destroy the possibility of obtaining an optimal final solution.**

Suppose the best first choice is G.

If there is an optimal solution containing G, then choosing G is safe.

The remaining problem can then be solved optimally.

This property is essential for greedy correctness.

## 6.1 Example — Activity Selection

Suppose:

```text
A: [1, 4)

B: [2, 5)

C: [4, 6)

D: [6, 8)
```

The earliest-finishing activity is A.

Selecting A leaves activities beginning at or after 4 available.

There is an optimal schedule containing A.

Therefore, choosing A is safe.

## 6.2 Why Is This Important?

Without the Greedy-Choice Property, a locally attractive decision may eliminate the globally optimal solution.

The Coin Change example later in this module demonstrates this failure.

---

# 🧠 7. Optimal Substructure

Optimal Substructure means that an optimal solution can be constructed using optimal solutions to smaller subproblems.

Consider an optimisation problem.

Suppose we make a valid first decision.

The remaining problem becomes smaller.

If the original optimal solution requires an optimal solution to the remaining subproblem, the problem has an optimal-substructure relationship.

This property is important in:

- Greedy Algorithms.
- Dynamic Programming.

But remember:

**Optimal Substructure alone does not prove that greedy selection is valid.**

A problem may have optimal substructure and still require Dynamic Programming.

---

# 🔍 8. Exchange Argument — Proving Greedy Correctness

An Exchange Argument is a mathematical technique used to prove that a greedy choice is safe.

Imagine an optimal solution contains a choice X.

Our greedy algorithm chooses G.

If we can replace X with G without making the solution worse or violating constraints, then the greedy choice is safe.

General idea:

1. Assume an optimal solution exists.
2. Compare its first decision with the greedy decision.
3. Show that replacing its decision with the greedy decision preserves feasibility.
4. Show that the replacement does not worsen the objective.
5. Conclude that an optimal solution exists containing the greedy choice.
6. Apply the same reasoning to the remaining problem.

This is a powerful proof technique.

We will apply it to Activity Selection, Minimum Spanning Trees and other greedy algorithms.

---

# 📅 9. Activity Selection Problem

Suppose you have multiple activities.

Each activity has:

- Starting time.
- Finishing time.

You can perform only one activity at a time.

Your objective is to select the maximum number of non-overlapping activities.

Example:

```text
A: [1, 4)

B: [2, 5)

C: [4, 7)

D: [6, 9)

E: [8, 10)
```

## 9.1 Greedy Strategy

Choose the activity that finishes earliest.

Why?

Because finishing early leaves more time for the remaining activities.

## 9.2 Algorithm

1. Sort activities by finishing time.
2. Select the first activity.
3. Store its finishing time.
4. Examine the remaining activities.
5. Select an activity if its starting time is at least the last selected finishing time.
6. Update the finishing time.
7. Continue.

This example uses half-open intervals, so activities can meet at a boundary without overlapping.

## 9.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

struct Activity {

    int start;
    int finish;
};

int activitySelection(
    vector<Activity>& activities
) {

    sort(
        activities.begin(),
        activities.end(),
        [](const Activity& a, const Activity& b) {

            return a.finish < b.finish;
        }
    );

    int count = 0;

    int lastFinish = 0;

    bool selected = false;

    for (const auto& activity : activities) {

        if (!selected || activity.start >= lastFinish) {

            count++;

            lastFinish = activity.finish;

            selected = true;
        }
    }

    return count;
}

int main() {

    vector<Activity> activities = {
        {1, 4},
        {2, 5},
        {4, 7},
        {6, 9},
        {8, 10}
    };

    cout << activitySelection(activities);

    return 0;
}
```

Output:

```text
3
```

## 9.4 Complexity

Sorting:

\[
O(n\log n)
\]

Selection:

\[
O(n)
\]

Total:

\[
\boxed{O(n\log n)}
\]

---

# 💰 10. Fractional Knapsack Problem

Imagine you have a bag.

Its maximum capacity is:

\[
W=50
\]

You have three items.

| Item | Weight | Value |
|---|---:|---:|
| A | 10 | 60 |
| B | 20 | 100 |
| C | 30 | 120 |

You can take fractions of items.

Your objective is to maximise total value without exceeding the capacity.

## 10.1 Value-to-Weight Ratio

Calculate:

\[
Ratio=\frac{Value}{Weight}
\]

For A:

\[
\frac{60}{10}=6
\]

For B:

\[
\frac{100}{20}=5
\]

For C:

\[
\frac{120}{30}=4
\]

The ratios are:

| Item | Ratio |
|---|---:|
| A | 6 |
| B | 5 |
| C | 4 |

The greedy strategy selects the highest ratio first.

## 10.2 Step-by-Step Dry Run

Capacity:

\[
50
\]

Select A:

```text
Weight used = 10

Value = 60

Remaining capacity = 40
```

Select B:

```text
Weight used = 20

Value = 100

Remaining capacity = 20
```

Only 20 units of capacity remain.

Item C weighs 30.

Take:

\[
\frac{20}{30}
\]

of item C.

Its contribution is:

\[
120\times\frac{20}{30}=80
\]

Total value:

\[
60+100+80
\]

\[
\boxed{240}
\]

## 10.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

struct Item {

    double weight;

    double value;
};

double fractionalKnapsack(
    double capacity,
    vector<Item>& items
) {

    sort(
        items.begin(),
        items.end(),
        [](const Item& a, const Item& b) {

            return a.value / a.weight
                 > b.value / b.weight;
        }
    );

    double totalValue = 0.0;

    for (const auto& item : items) {

        if (capacity <= 0) {
            break;
        }

        if (item.weight <= capacity) {

            capacity -= item.weight;

            totalValue += item.value;

        } else {

            totalValue +=
                item.value * (capacity / item.weight);

            capacity = 0;
        }
    }

    return totalValue;
}

int main() {

    vector<Item> items = {
        {10, 60},
        {20, 100},
        {30, 120}
    };

    cout << fractionalKnapsack(50, items);

    return 0;
}
```

Output:

```text
240
```

## 10.4 Complexity

Sorting:

\[
O(n\log n)
\]

Selection:

\[
O(n)
\]

Total:

\[
\boxed{O(n\log n)}
\]

## 10.5 Why Does Greedy Work Here?

Because fractions are allowed.

If an item has a higher value-to-weight ratio, selecting some of it gives more value per unit of capacity than selecting an item with a lower ratio.

The exchange argument can show that replacing lower-density material with higher-density material cannot decrease the total value.

This proof depends on divisibility.

---

# ⚠️ 11. Fractional Knapsack Versus 0/1 Knapsack

This distinction is extremely important.

| Property | Fractional Knapsack | 0/1 Knapsack |
|---|---|---|
| Can take part of an item | Yes | No |
| Can split an item | Yes | No |
| Ratio-based greedy | Optimal | Not always optimal |
| Standard approach | Greedy | Dynamic Programming |
| Main decision | How much to take | Take or skip |

Consider:

```text
Capacity = 50

Item A: Weight 10, Value 60

Item B: Weight 20, Value 100

Item C: Weight 30, Value 120
```

For Fractional Knapsack:

\[
240
\]

For 0/1 Knapsack:

The best combination is B and C.

\[
100+120=220
\]

You cannot take only part of C.

Therefore, the same greedy strategy does not solve both problems.

---

# 🪙 12. Coin Change and Greedy Failure

Imagine you have coins:

```text
1, 3, 4
```

You need to make:

\[
6
\]

The greedy strategy selects the largest coin that does not exceed the remaining amount.

First:

\[
6-4=2
\]

Then:

\[
2-1=1
\]

Then:

\[
1-1=0
\]

Coins selected:

```text
4 + 1 + 1
```

Total coins:

\[
3
\]

But another solution exists:

```text
3 + 3
```

Total coins:

\[
2
\]

Therefore, greedy fails.

## 12.1 Why Does It Fail?

The locally largest coin does not necessarily produce the globally smallest number of coins.

The choice of 4 leaves an awkward remainder.

Choosing 3 first produces a better overall result.

## 12.2 Important Lesson

Do not assume:

- Largest is always best.
- Smallest is always best.
- Highest ratio is always best.
- Earliest is always best.

A greedy rule must be supported by a correctness argument.

For arbitrary coin denominations, Dynamic Programming can solve the minimum-coin problem.

---

# 📋 13. Job Sequencing with Deadlines

Imagine a company has jobs.

Each job:

- Requires one unit of time.
- Has a deadline.
- Provides a profit.

Only one job can execute in each time slot.

Your objective is to maximise total profit.

Example:

| Job | Deadline | Profit |
|---|---:|---:|
| A | 2 | 100 |
| B | 1 | 50 |
| C | 2 | 10 |
| D | 1 | 20 |

## 13.1 Greedy Strategy

1. Sort jobs by descending profit.
2. Consider the most profitable job first.
3. Place it in the latest free slot not exceeding its deadline.
4. Continue until all jobs have been considered.

Why use the latest available slot?

Because earlier slots should remain available for jobs with tighter deadlines.

## 13.2 Basic C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

struct Job {

    char id;

    int deadline;

    int profit;
};

int main() {

    vector<Job> jobs = {
        {'A', 2, 100},
        {'B', 1, 50},
        {'C', 2, 10},
        {'D', 1, 20}
    };

    sort(
        jobs.begin(),
        jobs.end(),
        [](const Job& a, const Job& b) {

            return a.profit > b.profit;
        }
    );

    int maxDeadline = 0;

    for (const auto& job : jobs) {

        maxDeadline = max(
            maxDeadline,
            job.deadline
        );
    }

    vector<int> slots(maxDeadline + 1, -1);

    int totalProfit = 0;

    for (const auto& job : jobs) {

        for (int slot = job.deadline; slot >= 1; slot--) {

            if (slots[slot] == -1) {

                slots[slot] = job.id;

                totalProfit += job.profit;

                break;
            }
        }
    }

    cout << "Maximum Profit: " << totalProfit << '\n';

    for (int i = 1; i <= maxDeadline; i++) {

        if (slots[i] != -1) {

            cout << "Slot " << i
                 << ": Job " << slots[i]
                 << '\n';
        }
    }

    return 0;
}
```

Output:

```text
Maximum Profit: 150

Slot 1: Job B

Slot 2: Job A
```

This implementation assumes unit-time jobs and integer deadlines.

## 13.3 Complexity

Sorting:

\[
O(n\log n)
\]

Slot search:

\[
O(nD)
\]

where \(D\) is the maximum deadline.

A Disjoint Set Union structure can improve slot-allocation efficiency when deadlines are large and the standard problem assumptions apply.

---

# 🌳 14. Minimum Spanning Tree — Greedy Graph Optimisation

Now let's connect greedy algorithms with Graph Theory.

Imagine several cities.

You want to connect all cities using roads.

Each possible road has a construction cost.

Your objective is to connect every city while minimising the total cost.

This is the Minimum Spanning Tree problem.

## 14.1 What Is a Spanning Tree?

A spanning tree:

- Connects every vertex.
- Contains no cycles.
- Contains exactly \(V-1\) edges for a connected graph.

## 14.2 What Is a Minimum Spanning Tree?

An MST is a spanning tree with minimum total edge weight.

Example:

```text
A ----- 2 ----- B

A ----- 5 ----- C

B ----- 3 ----- C
```

Choosing edges with weights 2 and 3 connects all three vertices.

Total:

\[
2+3=5
\]

## 14.3 Kruskal's Algorithm

Kruskal's Algorithm:

1. Sort all edges by increasing weight.
2. Select the smallest edge.
3. Check whether adding it creates a cycle.
4. If it does not create a cycle, accept it.
5. Continue until \(V-1\) edges are selected.

A Disjoint Set Union structure efficiently checks connectivity.

## 14.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

struct DSU {

    vector<int> parent;

    vector<int> size;

    DSU(int n) {

        parent.resize(n);

        size.assign(n, 1);

        for (int i = 0; i < n; i++) {
            parent[i] = i;
        }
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

        if (size[a] < size[b]) {
            swap(a, b);
        }

        parent[b] = a;

        size[a] += size[b];

        return true;
    }
};

struct Edge {

    int u;

    int v;

    int weight;
};

int main() {

    int n = 4;

    vector<Edge> edges = {
        {0, 1, 10},
        {0, 2, 6},
        {0, 3, 5},
        {1, 3, 15},
        {2, 3, 4}
    };

    sort(
        edges.begin(),
        edges.end(),
        [](const Edge& a, const Edge& b) {

            return a.weight < b.weight;
        }
    );

    DSU dsu(n);

    long long totalWeight = 0;

    int selectedEdges = 0;

    for (const auto& edge : edges) {

        if (dsu.unite(edge.u, edge.v)) {

            totalWeight += edge.weight;

            selectedEdges++;

            if (selectedEdges == n - 1) {
                break;
            }
        }
    }

    if (selectedEdges != n - 1) {

        cout << "Graph is disconnected\n";

    } else {

        cout << "MST Weight: "
             << totalWeight
             << '\n';
    }

    return 0;
}
```

Output:

```text
MST Weight: 19
```

## 14.5 Complexity

Sorting edges:

\[
O(E\log E)
\]

DSU operations are nearly constant amortised time.

Overall:

\[
\boxed{O(E\log E)}
\]

---

# 🌲 15. Prim's Algorithm

Prim's Algorithm also finds a Minimum Spanning Tree.

But instead of globally sorting all edges, it grows the tree from a starting vertex.

General process:

1. Start from any vertex.
2. Consider edges connecting the current tree to outside vertices.
3. Choose the minimum-weight eligible edge.
4. Add the new vertex.
5. Repeat until all vertices are included.

A Min Heap can efficiently select the next candidate edge.

For an adjacency-list implementation with a binary heap, a common complexity is:

\[
O((V+E)\log V)
\]

The exact bound depends on the graph representation and heap implementation.

**Kruskal grows a forest by selecting globally sorted edges.**

**Prim grows one connected tree by repeatedly choosing its cheapest outgoing edge.**

Both use greedy reasoning, but their implementations differ.

---

# 🗜️ 16. Huffman Coding — Greedy Compression

Imagine a text contains:

```text
AAAAABBBBCCDD
```

Some characters appear more frequently than others.

Wouldn't it be useful to assign shorter codes to frequent characters?

That's the idea behind Huffman Coding.

## 16.1 Fixed-Length Encoding

Suppose we have four characters:

```text
A, B, C, D
```

We might assign:

```text
A = 00

B = 01

C = 10

D = 11
```

Every character requires two bits.

But if A appears much more frequently, this may not be efficient.

## 16.2 Variable-Length Prefix Codes

Huffman Coding assigns shorter codes to more frequent characters and longer codes to less frequent characters.

A prefix code ensures that no character's code is a prefix of another character's code.

This makes decoding unambiguous.

## 16.3 Greedy Strategy

1. Create a node for every character.
2. Insert all nodes into a Min Heap.
3. Remove the two nodes with the smallest frequencies.
4. Combine them into a new node.
5. Insert the combined node back.
6. Repeat until one tree remains.

## 16.4 Example

Frequencies:

| Character | Frequency |
|---|---:|
| A | 5 |
| B | 9 |
| C | 12 |
| D | 13 |
| E | 16 |
| F | 45 |

Repeatedly combine the two smallest frequencies.

```text
5 + 9 = 14

12 + 13 = 25

14 + 16 = 30

25 + 30 = 55

45 + 55 = 100
```

The resulting binary tree provides the codes.

The exact left/right assignment may differ, but the weighted path length remains optimal.

## 16.5 Complexity

Using a Min Heap:

\[
O(n\log n)
\]

for building the tree.

Huffman Coding is an important example of a greedy algorithm with a mathematical optimality proof.

---

# ⚡ 17. Dijkstra's Shortest Path Algorithm

Dijkstra's Algorithm finds shortest paths from a source vertex in a graph with non-negative edge weights.

Imagine:

```text
A --4-- B

A --1-- C

C --2-- B

B --1-- D

C --5-- D
```

Starting from A, we want the shortest distance to every other vertex.

## 17.1 Greedy Strategy

At every step, select the unprocessed vertex with the smallest currently known distance.

Then relax its outgoing edges.

Relaxation means checking whether going through the current vertex provides a shorter route.

## 17.2 Important Restriction

Standard Dijkstra requires non-negative edge weights.

Negative edges can invalidate its greedy finalisation logic.

For graphs with negative edges, other algorithms such as Bellman-Ford may be appropriate.

## 17.3 Complexity

Using an adjacency list and a binary Min Heap:

\[
O((V+E)\log V)
\]

This is a major connection between greedy algorithms and graph optimisation.

---

# 🧠 18. Greedy Versus Dynamic Programming

This comparison is essential.

| Property | Greedy | Dynamic Programming |
|---|---|---|
| Decision style | Makes a locally optimal choice | Evaluates subproblem solutions |
| Reconsiders previous choices | Usually no | Considers alternative states |
| Main property | Greedy-choice property | Optimal substructure and overlapping subproblems in common DP formulations |
| Typical implementation | Sorting, scanning, Heap | Memoisation or Tabulation |
| Example | Fractional Knapsack | 0/1 Knapsack |
| Example | Activity Selection | Weighted Interval Scheduling |
| Example | Kruskal's Algorithm | Some shortest-path and optimisation DPs |

## 18.1 When Should You Consider Greedy?

Look for:

- A natural ordering.
- Repeated best-candidate selection.
- A clear feasibility rule.
- A possible exchange argument.
- A proof that the greedy choice is safe.

## 18.2 When Should You Consider Dynamic Programming?

Look for:

- Multiple competing choices.
- Smaller overlapping subproblems.
- A need to compare alternative decisions.
- A recurrence that captures optimal solutions.
- Situations where a greedy counterexample exists.

Never choose greedy only because its code looks shorter.

---

# 📈 19. Approximation Algorithms and Heuristics

Some optimisation problems are computationally difficult.

Finding an exact optimal solution may require enormous computational resources.

In these situations, approximate algorithms and heuristics become useful.

## 19.1 Exact Algorithm

An exact algorithm guarantees an optimal solution.

## 19.2 Approximation Algorithm

An approximation algorithm provides a solution with a mathematically bounded relationship to the optimum.

For a minimisation problem, an approximation ratio of \(\alpha\) generally means:

\[
SolutionCost\leq\alpha\times OptimalCost
\]

where:

\[
\alpha\geq1
\]

## 19.3 Heuristic

A heuristic uses a practical strategy to find a useful solution.

It may work well in practice but does not necessarily guarantee optimality or a formal approximation bound.

## 19.4 Example Applications

- Travelling Salesperson Problem.
- Scheduling.
- Resource allocation.
- Network design.
- Vehicle routing.
- Large-scale planning.

Greedy algorithms are sometimes used inside approximation algorithms.

---

# ⚙️ 20. Greedy Algorithms in Systems Engineering

Greedy techniques appear in many real computer systems.

## 20.1 CPU Scheduling

Operating systems must decide which process should receive CPU time.

Different scheduling algorithms use different objectives and policies.

Examples:

- Shortest Job First.
- Priority Scheduling.
- Earliest Deadline First.

Some policies have greedy decision characteristics.

## 20.2 Memory Allocation

A memory allocator must select suitable free memory blocks.

Common strategies include:

- First Fit.
- Best Fit.
- Worst Fit.

These strategies make different local allocation choices.

They have different performance and fragmentation trade-offs.

## 20.3 Network Routing

Network routing algorithms select paths according to metrics such as:

- Distance.
- Cost.
- Delay.
- Link weight.

Dijkstra's Algorithm is an important example of greedy shortest-path processing.

## 20.4 Data Compression

Huffman Coding constructs variable-length codes based on character frequencies.

It is a practical application of greedy optimisation.

## 20.5 Load Balancing

A scheduling system may assign new tasks to the currently least-loaded machine.

This is a greedy heuristic.

It may be effective, but it does not automatically guarantee globally optimal scheduling for every workload.

---

# 📊 21. Algorithm Selection Guide

| Problem | Suitable Technique |
|---|---|
| Maximum compatible activities | Greedy by finishing time |
| Fractional Knapsack | Greedy by value-to-weight ratio |
| 0/1 Knapsack | Dynamic Programming |
| Arbitrary Coin Change | Dynamic Programming in the general case |
| Standard Unit-Time Job Sequencing | Greedy by profit + slot allocation |
| Minimum Spanning Tree | Kruskal or Prim |
| Huffman Coding | Greedy + Min Heap |
| Non-negative shortest paths | Dijkstra |
| Weighted Interval Scheduling | Dynamic Programming + Binary Search |
| Repeated minimum selection | Priority Queue-based greedy |
| Some large optimisation problems | Approximation or heuristics |

---

# ⚠️ 22. Common Mistakes and Edge Cases

Always test:

1. Empty input.
2. Single candidate.
3. Duplicate candidates.
4. Equal weights.
5. Equal profits.
6. Equal deadlines.
7. Zero-valued items.
8. Zero-weight items where permitted.
9. Negative values.
10. Impossible constraints.
11. Disconnected graphs.
12. Graphs containing cycles.
13. Negative graph edges.
14. Large numerical values.
15. Integer overflow.
16. Priority Queue ordering.
17. Sorting comparator correctness.
18. Greedy counterexamples.
19. Invalid feasibility assumptions.
20. Cases where local and global optima differ.

### Mistake 1 — Assuming Greedy Always Works

It does not.

### Mistake 2 — Confusing Fractional and 0/1 Knapsack

The ratio-based greedy method is optimal for Fractional Knapsack, not general 0/1 Knapsack.

### Mistake 3 — Using Dijkstra with Negative Edges

Standard Dijkstra does not support arbitrary negative edge weights.

### Mistake 4 — Ignoring the Objective Function

A maximum-profit strategy is different from a minimum-cost strategy.

### Mistake 5 — Proving Only That a Choice Looks Reasonable

A convincing explanation is not always a mathematical proof.

Use an exchange argument, an appropriate greedy-choice proof or a counterexample.

---

# 💻 23. C++20 Engineering Standards

Use these practices:

1. Use descriptive variable names.
2. Define the objective function clearly.
3. Separate candidate selection from feasibility checking.
4. Use appropriate sorting comparators.
5. Use `long long` for large accumulated costs or profits.
6. Use `std::priority_queue` when repeated minimum or maximum selection is needed.
7. Use `std::vector` for dynamic collections.
8. Use Disjoint Set Union for connectivity-based selection.
9. Avoid integer overflow.
10. Check graph connectivity.
11. Handle empty inputs.
12. Verify algorithm assumptions.
13. Prove greedy correctness.
14. Test counterexamples.
15. Benchmark large inputs.

Useful C++ headers:

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <queue>
#include <numeric>
#include <limits>
#include <functional>
```

---

# 🐍 24. Python Reference Implementations

## Activity Selection

```python
def activity_selection(activities):

    activities.sort(key=lambda x: x[1])

    count = 0

    last_finish = None

    for start, finish in activities:

        if last_finish is None or start >= last_finish:

            count += 1

            last_finish = finish

    return count
```

## Fractional Knapsack

```python
def fractional_knapsack(capacity, items):

    items.sort(
        key=lambda item: item[1] / item[0],
        reverse=True
    )

    total_value = 0

    for weight, value in items:

        if capacity <= 0:
            break

        if weight <= capacity:

            capacity -= weight

            total_value += value

        else:

            total_value += value * capacity / weight

            capacity = 0

    return total_value
```

## Kruskal's Algorithm

```python
def kruskal(n, edges):

    parent = list(range(n))

    size = [1] * n

    def find(x):

        if parent[x] != x:

            parent[x] = find(parent[x])

        return parent[x]

    def unite(a, b):

        a = find(a)

        b = find(b)

        if a == b:
            return False

        if size[a] < size[b]:
            a, b = b, a

        parent[b] = a

        size[a] += size[b]

        return True

    edges.sort(key=lambda edge: edge[2])

    total = 0

    selected = 0

    for u, v, weight in edges:

        if unite(u, v):

            total += weight

            selected += 1

            if selected == n - 1:
                break

    if selected != n - 1:
        return None

    return total
```

---

# 🎓 25. Four Integrated Learning Perspectives

## 25.1 AKTU Examination Preparation

Prepare:

- Greedy algorithm definition.
- Greedy-choice property.
- Optimal substructure.
- Activity Selection.
- Fractional Knapsack.
- Job Sequencing.
- Kruskal's Algorithm.
- Prim's Algorithm.
- Huffman Coding.
- Dijkstra's Algorithm.
- Greedy versus Dynamic Programming.
- Time and space complexity.

Practise algorithm writing, diagrams, numerical examples, dry runs and correctness explanations.

## 25.2 GATE Preparation

Focus on:

- Greedy correctness.
- Exchange arguments.
- Optimality proofs.
- Activity Selection.
- Knapsack variations.
- Minimum Spanning Trees.
- Huffman Coding.
- Shortest-path algorithms.
- Priority Queue complexity.
- Graph connectivity.
- Counterexample construction.
- Greedy versus DP classification.

Practise MCQ, MSQ and NAT questions.

## 25.3 Industry and LeetCode Preparation

Practise:

- Assign Cookies.
- Jump Game.
- Jump Game II.
- Gas Station.
- Partition Labels.
- Non-overlapping Intervals.
- Minimum Number of Arrows to Burst Balloons.
- Fractional Knapsack variations.
- Job Sequencing.
- Minimum Spanning Tree.
- Huffman Coding.
- Task scheduling.
- Heap-based greedy problems.

Progress through Easy, Medium and Hard problems.

## 25.4 Systems Engineering and Open Source

Explore:

- Operating-system scheduling.
- Memory allocation.
- Network routing.
- Load balancing.
- Compression algorithms.
- Resource allocation.
- Task prioritisation.
- Storage management.
- Graph optimisation.
- Cloud infrastructure.

---

# 🧪 26. Five Assessment Levels

## A1 — Concept Test

Evaluate:

- Greedy definition.
- Optimisation.
- Local and global optimum.
- Greedy-choice property.
- Optimal substructure.
- Greedy limitations.
- Approximation algorithms.

## A2 — Mathematical Test

Evaluate:

- Objective functions.
- Constraints.
- Exchange arguments.
- Correctness proofs.
- Knapsack ratios.
- Graph edge selection.
- Scheduling conditions.
- Complexity derivations.

## A3 — Implementation Test

Evaluate:

- Activity Selection.
- Fractional Knapsack.
- Coin Change.
- Job Sequencing.
- Kruskal's Algorithm.
- Prim's Algorithm.
- Huffman Coding.
- Dijkstra's Algorithm.

## A4 — Problem-Solving Test

Evaluate:

- Unfamiliar greedy problems.
- Counterexample construction.
- Greedy versus DP decisions.
- Heap-based optimisation.
- Sorting-based greedy.
- Graph optimisation.
- Scheduling problems.

## A5 — Engineering Challenge

Evaluate:

- Correctness.
- Algorithm selection.
- Complexity.
- Memory usage.
- Performance.
- Code quality.
- Testing.
- Benchmarking.
- Technical documentation.

---

# 📊 27. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied greedy algorithms |
| L1 | Concepts Understood | Can explain greedy decisions |
| L2 | Implementation Completed | Can implement standard greedy algorithms |
| L3 | Standard Problems Solved | Can solve familiar optimisation problems |
| L4 | Unfamiliar Problems Solved | Can prove and adapt greedy strategies |
| L5 | Advanced Mastery Demonstrated | Can design and evaluate optimisation systems |

Documentation completion and learner mastery must be tracked independently.

---

# 🧩 28. Problem Bank and Practice Requirements

Target approximately 90 curated exercises.

| Category | Target |
|---|---:|
| Conceptual questions | 15 |
| Easy programming problems | 15 |
| Medium programming problems | 20 |
| Hard programming problems | 10 |
| GATE-style questions | 10 |
| AKTU-style questions | 15 |
| Independent thinking challenges | 5 |
| **Total** | **90** |

Every significant coding problem should include:

1. Problem identification.
2. Concept and pattern.
3. Problem statement.
4. Input and output.
5. Constraints.
6. Brute-force intuition.
7. Brute-force C++ implementation.
8. Complexity analysis.
9. Bottleneck identification.
10. Greedy or optimised approach.
11. Optimised C++ implementation.
12. Detailed dry run.
13. Correctness explanation.
14. Time and space complexity.
15. Edge cases.
16. Common mistakes.
17. Alternative approaches.
18. Related variations.
19. Independent challenge.

Problems should be curated, deduplicated and tagged.

---

# 🏗️ 29. Engineering Challenge — Build a Greedy Optimisation Engine

**Project Name:** GreedyCore — Resource Allocation and Optimisation Engine

## Objective

Build a C++20 application that implements and compares multiple greedy optimisation algorithms.

## Required Features

1. Activity Selection.
2. Fractional Knapsack.
3. Job Sequencing.
4. Minimum Spanning Tree using Kruskal.
5. Minimum Spanning Tree using Prim.
6. Huffman Coding.
7. Dijkstra's Algorithm.
8. Priority Queue-based selection.
9. Greedy scheduling.
10. Complexity comparison.
11. Input validation.
12. Counterexample testing.

## Advanced Features

1. Greedy versus Dynamic Programming comparison.
2. Custom scheduling strategies.
3. Resource allocation.
4. Approximation algorithm demonstrations.
5. Performance benchmarking.
6. Graph visualisation data export.
7. Huffman encoding and decoding.
8. Memory-allocation simulation.
9. Task-priority management.
10. Automated correctness testing.

## Engineering Questions

After completing the project, answer:

- Why does earliest finishing time work for Activity Selection?
- Why does Fractional Knapsack support ratio-based greedy selection?
- Why does 0/1 Knapsack require a different general strategy?
- Why can largest-first Coin Change fail?
- Why does Kruskal use Disjoint Set Union?
- Why does Prim use a Priority Queue?
- Why does Huffman Coding repeatedly combine the two smallest frequencies?
- Why does Dijkstra require non-negative edge weights?
- How can a greedy algorithm be proven correct?
- When should an approximate solution be preferred over an expensive exact solution?

The project should demonstrate mathematical reasoning, algorithm selection, implementation quality and practical optimisation skills.

---

# 📁 30. Suggested Repository Organisation

```text
18-greedy-algorithms-and-optimisation-strategies/
│
├── README.md
│
├── concepts/
│   ├── introduction-to-greedy-algorithms.md
│   ├── mathematical-foundations-of-optimisation.md
│   ├── greedy-design-fundamentals.md
│   ├── greedy-choice-and-optimal-substructure.md
│   ├── activity-selection.md
│   ├── fractional-knapsack.md
│   ├── coin-change-and-greedy-limitations.md
│   ├── job-sequencing.md
│   ├── minimum-spanning-tree.md
│   ├── huffman-coding.md
│   ├── heap-based-greedy.md
│   ├── dijkstra-algorithm.md
│   ├── advanced-greedy-techniques.md
│   ├── greedy-versus-dynamic-programming.md
│   ├── approximation-and-heuristics.md
│   ├── systems-engineering-applications.md
│   └── correctness-complexity-and-debugging.md
│
├── implementations/
│   ├── README.md
│   └── cpp/
│
├── practice/
│   ├── README.md
│   └── problem-solutions/
│
├── assessments/
│   ├── README.md
│   ├── A1-concept-test/
│   ├── A2-mathematical-test/
│   ├── A3-implementation-test/
│   ├── A4-problem-solving-test/
│   └── A5-engineering-challenge/
│
└── engineering-challenge/
    └── README.md
```

This is a suggested organisation, not a requirement to create every file immediately.

Create documentation as the corresponding concepts are taught.

---

# 🧠 31. Independent Learning Rules

Follow these rules throughout the module.

1. Understand the objective function.
2. Identify all constraints.
3. Understand feasible solutions.
4. Understand local and global optimality.
5. Learn greedy-choice property.
6. Understand optimal substructure.
7. Practise exchange arguments.
8. Learn Activity Selection.
9. Master Fractional Knapsack.
10. Understand why 0/1 Knapsack differs.
11. Practise Coin Change counterexamples.
12. Learn Job Sequencing.
13. Understand Minimum Spanning Trees.
14. Master Kruskal's Algorithm.
15. Understand Prim's Algorithm.
16. Learn Huffman Coding.
17. Understand Dijkstra's limitations.
18. Compare greedy with Dynamic Programming.
19. Learn approximation concepts.
20. Develop brute-force solutions first.
21. Prove greedy decisions.
22. Construct counterexamples.
23. Test boundary conditions.
24. Analyse worst-case complexity.
25. Solve unfamiliar optimisation problems independently.

---

# 🏁 32. Module Completion Criteria

You can consider Module 18 complete when you can independently demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain optimisation.
- [ ] Understand objective functions.
- [ ] Explain feasible solutions.
- [ ] Understand local and global optimum.
- [ ] Explain greedy algorithms.
- [ ] Understand greedy-choice property.
- [ ] Explain optimal substructure.
- [ ] Understand exchange arguments.
- [ ] Explain greedy limitations.
- [ ] Understand approximation algorithms.
- [ ] Distinguish greedy and Dynamic Programming.

## Programming Ability

- [ ] Implement Activity Selection.
- [ ] Implement Fractional Knapsack.
- [ ] Solve Coin Change variations.
- [ ] Implement Job Sequencing.
- [ ] Implement Kruskal.
- [ ] Implement Prim.
- [ ] Implement Huffman Coding.
- [ ] Implement Dijkstra.
- [ ] Use Priority Queues in greedy problems.
- [ ] Compare greedy and DP solutions.

## Algorithmic Understanding

- [ ] Identify greedy candidates.
- [ ] Derive objective functions.
- [ ] Check feasibility.
- [ ] Prove greedy correctness.
- [ ] Construct counterexamples.
- [ ] Analyse sorting costs.
- [ ] Analyse Heap operations.
- [ ] Understand graph greedy properties.
- [ ] Recognise when DP is required.
- [ ] Select appropriate optimisation techniques.

## Engineering Ability

- [ ] Write maintainable C++20 code.
- [ ] Use appropriate data structures.
- [ ] Handle large numerical values.
- [ ] Test counterexamples.
- [ ] Benchmark algorithms.
- [ ] Analyse memory usage.
- [ ] Complete GreedyCore.
- [ ] Demonstrate A1–A5 mastery.

---

# 🚀 33. Final Mission — Learn to Make Correct Decisions

The most important lesson of this module is not choosing the largest number or the cheapest item.

It is learning when a decision is mathematically safe.

A beginner chooses what looks best.

A programmer implements selection rules.

A computer scientist proves why a greedy decision works or constructs a counterexample when it fails.

An engineer applies optimisation techniques to scheduling, networking, memory allocation, compression and resource management.

Your mission is to develop all four levels.

Remember:

- Greedy Algorithms make locally optimal choices.
- Greedy-choice property explains when a local choice can lead to an optimal solution.
- Optimal substructure connects solutions to smaller problems.
- Exchange arguments help prove greedy correctness.
- Fractional Knapsack uses value density.
- Activity Selection uses earliest finishing time.
- Kruskal and Prim construct Minimum Spanning Trees.
- Huffman Coding builds efficient prefix codes.
- Dijkstra finds shortest paths with non-negative edge weights.
- Dynamic Programming is necessary when greedy choices cannot guarantee optimality.
- Approximation algorithms help tackle difficult optimisation problems.

**Never confuse a clever-looking decision with a proven optimal decision.** 🧠

**Understand the objective. Respect the constraints. Prove the strategy.** ⚡

**That's how algorithm engineers think.** 🚀

---

# 🎯 Module 18 Begins Here

**First Learning Chapter:**

## Chapter 01 — Introduction to Greedy Algorithms and Optimisation

Your first mission is to understand algorithms, optimisation, objectives, constraints, feasible solutions, local optima and global optima.

We'll begin with everyday decision-making examples and gradually develop the mathematical reasoning required to design correct greedy algorithms.
