# 🧰 Data Structures & Algorithms
## Prerequisites & Readiness Assessment

> **Programme:** 02 — Data Structures & Algorithms  
> **Document:** Prerequisites  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Entry Level:** Beginner  
> **Target Level:** Advanced Problem Solver & Systems Engineer  
> **Status:** 🟡 Prerequisites Defined — Readiness Yet to Be Assessed

---

# 🌟 01. Why Do We Need Prerequisites?

Data Structures and Algorithms combines programming, mathematics, logical reasoning and computational thinking.

Before studying advanced algorithms, we need a reliable foundation in these areas.

For example:

- Understanding pointers makes linked lists easier.
- Understanding recursion helps with trees and backtracking.
- Understanding logarithms helps with complexity analysis.
- Understanding arrays helps with heaps and hash tables.
- Understanding graphs helps with shortest-path algorithms.
- Understanding memory management helps with systems-oriented implementations.

However, **you do not need to master every prerequisite before starting DSA.**

Some concepts will be revised during the programme, and others will be introduced exactly when they become necessary.

Our objective is to identify gaps early and address them systematically. 😄

---

# 🗺️ 02. Prerequisite Categories

The programme uses six prerequisite categories.

| ID | Category | Priority |
|---|---|---|
| P01 | Programming Fundamentals | Essential |
| P02 | C++ Programming | Essential |
| P03 | Mathematics | Essential |
| P04 | Logical & Computational Thinking | Essential |
| P05 | Computer Science Fundamentals | Supporting |
| P06 | Development Environment & Tools | Supporting |

---

# 💻 03. P01 — Programming Fundamentals

**Priority:** Essential  
**Required Before:** Module 01  
**Primary Language:** C++  
**Assessment:** Programming Fundamentals Test

## Unit 01 — Basic Programming Concepts

- What is programming?
- Source code and executable programs.
- Compilation and execution.
- Syntax and semantics.
- Variables and constants.
- Identifiers and keywords.
- Statements and expressions.
- Input and output.
- Comments.

## Unit 02 — Data Types and Operators

- Integer types.
- Floating-point types.
- Character types.
- Boolean types.
- Type conversion.
- Implicit and explicit casting.
- Arithmetic operators.
- Relational operators.
- Logical operators.
- Assignment operators.
- Increment and decrement.
- Operator precedence.
- Bitwise operators.

## Unit 03 — Control Flow

- Conditional statements.
- `if`, `else if`, `else`.
- Nested conditions.
- `switch`.
- `for` loops.
- `while` loops.
- `do-while` loops.
- Nested loops.
- `break` and `continue`.

## Unit 04 — Functions

- Function declaration.
- Function definition.
- Function calls.
- Parameters and arguments.
- Return values.
- Local and global variables.
- Scope and lifetime.
- Pass by value.
- Pass by reference.
- Function overloading.
- Basic recursion.

## Unit 05 — Arrays and Strings

- One-dimensional arrays.
- Array indexing.
- Array traversal.
- Two-dimensional arrays.
- Character arrays.
- Basic string manipulation.
- Array bounds.
- Basic searching.

## Unit 06 — Pointers and References

- Memory addresses.
- Pointer declaration.
- Address-of operator.
- Dereference operator.
- Null pointers.
- Pointer arithmetic.
- References.
- Arrays and pointers.
- Passing pointers to functions.

## Unit 07 — Structures and Basic Data Organisation

- Structures.
- Members.
- Arrays of structures.
- Nested structures.
- Basic enumerations.
- Introduction to classes and objects.

### 🎯 Expected Competency

You should be able to write small programs independently using variables, conditions, loops, functions, arrays and pointers.

---

# ⚙️ 04. P02 — C++ Programming Foundations

**Priority:** Essential  
**Required Before:** Implementation-heavy modules  
**Standard:** C++17/20

C++ is our primary language because it provides direct exposure to memory, data representation, performance and low-level programming concepts.

## Unit 01 — C++ Language Fundamentals

- C++ program structure.
- Compilation process.
- Standard input/output.
- Namespaces.
- Header files.
- Constants.
- Type inference using `auto`.
- References.
- Scope resolution.

## Unit 02 — Functions and Parameter Passing

- Function overloading.
- Default arguments.
- Pass by value.
- Pass by reference.
- Pass by pointer.
- `const` correctness.
- Inline functions.
- Function templates.

## Unit 03 — Object-Oriented Foundations

- Classes and objects.
- Constructors.
- Destructors.
- Access specifiers.
- Encapsulation.
- Inheritance.
- Polymorphism.
- Composition.

