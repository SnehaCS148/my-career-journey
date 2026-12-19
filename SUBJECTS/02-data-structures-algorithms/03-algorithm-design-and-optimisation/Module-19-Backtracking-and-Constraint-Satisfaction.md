# 📘 Module 19 — Backtracking & Constraint Satisfaction

> **Stage III — Algorithm Design & Optimisation** ⚙️  
> **Module Number:** 19  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand recursive search, decision-making, state-space trees, backtracking, constraint satisfaction, pruning and advanced combinatorial problem-solving.

---

# 🧠 1. Welcome to the World of Backtracking

Imagine you are standing inside a maze.

There are several paths in front of you.

You choose one path and start moving.

After some distance, you discover that the path leads nowhere.

What do you do?

You return to the previous intersection and try another path.

If that path also fails, you return again.

Eventually, you find the exit.

This process is the fundamental intuition behind Backtracking.

```text
                 START
                   |
              Intersection
              /          \
           Path A        Path B
             |              |
          Dead End       Intersection
                            /     \
                         Dead    EXIT
                         End
```

The computer performs a similar process when solving problems involving multiple possible choices.

It:

1. Makes a decision.
2. Explores the consequences.
3. Checks whether the current solution is valid.
4. Continues if the decision is promising.
5. Reverses the decision if the path fails.
6. Tries another possibility.

This is called **Backtracking**.

## 1.1 What Is Backtracking?

Backtracking is an algorithmic technique that explores possible solutions step by step and abandons a partial solution when it cannot lead to a valid or useful complete solution.

In simple words:

**Try a choice → Explore → Check → Undo if necessary → Try another choice.**

The most important idea is that we do not need to explore every possible path blindly.

We can reject invalid paths early.

## 1.2 What Is a Constraint?

A constraint is a condition that a solution must satisfy.

Imagine a Sudoku puzzle.

You cannot place the same digit twice in the same row.

That is a constraint.

In the N-Queens problem, two queens cannot attack each other.

That is also a constraint.

Examples:

| Problem | Constraint |
|---|---|
| Sudoku 🧩 | No repeated digit in a row, column or box |
| N-Queens ♟️ | No two queens attack each other |
| Maze 🏰 | Do not move through blocked cells |
| Graph Colouring 🎨 | Adjacent vertices cannot share a colour |
| Subset Sum 🔢 | Selected elements must satisfy a target sum |
| Word Search 🔤 | Form a word using valid neighbouring cells |

Backtracking is particularly useful when a problem requires finding arrangements that satisfy multiple constraints.

## 1.3 What Is Constraint Satisfaction?

A Constraint Satisfaction Problem (CSP) consists of:

1. Variables.
2. Domains of possible values.
3. Constraints restricting valid combinations.

Example:

Suppose three variables exist:

\[
X,Y,Z
\]

Each variable can take values:

\[
Domain=\{1,2,3\}
\]

Constraint:

\[
X\neq Y
\]

\[
Y\neq Z
\]

\[
X\neq Z
\]

We must assign values while satisfying every constraint.

One possible solution:

\[
X=1,\quad Y=2,\quad Z=3
\]

This is a constraint-satisfaction problem.

Backtracking is one of the main techniques used to solve such problems.

---

# 🎯 2. Complete Chapter Roadmap

This module contains 18 chapters.

## 📖 Chapter 01 — Introduction to Backtracking and Search Problems

**Objective:** Understand the basic philosophy of exploring possible solutions.

Topics:

1. Introduction to search problems.
2. Decision-making problems.
3. Possible choices.
4. Partial solutions.
5. Complete solutions.
6. Valid and invalid solutions.
7. Introduction to Backtracking.
8. Trial-and-error intuition.
9. Explore and undo.
10. Recursive search.
11. Brute-force search.
12. Backtracking versus brute force.
13. Applications.
14. Problem identification.
15. Search-space intuition.

**Conceptual milestone:** Explain why Backtracking explores possibilities and reverses decisions when a path becomes invalid.

## 📖 Chapter 02 — Mathematical Foundations of Combinatorial Search

**Objective:** Understand the mathematics behind exploring possible combinations.

Topics:

1. Sets and subsets.
2. Permutations.
3. Combinations.
4. Cartesian products.
5. Factorial notation.
6. Power sets.
7. Counting possibilities.
8. Decision sequences.
9. Branching factor.
10. Search-space size.
11. Combinatorial explosion.
12. Constraints and feasible solutions.
13. Mathematical modelling.
14. Complexity estimation.
15. Search-space analysis.

**Conceptual milestone:** Calculate the number of possible choices and understand why exhaustive search can become expensive.

## 📖 Chapter 03 — Recursion as the Foundation of Backtracking

**Objective:** Understand how recursion helps explore decision paths.

Topics:

1. Introduction to recursion.
2. Recursive functions.
3. Base conditions.
4. Recursive calls.
5. Call stack.
6. Decision levels.
7. Recursive state.
8. Recursive exploration.
9. Returning from recursive calls.
10. State restoration.
11. Recursion trees.
12. Recursion tracing.
13. C++20 implementation.
14. Complexity analysis.
15. Common mistakes.

**Conceptual milestone:** Trace a recursive decision process and explain how execution returns to previous choices.

## 📖 Chapter 04 — Backtracking Fundamentals and State-Space Trees

**Objective:** Understand the complete architecture of a backtracking algorithm.

Topics:

1. Backtracking framework.
2. State representation.
3. Decision levels.
4. Candidate choices.
5. State-space tree.
6. Nodes and branches.
7. Partial solutions.
8. Complete solutions.
9. Feasibility checking.
10. Goal conditions.
11. Recursive exploration.
12. Undo operations.
13. Search termination.
14. C++20 implementation.
15. Complexity analysis.

**Conceptual milestone:** Represent a backtracking problem using a state-space tree.

## 📖 Chapter 05 — Backtracking with Arrays and Subsets

**Objective:** Understand how to generate subsets using recursive decisions.

Topics:

1. Subset fundamentals.
2. Include-or-exclude decisions.
3. Binary decision trees.
4. Subset generation.
5. Empty subset.
6. Full subset.
7. Duplicate elements.
8. Unique subset generation.
9. Subset constraints.
10. Subset Sum introduction.
11. Recursive implementation.
12. Complexity analysis.

**Conceptual milestone:** Generate subsets and understand why an array of \(n\) elements has \(2^n\) possible subsets.

## 📖 Chapter 06 — Permutations and Combinations Using Backtracking

**Objective:** Generate different arrangements and selections.

Topics:

1. Permutation fundamentals.
2. Combination fundamentals.
3. Ordered versus unordered selection.
4. Recursive permutation generation.
5. Swapping-based backtracking.
6. Used-element tracking.
7. Duplicate handling.
8. Lexicographical ordering.
9. K-permutations.
10. Combination generation.
11. Combination Sum.
12. C++20 implementation.
13. Complexity analysis.

**Conceptual milestone:** Distinguish permutations from combinations and implement both using Backtracking.

## 📖 Chapter 07 — Constraint Checking and Pruning

**Objective:** Learn how to reject impossible paths early.

Topics:

1. Constraint definitions.
2. Feasibility checks.
3. Partial-solution validation.
4. Pruning.
5. Early termination.
6. Bound checking.
7. Constraint propagation introduction.
8. Search-space reduction.
9. Valid candidate generation.
10. Invalid branch elimination.
11. Backtracking invariants.
12. Complexity improvement.
13. Common pruning mistakes.

**Conceptual milestone:** Understand how checking constraints during search avoids exploring unnecessary branches.

## 📖 Chapter 08 — Maze Solving and Path-Finding Backtracking

**Objective:** Solve grid-based path problems.

Topics:

