# Stage V — Graph Theory & Advanced Algorithms 🌐

> **Modules:** 25–28  
> **Objective:** Master graph algorithms and advanced optimisation. 🧠  
> **Primary Language:** C++20 💻  
> **Secondary Language:** Python 🐍  
> **Learning Direction:** Foundations → Graph Traversal → Advanced Graph Algorithms → Dynamic Programming → Advanced Optimisation 🚀

---

# 🌟 1. Introduction — Welcome to the World of Graphs

Imagine a world where everything is connected. 🌍

Your smartphone connects to Wi-Fi, Wi-Fi connects to a router, the router communicates with servers, and those servers communicate with databases. 📱

A university contains students, classrooms, teachers and courses connected through different relationships. 🎓

A navigation application connects cities through roads, where every road has a distance or travel cost. 🚗

A software project contains thousands of files connected through dependencies. 💻

These are not merely collections of objects.

They are **networks of relationships**.

Graph Theory provides the mathematical language and algorithmic techniques required to model and analyse these networks. 🔗

## 1.1 What Will We Learn?

During this stage, we will explore:

- How graphs represent relationships.
- How to store graphs efficiently.
- How to traverse graphs using BFS and DFS.
- How to identify connected components.
- How to detect cycles.
- How to find shortest paths.
- How to construct Minimum Spanning Trees.
- How to process directed acyclic graphs.
- How to identify strongly connected components.
- How to solve optimisation problems using Dynamic Programming.
- How to combine multiple algorithmic techniques.
- How to design efficient solutions for complex engineering problems.

## 1.2 The Mental Model

Think of a graph as a collection of dots connected by lines. 🧠

```text
       A -------- B
       |          |
       |          |
       C -------- D
                    \
                     E
```

The dots represent **vertices**, and the connections represent **edges**.

For example:

```text
Vertices = {A, B, C, D, E}

Edges = {
    (A,B),
    (A,C),
    (B,D),
    (C,D),
    (D,E)
}
```

This simple representation can model a computer network, road system, social network or software dependency graph. 🌐

---

# 🗺️ 2. Stage V — Module Structure

| Module | Title | Primary Objective |
|---|---|---|
| 25 | Graph Fundamentals, BFS & DFS | Understand graph representation and traversal |
| 26 | Advanced Graph Algorithms | Master advanced graph processing and optimisation |
| 27 | Dynamic Programming & Optimisation | Solve complex problems using structured optimisation |
| 28 | Advanced Algorithmic Techniques | Combine algorithmic techniques to solve unfamiliar problems |

## Module Learning Progression

```text
                STAGE V
                   |
        GRAPH THEORY & ADVANCED
              ALGORITHMS
                   |
       +-----------+-----------+
       |           |           |
      25          26          27
       |           |           |
    GRAPH       ADVANCED       DP
  FUNDAMENTALS   GRAPHS     OPTIMISATION
       |           |           |
      BFS        SHORTEST     STATE
      DFS        PATHS       TRANSITIONS
       |           |           |
       +-----------+-----------+
                   |
                  28
                   |
           ADVANCED ALGORITHMS
                   |
          PROBLEM COMBINATIONS
                   |
          ENGINEERING PROJECTS
```

---

# 📘 3. MODULE 25 — Graph Fundamentals, BFS & DFS 🌐

**Repository folder:**

`25-graph-fundamentals-bfs-and-dfs/`

## 3.1 Module Objective

Understand how relationships between objects can be represented mathematically and processed using graph traversal algorithms. 🧠

This module builds the foundation for every advanced graph algorithm we will study later.

## 3.2 Topics and Learning Structure

### Chapter 01 — Introduction to Graph Theory

- What is a graph?
- Real-world graph applications.
- Vertices and edges.
- Graph order and size.
- Adjacent vertices.
- Incident edges.
- Vertex degree.
- Isolated vertices.
- Pendant vertices.
- Walks, trails and paths.
- Cycles and circuits.
- Connected and disconnected graphs.

### Chapter 02 — Types of Graphs

- Directed graphs.
- Undirected graphs.
- Weighted graphs.
- Unweighted graphs.
- Simple graphs.
- Multigraphs.
- Complete graphs.
- Null graphs.
- Regular graphs.
- Bipartite graphs.
- Cyclic and acyclic graphs.
- Connected and disconnected graphs.

### Chapter 03 — Mathematical Foundations of Graphs

- Graph notation.
- Degree of a vertex.
- In-degree and out-degree.
- Handshaking Lemma.
- Properties of directed graphs.
- Paths and cycles.
- Graph connectivity.
- Graph isomorphism fundamentals.
- Trees as special graphs.
- Basic graph counting.

### Chapter 04 — Graph Representation

- Adjacency Matrix.
- Adjacency List.
- Edge List.
- Comparison of graph representations.
- Space complexity.
- Edge lookup complexity.
- Neighbour iteration.
- Sparse and dense graphs.
- Graph representation using C++ STL.