Deep object-oriented programming is not a prerequisite for introductory DSA, but these foundations will support later engineering projects.

## Unit 04 — Dynamic Memory

- Stack and heap.
- Dynamic allocation.
- `new` and `delete`.
- Dynamic arrays.
- Memory leaks.
- Dangling pointers.
- Double deletion.
- Ownership.
- Basic RAII.

## Unit 05 — STL Fundamentals

The Standard Template Library is essential for practical DSA development.

### Containers

- `vector`
- `array`
- `deque`
- `list`
- `forward_list`
- `stack`
- `queue`
- `priority_queue`
- `set`
- `multiset`
- `map`
- `multimap`
- `unordered_set`
- `unordered_map`

### Algorithms

- `sort`
- `reverse`
- `find`
- `count`
- `binary_search`
- `lower_bound`
- `upper_bound`
- `min_element`
- `max_element`
- `accumulate`
- `unique`

### Supporting Concepts

- Iterators.
- Range-based loops.
- Lambda expressions.
- Templates.
- Pair and tuple.
- Custom comparators.
- Structured bindings.

**Important:** STL is a practical tool, not a replacement for understanding data structure internals. We will implement important structures ourselves before relying on their library versions.

## Unit 06 — Modern C++ Foundations

- `nullptr`.
- `constexpr`.
- Move semantics introduction.
- Smart pointers.
- `unique_ptr`.
- `shared_ptr`.
- `weak_ptr`.
- RAII.
- `std::optional` introduction.
- Basic exception handling.

### 🎯 Expected Competency

You should be able to write, compile, debug and test C++ programs and understand basic memory ownership.

---

# 📐 05. P03 — Mathematical Foundations

**Priority:** Essential  
**Required Before:** Modules 02–04

## Unit 01 — Arithmetic

- Basic arithmetic.
- Fractions.
- Negative numbers.
- Divisibility.
- Factors and multiples.
- Prime numbers.
- Remainders.
- Modular arithmetic.

## Unit 02 — Algebra

- Variables and expressions.
- Equations.
- Inequalities.
- Exponents.
- Powers.
- Logarithms.
- Polynomial expressions.
- Summations.

## Unit 03 — Discrete Mathematics

- Sets.
- Subsets.
- Set operations.
- Relations.
- Functions.
- Sequences.
- Mathematical logic.
- Propositions.
- Logical operators.

## Unit 04 — Counting

- Addition principle.
- Multiplication principle.
- Permutations.
- Combinations.
- Factorials.
- Binomial coefficients.
- Basic combinatorial reasoning.

## Unit 05 — Mathematical Proof

- Direct proof.
- Proof by contradiction.
- Proof by contrapositive.
- Mathematical induction.
- Strong induction.
- Counterexamples.

## Unit 06 — Probability Fundamentals

- Basic probability.
- Events.
- Sample spaces.
- Conditional probability.
- Expected value.

### 🎯 Expected Competency

You should be comfortable with algebraic manipulation, logarithms, basic counting, mathematical logic and simple proofs.

---

# 🧠 06. P04 — Logical & Computational Thinking

**Priority:** Essential  
**Required Before:** Module 01

This category is not about memorising programming syntax. It develops the ability to reason about computational problems.

## Unit 01 — Logical Reasoning

- Identifying conditions.
- Understanding implications.
- Recognising contradictions.
- Analysing relationships.
- Constructing logical arguments.
- Testing assumptions.

## Unit 02 — Computational Thinking

- Decomposition.
- Abstraction.
- Pattern recognition.
- Generalisation.
- Algorithmic thinking.
- State representation.

## Unit 03 — Problem Interpretation

- Reading problem statements.
- Identifying inputs.
- Identifying outputs.
- Understanding constraints.
- Identifying special cases.
- Recognising hidden assumptions.

## Unit 04 — Algorithm Construction

- Step-by-step reasoning.
- Pseudocode.
- Flowcharts.
- Decision-making.
- Repetition.
- Termination.
- Correctness.

## Unit 05 — Debugging Thinking

- Predicting execution.
- Tracing variables.
- Identifying incorrect assumptions.
- Constructing counterexamples.
- Finding logical errors.
- Verifying fixes.

### 🎯 Expected Competency

You should be able to translate a simple real-world problem into a sequence of logical computational steps.

---

# 🖥️ 07. P05 — Computer Science Fundamentals

**Priority:** Supporting  
**Required Before:** Selected advanced modules

These concepts help establish the relationship between DSA and the underlying computer system.

