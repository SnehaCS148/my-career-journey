# Programming Fundamentals

> **Teach the computer exactly what you mean. It is extremely literal.
> 😅**

## 🌷 What is this subject, and why should I care?

Programming is the practice of expressing a solution as precise
instructions a computer can execute. It develops the habits used in
every later subject: decomposition, abstraction, debugging and reasoning
about state.

## 🧭 Prerequisites

Basic computer use and willingness to make mistakes, read error messages
and try again.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Problem solving before code

Translate a real problem into inputs, outputs, constraints and steps.
Learn algorithms, pseudocode, flowcharts, decomposition and edge cases.
A program is only as good as the problem definition it implements.

### 2. Variables, types and expressions

Understand how values are represented and named. Study integers,
floating-point values, characters, booleans, constants, operators,
precedence, casting and overflow. Learn why `0.1 + 0.2` can surprise
you.

### 3. Decisions and iteration

Use `if/else`, `switch`, `for`, `while` and nested loops to express
branching and repetition. Learn loop invariants, termination conditions
and off-by-one errors.

### 4. Functions and modularity

Study declarations, definitions, parameters, return values, scope,
lifetime, recursion and decomposition. Functions should have clear
responsibilities and predictable contracts.

### 5. Arrays, strings and records

Represent collections using arrays and strings; understand indexing,
bounds, traversal, mutation and common string operations. Use
structures/records to group related fields.

### 6. Pointers and memory (C/C++)

Understand addresses, indirection, pointer arithmetic, stack and heap,
dynamic allocation, ownership basics, null/dangling pointers and memory
leaks. Draw memory diagrams while tracing code.

### 7. Files, errors and command line

Read/write text and binary files, handle failures, parse command-line
arguments and distinguish normal control flow from error handling.

### 8. Build, compile and debug

Follow preprocessing, compilation, assembly and linking. Use compiler
warnings, a debugger, assertions, tests and sanitizers where available.

## 👀 Concept visualisation

``` text
Problem statement
      |
      v
Inputs + outputs + constraints
      |
      v
Algorithm / pseudocode
      |
      v
Implementation --> Compile --> Test
      ^                         |
      |------ Debug <-----------|
```

## 🏙️ Practical applications

-   A command-line expense tracker that validates input and saves
    records to a file.
-   A student marks processor that calculates totals, grades and class
    statistics.
-   A log parser that reads a file and reports error counts.

## 🧪 Practical labs

-   [ ] Trace a loop by hand and record variable values on every
    iteration.
-   [ ] Implement a menu-driven calculator with input validation.
-   [ ] Write a dynamic array or string utility and test boundary cases.
-   [ ] Compile with warnings enabled; deliberately introduce and fix a
    bug.

## 🧩 Problems and exercises

-   [ ] Reverse an integer without converting it to a string.
-   [ ] Check whether a number/string is a palindrome.
-   [ ] Find GCD using Euclid's algorithm.
-   [ ] Count character frequencies in a string.
-   [ ] Multiply two matrices and validate dimensions.
-   [ ] Read a file and compute line, word and character counts.

## 🧠 Engineering case study

A marks-processing tool gives incorrect results for some students.
Investigate integer division, invalid input, empty records, array bounds
and rounding rules. Write tests for each failure before changing the
code.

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

-   https://www.learn-c.org/
-   https://www.learncpp.com/
-   https://cs50.harvard.edu/x/
-   https://en.cppreference.com/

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