1. Grid representation.
2. Rows and columns.
3. Valid movements.
4. Blocked cells.
5. Start and destination.
6. Visited-state tracking.
7. Recursive movement.
8. Path construction.
9. Backtracking movement.
10. All-path enumeration.
11. Shortest-path limitations.
12. Cycle prevention.
13. C++20 implementation.
14. Complexity analysis.

**Conceptual milestone:** Implement a maze solver that explores valid paths without revisiting forbidden states.

## 📖 Chapter 09 — N-Queens Problem

**Objective:** Understand constraint-based placement problems.

Topics:

1. Chessboard representation.
2. Queen movement.
3. Row constraints.
4. Column constraints.
5. Diagonal constraints.
6. Safe-position checking.
7. Recursive placement.
8. Backtracking.
9. One-solution search.
10. All-solution search.
11. Optimised safety checking.
12. C++20 implementation.
13. Complexity analysis.

**Conceptual milestone:** Solve the N-Queens problem using recursive placement and constraint checking.

## 📖 Chapter 10 — Sudoku Solver and Constraint Satisfaction

**Objective:** Apply Backtracking to a multi-constraint puzzle.

Topics:

1. Sudoku rules.
2. Grid representation.
3. Empty-cell detection.
4. Row constraints.
5. Column constraints.
6. Box constraints.
7. Valid candidate generation.
8. Recursive assignment.
9. Constraint checking.
10. Backtracking.
11. Early pruning.
12. Minimum Remaining Values introduction.
13. C++20 implementation.
14. Complexity analysis.

**Conceptual milestone:** Implement a Sudoku solver that only places values satisfying all relevant constraints.

## 📖 Chapter 11 — Graph Colouring and Hamiltonian Problems

**Objective:** Understand graph-based combinatorial search.

Topics:

1. Graph colouring.
2. Colour assignment.
3. Adjacent-vertex constraints.
4. M-Colouring problem.
5. Safe colour checking.
6. Recursive graph colouring.
7. Hamiltonian path.
8. Hamiltonian cycle.
9. Visited vertices.
10. Recursive path construction.
11. Constraint checking.
12. C++20 implementation.
13. Complexity analysis.

**Conceptual milestone:** Apply Backtracking to graph colouring and Hamiltonian path/cycle problems.

## 📖 Chapter 12 — Subset Sum and Partition Problems

**Objective:** Solve problems involving constrained combinations of elements.

Topics:

1. Subset Sum.
2. Target-sum constraints.
3. Include-or-exclude decisions.
4. Positive and negative values.
5. Duplicate values.
6. Equal Sum Partition.
7. Combination Sum.
8. Pruning with positive values.
9. Recursive search.
10. Backtracking implementation.
11. Dynamic Programming connections.
12. Complexity analysis.

**Conceptual milestone:** Construct subsets that satisfy numerical constraints and understand when pruning is safe.

## 📖 Chapter 13 — Word Search and String Backtracking

**Objective:** Apply Backtracking to text and character-grid problems.

Topics:

1. Character grids.
2. String matching.
3. Neighbour exploration.
4. Visited cells.
5. Path-based string construction.
6. Recursive character matching.
7. Undoing visited states.
8. Word Search.
9. Word Search II introduction.
10. Trie integration.
11. Duplicate paths.
12. Complexity analysis.

**Conceptual milestone:** Solve word-search problems by combining recursive exploration with character constraints.

## 📖 Chapter 14 — Advanced Backtracking Techniques

**Objective:** Understand advanced search optimisations.

Topics:

1. Branch and Bound.
2. Lower bounds.
3. Upper bounds.
4. Best-known solution.
5. Bound-based pruning.
6. Search ordering.
7. Most Constrained Variable.
8. Minimum Remaining Values.
9. Degree heuristic.
10. Least Constraining Value.
11. Constraint propagation.
12. Symmetry breaking.
13. Memoisation connections.
14. Search-space optimisation.

**Conceptual milestone:** Reduce unnecessary search through intelligent variable selection, candidate ordering and mathematical bounds.

## 📖 Chapter 15 — Backtracking Versus Dynamic Programming and Other Search Methods

**Objective:** Understand when to use Backtracking and when to choose another algorithm.

Topics:

1. Backtracking versus brute force.
2. Backtracking versus Dynamic Programming.
3. Overlapping subproblems.
4. State caching.
5. Memoisation.
6. Branch and Bound.
7. Breadth-First Search.
8. Depth-First Search.
9. Greedy algorithms.
10. Constraint Satisfaction.
11. Search versus optimisation.
12. Algorithm selection.

**Conceptual milestone:** Choose an appropriate algorithmic strategy based on the problem's search space, constraints and objective.

## 📖 Chapter 16 — Backtracking in AI and Systems Engineering

**Objective:** Connect combinatorial search with real-world engineering.

Topics:

1. Artificial Intelligence search.
2. Constraint-solving systems.
3. Scheduling.
4. Resource allocation.
5. Configuration generation.
6. Dependency resolution.
7. Automated testing.
8. Puzzle-solving engines.
9. Planning systems.
10. Symbolic reasoning.
11. Configuration validation.
12. Engineering applications.

**Conceptual milestone:** Recognise Backtracking and constraint solving in practical software and intelligent systems.

## 📖 Chapter 17 — Correctness, Complexity and Debugging

**Objective:** Develop the ability to reason about recursive search algorithms.

Topics:

1. Recursive correctness.
2. State-space correctness.
3. Backtracking invariants.
4. Base-case correctness.
5. State restoration.
6. Completeness.
7. Soundness.
8. Branching factor.
9. Search-tree complexity.
10. Recursion-stack space.
11. Duplicate-state problems.
12. Infinite recursion.
13. Integer overflow.
14. Stress testing.
15. Differential testing.
16. Debugging recursive programs.

**Conceptual milestone:** Prove that a backtracking algorithm explores valid solutions correctly and restores state after each branch.

## 📖 Chapter 18 — Backtracking Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent combinatorial problem-solving.

Activities:

1. Recursive subset generation.
2. Permutation generation.
3. Combination generation.
4. Subset Sum.
5. Maze solving.
6. N-Queens.
7. Sudoku Solver.
8. Graph Colouring.
9. Hamiltonian Cycle.
10. Word Search.
11. Branch and Bound.
12. Constraint propagation.
13. Search optimisation.
14. Correctness proofs.
15. Complexity derivation.
16. AKTU-style questions.
17. GATE-style questions.
18. Coding interview problems.
19. Engineering challenge.

**Conceptual milestone:** Independently model, implement and optimise a constraint-based search problem.

---

# 🧩 3. Fundamental Concepts — Understand Before Coding

## 3.1 What Is a Search Space?

A search space is the collection of all possible choices or candidate solutions that an algorithm may explore.

Imagine you have three binary decisions.

Each decision has two possibilities:

```text id="1ysw9v"
Decision 1: Yes / No

Decision 2: Yes / No

Decision 3: Yes / No
```

Possible combinations:

```text id="8sg4oa"
YYY

YYN

YNY

YNN

NYY

NYN

NNY

NNN
```

Total possibilities:

\[
2^3=8
\]

The collection of these possibilities forms the search space.

## 3.2 What Is a Partial Solution?

A partial solution is an incomplete candidate that has not yet made every required decision.

Suppose we are generating subsets from:

```text id="k69dwu"
[1, 2, 3]
```

After deciding to include 1, our current partial solution is:

```text id="4r2lqh"
[1]
```

We still need to decide what to do with 2 and 3.

## 3.3 What Is a Complete Solution?

A complete solution has made all required decisions.

For the same example:

```text id="x2f6bm"
[1, 2, 3]
```

is one complete subset.

An empty subset is also a complete subset because every element has been considered and excluded.

## 3.4 What Is an Invalid State?

