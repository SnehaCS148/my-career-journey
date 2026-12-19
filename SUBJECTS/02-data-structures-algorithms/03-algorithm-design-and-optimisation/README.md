# ⚙️ Stage III — Algorithm Design & Optimisation

> **Subject:** Data Structures & Algorithms  
> **Stage:** III of VI  
> **Modules:** 14–19  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty Progression:** Intermediate → Advanced  
> **Core Objective:** Develop the ability to design, analyse, optimise and implement algorithms for complex computational problems.

---

# 🧠 1. Welcome to Stage III

Congratulations on completing Stage II — Linear Data Structures & Problem-Solving Patterns! 🎉

You have studied how data is organised, stored, accessed and manipulated using arrays, strings, linked lists, stacks, queues, deques and hash-based data structures.

Now comes an important question:

**How do we use these data structures to solve computational problems efficiently?** 🤔

Imagine you have an array containing one million numbers and need to find a particular element.

You could examine every element one by one.

But what if the array is sorted?

Could you eliminate half of the remaining search space after every comparison?

Absolutely! 🔥

That's the intuition behind Binary Search.

Now imagine you have thousands of records that need to be arranged in a particular order.

Would you compare every possible pair repeatedly, or would you choose an algorithm designed to organise the data efficiently?

That's where Sorting Algorithms enter the picture.

And what happens when a problem requires selecting the best available choice, dividing a problem into smaller possibilities or exploring multiple candidate solutions?

That's where Greedy Algorithms and Backtracking become useful.

**Stage III is about developing the intelligence to select the right algorithm for the right problem.** 🧠

---

# 🎯 2. Stage III Learning Objectives

By completing this stage, you should be able to:

1. Understand fundamental algorithm-design techniques.
2. Select suitable searching algorithms.
3. Master Binary Search and its advanced patterns.
4. Understand sorting algorithms and their trade-offs.
5. Analyse sorting complexity and stability.
6. Solve problems using order statistics.
7. Apply prefix sums and difference arrays.
8. Answer range-query problems efficiently.
9. Understand intervals and scheduling problems.
10. Apply sweep-line techniques.
11. Design greedy algorithms.
12. Prove or justify greedy choices.
13. Understand backtracking.
14. Solve constraint-satisfaction problems.
15. Develop brute-force solutions before optimisation.
16. Analyse time and auxiliary-space complexity.
17. Implement algorithms using modern C++20.
18. Recognise algorithmic patterns in unfamiliar problems.
19. Connect algorithm design with practical systems engineering.
20. Develop independent problem-solving ability.

---

# 🗺️ 3. Stage III — Module Structure

Stage III consists of exactly six major modules.

| Module | Module Name | Primary Focus |
|---|---|---|
| 14 | Searching Algorithms & Binary Search Patterns | Efficient searching and search-space reduction |
| 15 | Sorting Algorithms & Order Statistics | Data ordering, sorting techniques and selection |
| 16 | Prefix Sum, Difference Arrays & Range Queries | Efficient range calculations and updates |
| 17 | Intervals, Sweep Line & Scheduling | Interval processing and event-based algorithms |
| 18 | Greedy Algorithms & Optimisation Strategies | Locally optimal decisions and global optimisation |
| 19 | Backtracking & Constraint Satisfaction | Systematic exploration and constraint-based search |

Each module develops a different aspect of algorithmic problem solving.

---

# 📘 4. Module 14 — Searching Algorithms & Binary Search Patterns

**Core Objective:** Learn how to locate information efficiently in collections and computational search spaces.

Searching is one of the most fundamental operations in computer science.

Imagine searching for a particular name in an unsorted list.

You may need to inspect every element.

But if the data is sorted, you can repeatedly eliminate half of the remaining search space.

This is the foundation of Binary Search.

## Core Learning Domains

### 1. Searching Fundamentals

- Introduction to searching.
- Search problems and input constraints.
- Linear Search.
- Iterative searching.
- Recursive searching.
- Search termination conditions.
- Successful and unsuccessful searches.
- Search complexity.

