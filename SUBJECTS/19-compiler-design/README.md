# Compiler Design

> **Turning human-friendly code into instructions the machine can
> execute. Translation, but with many more trees. 🌳**

## 🌷 What is this subject, and why should I care?

A compiler analyses source code, checks its meaning, transforms it into
an intermediate representation and generates target code. Compiler
concepts also explain interpreters, static analysis and language
tooling.

## 🧭 Prerequisites

Programming, data structures, discrete mathematics, automata basics and
computer architecture.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Language processing pipeline

Understand source text, tokens, syntax trees, semantic analysis,
intermediate representation, optimisation and code generation.

### 2. Lexical analysis

Learn tokens, regular expressions, finite automata, lexemes, symbol
positions and error reporting.

### 3. Parsing

Study grammars, derivations, parse trees, ambiguity, top-down parsing,
recursive descent, LL and bottom-up/LR concepts.

### 4. Semantic analysis

Check types, scopes, declarations, function calls and language rules.
Build and use symbol tables.

### 5. Intermediate representation

Represent programs in a form suitable for analysis and transformation.
Understand control-flow graphs and basic blocks.

### 6. Optimisation

Study constant folding, dead-code elimination, common subexpression
elimination, data-flow analysis and optimisation trade-offs.

### 7. Code generation

Map intermediate operations to target instructions, manage registers and
respect calling conventions at a conceptual level.

### 8. Runtime and errors

Understand stack frames, heap allocation, exceptions, garbage collection
concepts and useful diagnostics.

## 👀 Concept visualisation

``` text
Source code
    |
Lexing --> Tokens
    |
Parsing --> AST
    |
Semantic analysis + symbol table
    |
Intermediate representation
    |
Optimisation
    |
Code generation --> Target program
```

## 🏙️ Practical applications

-   Compilers for C, Java and Rust.
-   Interpreters and scripting runtimes.
-   Linters, formatters and IDE language servers.
-   Query planners and domain-specific languages.

## 🧪 Practical labs

-   [ ] Build a calculator lexer and parser.
-   [ ] Create an AST for arithmetic expressions.
-   [ ] Add type checking for a tiny language.
-   [ ] Generate stack-machine instructions for expressions.

## 🧩 Problems and exercises

-   [ ] Tokenise a source snippet.
-   [ ] Construct a parse tree for a grammar.
-   [ ] Detect an undeclared variable using a symbol table.
-   [ ] Apply constant folding to an expression tree.

## 🧠 Engineering case study

A small language accepts syntactically valid code but produces incorrect
output for mixed types. Trace the issue through parsing, type checking,
intermediate representation and code generation.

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

-   https://craftinginterpreters.com/
-   https://llvm.org/docs/
-   https://www.gnu.org/software/bison/manual/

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