An invalid state violates at least one problem constraint.

For example, in a Sudoku puzzle, placing the same digit twice in a row creates an invalid state.

A backtracking algorithm should reject that state instead of continuing to explore it.

## 3.5 What Is Pruning?

Pruning means stopping exploration of a branch when we know it cannot lead to an acceptable solution.

Imagine:

```text id="abj21z"
                 START
                /     \
              A        B
             /          \
            C            D
           /              \
       Invalid           Invalid
```

Instead of exploring every possible continuation, we stop when the invalid condition becomes clear.

This reduces unnecessary work.

---

# 🧮 4. Mathematical Foundations of Search

Backtracking frequently deals with combinations and permutations.

Let's understand them.

## 4.1 Factorial

Factorial is represented by:

\[
n!
\]

It means multiplying all positive integers from 1 to \(n\).

Example:

\[
5!=5\times4\times3\times2\times1
\]

\[
\boxed{5!=120}
\]

Factorial is important when calculating the number of possible arrangements.

## 4.2 Permutations

A permutation is an arrangement where order matters.

Suppose we have:

```text id="s6uz2b"
A, B, C
```

Possible arrangements:

```text id="i8aqw8"
ABC

ACB

BAC

BCA

CAB

CBA
```

Total:

\[
3!=6
\]

For \(n\) distinct elements:

\[
\boxed{n!}
\]

## 4.3 Combinations

A combination is a selection where order does not matter.

Suppose we select two elements from:

```text id="z2mg2p"
A, B, C
```

Possible combinations:

```text id="hz7hr9"
AB

AC

BC
```

Total:

\[
\binom{3}{2}=3
\]

General formula:

\[
\boxed{
\binom{n}{r}
=
\frac{n!}{r!(n-r)!}
}
\]

## 4.4 Power Set

A power set is the collection of all subsets of a set.

For:

\[
S=\{1,2,3\}
\]

The power set is:

\[
\{
\varnothing,
\{1\},
\{2\},
\{3\},
\{1,2\},
\{1,3\},
\{2,3\},
\{1,2,3\}
\}
\]

Number of subsets:

\[
\boxed{2^n}
\]

This is why subset-generation algorithms often have exponential complexity.

---

# 🔁 5. Recursion — The Foundation of Backtracking

Before understanding Backtracking, you must understand Recursion.

Recursion means a function calls itself to solve a smaller version of a problem.

Imagine opening a set of nested boxes.

Inside one box is another box.

Inside that box is another box.

You continue until reaching the final box.

Then you return through the boxes in reverse order.

That's similar to recursion.

## 5.1 A Simple Recursive Function

```cpp id="w8j2cf"
#include <iostream>
using namespace std;

void countDown(int n) {

    if (n == 0) {

        cout << "Done!\n";

        return;
    }

    cout << n << '\n';

    countDown(n - 1);
}

int main() {

    countDown(3);

    return 0;
}
```

Output:

```text id="c6bt7j"
3
2
1
Done!
```

## 5.2 Understanding the Call Stack

Execution:

```text id="4z3dse"
countDown(3)
    |
countDown(2)
    |
countDown(1)
    |
countDown(0)
```

At zero, the base condition is reached.

The function returns to its caller.

Then each previous call finishes.

This returning process is essential to Backtracking.

## 5.3 Base Case

A base case tells recursion when to stop.

Without a valid stopping condition, recursive calls may continue indefinitely until the program runs out of stack space.

Example:

```cpp id="0ylh6v"
if (index == n) {
    return;
}
```

## 5.4 Recursive Case

A recursive case moves the problem closer to its stopping condition.

Example:

```cpp id="z2t7g3"
solve(index + 1);
```

In Backtracking, each recursive call often represents another decision.

---

# 🌳 6. State-Space Trees

A state-space tree represents the possible decisions of a search problem.

Suppose we want to generate every binary string of length 3.

At each position, choose:

```text id="2xxm43"
0 or 1
```

The decision tree:

```text id="2nhc7v"
                  ""
               /      \
              0        1
            /  \      /  \
           0    1    0    1
          / \  / \  / \  / \
         0  1 0  1 0  1 0  1
```

The complete results are:

```text id="uxl6a4"
000

001

010

011

100

101

110

111
```

There are:

\[
2^3=8
\]

possible strings.

Each level represents one decision.

Each node represents a state.

Each edge represents a choice.

## 6.1 General Backtracking Structure

```text id="f6rbl9"
BACKTRACK(state):

    if solution_is_complete:

        process_solution

        return

    for each candidate:

        if candidate_is_valid:

            make_choice

            BACKTRACK(updated_state)

            undo_choice
```

The final undo operation is extremely important.

Without it, decisions from one branch can incorrectly affect another branch.

---

# ⚡ 7. Backtracking Fundamentals in C++20

Let's generate all binary strings of length \(n\).

## 7.1 Implementation

```cpp id="f2ukwi"
#include <iostream>
#include <string>
using namespace std;

void generateBinary(
    int n,
    string& current
) {

    if (static_cast<int>(current.size()) == n) {

        cout << current << '\n';

        return;
    }

    current.push_back('0');

    generateBinary(n, current);

    current.pop_back();

    current.push_back('1');

    generateBinary(n, current);

    current.pop_back();
}

int main() {

    string current;

    generateBinary(3, current);

    return 0;
}
```

Output:

```text id="5i4j6n"
000
001
010
011
100
101
110
111
```

## 7.2 Understanding the Choice and Undo

Consider:

```cpp
current.push_back('0');

generateBinary(n, current);

current.pop_back();
```

What happens?

1. Add zero to the current string.
2. Explore all possibilities after choosing zero.
3. Remove zero when that branch finishes.

Then we explore the branch where the current position contains one.

This is Backtracking.

## 7.3 Complexity

Number of generated strings:

\[
2^n
\]

Each string has length \(n\).

If we print or copy every complete string, total output work is:

\[
O(n2^n)
\]

The recursive depth is:

\[
O(n)
\]

Auxiliary recursion space:

\[
O(n)
\]

The total output storage depends on whether results are printed immediately or stored in a collection.

---

# 🎯 8. Generating All Subsets

Now let's generate subsets of an array.

Input:

```text id="g1n1em"
[1, 2, 3]
```

Every element has two decisions:

- Include it.
- Exclude it.

Decision tree:

```text id="t7m63r"
                 []
               /    \
           Include   Exclude
             1          1
           /  \        /  \
          2    -      2    -
         / \         / \
        3   -       3   -
```

Final subsets:

```text id="i8qkl4"
[]

[1]

[2]

[3]

[1,2]

[1,3]

[2,3]

[1,2,3]
```

## 8.1 C++20 Implementation

```cpp id="v16b6d"
#include <iostream>
#include <vector>
using namespace std;

void generateSubsets(
    const vector<int>& arr,
    int index,
    vector<int>& current
) {

    if (index == static_cast<int>(arr.size())) {

        cout << "{ ";

        for (int x : current) {
            cout << x << " ";
        }

        cout << "}\n";

        return;
    }

    // Choice 1: Include the current element.

    current.push_back(arr[index]);

    generateSubsets(
        arr,
        index + 1,
        current
    );

    // Undo the inclusion.

    current.pop_back();

    // Choice 2: Exclude the current element.

    generateSubsets(
        arr,
        index + 1,
        current
    );
}

int main() {

    vector<int> arr = {1, 2, 3};

    vector<int> current;

    generateSubsets(
        arr,
        0,
        current
    );

    return 0;
}
```

## 8.2 Complexity

There are:

\[
2^n
\]

subsets.

Printing each subset can require up to \(O(n)\) work.

Total output work:

\[
\boxed{O(n2^n)}
\]

Auxiliary recursive space:

\[
O(n)
\]

---