### 2. Binary Search Fundamentals

- Sorted-data requirements.
- Binary Search intuition.
- Search interval.
- Middle-element calculation.
- Left and right boundaries.
- Iterative Binary Search.
- Recursive Binary Search.
- Loop invariants.
- Correctness reasoning.
- Overflow-safe midpoint calculation.

### 3. Binary Search Variations

- First occurrence.
- Last occurrence.
- Lower Bound.
- Upper Bound.
- First element greater than or equal to a target.
- Last element less than or equal to a target.
- Counting occurrences.
- Searching in duplicate-containing arrays.
- Finding insertion positions.

### 4. Binary Search on Answers

- Monotonic predicates.
- Feasibility checking.
- Minimum feasible answer.
- Maximum feasible answer.
- Search-space reduction.
- Parametric Search.
- Optimisation using Binary Search.

### 5. Advanced Binary Search Patterns

- Search in rotated sorted arrays.
- Finding minimum in rotated arrays.
- Peak element problems.
- Binary Search on two-dimensional matrices.
- Binary Search on mathematical answer spaces.
- Binary Search over continuous domains.
- Search in nearly sorted arrays.
- Binary Search with custom predicates.

### 6. Searching Applications

- Database lookup concepts.
- Sorted data retrieval.
- Resource allocation.
- Capacity optimisation.
- Scheduling feasibility.
- Search in large computational spaces.

## Expected Competencies

By the end of Module 14, you should be able to:

- Implement Linear and Binary Search independently.
- Explain Binary Search correctness.
- Derive logarithmic search complexity.
- Handle duplicates and boundary conditions.
- Recognise monotonic search spaces.
- Solve Binary Search on Answer problems.
- Select an appropriate searching technique.

---

# 📘 5. Module 15 — Sorting Algorithms & Order Statistics

**Core Objective:** Understand how data can be arranged efficiently and how elements can be selected according to their relative positions.

Sorting is not simply arranging numbers from smallest to largest.

It is a fundamental computational operation that supports searching, grouping, scheduling, ranking and data processing.

## Core Learning Domains

### 1. Sorting Fundamentals

- Introduction to sorting.
- Ascending and descending order.
- Comparison-based sorting.
- Internal and external sorting concepts.
- Stable and unstable sorting.
- In-place and out-of-place sorting.
- Adaptive sorting.
- Sorting complexity.

### 2. Elementary Sorting Algorithms

- Bubble Sort.
- Selection Sort.
- Insertion Sort.
- Algorithm tracing.
- Comparison counting.
- Swap counting.
- Best, average and worst cases.
- Stability analysis.

### 3. Efficient Sorting Algorithms

- Merge Sort.
- Quick Sort.
- Heap Sort.
- Divide-and-conquer sorting.
- Partitioning.
- Pivot selection.
- Merging.
- Recursive sorting.
- Complexity analysis.

### 4. Non-Comparison Sorting

- Counting Sort.
- Radix Sort.
- Bucket Sort.
- Key-range considerations.
- Digit-based sorting.
- Distribution-based sorting.
- Complexity trade-offs.

### 5. Order Statistics

- Minimum and maximum.
- Kth smallest element.
- Kth largest element.
- Median.
- Selection problems.
- Quickselect.
- Partial sorting.
- Heap-based selection connections.

### 6. Practical Sorting

- Custom comparators.
- Sorting structures.
- Sorting pairs.
- Multi-key sorting.
- C++ `std::sort`.
- C++ `std::stable_sort`.
- Python sorting.
- Sorting performance.
- Algorithm selection.

## Expected Competencies

By the end of Module 15, you should be able to:

- Implement major sorting algorithms.
- Explain sorting behaviour through dry runs.
- Compare sorting algorithms mathematically.
- Understand stability and in-place behaviour.
- Solve order-statistics problems.
- Select appropriate sorting techniques.
- Use standard-library sorting tools correctly.

---

# 📘 6. Module 16 — Prefix Sum, Difference Arrays & Range Queries