### Chapter 05 — Graph Implementation in C++20

- Graph classes.
- Vector-based adjacency lists.
- Weighted graph representation.
- Directed and undirected graph implementation.
- Edge insertion.
- Graph input processing.
- Graph display.
- Handling disconnected vertices.
- Graph memory considerations.

### Chapter 06 — Breadth-First Search (BFS)

- BFS fundamentals.
- Queue-based traversal.
- Level-order exploration.
- Visited arrays.
- BFS algorithm.
- Step-by-step traversal.
- BFS implementation in C++20.
- BFS complexity.
- BFS on disconnected graphs.

### Chapter 07 — BFS Applications

- Shortest path in unweighted graphs.
- Distance calculation.
- Level-based traversal.
- Connected component discovery.
- Bipartite graph checking.
- Multi-source BFS.
- Grid BFS.
- Shortest path in a maze.
- State-space BFS.

### Chapter 08 — Depth-First Search (DFS)

- DFS fundamentals.
- Recursive DFS.
- Iterative DFS.
- Stack-based traversal.
- Visited arrays.
- DFS implementation.
- DFS traversal order.
- DFS complexity.
- DFS on disconnected graphs.

### Chapter 09 — DFS Applications

- Connected components.
- Cycle detection in undirected graphs.
- Cycle detection in directed graphs.
- Path exploration.
- Grid traversal.
- Flood fill.
- Tree and graph traversal differences.
- DFS-based structural analysis.

### Chapter 10 — Graph Connectivity

- Connected graphs.
- Connected components.
- Strong and weak connectivity.
- Component counting.
- DFS-based component identification.
- BFS-based component identification.
- DSU integration.
- Connectivity analysis.

### Chapter 11 — Bipartite Graphs

- Bipartite graph fundamentals.
- Two-colouring.
- BFS-based bipartite checking.
- DFS-based bipartite checking.
- Odd-cycle relationship.
- Applications and problem-solving.

### Chapter 12 — Graph Traversal Patterns

- Traversal with additional state.
- Multi-source traversal.
- Parent tracking.
- Distance tracking.
- Path reconstruction.
- Grid traversal.
- Connected-region processing.
- State-space exploration.

### Chapter 13 — Graph Algorithms Using STL

- `vector`.
- `queue`.
- `stack`.
- `deque`.
- `priority_queue` introduction.
- `pair`.
- `tuple`.
- Custom graph structures.
- C++20 implementation patterns.

### Chapter 14 — Graph Complexity and Optimisation

- Vertex and edge complexity.
- Adjacency matrix versus adjacency list.
- BFS complexity.
- DFS complexity.
- Sparse versus dense graph trade-offs.
- Memory-efficient representation.
- Common implementation mistakes.

### Chapter 15 — Graph Problem-Solving Patterns

- Reachability.
- Shortest unweighted path.
- Connected components.
- Grid connectivity.
- Bipartite checking.
- Traversal ordering.
- Multi-source traversal.
- State-space modelling.

### Chapter 16 — Graph Applications in Systems Engineering

- Computer networks.
- Operating-system dependency graphs.
- File-system relationships.
- Package dependency systems.
- Network topology.
- Device connectivity.
- Navigation systems.
- Distributed systems.

### Chapter 17 — Graph Correctness, Testing & Debugging

- Traversal correctness.
- Visited-state management.
- Duplicate edges.
- Self-loops.
- Disconnected graphs.
- Invalid vertices.
- Large graph testing.
- Recursion depth issues.
- Stack and memory limitations.

### Chapter 18 — Graph Laboratory & Engineering Challenge

Build a Graph Explorer capable of:

- Creating vertices and edges.
- Supporting directed and undirected graphs.
- Representing weighted and unweighted graphs.
- Performing BFS and DFS.
- Finding connected components.
- Checking bipartiteness.
- Reconstructing shortest unweighted paths.
- Comparing graph representations.

## 3.3 Important Complexity Reference

| Algorithm / Operation | Time Complexity |
|---|---|
| Adjacency Matrix Storage | O(V²) |
| Adjacency List Storage | O(V + E) |
| BFS with Adjacency List | O(V + E) |
| DFS with Adjacency List | O(V + E) |
| BFS with Adjacency Matrix | O(V²) |
| DFS with Adjacency Matrix | O(V²) |
| Component Counting | O(V + E) |
| Bipartite Checking | O(V + E) |

Here, V represents the number of vertices and E represents the number of edges. 📌

## 3.4 Module 25 Learning Outcome

By the end of this module, you should be able to represent, traverse and analyse graphs independently. 🚀

---

# 📘 4. MODULE 26 — Advanced Graph Algorithms ⚡

**Repository folder:**

`26-advanced-graph-algorithms/`

## 4.1 Module Objective