# 🔢 9. Permutations Using Backtracking

A permutation is an arrangement of elements where order matters.

Input:

```text id="xphfcl"
[1, 2, 3]
```

Output:

```text id="cglz2x"
[1, 2, 3]

[1, 3, 2]

[2, 1, 3]

[2, 3, 1]

[3, 1, 2]

[3, 2, 1]
```

Total:

\[
3!=6
\]

## 9.1 Used-Array Method

Maintain an array that tells us whether an element has already been selected.

## 9.2 C++20 Implementation

```cpp id="m4x71k"
#include <iostream>
#include <vector>
using namespace std;

void generatePermutations(
    const vector<int>& arr,
    vector<bool>& used,
    vector<int>& current
) {

    if (current.size() == arr.size()) {

        for (int x : current) {
            cout << x << " ";
        }

        cout << '\n';

        return;
    }

    for (int i = 0; i < static_cast<int>(arr.size()); i++) {

        if (used[i]) {
            continue;
        }

        used[i] = true;

        current.push_back(arr[i]);

        generatePermutations(
            arr,
            used,
            current
        );

        current.pop_back();

        used[i] = false;
    }
}

int main() {

    vector<int> arr = {1, 2, 3};

    vector<bool> used(arr.size(), false);

    vector<int> current;

    generatePermutations(
        arr,
        used,
        current
    );

    return 0;
}
```

## 9.3 Complexity

For \(n\) distinct elements:

Number of permutations:

\[
n!
\]

Generating and printing each permutation requires \(O(n)\) work.

Total output work:

\[
\boxed{O(n\cdot n!)}
\]

Auxiliary recursion and state space:

\[
O(n)
\]

---

# 🧩 10. Combinations Using Backtracking

A combination is a selection where order does not matter.

Suppose:

```text id="7vl0j3"
Numbers:

1, 2, 3, 4
```

Choose two numbers.

Results:

```text id="8b7bj7"
[1,2]

[1,3]

[1,4]

[2,3]

[2,4]

[3,4]
```

Notice that:

```text id="6oyv99"
[1,2]
```

and:

```text id="btmsam"
[2,1]
```

are the same combination.

Therefore, we avoid generating both.

## 10.1 C++20 Implementation

```cpp id="7skm3f"
#include <iostream>
#include <vector>
using namespace std;

void combinations(
    int n,
    int k,
    int start,
    vector<int>& current
) {

    if (static_cast<int>(current.size()) == k) {

        for (int x : current) {
            cout << x << " ";
        }

        cout << '\n';

        return;
    }

    for (int i = start; i <= n; i++) {

        current.push_back(i);

        combinations(
            n,
            k,
            i + 1,
            current
        );

        current.pop_back();
    }
}

int main() {

    int n = 4;

    int k = 2;

    vector<int> current;

    combinations(n, k, 1, current);

    return 0;
}
```

## 10.2 Complexity

Number of combinations:

\[
\binom{n}{k}
\]

Generating each combination requires \(O(k)\) output work.

Total output work:

\[
O\left(k\binom{n}{k}\right)
\]

Auxiliary recursion space:

\[
O(k)
\]

---

# ✂️ 11. Pruning — Avoiding Useless Exploration

Imagine searching for a route in a maze.

You discover that a particular corridor is blocked.

Would you continue exploring the blocked corridor?

Obviously not. 😭

You stop immediately.

This is pruning.

## 11.1 What Is Pruning?

Pruning means eliminating a search branch when it cannot produce a valid or useful solution.

Consider Subset Sum.

Input:

```text id="3xmbfd"
[2, 3, 7, 8]

Target = 10
```

If all numbers are positive and your current sum exceeds 10, adding more numbers cannot bring the sum back to 10.

Therefore, you can stop exploring that branch.

Important: This pruning rule is valid under the positive-number assumption.

If negative numbers are allowed, a sum greater than the target may later decrease.

## 11.2 Pruning Example

```cpp id="nq3jrb"
#include <iostream>
#include <vector>
using namespace std;

void subsetSum(
    const vector<int>& arr,
    int index,
    int currentSum,
    int target
) {

    if (currentSum == target) {

        cout << "Target reached!\n";

        return;
    }

    if (index == static_cast<int>(arr.size())) {
        return;
    }

    // Valid only because all remaining values are positive.

    if (currentSum > target) {
        return;
    }

    // Include current element.

    subsetSum(
        arr,
        index + 1,
        currentSum + arr[index],
        target
    );

    // Exclude current element.

    subsetSum(
        arr,
        index + 1,
        currentSum,
        target
    );
}

int main() {

    vector<int> arr = {2, 3, 7, 8};

    subsetSum(
        arr,
        0,
        0,
        10
    );

    return 0;
}
```

This example detects a target sum but does not print the selected subset.

A production solution should also maintain the selected elements if the actual subset is required.

## 11.3 Why Is Pruning Useful?

Without pruning, an algorithm may explore enormous numbers of unnecessary states.

Pruning can substantially reduce practical runtime.

However, worst-case complexity may remain exponential.

---

# 🏰 12. Maze Solving Using Backtracking

Now let's solve a maze.

Suppose:

```text id="9mtpxd"
1 1 0 1

0 1 1 1

1 1 0 1

0 1 1 1
```

Interpretation:

- `1` means an open cell.
- `0` means a blocked cell.

Start:

\[
(0,0)
\]

Destination:

\[
(3,3)
\]

The objective is to find a valid path.

## 12.1 Basic Steps

1. Start at the initial cell.
2. Check whether the cell is inside the grid.
3. Check whether the cell is blocked.
4. Check whether the cell has already been visited.
5. Mark it visited.
6. Explore neighbouring cells.
7. If a route succeeds, return success.
8. Otherwise, undo the visit and return.

## 12.2 C++20 Implementation

```cpp id="8n0xcp"
#include <iostream>
#include <vector>
using namespace std;

bool solveMaze(
    const vector<vector<int>>& maze,
    int row,
    int col,
    vector<vector<int>>& visited
) {

    int n = static_cast<int>(maze.size());

    if (
        row < 0 ||
        col < 0 ||
        row >= n ||
        col >= n
    ) {
        return false;
    }

    if (
        maze[row][col] == 0 ||
        visited[row][col]
    ) {
        return false;
    }

    if (row == n - 1 && col == n - 1) {

        visited[row][col] = 1;

        return true;
    }

    visited[row][col] = 1;

    int dr[] = {-1, 1, 0, 0};

    int dc[] = {0, 0, -1, 1};

    for (int direction = 0; direction < 4; direction++) {

        int nextRow = row + dr[direction];

        int nextCol = col + dc[direction];

        if (
            solveMaze(
                maze,
                nextRow,
                nextCol,
                visited
            )
        ) {
            return true;
        }
    }

    visited[row][col] = 0;

    return false;
}

int main() {

    vector<vector<int>> maze = {
        {1, 1, 0, 1},
        {0, 1, 1, 1},
        {1, 1, 0, 1},
        {0, 1, 1, 1}
    };

    int n = static_cast<int>(maze.size());

    vector<vector<int>> visited(
        n,
        vector<int>(n, 0)
    );

    if (solveMaze(maze, 0, 0, visited)) {

        cout << "Path exists!\n";

    } else {

        cout << "No path exists!\n";
    }

    return 0;
}
```

This example finds one valid path.

It does not guarantee the shortest path.

For an unweighted grid, Breadth-First Search is generally appropriate when the shortest path is required.

## 12.3 Complexity

For a grid with \(R\) rows and \(C\) columns:

The number of cells is:

\[
R\times C
\]

With visited-state tracking, each cell is marked during a given search path and cannot be revisited in that path.

However, when searching for all simple paths, the number of possible paths can be exponential.