**Core Objective:** Learn how to answer repeated range-based questions efficiently.

Imagine an array containing daily sales figures.

You need to answer hundreds of questions such as:

"What were the total sales between day 10 and day 50?"

Calculating the sum repeatedly by traversing the entire range can be expensive.

Prefix sums allow us to preprocess the array and answer many range-sum queries efficiently.

## Core Learning Domains

### 1. Prefix Sum Fundamentals

- Introduction to cumulative sums.
- Prefix-sum construction.
- Prefix-sum arrays.
- Prefix-sum indexing.
- Inclusive and exclusive ranges.
- Range-sum queries.
- Empty-prefix handling.
- Complexity analysis.

### 2. Prefix Sum Variations

- One-dimensional prefix sums.
- Two-dimensional prefix sums.
- Prefix products where appropriate.
- Prefix frequency arrays.
- Prefix XOR.
- Prefix minimum and maximum concepts.
- Prefix-based mathematical transformations.

### 3. Difference Arrays

- Introduction to difference arrays.
- Difference-array construction.
- Range increment operations.
- Point reconstruction.
- Multiple range updates.
- Boundary management.
- Prefix reconstruction.
- Complexity analysis.

### 4. Advanced Range Techniques

- Range-query preprocessing.
- Static versus dynamic queries.
- Sparse Table introduction.
- Range Minimum Query.
- Idempotent operations.
- Offline query processing.
- Fenwick Tree introduction.
- Segment Tree introduction.

### 5. Prefix-Sum Problem Patterns

- Subarray sum.
- Subarray sum equals K.
- Prefix-sum hashing.
- Subarray divisibility.
- Equilibrium index.
- Range-frequency queries.
- Cumulative frequency.
- Two-dimensional region sums.

### 6. Engineering Applications

- Analytics systems.
- Financial data processing.
- Image region calculations.
- Range-update systems.
- Cumulative monitoring.
- Sensor-data analysis.

## Expected Competencies

By the end of Module 16, you should be able to:

- Construct prefix-sum arrays.
- Answer static range-sum queries efficiently.
- Apply difference arrays for repeated updates.
- Solve subarray-sum problems.
- Understand multidimensional prefix sums.
- Recognise suitable range-query techniques.
- Understand the purpose of Fenwick and Segment Trees.

**Scope distinction:** Detailed advanced implementation of Fenwick Trees and Segment Trees belongs to Module 22, while this module introduces their role in range-query problem solving.

---

# 📘 7. Module 17 — Intervals, Sweep Line & Scheduling

**Core Objective:** Understand how to solve problems involving overlapping ranges, time periods, geometric boundaries and event ordering.

Consider a college timetable.

Multiple classes may be scheduled during overlapping time periods.

You need to determine:

- Which classes overlap?
- How many rooms are required?
- What is the maximum number of simultaneous activities?
- How can conflicts be resolved?

These are interval and scheduling problems.

## Core Learning Domains

### 1. Interval Fundamentals

- Introduction to intervals.
- Closed and open intervals.
- Start and end points.
- Interval representation.
- Overlapping intervals.
- Non-overlapping intervals.
- Adjacent intervals.
- Interval comparison.
- Sorting intervals.

### 2. Interval Operations

- Interval merging.
- Inserting intervals.
- Removing intervals.
- Overlap detection.
- Intersection of intervals.
- Union of intervals.
- Interval containment.
- Gap detection.
- Disjoint interval construction.

### 3. Greedy Interval Problems

- Activity selection.
- Meeting scheduling.
- Minimum meeting rooms.
- Maximum non-overlapping intervals.
- Interval removal.
- Scheduling by finish time.
- Resource allocation.
- Deadline scheduling.

### 4. Sweep-Line Fundamentals

- Introduction to sweep-line algorithms.
- Event representation.
- Event sorting.
- Start and end events.
- Event processing.
- Active-set maintenance.
- Coordinate compression.
- Boundary handling.

### 5. Advanced Sweep-Line Applications