## Unit 01 — Computer Organisation

- CPU fundamentals.
- Registers.
- Main memory.
- Cache memory.
- RAM.
- Storage.
- Memory hierarchy.
- Basic instruction execution.

## Unit 02 — Operating System Fundamentals

- Process.
- Thread.
- Program execution.
- Process memory.
- Stack and heap.
- Virtual memory introduction.
- Scheduling introduction.
- Files and directories.

## Unit 03 — Memory Concepts

- Memory addresses.
- Bytes and bits.
- Data representation.
- Alignment.
- Contiguous memory.
- Dynamic memory allocation.
- Cache locality introduction.

## Unit 04 — Software Development Basics

- Source code.
- Compilation.
- Linking.
- Libraries.
- Debugging.
- Testing.
- Version control.
- Basic Git workflow.

### 🎯 Expected Competency

You should understand the basic relationship between programs, memory, processors and operating systems.

---

# 🛠️ 08. P06 — Development Environment & Tools

**Priority:** Supporting  
**Required Before:** Practical implementation

## Unit 01 — C++ Development Environment

- Installing or verifying a C++ compiler.
- GCC or Clang.
- C++ standard selection.
- Compilation.
- Execution.
- Compiler warnings.
- Basic build commands.

## Unit 02 — Debugging

- Reading compiler errors.
- Understanding runtime errors.
- Breakpoints.
- Step execution.
- Variable inspection.
- Stack inspection.
- GDB fundamentals.

## Unit 03 — Git and GitHub

- Repository fundamentals.
- Initialising a repository.
- Staging.
- Committing.
- Branching.
- Pulling and pushing.
- Reading project history.
- Documenting progress.

## Unit 04 — Testing and Validation

- Manual testing.
- Test cases.
- Edge cases.
- Assertions.
- Unit testing introduction.
- Sanitizers.
- Performance benchmarking.

### 🎯 Expected Competency

You should be able to maintain a small C++ project, compile it, debug errors and record your progress using Git.

---

# 🔗 09. Prerequisite Dependency Map

The following relationships indicate which foundations support later DSA concepts.

| Foundation | Supported DSA Topics |
|---|---|
| Variables and data types | All implementations |
| Conditions and loops | Algorithm construction |
| Functions | Modular algorithms |
| Arrays | Arrays, heaps, sorting and matrices |
| Pointers | Linked lists, trees and graphs |
| Recursion | Trees, backtracking and DP |
| Mathematical induction | Correctness proofs |
| Logarithms | Complexity analysis and binary search |
| Summations | Complexity analysis |
| Dynamic memory | Linked structures and custom containers |
| STL | Practical implementation |
| Memory organisation | Performance and systems applications |
| Graph fundamentals | BFS, DFS and advanced graph algorithms |

### Important Dependency Relationships

```text
Programming Fundamentals
        |
        v
C++ Foundations
        |
        +-------------------+
        |                   |
        v                   v
Arrays & Strings       Pointers & Memory
        |                   |
        v                   v
Linear Structures      Linked Structures
        |                   |
        +---------+---------+
                  |
                  v
           Core DSA Concepts
                  |
        +---------+---------+
        |                   |
        v                   v
   Trees & Heaps        Graphs
        |                   |
        +---------+---------+
                  |
                  v
        Advanced Algorithms
                  |
                  v
         Engineering Projects
```

Mathematics, logical reasoning and complexity analysis support the entire pathway.

---

# 🧪 10. Diagnostic Readiness Assessment

Before beginning the main DSA training, complete this assessment.

**Purpose:** Identify knowledge gaps and determine where revision is necessary.

This is a diagnostic assessment, not a university examination.

Do not use external solutions while attempting it.

## Section A — Programming Fundamentals

**Q1.** What is the difference between a variable declaration and initialisation?

**Q2.** What is the output?

```cpp
int x = 5;

for (int i = 0; i < 3; i++) {
    x += i;
}

cout << x;
```

**Q3.** What is the difference between `while` and `do-while`?

**Q4.** Write a function that returns the maximum of two integers.

**Q5.** What is the difference between an array and an individual variable?

**Q6.** Explain the difference between pass by value and pass by reference.

**Q7.** What does a pointer store?

**Q8.** What is the purpose of `nullptr`?

## Section B — C++ Fundamentals

**Q9.** What is the difference between `vector<int>` and `int arr[10]`?

**Q10.** What is the purpose of a reference in C++?

**Q11.** Explain the difference between stack and heap memory.

**Q12.** What is a memory leak?