Therefore, there is no general \(O(RC)\) bound for enumerating every path.

---

# ♟️ 13. N-Queens Problem

The N-Queens problem asks us to place \(N\) queens on an \(N\times N\) chessboard so that no two queens attack each other.

A queen can move:

- Horizontally.
- Vertically.
- Diagonally.

Therefore, no two queens may share:

1. A row.
2. A column.
3. A diagonal.

## 13.1 Example: Four Queens

Board size:

\[
4\times4
\]

One valid arrangement:

```text id="qf2u8a"
. Q . .

. . . Q

Q . . .

. . Q .
```

Each row contains one queen.

No two queens share a column or diagonal.

## 13.2 Backtracking Strategy

1. Start with the first row.
2. Try each column.
3. Check whether placing a queen is safe.
4. Place the queen if valid.
5. Move to the next row.
6. If no position works, return to the previous row.
7. Remove the previous queen.
8. Try another column.

## 13.3 C++20 Implementation

```cpp id="1yaz8m"
#include <iostream>
#include <vector>
using namespace std;

bool isSafe(
    const vector<string>& board,
    int row,
    int col,
    int n
) {

    // Check the same column above.

    for (int i = 0; i < row; i++) {

        if (board[i][col] == 'Q') {
            return false;
        }
    }

    // Check upper-left diagonal.

    for (
        int i = row - 1, j = col - 1;
        i >= 0 && j >= 0;
        i--, j--
    ) {

        if (board[i][j] == 'Q') {
            return false;
        }
    }

    // Check upper-right diagonal.

    for (
        int i = row - 1, j = col + 1;
        i >= 0 && j < n;
        i--, j++
    ) {

        if (board[i][j] == 'Q') {
            return false;
        }
    }

    return true;
}

void solveNQueens(
    int row,
    int n,
    vector<string>& board,
    vector<vector<string>>& answers
) {

    if (row == n) {

        answers.push_back(board);

        return;
    }

    for (int col = 0; col < n; col++) {

        if (isSafe(board, row, col, n)) {

            board[row][col] = 'Q';

            solveNQueens(
                row + 1,
                n,
                board,
                answers
            );

            board[row][col] = '.';
        }
    }
}

int main() {

    int n = 4;

    vector<string> board(
        n,
        string(n, '.')
    );

    vector<vector<string>> answers;

    solveNQueens(
        0,
        n,
        board,
        answers
    );

    cout << "Solutions: "
         << answers.size()
         << '\n';

    for (const auto& solution : answers) {

        for (const string& row : solution) {

            cout << row << '\n';
        }

        cout << '\n';
    }

    return 0;
}
```

For \(N=4\), there are two distinct solutions.

## 13.4 Complexity

The basic row-by-row search considers at most approximately:

\[
N!
\]

column arrangements.

Each safety check in this implementation takes:

\[
O(N)
\]

Therefore, a simple upper-bound analysis is:

\[
O(N\cdot N!)
\]

This is an upper-bound estimate for the basic implementation, not an exact runtime formula.

---

# 🧩 14. Sudoku Solver

Sudoku is a classic Constraint Satisfaction Problem.

A standard Sudoku board contains:

\[
9\times9=81
\]

cells.

Each cell contains a number from 1 to 9 or is empty.

Rules:

1. Each row must contain digits 1–9 without repetition.
2. Each column must contain digits 1–9 without repetition.
3. Each \(3\times3\) box must contain digits 1–9 without repetition.

## 14.1 Backtracking Strategy

1. Find an empty cell.
2. Try digits from 1 to 9.
3. Check row validity.
4. Check column validity.
5. Check box validity.
6. Place a valid digit.
7. Recursively solve the remaining board.
8. If the branch fails, remove the digit.
9. Try another digit.

## 14.2 C++20 Implementation

```cpp id="a7d7jh"
#include <iostream>
#include <vector>
using namespace std;

using Board = vector<vector<int>>;

bool isValid(
    const Board& board,
    int row,
    int col,
    int value
) {

    for (int i = 0; i < 9; i++) {

        if (board[row][i] == value) {
            return false;
        }

        if (board[i][col] == value) {
            return false;
        }
    }

    int boxRow = (row / 3) * 3;

    int boxCol = (col / 3) * 3;

    for (int i = 0; i < 3; i++) {

        for (int j = 0; j < 3; j++) {

            if (
                board[boxRow + i][boxCol + j]
                == value
            ) {
                return false;
            }
        }
    }

    return true;
}

bool solveSudoku(Board& board) {

    for (int row = 0; row < 9; row++) {

        for (int col = 0; col < 9; col++) {

            if (board[row][col] == 0) {

                for (int value = 1; value <= 9; value++) {

                    if (
                        isValid(
                            board,
                            row,
                            col,
                            value
                        )
                    ) {

                        board[row][col] = value;

                        if (solveSudoku(board)) {
                            return true;
                        }

                        board[row][col] = 0;
                    }
                }

                return false;
            }
        }
    }

    return true;
}

int main() {

    Board board = {
        {5, 3, 0, 0, 7, 0, 0, 0, 0},
        {6, 0, 0, 1, 9, 5, 0, 0, 0},
        {0, 9, 8, 0, 0, 0, 0, 6, 0},
        {8, 0, 0, 0, 6, 0, 0, 0, 3},
        {4, 0, 0, 8, 0, 3, 0, 0, 1},
        {7, 0, 0, 0, 2, 0, 0, 0, 6},
        {0, 6, 0, 0, 0, 0, 2, 8, 0},
        {0, 0, 0, 4, 1, 9, 0, 0, 5},
        {0, 0, 0, 0, 8, 0, 0, 7, 9}
    };

    if (solveSudoku(board)) {

        for (const auto& row : board) {

            for (int value : row) {

                cout << value << " ";
            }

            cout << '\n';
        }

    } else {

        cout << "No solution exists.\n";
    }

    return 0;
}
```

This implementation finds one solution if one exists.

It does not check whether multiple solutions exist.

## 14.3 Complexity

A very loose upper bound considers up to nine choices for each of 81 cells:

\[
O(9^{81})
\]

Actual runtime is substantially reduced by Sudoku constraints and pruning.

Advanced solvers improve efficiency using techniques such as Minimum Remaining Values and constraint propagation.

---

# 🎨 15. Graph Colouring

Graph Colouring assigns colours to vertices such that adjacent vertices have different colours.

Imagine:

```text id="d0u8s3"
A ----- B

|       |

C ----- D
```

If A and B are connected, they cannot share a colour.

If B and D are connected, they cannot share a colour.

The objective may be to determine whether the graph can be coloured using at most \(M\) colours.

## 15.1 Backtracking Strategy

1. Select a vertex.
2. Try an available colour.
3. Check whether adjacent vertices already use that colour.
4. Assign the colour if valid.
5. Move to the next vertex.
6. Backtrack if no colour works.

## 15.2 C++20 Implementation

```cpp id="d1w1s3"
#include <iostream>
#include <vector>
using namespace std;

bool isSafe(
    int vertex,
    int color,
    const vector<vector<int>>& graph,
    const vector<int>& colors
) {

    int n = static_cast<int>(graph.size());

    for (int neighbor = 0; neighbor < n; neighbor++) {

        if (
            graph[vertex][neighbor] &&
            colors[neighbor] == color
        ) {
            return false;
        }
    }

    return true;
}

bool colorGraph(
    int vertex,
    int m,
    const vector<vector<int>>& graph,
    vector<int>& colors
) {

    int n = static_cast<int>(graph.size());

    if (vertex == n) {
        return true;
    }

    for (int color = 1; color <= m; color++) {

        if (
            isSafe(
                vertex,
                color,
                graph,
                colors
            )
        ) {

            colors[vertex] = color;

            if (
                colorGraph(
                    vertex + 1,
                    m,
                    graph,
                    colors
                )
            ) {
                return true;
            }

            colors[vertex] = 0;
        }
    }

    return false;
}

int main() {

    vector<vector<int>> graph = {
        {0, 1, 1, 1},
        {1, 0, 1, 0},
        {1, 1, 0, 1},
        {1, 0, 1, 0}
    };

    int m = 3;

    vector<int> colors(graph.size(), 0);

    if (
        colorGraph(
            0,
            m,
            graph,
            colors
        )
    ) {

        cout << "Valid coloring:\n";

        for (int color : colors) {
            cout << color << " ";
        }

    } else {

        cout << "Coloring not possible.";
    }

    return 0;
}
```