- Maximum simultaneous intervals.
- Skyline problem.
- Geometric intersection concepts.
- Overlap counting.
- Coverage analysis.
- Event-driven computation.
- Multidimensional sweep-line concepts.

### 6. Scheduling Engineering

- CPU scheduling connections.
- Task scheduling.
- Resource allocation.
- Time-window management.
- Event processing.
- Scheduling constraints.

## Expected Competencies

By the end of Module 17, you should be able to:

- Represent intervals mathematically.
- Detect and merge overlapping intervals.
- Solve activity-selection problems.
- Analyse scheduling conflicts.
- Understand event-based processing.
- Implement sweep-line algorithms.
- Handle boundary conditions correctly.

---

# 📘 8. Module 18 — Greedy Algorithms & Optimisation Strategies

**Core Objective:** Learn how to construct efficient solutions by making locally optimal decisions under suitable conditions.

Imagine you have a limited amount of money and several items to purchase.

You want to maximise the value obtained.

A greedy algorithm repeatedly makes a choice according to a specified local strategy.

But here's the catch:

**A locally optimal choice does not always produce a globally optimal solution.** 🧠

Understanding when greedy algorithms work is one of the most important parts of this module.

## Core Learning Domains

### 1. Greedy Fundamentals

- Introduction to greedy algorithms.
- Local optimisation.
- Global optimisation.
- Greedy-choice property.
- Optimal substructure.
- Greedy algorithm construction.
- Greedy correctness.
- Greedy failure cases.

### 2. Greedy Design and Proof Techniques

- Exchange arguments.
- Staying-ahead arguments.
- Cut-and-paste reasoning.
- Exchange-based correctness proofs.
- Greedy-choice verification.
- Counterexample construction.
- Mathematical justification.

### 3. Classic Greedy Algorithms

- Activity selection.
- Fractional Knapsack.
- Job sequencing.
- Interval scheduling.
- Minimum coin-change considerations.
- Huffman coding.
- Optimal merge patterns.
- Scheduling optimisation.

### 4. Advanced Greedy Patterns

- Sorting-based greedy strategies.
- Heap-based greedy strategies.
- Two-pointer greedy approaches.
- Resource allocation.
- Deadline optimisation.
- Minimum-cost selection.
- Greedy graph algorithm connections.

### 5. Greedy Versus Other Techniques

- Greedy versus brute force.
- Greedy versus dynamic programming.
- Greedy versus backtracking.
- Greedy versus divide and conquer.
- Conditions for greedy correctness.
- Identifying unsuitable greedy strategies.

### 6. Practical Applications

- Scheduling.
- Resource allocation.
- Compression.
- Network design.
- Load balancing.
- Cost optimisation.
- Logistics.

## Expected Competencies

By the end of Module 18, you should be able to:

- Recognise greedy problems.
- Develop greedy strategies.
- Identify when greedy approaches fail.
- Construct correctness arguments.
- Use sorting and heaps in greedy solutions.
- Compare greedy algorithms with alternatives.
- Implement classic greedy algorithms.

---

# 📘 9. Module 19 — Backtracking & Constraint Satisfaction

**Core Objective:** Learn how to explore possible solutions systematically while rejecting invalid choices as early as possible.

Imagine solving Sudoku.

You select an empty cell, try a possible number and check whether it violates the puzzle rules.

If it violates a constraint, you reject that choice.

If later choices lead to a dead end, you return to an earlier decision and try another possibility.

This is backtracking.

## Core Learning Domains

### 1. Backtracking Fundamentals

- Introduction to backtracking.
- Search-space exploration.
- Candidate solutions.
- Decision trees.
- Choice and constraint.
- Base conditions.
- Recursive exploration.
- Undoing decisions.
- Backtracking versus ordinary recursion.

### 2. Backtracking Design

- State representation.
- Candidate generation.
- Validity checking.
- Constraint checking.
- Recursive transitions.
- Termination conditions.
- Pruning.
- Search-space reduction.

### 3. Fundamental Backtracking Problems

- Generate subsets.
- Generate permutations.
- Generate combinations.
- Combination Sum.
- Subset Sum.
- Permutations with duplicates.
- Unique combinations.
- String partitioning.