Move beyond basic traversal and learn how to solve complex graph problems involving shortest paths, spanning trees, ordering, connectivity and network optimisation. 🧠

## 4.2 Topics and Learning Structure

### Chapter 01 — Advanced Graph Concepts

- Graph algorithm classification.
- Weighted graph analysis.
- Directed and undirected graph properties.
- Graph optimisation.
- Algorithm selection.
- Graph problem modelling.

### Chapter 02 — Topological Sorting

- Directed Acyclic Graphs (DAGs).
- Topological ordering.
- Kahn's algorithm.
- DFS-based topological sorting.
- Indegree-based processing.
- Cycle detection in DAG-related problems.
- Dependency scheduling.

### Chapter 03 — Directed Acyclic Graph Applications

- Task scheduling.
- Course prerequisites.
- Build systems.
- Package dependencies.
- Dependency resolution.
- Critical processing order.

### Chapter 04 — Shortest Path Fundamentals

- Path cost.
- Shortest-path definition.
- Single-source shortest paths.
- Single-pair shortest paths.
- Single-source versus all-pairs algorithms.
- Negative and non-negative edge weights.
- Relaxation operation.
- Distance arrays.
- Parent tracking.
- Path reconstruction.

### Chapter 05 — Dijkstra's Algorithm

- Greedy shortest-path strategy.
- Priority queue integration.
- Relaxation.
- Distance updates.
- Stale priority-queue entries.
- Path reconstruction.
- C++20 implementation.
- Complexity analysis.
- Non-negative edge-weight requirement.

### Chapter 06 — Bellman-Ford Algorithm

- Relaxation-based shortest paths.
- Repeated edge processing.
- Negative edge weights.
- Negative-cycle detection.
- Early termination optimisation.
- Path reconstruction.
- Complexity analysis.
- Dijkstra versus Bellman-Ford.

### Chapter 07 — Floyd-Warshall Algorithm

- All-pairs shortest paths.
- Dynamic programming formulation.
- Intermediate vertices.
- Distance matrix.
- Triple-loop implementation.
- Negative-cycle detection.
- Path reconstruction extensions.
- Complexity analysis.

### Chapter 08 — Minimum Spanning Tree

- Spanning tree fundamentals.
- Minimum Spanning Tree properties.
- Cut property.
- Cycle property.
- Kruskal's algorithm.
- Prim's algorithm.
- DSU integration.
- Priority queue integration.
- MST uniqueness.
- Minimum spanning forests.

### Chapter 09 — Strongly Connected Components

- Strong connectivity.
- Strongly Connected Components (SCC).
- Kosaraju's algorithm.
- Tarjan's algorithm.
- DFS ordering.
- Transposed graphs.
- SCC condensation graph.
- Applications.

### Chapter 10 — Bridges and Articulation Points

- Bridge definition.
- Articulation point definition.
- Discovery time.
- Low-link values.
- DFS-based detection.
- Tarjan-style techniques.
- Network reliability applications.

### Chapter 11 — Disjoint Set Union in Advanced Graph Problems

- DSU recap.
- DSU-based cycle detection.
- Kruskal integration.
- Offline connectivity.
- Component metadata.
- Rollback DSU introduction.
- Graph connectivity applications.

### Chapter 12 — Network Flow Fundamentals

- Flow networks.
- Source and sink.
- Capacity constraints.
- Flow conservation.
- Residual graphs.
- Augmenting paths.
- Maximum-flow problem.
- Minimum-cut relationship.

### Chapter 13 — Ford-Fulkerson and Edmonds-Karp

- Augmenting-path strategy.
- Residual capacity.
- Reverse edges.
- Flow updates.
- BFS-based Edmonds-Karp.
- Maximum-flow calculation.
- Complexity analysis.

### Chapter 14 — Advanced Flow Applications

- Bipartite matching.
- Assignment problems.
- Network capacity.
- Flow-based scheduling.
- Maximum bipartite matching.
- Flow and cut relationships.

### Chapter 15 — Advanced Graph Problem-Solving Patterns

- Shortest-path modelling.
- State-expanded graphs.
- Multi-source shortest paths.
- Graph compression.
- Condensation graphs.
- Network optimisation.
- Traversal plus dynamic programming.
- DSU and graph algorithm integration.

### Chapter 16 — Graph Algorithms in Systems Engineering

- Network routing.
- Dependency resolution.
- Build systems.
- Distributed infrastructure.
- Communication networks.
- Network reliability.
- Navigation engines.
- Resource-flow modelling.

### Chapter 17 — Correctness, Complexity and Debugging

- Relaxation correctness.
- Greedy algorithm reasoning.
- Negative-cycle handling.
- Priority-queue debugging.
- Low-link correctness.
- Flow conservation.
- Overflow protection.
- Disconnected graph handling.

### Chapter 18 — Advanced Graph Laboratory