## 15.3 Complexity

For \(V\) vertices and \(M\) colours:

A basic search has at most:

\[
M^V
\]

possible assignments.

The adjacency checking in this implementation can take:

\[
O(V)
\]

per candidate assignment.

A simple upper bound is:

\[
O(V\cdot M^V)
\]

---

# 🔢 16. Subset Sum Problem

Suppose:

```text id="r6g6ba"
Array:

[2, 3, 7, 8]

Target:

10
```

We need to determine whether some subset adds up to 10.

One solution is:

```text id="4x4x9"
2 + 8 = 10
```

Another solution is:

```text id="3a8u1e"
3 + 7 = 10
```

## 16.1 Backtracking Decisions

For every element:

- Include it.
- Exclude it.

The algorithm explores these possibilities until it finds a valid subset.

## 16.2 C++20 Implementation

```cpp id="9zx73q"
#include <iostream>
#include <vector>
using namespace std;

bool subsetSum(
    const vector<int>& arr,
    int index,
    int currentSum,
    int target,
    vector<int>& selected
) {

    if (currentSum == target) {
        return true;
    }

    if (index == static_cast<int>(arr.size())) {
        return false;
    }

    // Include current element.

    selected.push_back(arr[index]);

    if (
        subsetSum(
            arr,
            index + 1,
            currentSum + arr[index],
            target,
            selected
        )
    ) {
        return true;
    }

    selected.pop_back();

    // Exclude current element.

    return subsetSum(
        arr,
        index + 1,
        currentSum,
        target,
        selected
    );
}

int main() {

    vector<int> arr = {2, 3, 7, 8};

    vector<int> selected;

    int target = 10;

    if (
        subsetSum(
            arr,
            0,
            0,
            target,
            selected
        )
    ) {

        cout << "Subset found: ";

        for (int x : selected) {
            cout << x << " ";
        }

    } else {

        cout << "No subset found.";
    }

    return 0;
}
```

This implementation finds one solution if one exists.

It does not use sum-based pruning, so it also works with negative values.

## 16.3 Complexity

Each element has two choices.

Therefore:

\[
O(2^n)
\]

Time complexity in the worst case.

Auxiliary recursion and selected-element storage:

\[
O(n)
\]

For integer targets and suitable constraints, Dynamic Programming may provide a more efficient approach.

---

# 🔤 17. Word Search Using Backtracking

Imagine a grid of letters:

```text id="e8g7d2"
A B C E

S F C S

A D E E
```

You need to find the word:

```text id="x4r6c1"
ABCCED
```

You can move between neighbouring cells according to the problem's rules.

A cell cannot be reused within the same word path.

## 17.1 Backtracking Strategy

1. Find a cell matching the first character.
2. Mark it visited.
3. Search neighbouring cells for the next character.
4. Continue until the word is complete.
5. If a path fails, restore the cell's original state.
6. Try another neighbour or starting cell.

## 17.2 C++20 Implementation

```cpp id="f4e2c1"
#include <iostream>
#include <vector>
#include <string>
using namespace std;

bool dfs(
    vector<vector<char>>& board,
    const string& word,
    int row,
    int col,
    int index
) {

    int rows = static_cast<int>(board.size());

    int cols = static_cast<int>(board[0].size());

    if (
        row < 0 ||
        col < 0 ||
        row >= rows ||
        col >= cols
    ) {
        return false;
    }

    if (board[row][col] != word[index]) {
        return false;
    }

    if (index == static_cast<int>(word.size()) - 1) {
        return true;
    }

    char original = board[row][col];

    board[row][col] = '#';

    int dr[] = {-1, 1, 0, 0};

    int dc[] = {0, 0, -1, 1};

    for (int d = 0; d < 4; d++) {

        if (
            dfs(
                board,
                word,
                row + dr[d],
                col + dc[d],
                index + 1
            )
        ) {

            board[row][col] = original;

            return true;
        }
    }

    board[row][col] = original;

    return false;
}

bool exist(
    vector<vector<char>>& board,
    const string& word
) {

    if (word.empty()) {
        return true;
    }

    if (board.empty() || board[0].empty()) {
        return false;
    }

    int rows = static_cast<int>(board.size());

    int cols = static_cast<int>(board[0].size());

    for (int i = 0; i < rows; i++) {

        for (int j = 0; j < cols; j++) {

            if (
                dfs(
                    board,
                    word,
                    i,
                    j,
                    0
                )
            ) {
                return true;
            }
        }
    }

    return false;
}

int main() {

    vector<vector<char>> board = {
        {'A', 'B', 'C', 'E'},
        {'S', 'F', 'C', 'S'},
        {'A', 'D', 'E', 'E'}
    };

    string word = "ABCCED";

    cout << boolalpha << exist(board, word);

    return 0;
}
```

Output:

```text id="x5a0n2"
true
```

The algorithm restores the board after exploring each path.

## 17.3 Complexity

For a word of length \(L\), a basic worst-case search bound is approximately:

\[
O(RC\cdot4\cdot3^{L-1})
\]

where:

- \(R\) is the number of rows.
- \(C\) is the number of columns.

The first step can have up to four directions.

Subsequent steps have at most three new directions because the previously visited cell cannot be reused.

---

# 🧠 18. Branch and Bound

Backtracking rejects invalid paths.

Branch and Bound goes further.

It uses bounds to reject branches that cannot improve the best solution found so far.

Imagine maximising profit.

You currently have a solution worth:

\[
100
\]

Another search branch has an upper bound of:

\[
80
\]

Even if you explore that branch completely, it cannot beat the current best solution.

Therefore, you can discard it.

## 18.1 Branch

Divide the problem into smaller decision branches.

## 18.2 Bound

Calculate a mathematical limit on the best possible result from a branch.

For a maximisation problem:

If:

\[
UpperBound\leqBestKnown
\]

the branch can be pruned.

For a minimisation problem:

If:

\[
LowerBound\geqBestKnown
\]

the branch can be pruned.

## 18.3 Backtracking Versus Branch and Bound

| Property | Backtracking | Branch and Bound |
|---|---|---|
| Main purpose | Find valid solutions | Optimise an objective |
| Pruning | Usually constraint-based | Bound-based and feasibility-based |
| Best-known solution | Optional | Central to optimisation |
| Typical applications | Sudoku, N-Queens | TSP, scheduling, integer optimisation |
| Search strategy | Often DFS | DFS, BFS or best-first approaches |

Branch and Bound is a broader optimisation search technique.

It can use Backtracking-style exploration, but it is not limited to recursive DFS.

---

# ⚙️ 19. Advanced Constraint-Solving Techniques

Backtracking can become extremely expensive when the search space is large.

Constraint-solving techniques help reduce unnecessary exploration.

## 19.1 Minimum Remaining Values

Choose the variable with the fewest currently valid values.

Why?

A variable with very few choices may reveal failure early.

This is sometimes called the most-constrained-variable heuristic.

## 19.2 Degree Heuristic

When multiple variables have the same number of available values, choose the variable connected to the largest number of unassigned variables.

This can expose conflicts earlier.