**Q13.** What does `const` mean when applied to a variable?

**Q14.** What is the purpose of an iterator?

**Q15.** What is the difference between `map` and `unordered_map`?

## Section C — Mathematics

**Q16.** Calculate:

\[
2^5 + 3^2
\]

**Q17.** Simplify:

\[
\log_2(32)
\]

**Q18.** What is the value of:

\[
5!
\]

**Q19.** How many ways can three distinct objects be arranged?

**Q20.** What is the difference between a permutation and a combination?

**Q21.** Find the GCD of 24 and 36.

**Q22.** Explain mathematical induction in your own words.

## Section D — Logical Thinking

**Q23.** What is the next number?

\[
2,\ 4,\ 8,\ 16,\ ?
\]

**Q24.** How would you determine whether a number is prime?

**Q25.** How would you find the largest element in an array?

**Q26.** How would you detect duplicate elements in a collection?

**Q27.** If a loop executes once for every element of an array, what is its approximate time complexity?

**Q28.** Why should an algorithm have a termination condition?

## Section E — Algorithmic Foundations

**Q29.** What is an algorithm?

**Q30.** What is the difference between time and space complexity?

**Q31.** What is the basic idea behind binary search?

**Q32.** Why is binary search generally unsuitable for an unsorted array?

**Q33.** What is recursion?

**Q34.** What is the purpose of a base case?

**Q35.** Why might a nested loop have quadratic complexity?

---

# 📊 11. Readiness Evaluation

Each question is worth one mark.

| Score | Readiness | Recommended Action |
|---|---|---|
| 0–10 | 🔴 Foundation Gap | Complete foundational revision |
| 11–20 | 🟠 Developing | Revise programming and mathematics |
| 21–27 | 🟡 Nearly Ready | Address specific weak areas |
| 28–32 | 🟢 Ready | Begin DSA with targeted revision |
| 33–35 | 🏆 Strong Foundation | Begin DSA and advance progressively |

**Important:** A high score does not automatically establish programming proficiency. Practical implementation must also be evaluated.

## Practical Readiness Test

Complete these five small programming tasks:

1. Write a program to reverse an integer.
2. Find the largest and second-largest elements in an array.
3. Write a function to check whether a number is prime.
4. Implement linear search.
5. Implement binary search on a sorted array.

### Practical Evaluation Criteria

| Criterion | What to Check |
|---|---|
| Correctness | Does the program produce correct output? |
| Logic | Can you explain the algorithm? |
| Implementation | Can you write it without copying? |
| Edge cases | Does it handle boundary inputs? |
| Complexity | Can you analyse its performance? |

---

# 🎯 12. Remedial Learning Strategy

If a prerequisite is weak, we will address it before depending on it in advanced modules.

| Weak Area | Remedial Action |
|---|---|
| Loops | Practise iteration and nested-loop problems |
| Functions | Build modular programs |
| Arrays | Practise traversal, searching and updating |
| Pointers | Study addresses, references and memory diagrams |
| Recursion | Trace small recursive functions |
| Mathematics | Revise logarithms, summations and counting |
| Complexity | Analyse simple loops and algorithms |
| STL | Implement and use standard containers |
| Debugging | Practise compiler errors and dry runs |

### Remedial Rule

We will not restart the entire programming curriculum because of one weak topic.

Only the missing prerequisite will be revised, tested and marked ready.

This keeps the learning process efficient.

---

# 🏁 13. Entry Criteria for DSA

You can begin Module 01 when you can:

- Write basic C++ programs independently.
- Use conditions and loops.
- Define and call functions.
- Work with arrays and strings.
- Understand basic pointers and references.
- Explain basic mathematical notation.
- Solve simple logical problems.
- Understand what an algorithm is.
- Compile and execute a C++ program.

You do not need to master advanced mathematics, STL, object-oriented programming or operating-system internals before beginning.

These will be developed progressively.

---

# 🚀 Final Readiness Statement

The purpose of this prerequisite document is to establish a reliable starting point.

We will identify what you already know, strengthen what is weak and avoid wasting time revising concepts you have already mastered.

**BUILD THE FOUNDATION. UNDERSTAND THE MECHANISM. DEVELOP THE REASONING. MASTER THE ALGORITHM.** 🔥

---

**Programme:** 02 — Data Structures & Algorithms  
**Document:** Prerequisites & Readiness Assessment  
**File:** `00-programme-overview/prerequisites.md`  
**Status:** 🟡 Prerequisites Defined — Diagnostic Assessment Pending