Build a Network Analysis Engine capable of:

- Finding shortest paths.
- Detecting negative cycles.
- Constructing Minimum Spanning Trees.
- Finding strongly connected components.
- Identifying bridges.
- Identifying articulation points.
- Performing topological sorting.
- Calculating maximum flow.

## 4.3 Important Algorithm Comparison

| Algorithm | Primary Purpose | Important Condition |
|---|---|---|
| Dijkstra | Single-source shortest paths | Non-negative edge weights |
| Bellman-Ford | Single-source shortest paths | Supports negative edges |
| Floyd-Warshall | All-pairs shortest paths | Handles negative edges without negative cycles |
| Kruskal | Minimum Spanning Tree | Weighted undirected graph |
| Prim | Minimum Spanning Tree | Weighted undirected graph |
| Kosaraju | Strongly Connected Components | Directed graph |
| Tarjan | SCC / Bridges / Articulation Points | DFS-based structural analysis |
| Kahn | Topological sorting | Directed Acyclic Graph |
| Edmonds-Karp | Maximum flow | Flow network |

## 4.4 Module 26 Learning Outcome

You should be able to select and implement advanced graph algorithms based on graph properties, problem constraints and optimisation requirements. ⚡

---

# 📘 5. MODULE 27 — Dynamic Programming & Optimisation 🧠

**Repository folder:**

`27-dynamic-programming-and-optimisation/`

## 5.1 Module Objective

Learn how to solve complex problems by breaking them into smaller overlapping subproblems, storing useful results and constructing optimal solutions. 🚀

Dynamic Programming is not simply memorising answers.

It is a systematic approach to problem decomposition, state modelling, recurrence formulation and optimisation.

## 5.2 Topics and Learning Structure

### Chapter 01 — Introduction to Dynamic Programming

- What is Dynamic Programming?
- Why DP is needed.
- Overlapping subproblems.
- Optimal substructure.
- Recursion versus DP.
- Brute force to optimisation.
- State-space interpretation.

### Chapter 02 — Mathematical Foundations

- Recurrence relations.
- State definitions.
- Transition equations.
- Base cases.
- Inductive reasoning.
- Optimality principles.
- Complexity derivation.

### Chapter 03 — Memoization

- Top-down DP.
- Recursive state evaluation.
- Cache design.
- Memoisation tables.
- Repeated subproblem elimination.
- Memory considerations.

### Chapter 04 — Tabulation

- Bottom-up DP.
- Iterative state evaluation.
- Table construction.
- Dependency ordering.
- State transitions.
- Tabulation versus memoization.

### Chapter 05 — One-Dimensional Dynamic Programming

- Fibonacci sequence.
- Climbing stairs.
- Minimum-cost climbing.
- House Robber.
- Linear recurrence problems.
- State compression.

### Chapter 06 — Two-Dimensional Dynamic Programming

- Two-dimensional state tables.
- Grid paths.
- Minimum path sum.
- Obstacle-based path counting.
- Multi-parameter states.
- Matrix-based transitions.

### Chapter 07 — Knapsack Problems

- 0/1 Knapsack.
- Unbounded Knapsack.
- Bounded Knapsack.
- Subset Sum.
- Equal Partition.
- Target Sum.
- Space optimisation.

### Chapter 08 — Subsequence Dynamic Programming

- Longest Increasing Subsequence.
- Longest Common Subsequence.
- Longest Palindromic Subsequence.
- Edit Distance.
- Sequence alignment.
- Reconstruction of optimal subsequences.

### Chapter 09 — String Dynamic Programming

- String comparison.
- Edit Distance.
- Palindromic Substrings.
- Longest Palindromic Subsequence.
- Wildcard Matching.
- Regular-expression-style matching fundamentals.

### Chapter 10 — Interval Dynamic Programming

- Interval states.
- Matrix Chain Multiplication.
- Burst Balloons.
- Optimal parenthesisation.
- Merge-based interval problems.
- Transition over split points.

### Chapter 11 — Tree Dynamic Programming

- DP on trees.
- Subtree states.
- Tree independent set.
- Tree diameter-related DP.
- Rerooting introduction.
- Tree state transitions.

### Chapter 12 — Graph Dynamic Programming

- DAG Dynamic Programming.
- Longest path in DAG.
- Shortest paths in DAG.
- Topological-order processing.
- State transitions over graph edges.
- Graph DP applications.

### Chapter 13 — Bitmask Dynamic Programming

- Bitmask representation.
- Subset states.
- State transitions.
- Travelling Salesperson Problem.
- Assignment-style problems.
- Complexity analysis.
- Memory optimisation.

### Chapter 14 — Advanced DP Optimisation

- Space optimisation.
- Rolling arrays.
- State compression.
- Monotonic queue optimisation.
- Divide and Conquer DP optimisation.
- Convex Hull Trick introduction.
- Optimisation prerequisites and limitations.