## 19.3 Least Constraining Value

When choosing a value for a variable, prefer the value that eliminates the fewest possibilities for other variables.

This preserves flexibility for future decisions.

## 19.4 Constraint Propagation

When a decision is made, use the consequences of that decision to reduce the possible values of other variables.

For example, in Sudoku, placing a digit in a row removes that digit from the remaining empty cells in the same row.

## 19.5 Symmetry Breaking

Some search problems contain solutions that are equivalent under symmetry.

We can impose additional rules to avoid exploring equivalent arrangements repeatedly.

This can substantially reduce redundant search.

---

# ⚖️ 20. Backtracking Versus Other Algorithms

| Technique | Main Idea | Typical Use |
|---|---|---|
| Brute Force | Explore all candidates | Small search spaces |
| Backtracking | Explore and reject invalid partial solutions | Constraint problems |
| Branch and Bound | Prune branches using objective bounds | Optimisation |
| Dynamic Programming | Reuse solutions to overlapping subproblems | Structured optimisation |
| Greedy | Make locally optimal choices | Problems with valid greedy properties |
| BFS | Explore by increasing path distance | Shortest paths in unweighted graphs |
| DFS | Explore graph paths deeply | Graph traversal and connectivity |

## 20.1 When Should You Use Backtracking?

Look for:

- Multiple possible choices.
- Constraints that can be checked incrementally.
- A need to enumerate valid solutions.
- A search space that can be reduced through pruning.
- Problems involving arrangements or assignments.

## 20.2 When Should You Consider Dynamic Programming?

Look for:

- Repeated subproblems.
- Reusable states.
- A manageable state representation.
- An optimal solution expressible through smaller subproblems.

Some problems can be solved using either Backtracking or Dynamic Programming.

For example, Subset Sum has both formulations.

The best choice depends on input constraints and the problem requirements.

---

# ⚠️ 21. Common Mistakes and Edge Cases

Always test:

1. Empty input.
2. Single-element input.
3. No valid solution.
4. Exactly one solution.
5. Multiple solutions.
6. Duplicate elements.
7. Negative numbers.
8. Zero values.
9. Large search spaces.
10. Invalid starting states.
11. Incorrect base conditions.
12. Missing recursive termination.
13. Forgotten state restoration.
14. Incorrect visited tracking.
15. Incorrect pruning.
16. Integer overflow.
17. Stack overflow.
18. Duplicate solution generation.
19. Incorrect grid boundaries.
20. Constraint-checking mistakes.

### Mistake 1 — Forgetting to Undo a Choice

This is one of the most common Backtracking bugs.

If you add an element to a vector before recursion, remove it afterward when returning to explore another branch.

### Mistake 2 — Incorrect Pruning

A branch should only be pruned when it is mathematically impossible to produce an acceptable result or when a valid optimisation bound proves it cannot improve the answer.

### Mistake 3 — Missing Base Cases

Every recursive search needs clear termination conditions.

### Mistake 4 — Confusing Finding One Solution with Finding All Solutions

Returning immediately after finding a solution is correct when only one solution is needed.

It is incorrect when every solution must be generated.

### Mistake 5 — Ignoring Duplicate Solutions

Sorting and skipping equivalent choices may be necessary when duplicate input values exist.

### Mistake 6 — Assuming Backtracking Is Always Fast

Worst-case complexity can be exponential or factorial.

Pruning improves practical performance but does not automatically change the worst-case complexity class.

---

# 💻 22. C++20 Engineering Standards

Use these practices:

1. Represent the search state clearly.
2. Define base cases before recursive calls.
3. Separate candidate generation from constraint checking.
4. Use `const` references for read-only inputs.
5. Restore mutable state correctly.
6. Use descriptive recursive parameter names.
7. Avoid unnecessary copying.
8. Validate grid boundaries.
9. Prevent duplicate solutions.
10. Document pruning assumptions.
11. Avoid invalid pruning rules.
12. Check recursion depth.
13. Use appropriate containers.
14. Analyse branching factor.
15. Test no-solution cases.
16. Use sanitizers when debugging memory and undefined behaviour.
17. Consider iterative alternatives when recursion depth is unsafe.

Useful headers:

```cpp
#include <iostream>
#include <vector>
#include <string>
#include <algorithm>
#include <array>
#include <unordered_set>
#include <unordered_map>
#include <functional>
```

---

# 🐍 23. Python Reference Implementations

## Generate Subsets

```python
def generate_subsets(arr):

    result = []

    current = []

    def backtrack(index):

        if index == len(arr):

            result.append(current.copy())

            return

        current.append(arr[index])

        backtrack(index + 1)

        current.pop()

        backtrack(index + 1)

    backtrack(0)

    return result
```

## Generate Permutations

```python
def generate_permutations(arr):

    result = []

    current = []

    used = [False] * len(arr)

    def backtrack():

        if len(current) == len(arr):

            result.append(current.copy())

            return

        for i in range(len(arr)):

            if used[i]:
                continue

            used[i] = True

            current.append(arr[i])

            backtrack()

            current.pop()

            used[i] = False

    backtrack()

    return result
```

## Combination Generation

```python
def combinations(n, k):

    result = []

    current = []

    def backtrack(start):

        if len(current) == k:

            result.append(current.copy())

            return

        for i in range(start, n + 1):

            current.append(i)

            backtrack(i + 1)

            current.pop()

    backtrack(1)

    return result
```

These implementations use the same decision-and-undo principle as the C++20 versions.

---

# 🎓 24. Four Integrated Learning Perspectives

## 24.1 AKTU Examination Preparation

Prepare:

- Backtracking definition.
- State-space tree.
- Recursive search.
- Subset generation.
- Permutation generation.
- N-Queens.
- Graph Colouring.
- Hamiltonian Cycle.
- Sudoku Solver.
- Branch and Bound.
- Time and space complexity.

Practise diagrams, recursive algorithms, dry runs and correctness explanations.

## 24.2 GATE Preparation

Focus on:

- Recursion trees.
- Combinatorial counting.
- Factorial complexity.
- Exponential complexity.
- State-space search.
- Constraint checking.
- Pruning.
- N-Queens.
- Graph Colouring.
- Hamiltonian Cycle.
- Branch and Bound.
- Backtracking versus Dynamic Programming.

Practise MCQ, MSQ and NAT questions.

## 24.3 Industry and LeetCode Preparation

Practise:

- Subsets.
- Subsets II.
- Permutations.
- Permutations II.
- Combinations.
- Combination Sum.
- Combination Sum II.
- Letter Combinations of a Phone Number.
- Generate Parentheses.
- Word Search.
- N-Queens.
- Sudoku Solver.
- Palindrome Partitioning.
- Restore IP Addresses.
- Rat in a Maze.

Progress through Easy, Medium and Hard problems.

## 24.4 Systems Engineering and Open Source

Explore:

- Constraint-solving engines.
- Configuration validation.
- Automated test generation.
- Scheduling systems.
- Dependency resolution.
- Search-based planning.
- Puzzle-solving software.
- AI search.
- Resource allocation.
- Graph configuration problems.

---

# 🧪 25. Five Assessment Levels

## A1 — Concept Test

Evaluate:

- Backtracking.
- Recursion.
- Search spaces.
- State-space trees.
- Constraints.
- Partial solutions.
- Pruning.
- Branch and Bound.

## A2 — Mathematical Test

Evaluate:

- Factorials.
- Permutations.
- Combinations.
- Power sets.
- Search-space size.
- Branching factors.
- Exponential complexity.
- Factorial complexity.
- Correctness reasoning.

## A3 — Implementation Test

Evaluate:

- Subset generation.
- Permutations.
- Combinations.
- Subset Sum.
- Maze solving.
- N-Queens.
- Sudoku.
- Graph Colouring.
- Word Search.