### 4. Constraint-Satisfaction Problems

- N-Queens.
- Sudoku Solver.
- Graph colouring.
- Rat in a Maze.
- Knight's Tour.
- Word search.
- Constraint-based placement.

### 5. Advanced Backtracking Techniques

- Branch and Bound introduction.
- Pruning strategies.
- Symmetry reduction.
- Constraint propagation introduction.
- Search-order optimisation.
- Bitmask-based state representation.
- Backtracking complexity analysis.

### 6. Backtracking Applications

- Puzzle solving.
- Scheduling constraints.
- Combinatorial search.
- Configuration generation.
- Resource-placement problems.
- Automated planning concepts.

## Expected Competencies

By the end of Module 19, you should be able to:

- Represent a search space.
- Develop recursive decision trees.
- Implement choice-explore-undo logic.
- Apply constraints.
- Prune invalid branches.
- Solve classic combinatorial problems.
- Analyse exponential search spaces.
- Understand when backtracking is appropriate.

**Scope distinction:** Dynamic Programming is Module 27, and advanced optimisation using Branch and Bound is introduced here without attempting to cover every advanced optimisation technique.

---

# 🔗 10. Integrated Algorithmic Problem-Solving Patterns

The six modules should not be studied as isolated topics.

Real problems frequently combine multiple techniques.

| Pattern | Primary Module | Supporting Concepts |
|---|---|---|
| Binary Search on Answer | 14 | Monotonicity, feasibility |
| Sorting + Two Pointers | 15 | Arrays, searching |
| Quickselect | 15 | Partitioning, order statistics |
| Prefix Sum + Hashing | 16 | Hash maps, subarrays |
| Difference Array + Prefix Sum | 16 | Range updates |
| Sorting + Sweep Line | 17 | Events, intervals |
| Greedy + Heap | 18 | Priority queues |
| Greedy + Sorting | 18 | Ordering, scheduling |
| Backtracking + Pruning | 19 | Recursion, constraints |
| Backtracking + Bitmask | 19 | Bit manipulation |
| Interval Scheduling + Greedy | 17–18 | Sorting, optimisation |

The objective is to recognise which concepts can work together to solve a problem efficiently.

---

# 📐 11. Complexity Analysis and Algorithm Selection

Every algorithm should be evaluated using mathematical reasoning.

Important complexity classes:

| Complexity | Interpretation | Example |
|---|---|---|
| O(1) | Constant | Array element access |
| O(log n) | Logarithmic | Binary Search |
| O(n) | Linear | Linear Search |
| O(n log n) | Linearithmic | Merge Sort |
| O(n²) | Quadratic | Basic Bubble Sort |
| O(n³) | Cubic | Some triple-loop algorithms |
| O(2ⁿ) | Exponential | Subset enumeration |
| O(n!) | Factorial | Full permutation enumeration |

These are representative examples, and actual complexity depends on the algorithm and its assumptions.

## Algorithm Selection Questions

Before selecting an algorithm, ask:

1. What is the input size?
2. What are the input constraints?
3. Is the input sorted?
4. Is preprocessing allowed?
5. Are repeated queries involved?
6. Is the answer required to be exact?
7. Can the search space be reduced?
8. Is there a monotonic property?
9. Does the problem involve overlapping intervals?
10. Can a greedy strategy be proven correct?
11. Must all candidate solutions be explored?
12. What are the memory constraints?

Algorithm selection should be based on the problem's mathematical structure, not merely on familiarity with an algorithm.

---

# 💻 12. C++20 Implementation Standards

C++20 is the primary language for implementation throughout Stage III.

## Important Programming Areas

- Functions and modular code.
- References and const correctness.
- STL containers.
- Iterators.
- Lambda expressions.
- Custom comparators.
- Recursive functions.
- Standard algorithms.
- Sorting utilities.
- Binary-search utilities.
- Hash-based containers.
- Heap and priority-queue utilities.
- Integer overflow considerations.
- Memory management.
- Debugging and testing.