### Chapter 15 — Greedy Versus Dynamic Programming

- Greedy-choice property.
- Optimal substructure.
- Greedy versus DP decision-making.
- Counterexamples.
- Problem classification.
- Hybrid strategies.

### Chapter 16 — DP Problem-Solving Framework

- Identify states.
- Define transitions.
- Establish base cases.
- Determine evaluation order.
- Prove correctness.
- Derive complexity.
- Reconstruct solutions.
- Optimise memory.

### Chapter 17 — Dynamic Programming in Systems Engineering

- Resource allocation.
- Scheduling.
- Sequence processing.
- Compiler optimisation.
- Route planning.
- Memory and storage optimisation.
- Decision-making systems.

### Chapter 18 — Correctness, Complexity and Debugging

- State definition errors.
- Incorrect base cases.
- Transition errors.
- Invalid dependency ordering.
- Integer overflow.
- Memory exhaustion.
- Recursion stack issues.
- Differential testing.

### Chapter 19 — DP Laboratory and Engineering Challenge

Build an Optimisation Engine that solves:

- Knapsack problems.
- Shortest-path problems in DAGs.
- Sequence alignment.
- Scheduling problems.
- Resource allocation.
- Grid optimisation.
- Subset selection.

## 5.3 Important DP Concepts

| Concept | Meaning |
|---|---|
| State | Information needed to represent a subproblem |
| Transition | Rule for moving between states |
| Base Case | Smallest directly solvable state |
| Memoization | Top-down caching |
| Tabulation | Bottom-up table construction |
| Optimal Substructure | Optimal solutions can be built from appropriate subproblem solutions |
| Overlapping Subproblems | The same subproblems appear repeatedly |

## 5.4 Module 27 Learning Outcome

You should be able to independently design DP states, derive recurrence relations, implement memoized and tabulated solutions, and optimise them where justified. 🧠

---

# 📘 6. MODULE 28 — Advanced Algorithmic Techniques 🚀

**Repository folder:**

`28-advanced-algorithmic-techniques/`

## 6.1 Module Objective

Bring together the algorithmic knowledge developed in previous modules and learn techniques for solving difficult, unfamiliar and optimisation-heavy problems. 🔥

This module focuses on algorithm selection, combining techniques, mathematical reasoning and engineering-level implementation.

## 6.2 Topics and Learning Structure

### Chapter 01 — Advanced Algorithm Design

- Algorithmic strategy selection.
- Problem decomposition.
- Complexity constraints.
- Mathematical modelling.
- Correctness reasoning.
- Trade-off analysis.

### Chapter 02 — Divide and Conquer

- Divide and Conquer fundamentals.
- Problem decomposition.
- Recursive structure.
- Merge-based algorithms.
- Recurrence analysis.
- Master Theorem applications.
- Advanced divide-and-conquer patterns.

### Chapter 03 — Advanced Binary Search Techniques

- Binary Search on Answer.
- Monotonic feasibility.
- Parametric search.
- Search-space optimisation.
- Binary search combined with greedy algorithms.
- Binary search combined with prefix sums.

### Chapter 04 — Advanced Greedy Techniques

- Exchange arguments.
- Greedy correctness proofs.
- Greedy with heaps.
- Greedy with sorting.
- Greedy with graph algorithms.
- Approximation and heuristic strategies.

### Chapter 05 — Backtracking and Branch and Bound

- Search-space exploration.
- State-space trees.
- Constraint propagation.
- Branch and Bound.
- Bounding functions.
- Pruning strategies.
- Optimisation search.

### Chapter 06 — Meet in the Middle

- Exponential search-space reduction.
- Splitting problem instances.
- Subset enumeration.
- Sorting generated states.
- Combining partial solutions.
- Complexity analysis.

### Chapter 07 — Advanced Bitmask Techniques

- Bitmask state representation.
- Subset enumeration.
- Submask iteration.
- Bitmask DP.
- Set operations.
- State compression.
- Bitwise optimisation.

### Chapter 08 — Monotonic Structures and Offline Techniques

- Monotonic stack integration.
- Monotonic queue integration.
- Offline query processing.
- Sorting queries.
- Coordinate compression.
- Sweep-line integration.
- DSU integration.

### Chapter 09 — Randomised Algorithms

- Randomised algorithm fundamentals.
- Randomised Quickselect.
- Randomised pivot selection.
- Expected complexity.
- Randomisation and adversarial inputs.
- Monte Carlo and Las Vegas distinctions.

### Chapter 10 — String Algorithm Extensions

- Pattern matching foundations.
- KMP algorithm.
- Z-function.
- Rolling hash.
- String matching applications.
- Prefix and suffix processing.
- Algorithm selection.

### Chapter 11 — Advanced Range Query Techniques

