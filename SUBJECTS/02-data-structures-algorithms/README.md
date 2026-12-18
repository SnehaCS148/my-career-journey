# Data Structures & Algorithms

> **Choose the right container and the right strategy. Brute force is a
> starting point, not a personality. 🧩**

## 🌷 What is this subject, and why should I care?

Data structures organise information; algorithms transform it. Together
they determine how much time and memory a solution needs as input grows.

## 🧭 Prerequisites

Comfort with one programming language, functions, arrays, loops and
basic recursion.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Complexity analysis

Measure growth using time and auxiliary space. Learn O, Ω and Θ,
best/average/worst cases, input constraints, logarithmic growth,
amortised analysis and recurrence relations. Big-O is about growth, not
stopwatch time.

### 2. Arrays, strings and hashing

Study contiguous memory, indexing, prefix sums, difference arrays,
frequency maps, sets, two pointers and sliding windows. Understand
hashing, collisions and expected versus worst-case behaviour.

### 3. Linked structures

Build singly, doubly and circular linked lists. Analyse pointer changes
for insertion/deletion, reversal, cycle detection and trade-offs versus
arrays.

### 4. Stacks, queues and deques

Learn LIFO and FIFO abstractions, circular queues, monotonic
stacks/queues, expression parsing and how these structures support
scheduling and traversal.

### 5. Recursion and backtracking

Define base cases and recursive state. Trace call stacks and recursion
trees. Explore subsets, permutations, combinations, constraint search
and pruning.

### 6. Trees and heaps

Study binary trees, traversals, BST invariants, balanced trees, heaps,
priority queues, tries and range-query structures such as segment trees
and Fenwick trees.

### 7. Graphs

Represent vertices and edges with adjacency lists/matrices. Learn BFS,
DFS, components, cycle detection, topological sorting, shortest paths,
minimum spanning trees and disjoint sets.

### 8. Sorting and searching

Compare linear/binary search and elementary sorts with merge, quick and
heap sort. Understand stability, in-place behaviour, partitioning and
lower-bound style searches.

### 9. Greedy algorithms

Make locally optimal choices only when a correctness argument supports
them. Study interval scheduling, activity selection, Huffman coding and
spanning trees.

### 10. Dynamic programming

Define states, transitions, base cases and evaluation order. Learn
memoization, tabulation, 1D/2D DP, knapsack, subsequences, grid DP and
space optimisation.

### 11. Bit and string techniques

Study bit masks, shifts, XOR properties, KMP, rolling hash and
prefix-function ideas. Know when these techniques simplify state or
pattern matching.

## 👀 Concept visualisation

``` text
Input constraints
      |
      v
Choose representation (array / map / tree / graph)
      |
      v
Choose strategy (two pointers / BFS / DP / greedy ...)
      |
      v
Prove correctness --> Analyse complexity --> Test edge cases
```

## 🏙️ Practical applications

-   Route planning uses graph search and shortest-path algorithms.
-   Search suggestions use tries, ranking and prefix matching.
-   Schedulers use queues and priority queues.
-   Database indexes use tree-like structures.
-   Caches use hashing plus eviction policies.

## 🧪 Practical labs

-   [ ] Implement each structure from scratch before using library
    versions.
-   [ ] Compare linear search and binary search over increasing input
    sizes.
-   [ ] Visualise BFS/DFS traversal order on hand-drawn graphs.
-   [ ] Implement three versions of a DP problem: recursion, memoization
    and tabulation.

## 🧩 Problems and exercises

-   [ ] Two Sum; 3Sum; longest substring without repeating characters.
-   [ ] Reverse linked list; detect linked-list cycle; merge sorted
    lists.
-   [ ] Valid parentheses; daily temperatures; sliding-window maximum.
-   [ ] Binary tree level order; lowest common ancestor; validate BST.
-   [ ] Number of islands; course schedule; Dijkstra shortest path.
-   [ ] Coin change; house robber; longest common subsequence.

## 🧠 Engineering case study

A service becomes slow when a customer table grows from thousands to
millions of rows. Identify repeated linear scans, choose an index or
hash-based lookup where appropriate, then discuss memory, update cost
and worst-case behaviour.

### Case-study method

1.  Define the problem and the user/system affected.
2.  List constraints, assumptions and available evidence.
3.  Draw the system or trace the relevant data/control flow.
4.  Compare at least two approaches and explain trade-offs.
5.  Implement or simulate a small solution.
6.  Test normal cases, edge cases and failure cases.
7.  Write down what you learned and what remains uncertain.

## ✅ Mastery checklist

-   [ ] I can explain the core ideas without reading notes.
-   [ ] I can solve representative problems independently.
-   [ ] I can implement the important concepts.
-   [ ] I can debug a failure and explain its cause.
-   [ ] I can apply the subject to a realistic case.
-   [ ] I can explain trade-offs and limitations.

## 📎 Learning resources

-   https://cp-algorithms.com/
-   https://cses.fi/problemset/
-   https://leetcode.com/
-   https://visualgo.net/

## 📝 Learning log

  -----------------------------------------------------------------------
  Date              Concept / lab     Evidence (commit, Confidence (1--5)
                                      notes, test)      
  ----------------- ----------------- ----------------- -----------------
  YYYY-MM-DD                                            

  -----------------------------------------------------------------------

## 🌱 Final reminder

Do not mark this subject complete because you watched a playlist. Mark
progress when you can explain, implement, test and apply the ideas. Tiny
consistent commits beat heroic plans that never leave the README. 💗