## A4 — Problem-Solving Test

Evaluate:

- Unfamiliar constraint problems.
- Search-space modelling.
- Pruning strategies.
- Duplicate elimination.
- Recursive state design.
- Algorithm selection.
- Backtracking versus Dynamic Programming.

## A5 — Engineering Challenge

Evaluate:

- Correctness.
- Search efficiency.
- State management.
- Constraint handling.
- Memory usage.
- Recursion safety.
- Testing.
- Benchmarking.
- Documentation.

---

# 📊 26. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied Backtracking |
| L1 | Concepts Understood | Can explain recursion and search |
| L2 | Implementation Completed | Can implement standard Backtracking |
| L3 | Standard Problems Solved | Can solve familiar constraint problems |
| L4 | Unfamiliar Problems Solved | Can design pruning and advanced search |
| L5 | Advanced Mastery Demonstrated | Can engineer efficient constraint-solving systems |

Documentation completion and learner mastery must be tracked independently.

---

# 🧩 27. Problem Bank and Practice Requirements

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
10. Backtracking approach.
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

# 🏗️ 28. Engineering Challenge — Build a Constraint Solver Engine

**Project Name:** SearchCore — Backtracking and Constraint-Solving Engine

## Objective

Build a C++20 application that solves multiple combinatorial search problems using a reusable recursive search architecture.

## Required Features

1. Generate subsets.
2. Generate permutations.
3. Generate combinations.
4. Solve Subset Sum.
5. Solve a maze.
6. Solve N-Queens.
7. Solve Sudoku.
8. Implement graph colouring.
9. Implement word search.
10. Support one-solution and all-solutions modes.
11. Count explored states.
12. Count pruned branches.
13. Validate constraints.
14. Measure execution time.
15. Compare unpruned and pruned search.

## Advanced Features

1. Branch and Bound.
2. Minimum Remaining Values.
3. Degree heuristic.
4. Least Constraining Value.
5. Constraint propagation.
6. Symmetry breaking.
7. Memoisation.
8. Search-order optimisation.
9. State caching.
10. Automated test generation.

## Engineering Questions

After completing the project, answer:

- Why is Backtracking different from ordinary brute force?
- Why is state restoration necessary?
- How does a state-space tree represent recursive decisions?
- Why can pruning reduce the practical search space?
- When is pruning mathematically safe?
- Why does permutation generation have factorial complexity?
- Why does subset generation have exponential complexity?
- How do constraints improve Sudoku solving?
- Why is BFS more suitable than ordinary Backtracking for unweighted shortest paths?
- How can Branch and Bound improve optimisation search?
- How can variable ordering affect CSP performance?

The project should demonstrate recursive reasoning, state management, constraint modelling and practical algorithm engineering.

---

# 📁 29. Suggested Repository Organisation

```text
19-backtracking-and-constraint-satisfaction/
│
├── README.md
│
├── concepts/
│   ├── introduction-to-backtracking.md
│   ├── mathematical-foundations-of-search.md
│   ├── recursion-as-backtracking-foundation.md
│   ├── state-space-trees.md
│   ├── subsets-and-array-backtracking.md
│   ├── permutations-and-combinations.md
│   ├── constraint-checking-and-pruning.md
│   ├── maze-solving.md
│   ├── n-queens.md
│   ├── sudoku-solver.md
│   ├── graph-colouring-and-hamiltonian-problems.md
│   ├── subset-sum-and-partition.md
│   ├── word-search.md
│   ├── advanced-backtracking.md
│   ├── backtracking-versus-dynamic-programming.md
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

# 🧠 30. Independent Learning Rules

Follow these rules throughout the module.

1. Understand search spaces.
2. Understand partial and complete solutions.
3. Master recursion before Backtracking.
4. Understand base conditions.
5. Understand the call stack.
6. Learn state-space trees.
7. Master include-or-exclude decisions.
8. Generate subsets.
9. Generate permutations.
10. Generate combinations.
11. Understand constraints.
12. Master pruning.
13. Solve maze problems.
14. Master N-Queens.
15. Understand Sudoku constraints.
16. Learn graph colouring.
17. Practise Subset Sum.
18. Understand Word Search.
19. Learn Branch and Bound.
20. Understand variable-ordering heuristics.
21. Compare Backtracking with Dynamic Programming.
22. Restore state correctly.
23. Test duplicate solutions.
24. Analyse exponential and factorial complexity.
25. Solve unfamiliar constraint problems independently.

---

# 🏁 31. Module Completion Criteria

You can consider Module 19 complete when you can independently demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain Backtracking.
- [ ] Understand search spaces.
- [ ] Explain partial solutions.
- [ ] Understand constraints.
- [ ] Explain state-space trees.
- [ ] Understand recursion.
- [ ] Explain pruning.
- [ ] Understand Branch and Bound.
- [ ] Explain Constraint Satisfaction.
- [ ] Understand advanced search heuristics.

## Programming Ability

- [ ] Generate subsets.
- [ ] Generate permutations.
- [ ] Generate combinations.
- [ ] Solve Subset Sum.
- [ ] Solve a maze.
- [ ] Implement N-Queens.
- [ ] Implement Sudoku.
- [ ] Implement Graph Colouring.
- [ ] Implement Word Search.
- [ ] Build a reusable Backtracking framework.

## Algorithmic Understanding

- [ ] Calculate permutation counts.
- [ ] Calculate combination counts.
- [ ] Analyse search-space size.
- [ ] Design recursive states.
- [ ] Derive base conditions.
- [ ] Apply safe pruning.
- [ ] Eliminate duplicate solutions.
- [ ] Prove recursive correctness.
- [ ] Compare Backtracking and Dynamic Programming.
- [ ] Analyse worst-case complexity.

## Engineering Ability

- [ ] Write maintainable C++20 code.
- [ ] Manage mutable state correctly.
- [ ] Prevent invalid recursive paths.
- [ ] Handle boundary conditions.
- [ ] Avoid unnecessary state copying.
- [ ] Analyse recursion depth.
- [ ] Benchmark search performance.
- [ ] Complete SearchCore.
- [ ] Demonstrate A1–A5 mastery.

---

# 🚀 32. Final Mission — Learn to Explore Intelligently

The most important lesson of this module is not generating permutations or solving Sudoku.

It is learning how to explore a problem systematically.

A beginner tries possibilities randomly.

A programmer writes recursive functions.

A computer scientist models the search space, defines constraints and proves that pruning is safe.

An engineer builds efficient constraint-solving systems using search ordering, propagation and intelligent optimisation.

Your mission is to develop all four levels.

Remember:

- Backtracking explores possible solutions.
- Recursion provides the basic execution structure.
- State-space trees represent decisions.
- Constraints determine whether a state is valid.
- Pruning rejects impossible branches.
- Subsets represent include-or-exclude decisions.
- Permutations represent ordered arrangements.
- Combinations represent unordered selections.
- N-Queens demonstrates positional constraints.
- Sudoku demonstrates multiple interacting constraints.
- Graph Colouring demonstrates graph-based constraint solving.
- Branch and Bound uses objective bounds to eliminate unpromising branches.
- Advanced heuristics make search more efficient.

**Don't explore blindly. Understand every decision.** 🧠

**Make a choice, test it, learn from it and backtrack when necessary.** ⚡

**The goal isn't to try everything. The goal is to explore intelligently.** 🚀

---

# 🎯 Module 19 Begins Here

**First Learning Chapter:**

## Chapter 01 — Introduction to Backtracking and Search Problems

Your first mission is to understand search spaces, decisions, possible solutions, constraints, valid states and the difference between ordinary brute force and Backtracking.

We'll begin with simple everyday examples and gradually develop the recursive thinking required to solve complex combinatorial problems.