- Fenwick Tree applications.
- Segment Tree applications.
- Lazy propagation.
- Sparse Table applications.
- Offline range queries.
- Coordinate compression.
- Range-query optimisation.

### Chapter 12 — Computational Geometry Fundamentals

- Points and vectors.
- Orientation.
- Cross product.
- Line intersection.
- Segment intersection.
- Convex hull introduction.
- Geometric precision.
- Overflow and numerical robustness.

### Chapter 13 — Advanced Mathematical Algorithms

- Greatest Common Divisor.
- Extended Euclidean Algorithm.
- Modular arithmetic.
- Modular exponentiation.
- Prime number algorithms.
- Sieve of Eratosthenes.
- Combinatorics.
- Modular combinations.
- Mathematical optimisation.

### Chapter 14 — Approximation and Heuristic Algorithms

- Exact versus approximate algorithms.
- Approximation ratios.
- Greedy heuristics.
- Local search.
- Search-space trade-offs.
- Practical optimisation.
- Limitations and correctness guarantees.

### Chapter 15 — Algorithm Engineering

- Cache-friendly algorithms.
- Memory-efficient implementations.
- Iterative versus recursive approaches.
- Data locality.
- Input/output optimisation.
- Benchmarking.
- Profiling.
- Performance analysis.

### Chapter 16 — Advanced Problem-Solving Integration

- Graphs + DP.
- Greedy + Binary Search.
- DSU + Offline Queries.
- Prefix Sum + Hashing.
- Segment Tree + Binary Search.
- Backtracking + Branch and Bound.
- Bitmask + DP.
- Sorting + Sweep Line.

### Chapter 17 — Algorithmic Correctness and Verification

- Proof techniques.
- Loop invariants.
- Induction.
- Exchange arguments.
- Contradiction.
- Counterexamples.
- Differential testing.
- Randomised testing.
- Stress testing.

### Chapter 18 — Advanced Algorithm Laboratory

Build an Advanced Algorithm Toolkit containing reusable implementations of:

- KMP.
- Z-function.
- Meet in the Middle.
- Bitmask DP.
- Coordinate Compression.
- Modular Exponentiation.
- Extended Euclidean Algorithm.
- Convex Hull.
- Advanced range-query algorithms.

### Chapter 19 — Capstone Engineering Challenge

Design a problem-solving engine that accepts different problem types and uses suitable algorithmic strategies.

The project should demonstrate:

- Algorithm selection.
- Data-structure selection.
- Complexity analysis.
- Correctness reasoning.
- Performance measurement.
- Modular C++20 implementation.
- Testing and documentation.

## 6.3 Module 28 Learning Outcome

You should be able to combine algorithmic techniques, recognise advanced patterns and develop efficient solutions for problems that do not immediately reveal their intended approach. 🚀

---

# 🎓 7. Four Integrated Learning Perspectives

Every relevant module in Stage V will connect theoretical knowledge with practical and professional applications. 🌍

## Perspective 1 — AKTU University Preparation

Focus:

- Definitions.
- Graph terminology.
- Mathematical properties.
- Graph representations.
- Algorithm explanations.
- Flowcharts and diagrams.
- Step-by-step dry runs.
- Time and space complexity.
- Programming questions.
- Previous-year questions.
- University-style mock tests.

### Important AKTU Preparation Areas

| Module | Important Areas |
|---|---|
| 25 | Graph representation, BFS, DFS, connectivity |
| 26 | Dijkstra, Bellman-Ford, Floyd-Warshall, Prim, Kruskal, topological sorting |
| 27 | Dynamic Programming, recurrence relations, knapsack, LCS |
| 28 | Divide and Conquer, advanced algorithm design, mathematical algorithms |

The precise examination emphasis should be aligned with the applicable AKTU syllabus and previous-year papers. 📚

## Perspective 2 — GATE Preparation

Focus:

- Mathematical graph properties.
- Graph traversal.
- Complexity analysis.
- Shortest-path algorithms.
- Minimum Spanning Trees.
- Topological sorting.
- Dynamic Programming.
- Recurrence relations.
- Correctness reasoning.
- MCQ, MSQ and NAT problem-solving.

### GATE Thinking Standard

Do not merely memorise that Dijkstra runs in a particular complexity.

Understand:

- Why non-negative edge weights matter.
- Why relaxation works.
- How a priority queue changes performance.
- Why negative cycles matter.
- How graph representation affects complexity.

## Perspective 3 — Industry & LeetCode

Focus:

- Easy, Medium and Hard problems.
- Pattern recognition.
- Brute force to optimal solution.
- Constraint analysis.
- Data-structure selection.
- Interview problem-solving.
- Implementation quality.
- Edge-case handling.

### Expected Problem-Solving Progression

```text
Problem Statement
       |
Understand Constraints
       |
Identify Relationships
       |
Choose Graph / DP Model
       |
Develop Brute Force
       |
Find Bottlenecks
       |
Optimise Algorithm
       |
Prove Correctness
       |
Implement in C++20
       |
Test Edge Cases
       |
Analyse Complexity
```