## Important Standard Library Components

| Header | Important Components |
|---|---|
| `<algorithm>` | `sort`, `stable_sort`, `lower_bound`, `upper_bound` |
| `<vector>` | Dynamic arrays |
| `<array>` | Fixed-size arrays |
| `<numeric>` | `accumulate`, `partial_sum` |
| `<unordered_map>` | Hash maps |
| `<unordered_set>` | Hash sets |
| `<map>` | Ordered maps |
| `<set>` | Ordered sets |
| `<queue>` | Queues and priority queues |
| `<deque>` | Double-ended queues |
| `<bit>` | C++20 bit operations |

You should understand the underlying algorithm before relying on a library function.

---

# 🎓 13. Four Integrated Learning Perspectives

Every relevant module should connect four learning perspectives.

## 13.1 AKTU Examination Preparation

Develop the ability to answer:

- Definitions.
- Algorithm explanations.
- Flowcharts and diagrams.
- Pseudocode.
- Mathematical derivations.
- Complexity calculations.
- Programming questions.
- Numerical exercises.
- Previous-year questions.
- Mock examinations.

Focus on clear explanations and accurate algorithm tracing.

## 13.2 GATE Preparation

Develop:

- Mathematical reasoning.
- Algorithm tracing.
- Complexity analysis.
- Correctness arguments.
- Data-structure selection.
- Edge-case analysis.
- MCQ, MSQ and NAT solving ability.

Use the official GATE CSE syllabus to determine the relevant examination scope.

## 13.3 Industry and LeetCode Preparation

Develop:

- Pattern recognition.
- Brute-force development.
- Optimisation.
- Coding speed.
- Correctness.
- Interview communication.
- Constraint analysis.
- Trade-off evaluation.

Problem difficulty should progress from Easy to Medium to Hard.

## 13.4 Systems Engineering and Open Source

Connect algorithmic concepts with:

- Linux systems.
- Android/AOSP.
- Native C++ development.
- Memory-efficient processing.
- File-system operations.
- Scheduling.
- Search and retrieval.
- Data-processing pipelines.
- Performance optimisation.
- Open-source project contributions.

These connections should be practical and relevant rather than forced into every concept.

---

# 🧪 14. Five Assessment Framework

Each module should use five assessment levels.

| Assessment | Focus | What It Measures |
|---|---|---|
| A1 | Concept Test | Conceptual understanding |
| A2 | Mathematical Test | Mathematical and analytical reasoning |
| A3 | Implementation Test | Programming and implementation |
| A4 | Problem-Solving Test | Independent algorithmic thinking |
| A5 | Engineering Challenge | Practical design and engineering ability |

## Assessment Expectations

### A1 — Concept Test

- Definitions.
- Algorithm properties.
- Concept comparisons.
- Correctness conditions.
- Terminology.

### A2 — Mathematical Test

- Complexity calculations.
- Recurrence-related reasoning where relevant.
- Search-space analysis.
- Mathematical proofs.
- Algorithm tracing.

### A3 — Implementation Test

- C++20 implementations.
- Edge-case handling.
- Correct output.
- Code quality.
- Complexity requirements.

### A4 — Problem-Solving Test

- Unfamiliar problems.
- Brute-force development.
- Optimisation.
- Pattern recognition.
- Correctness reasoning.

### A5 — Engineering Challenge

- Practical application.
- Design decisions.
- Performance evaluation.
- Testing.
- Debugging.
- Documentation.

---

# 🏆 15. Mastery Levels

Track learning mastery independently from documentation completion.

| Level | Status | Demonstrated Ability |
|---|---|---|
| L0 | Not Started | Concept has not been studied |
| L1 | Concepts Understood | Can explain the fundamental ideas |
| L2 | Implementation Completed | Can implement the relevant algorithms |
| L3 | Standard Problems Solved | Can solve familiar problems independently |
| L4 | Unfamiliar Problems Solved | Can apply concepts to new problems |
| L5 | Advanced Mastery Demonstrated | Can design, analyse and optimise advanced solutions |