## Perspective 4 — Systems Engineering & Open Source

Focus:

- Linux networking.
- Operating-system dependency graphs.
- Android system services.
- Package managers.
- Build systems.
- Routing and navigation.
- Distributed systems.
- Resource allocation.
- Graph-based infrastructure.
- Open-source engineering.

### Practical Connections

| Concept | Engineering Application |
|---|---|
| BFS | Network reachability |
| DFS | Dependency and structural analysis |
| Topological Sort | Build dependency ordering |
| Dijkstra | Route optimisation |
| MST | Network infrastructure planning |
| SCC | Dependency-cycle analysis |
| Max Flow | Capacity and resource allocation |
| Dynamic Programming | Resource and scheduling optimisation |
| Bitmask DP | Compact state-space optimisation |

---

# 🧠 8. Problem-Solving and Assessment Framework

Stage V will use the same five-assessment system established in earlier stages. 🎯

| Assessment | Purpose |
|---|---|
| A1 — Concept Test | Verify conceptual understanding |
| A2 — Mathematical Test | Verify mathematical reasoning |
| A3 — Implementation Test | Verify coding ability |
| A4 — Problem-Solving Test | Verify independent algorithm selection |
| A5 — Engineering Challenge | Verify practical implementation and design |

## Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

**Important:** Completing documentation does not automatically mean achieving mastery. 📌

Documentation progress and learner progress must be tracked independently.

---

# 💻 9. Implementation Standards

All primary implementations should use modern C++20. ⚙️

## Coding Requirements

- Meaningful variable names.
- Modular functions.
- Appropriate STL usage.
- Explicit complexity analysis.
- Correct handling of edge cases.
- Safe integer types.
- Avoid unnecessary global variables.
- Avoid undefined behaviour.
- Include comments where they improve understanding.
- Use reusable implementations where appropriate.

## Python Reference

Python implementations may be included when they provide additional conceptual clarity or demonstrate a useful alternative.

C++20 remains the primary implementation language.

## Algorithm Documentation Standard

Every significant algorithm should include:

1. Problem definition.
2. Intuition.
3. Mathematical foundation.
4. Step-by-step algorithm.
5. C++20 implementation.
6. Detailed dry run.
7. Correctness explanation.
8. Time complexity.
9. Space complexity.
10. Edge cases.
11. Applications.
12. Related problems.

---

# 🏗️ 10. Stage V Engineering Projects

The purpose of this stage is not just to solve isolated coding questions.

We should also build systems that demonstrate how algorithms work together. 🚀

## Project 1 — Graph Explorer

**Concepts:** Graph representation, BFS, DFS, connectivity.

Features:

- Create graphs.
- Add and remove edges in the stored graph.
- Display adjacency lists.
- Perform BFS and DFS.
- Identify connected components.
- Reconstruct unweighted shortest paths.

## Project 2 — Network Routing Engine

**Concepts:** Dijkstra, Bellman-Ford, Floyd-Warshall.

Features:

- Represent network nodes.
- Assign connection weights.
- Find shortest routes.
- Compare shortest-path algorithms.
- Detect negative cycles where applicable.
- Reconstruct routes.

## Project 3 — Dependency Resolution Engine

**Concepts:** Directed graphs, DAGs, topological sorting, SCC.

Features:

- Register software packages.
- Define dependencies.
- Detect dependency cycles.
- Generate valid installation order.
- Analyse dependency groups.

## Project 4 — Infrastructure Optimisation Engine

**Concepts:** MST, Kruskal, Prim, DSU.

Features:

- Register locations.
- Add weighted connections.
- Calculate minimum connection cost.
- Compare MST algorithms.
- Detect disconnected infrastructure.

## Project 5 — Dynamic Programming Toolkit

**Concepts:** Memoization, tabulation, state optimisation.

Features:

- Solve standard DP problems.
- Display state transitions.
- Compare recursive and optimised solutions.
- Measure execution time.
- Demonstrate memory optimisation.

## Project 6 — Advanced Algorithm Toolkit

**Concepts:** Multiple advanced algorithms.

Features:

- String matching.
- Mathematical algorithms.
- Bitmask optimisation.
- Range queries.
- Computational geometry.
- Benchmarking.

---

# 🧪 11. Stage V Testing and Quality Standards

Every implementation must be tested beyond ordinary sample inputs. 🧪

## Graph Testing

- Empty graph.
- Single vertex.
- Disconnected graph.
- Self-loop.
- Duplicate edges.
- Directed graph.
- Undirected graph.
- Weighted graph.
- Large sparse graph.
- Large dense graph.

## Shortest-Path Testing

- Unreachable destination.
- Zero-weight edges.
- Negative edges where supported.
- Negative cycles.
- Multiple shortest paths.
- Large distance values.
- Disconnected graph.