A completed README does not automatically mean the corresponding module has been mastered.

---

# 🧩 16. Problem Bank and Practice Requirements

Target approximately 90 curated exercises per module.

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

Across six modules, this gives a target of approximately 540 exercises.

Every significant coding problem should follow the established problem-solution standard:

1. Problem identification.
2. Concept and pattern.
3. Problem statement.
4. Input and output.
5. Constraints.
6. Brute-force intuition.
7. Brute-force C++ implementation.
8. Brute-force complexity.
9. Bottleneck identification.
10. Optimised approach.
11. Optimised C++ implementation.
12. Detailed dry run.
13. Correctness explanation or proof.
14. Time and space complexity.
15. Edge cases.
16. Common mistakes.
17. Alternative approaches where useful.
18. Related variations.
19. Independent challenge.

Problems should be curated, deduplicated and tagged according to the concepts they teach.

---

# 🏗️ 17. Stage III Engineering Project Ideas

Practical projects should connect algorithmic knowledge with real engineering problems.

## Project 1 — Search Engine Simulator

**Relevant Modules:** 14, 16

Build a simple search engine that supports:

- Data indexing.
- Search queries.
- Keyword lookup.
- Prefix-based search.
- Search-result ranking concepts.
- Query optimisation.

## Project 2 — Sorting and Benchmarking Laboratory

**Relevant Modules:** 15

Build a benchmarking application that compares:

- Bubble Sort.
- Selection Sort.
- Insertion Sort.
- Merge Sort.
- Quick Sort.
- Heap Sort.
- Standard-library sorting.

Measure:

- Execution time.
- Comparisons.
- Swaps.
- Memory usage where measurable.
- Behaviour across different input distributions.

## Project 3 — Range Query Engine

**Relevant Modules:** 16

Build a system supporting:

- Array preprocessing.
- Range-sum queries.
- Range updates.
- Prefix sums.
- Difference arrays.
- Query benchmarking.

## Project 4 — Interval and Scheduling Engine

**Relevant Modules:** 17, 18

Build an application that manages:

- Meeting schedules.
- Overlapping intervals.
- Room allocation.
- Task deadlines.
- Resource availability.
- Scheduling conflicts.

## Project 5 — Constraint Solver

**Relevant Modules:** 19

Build a constraint-solving application supporting:

- Candidate generation.
- Constraint validation.
- Recursive exploration.
- Backtracking.
- Search pruning.
- Solution verification.

## Project 6 — Algorithm Design Laboratory

**Relevant Modules:** 14–19

Build a unified application that allows users to:

- Select an algorithm.
- Provide input.
- Execute the algorithm.
- Visualise intermediate states.
- Measure performance.
- Compare alternative approaches.
- Inspect complexity.

---

# 🧠 18. Independent Problem-Solving Framework

For every unfamiliar problem, follow this process.

## Step 1 — Observe

Understand:

- What is given?
- What is required?
- What are the constraints?
- What are the input properties?

## Step 2 — Decompose

Break the problem into smaller parts.

Identify:

- Repeated operations.
- Possible bottlenecks.
- Useful invariants.
- Mathematical relationships.

## Step 3 — Develop a Brute-Force Solution

Before optimisation:

- Find a straightforward approach.
- Write the algorithm.
- Implement it.
- Analyse its complexity.
- Identify why it may be inefficient.

## Step 4 — Identify the Appropriate Technique

Ask whether the problem involves:

- Searching.
- Sorting.
- Range queries.
- Intervals.
- Greedy choices.
- Recursive exploration.
- Constraints.

## Step 5 — Optimise

Find opportunities to:

- Reduce repeated work.
- Preprocess information.
- Reduce search space.
- Use suitable data structures.
- Eliminate unnecessary computations.

## Step 6 — Prove and Verify

Check:

- Correctness.
- Boundary conditions.
- Edge cases.
- Complexity.
- Alternative solutions.

## Step 7 — Engineer

Write clean, maintainable C++20 code.

Test it using:

- Normal inputs.
- Minimum inputs.
- Maximum inputs.
- Duplicate values.
- Boundary conditions.
- Adversarial cases.

---

# 📈 19. Stage III Progress Tracker

Update this table as you complete each module.

| Module | Name | Documentation | A1–A5 | Mastery |
|---|---|---|---|---|
| 14 | Searching Algorithms & Binary Search Patterns | ⬜ | ⬜ | L0 |
| 15 | Sorting Algorithms & Order Statistics | ⬜ | ⬜ | L0 |
| 16 | Prefix Sum, Difference Arrays & Range Queries | ⬜ | ⬜ | L0 |
| 17 | Intervals, Sweep Line & Scheduling | ⬜ | ⬜ | L0 |
| 18 | Greedy Algorithms & Optimisation Strategies | ⬜ | ⬜ | L0 |
| 19 | Backtracking & Constraint Satisfaction | ⬜ | ⬜ | L0 |

**Documentation Status:** Track whether the learning material is complete.

**Assessment Status:** Track whether A1–A5 have been completed.

**Mastery Status:** Track demonstrated understanding and implementation ability.

These are three separate measurements.

---

# 🏁 20. Stage III Completion Criteria

Stage III is complete when you can demonstrate the following.

## Algorithmic Foundations

- [ ] Understand searching algorithms.
- [ ] Master Binary Search.
- [ ] Understand sorting algorithms.
- [ ] Understand order statistics.
- [ ] Master prefix sums.
- [ ] Understand difference arrays.
- [ ] Solve range-query problems.
- [ ] Understand interval algorithms.
- [ ] Implement sweep-line techniques.
- [ ] Design greedy algorithms.
- [ ] Justify greedy choices.
- [ ] Implement backtracking algorithms.
- [ ] Solve constraint-satisfaction problems.

## Programming Ability

- [ ] Implement searching algorithms independently.
- [ ] Implement major sorting algorithms.
- [ ] Implement prefix-sum solutions.
- [ ] Implement difference-array solutions.
- [ ] Solve interval problems.
- [ ] Implement greedy strategies.
- [ ] Implement recursive backtracking.
- [ ] Use C++20 standard-library utilities correctly.

## Independent Problem Solving

- [ ] Develop brute-force solutions.
- [ ] Identify computational bottlenecks.
- [ ] Select suitable algorithmic techniques.
- [ ] Optimise inefficient solutions.
- [ ] Explain correctness.
- [ ] Analyse complexity.
- [ ] Solve unfamiliar problems independently.

## Engineering Ability

- [ ] Complete relevant practical projects.
- [ ] Write maintainable code.
- [ ] Test edge cases.
- [ ] Benchmark algorithms.
- [ ] Explain performance trade-offs.
- [ ] Document engineering decisions.
- [ ] Demonstrate A1–A5 assessment mastery.

---

# 🚀 21. Final Mission — Become an Algorithm Designer

Stage III marks an important transition in your DSA journey.

Until now, much of your learning has focused on understanding and organising data.

Now, your attention shifts towards designing efficient computational solutions.

A beginner knows how to search an array.

A programmer knows how to implement Binary Search.

A computer scientist understands why Binary Search works and how its complexity is derived.

An engineer knows when to use it, when not to use it and how to integrate it into a larger system.

The same progression applies to sorting, range queries, intervals, greedy algorithms and backtracking.

Your objective is not to memorise hundreds of algorithms.

Your objective is to understand the underlying principles well enough to develop solutions independently.

**Don't just learn algorithms. Learn how to think algorithmically.** 🧠

**Don't just optimise code. Understand why the optimisation works.** ⚙️

**Don't just solve familiar problems. Develop the ability to solve unfamiliar ones.** 🚀

---

# 🎯 Stage III Begins Here

**Next Module:**

## Module 14 — Searching Algorithms & Binary Search Patterns

Your first mission:

Understand how a computer searches for information, why Linear Search can become expensive and how Binary Search reduces the search space mathematically.

Let's turn problem-solving into an engineering skill. 🔥