## Dynamic Programming Testing

- Minimum-size input.
- Maximum-size input.
- Repeated subproblems.
- Impossible states.
- Boundary conditions.
- Integer overflow.
- Memory constraints.

## Advanced Algorithm Testing

- Worst-case inputs.
- Duplicate values.
- Large coordinate values.
- Numerical precision.
- Adversarial inputs.
- Randomised test cases.
- Differential testing.

---

# 📊 12. Stage V Completion Tracker

| Module | Topic | Documentation | Implementation | Mastery |
|---|---|---|---|---|
| 25 | Graph Fundamentals, BFS & DFS | Not Started | Not Started | L0 |
| 26 | Advanced Graph Algorithms | Not Started | Not Started | L0 |
| 27 | Dynamic Programming & Optimisation | Not Started | Not Started | L0 |
| 28 | Advanced Algorithmic Techniques | Not Started | Not Started | L0 |

Update these fields as learning progresses. 📌

---

# 🎯 13. Final Stage V Learning Outcomes

After completing Stage V, you should be able to:

- Model real-world problems using graph structures.
- Select appropriate graph representations.
- Implement BFS and DFS.
- Analyse graph connectivity.
- Detect graph cycles.
- Perform topological sorting.
- Solve shortest-path problems.
- Construct Minimum Spanning Trees.
- Identify strongly connected components.
- Detect bridges and articulation points.
- Understand maximum-flow algorithms.
- Design Dynamic Programming solutions.
- Derive recurrence relations.
- Optimise DP memory usage.
- Apply advanced algorithmic techniques.
- Combine data structures and algorithms.
- Analyse algorithmic correctness and complexity.
- Build practical systems using graph and optimisation algorithms.

---

# 🏁 14. Stage V Completion Criteria

Stage V should be considered complete when the following conditions are satisfied:

### Theoretical Understanding

- [ ] Graph fundamentals understood.
- [ ] Graph representations understood.
- [ ] BFS and DFS understood.
- [ ] Advanced graph algorithms understood.
- [ ] Shortest-path algorithms understood.
- [ ] MST algorithms understood.
- [ ] Dynamic Programming foundations understood.
- [ ] Advanced algorithmic techniques understood.

### Implementation

- [ ] Graph Explorer implemented.
- [ ] BFS and DFS implemented.
- [ ] Dijkstra implemented.
- [ ] Bellman-Ford implemented.
- [ ] Floyd-Warshall implemented.
- [ ] Kruskal and Prim implemented.
- [ ] Topological sorting implemented.
- [ ] SCC algorithm implemented.
- [ ] Core DP patterns implemented.
- [ ] Advanced algorithm toolkit implemented.

### Problem-Solving

- [ ] Standard graph problems solved.
- [ ] Shortest-path problems solved.
- [ ] MST problems solved.
- [ ] Graph connectivity problems solved.
- [ ] Standard DP problems solved.
- [ ] Advanced optimisation problems solved.
- [ ] Unfamiliar problems approached independently.

### Engineering

- [ ] At least one graph-based engineering project completed.
- [ ] At least one DP-based engineering project completed.
- [ ] Code tested against edge cases.
- [ ] Complexity documented.
- [ ] Implementations organised for reuse.

---

# 🌌 15. The Bigger Picture — What Comes After Stage V?

Our journey through DSA is becoming increasingly interconnected. 🧠

```text
STAGE I
Computational & Algorithmic Foundations
              |
              v
STAGE II
Linear Data Structures & Problem-Solving
              |
              v
STAGE III
Algorithm Design & Optimisation
              |
              v
STAGE IV
Trees & Advanced Data Structures
              |
              v
STAGE V
Graph Theory & Advanced Algorithms
              |
              v
STAGE VI
Professional Problem Solving
```

Stage V is where several previously learned ideas start working together.

- Arrays store graph and DP states.
- Queues support BFS.
- Stacks support DFS.
- Heaps support Dijkstra and Prim.
- DSU supports Kruskal.
- Trees represent dependencies and hierarchical structures.
- Hashing helps manage states and relationships.
- Mathematical reasoning helps prove algorithm correctness.

The real objective is to stop thinking about algorithms as isolated textbook chapters.

Instead, learn to recognise how different concepts cooperate to solve a larger problem. 🚀

---

# 🔥 FINAL MESSAGE

**Graphs teach us how things connect. Dynamic Programming teaches us how to reuse knowledge. Advanced algorithms teach us how to turn difficult problems into manageable solutions.** 🧠

Stage V is not about memorising 50 algorithms.

It is about developing the ability to look at an unfamiliar problem, identify its underlying structure, select the right tools, prove your approach and build an efficient implementation. 💻

**Next destination: Module 25 — Graph Fundamentals, BFS & DFS.** 🌐
