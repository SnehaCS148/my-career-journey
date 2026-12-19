# 📘 Module 11 — Stacks & Monotonic Stack

> **Stage II — Linear Data Structures & Problem-Solving Patterns**  
> **Module Number:** 11  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty Progression:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand stack-based data organisation, LIFO behaviour, implementation strategies, expression processing, recursion simulation and monotonic-stack algorithms.

---

# 🧠 1. Welcome to the World of Stacks

Imagine you have five books.

You place them one above another.

```text
       +-----------+
       |  Book 5   |  ← Top
       +-----------+
       |  Book 4   |
       +-----------+
       |  Book 3   |
       +-----------+
       |  Book 2   |
       +-----------+
       |  Book 1   |  ← Bottom
       +-----------+
```

Now imagine you want to remove Book 2.

Can you directly remove it without disturbing the books above it?

Not easily.

You must first remove Book 5, then Book 4, then Book 3.

The last book placed on top is the first one you can remove.

This behaviour is called:

**LIFO — Last In, First Out.**

LIFO is the fundamental principle behind a Stack.

## 1.1 What Is a Stack?

A Stack is a linear data structure in which insertion and deletion are performed from the same end, called the **Top**.

The two fundamental operations are:

- **Push:** Insert an element onto the stack.
- **Pop:** Remove the top element from the stack.

Other important operations include:

- **Top / Peek:** View the top element without removing it.
- **Empty:** Check whether the stack contains any elements.
- **Size:** Find the number of elements.

Example:

```text
Initially:

Empty Stack

Push(10):

       10 ← TOP

Push(20):

       20 ← TOP
       10

Push(30):

       30 ← TOP
       20
       10

Pop():

       20 ← TOP
       10
```

The element 30 was removed because it was the most recently inserted element.

That's LIFO in action. 🔥

---

# 🎯 2. What Will You Actually Learn?

This module develops five dimensions of computer science knowledge.

| Perspective | What You Will Develop |
|---|---|
| AKTU 🎓 | Stack definitions, operations, algorithms, diagrams, expression conversion and complexity |
| GATE 📐 | Stack tracing, expression evaluation, recursion, memory behaviour and algorithm analysis |
| Industry 💻 | Parsing, validation, undo/redo, expression processing and problem-solving patterns |
| Systems Engineering ⚙️ | Function-call stacks, compiler parsing, execution contexts and memory-management fundamentals |
| Independent Thinking 🧩 | Recognising when a problem requires remembering and processing previous elements in a controlled order |

The objective is to understand stacks as both a data structure and a way of thinking about problems.

---

# 🗺️ 3. Complete Chapter Roadmap

This module contains 18 chapters.

The progression starts with the basic LIFO concept, moves through implementation and expression processing, and eventually develops monotonic-stack reasoning.

## 📖 Chapter 01 — Introduction to Stacks and LIFO Data Organisation

**Objective:** Understand the fundamental idea of stack-based data organisation.

Topics:

1. Introduction to linear data structures.
2. What is a stack?
3. LIFO principle.
4. Stack terminology.
5. Top of a stack.
6. Bottom of a stack.
7. Push operation.
8. Pop operation.
9. Peek and Top operations.
10. Empty-stack conditions.
11. Stack size.
12. Stack state and transitions.
13. Stack diagrams.
14. Real-world stack examples.
15. Applications of stacks.
16. Advantages and limitations.
17. Stack versus other linear structures.

**Conceptual milestone:** You should understand why insertion and deletion happen at the same end and how LIFO controls the order of elements.

## 📖 Chapter 02 — Stack Representation and Internal Working

**Objective:** Understand how a stack is represented inside computer memory.

Topics:

1. Logical versus physical representation.
2. Stack using arrays.
3. Stack using linked lists.
4. Top-index representation.
5. Stack capacity.
6. Stack size.
7. Empty-state representation.
8. Initialising a stack.
9. Updating the top position.
10. Stack memory organisation.
11. Static versus dynamic capacity.
12. Stack overflow.
13. Stack underflow.
14. Boundary conditions.
15. Memory allocation considerations.
16. Stack-state tracing.

**Conceptual milestone:** You should be able to explain how the abstract stack structure is represented using actual memory.

## 📖 Chapter 03 — Fundamental Stack Operations

**Objective:** Master the basic operations and their implementation.

Topics:

1. Stack initialisation.
2. Push operation.
3. Pop operation.
4. Peek operation.
5. Top operation.
6. IsEmpty operation.
7. IsFull operation.
8. Size operation.
9. Clear operation.
10. Updating stack state.
11. Overflow prevention.
12. Underflow prevention.
13. Operation dry runs.
14. Algorithm writing.
15. Complexity analysis.
16. Common implementation mistakes.

**Conceptual milestone:** You should independently implement and explain every fundamental stack operation.

## 📖 Chapter 04 — Stack Implementation Using Arrays

**Objective:** Implement a complete stack using contiguous memory.

Topics:

1. Array-based stack representation.
2. Fixed-size stack.
3. Top initialisation.
4. Push algorithm.
5. Pop algorithm.
6. Peek algorithm.
7. IsEmpty algorithm.
8. IsFull algorithm.
9. Stack overflow.
10. Stack underflow.
11. Stack boundary management.
12. Array-based implementation in C++.
13. Dry-run analysis.
14. Complexity analysis.
15. Advantages and limitations.

**Conceptual milestone:** You should be able to implement an array-based stack without relying on an existing stack library.

## 📖 Chapter 05 — Stack Implementation Using Linked Lists

**Objective:** Understand how linked lists can implement dynamically growing stacks.

Topics:

1. Stack representation using linked lists.
2. Node structure.
3. Top pointer.
4. Dynamic node allocation.
5. Push using linked lists.
6. Pop using linked lists.
7. Peek using linked lists.
8. Empty-stack detection.
9. Memory deallocation.
10. Stack overflow considerations.
11. Dynamic memory management.
12. Memory leaks.
13. Pointer safety.
14. Complete implementation.
15. Array versus linked-list implementation.
16. Complexity analysis.

**Conceptual milestone:** You should understand how linked-list-based stacks grow dynamically and how their memory must be managed.

## 📖 Chapter 06 — Stack Applications and Practical Use Cases

**Objective:** Understand why stacks are important beyond basic insertion and deletion.

Topics:

1. Reversing data.
2. String reversal.
3. Balanced-symbol checking.
4. Parentheses matching.
5. Undo operations.
6. Redo operations.
7. Browser navigation concepts.
8. Backtracking.
9. Function-call management.
10. Recursion support.
11. Expression processing.
12. Syntax validation.
13. Parsing.
14. History management.
15. Real-world applications.

**Conceptual milestone:** You should recognise problems where the most recently encountered item must be processed first.

## 📖 Chapter 07 — Parentheses and Symbol Matching

**Objective:** Master one of the most common stack applications.

Topics:

1. Balanced parentheses.
2. Opening symbols.
3. Closing symbols.
4. Matching pairs.
5. Parenthesis validation.
6. Multiple bracket types.
7. Nested expressions.
8. Incorrect closing order.
9. Unmatched opening symbols.
10. Unmatched closing symbols.
11. Empty expressions.
12. Stack-based validation.
13. Algorithm design.
14. Complexity analysis.
15. Edge cases.
16. Advanced bracket-validation problems.

**Conceptual milestone:** You should understand why a stack is naturally suited to checking nested structures.

## 📖 Chapter 08 — Mathematical Expressions and Operator Fundamentals

**Objective:** Understand the structure of arithmetic expressions before converting or evaluating them.

Topics:

1. What is an expression?
2. Operands.
3. Operators.
4. Unary and binary operators.
5. Operator precedence.
6. Operator associativity.
7. Parentheses.
8. Infix notation.
9. Prefix notation.
10. Postfix notation.
11. Expression structure.
12. Arithmetic evaluation.
13. Expression ambiguity.
14. Tokenisation fundamentals.
15. Introduction to expression parsing.

**Conceptual milestone:** You should understand how mathematical expressions represent operations and why operator precedence and associativity matter.

## 📖 Chapter 09 — Infix, Prefix and Postfix Expression Conversion

**Objective:** Learn how stacks transform expressions between different notations.

Topics:

1. Infix expressions.
2. Prefix expressions.
3. Postfix expressions.
4. Differences between expression notations.
5. Operator precedence.
6. Operator associativity.
7. Parentheses handling.
8. Infix-to-postfix conversion.
9. Infix-to-prefix conversion.
10. Postfix-to-infix conversion.
11. Prefix-to-infix conversion.
12. Postfix-to-prefix conversion.
13. Prefix-to-postfix conversion.
14. Stack-based conversion algorithms.
15. Conversion dry runs.
16. Complexity analysis.
17. Common conversion mistakes.

**Conceptual milestone:** You should be able to convert expressions correctly and explain every stack operation.

## 📖 Chapter 10 — Expression Evaluation Using Stacks

**Objective:** Understand how expressions are evaluated using stack-based algorithms.

Topics:

1. Arithmetic expression evaluation.
2. Postfix evaluation.
3. Prefix evaluation.
4. Operand handling.
5. Operator handling.
6. Stack-based evaluation.
7. Binary operation execution.
8. Operand ordering.
9. Integer and floating-point expressions.
10. Division considerations.
11. Expression validity.
12. Evaluation dry runs.
13. Error handling.
14. Complexity analysis.
15. Implementation in C++.

**Conceptual milestone:** You should be able to evaluate prefix and postfix expressions using stacks without depending on built-in expression evaluators.

## 📖 Chapter 11 — Recursion and the Function Call Stack

**Objective:** Understand the relationship between recursion and stack memory.

Topics:

1. Introduction to function calls.
2. Function execution.
3. Call stack fundamentals.
4. Stack frames.
5. Local variables.
6. Function parameters.
7. Return addresses.
8. Function-call lifecycle.
9. Recursive function calls.
10. Base cases.
11. Recursive cases.
12. Stack-frame creation.
13. Stack-frame destruction.
14. Recursion tracing.
15. Stack overflow through deep recursion.
16. Recursion versus iteration.
17. Practical debugging.

**Conceptual milestone:** You should understand how recursive functions use the runtime call stack to remember unfinished operations.

**Important:** The runtime call stack is a memory-management concept, while the Stack ADT is a data structure. They are closely related, but they are not exactly the same thing.

## 📖 Chapter 12 — Advanced Stack Patterns and Problem Solving

**Objective:** Apply stack reasoning to more complex algorithms.

Topics:

1. Reversal-based problems.
2. Nested-structure processing.
3. Previous-element relationships.
4. Next-element relationships.
5. Nearest greater element.
6. Nearest smaller element.
7. Boundary-based reasoning.
8. Stack-based traversal.
9. Removing adjacent duplicates.
10. Simplifying paths.
11. Collision simulation.
12. Score and history processing.
13. Stack-based greedy reasoning.
14. Combining stacks with arrays.
15. Problem-solving patterns.

**Conceptual milestone:** You should understand how stacks maintain useful historical information while processing a sequence.

## 📖 Chapter 13 — Introduction to Monotonic Stacks

**Objective:** Understand the concept of maintaining elements in a specific order.

Imagine you are processing:

```text
[2, 1, 5, 3, 4]
```

You want to maintain a stack whose values are always increasing or decreasing according to a defined rule.

A normal stack only follows LIFO behaviour.

A monotonic stack adds an additional property:

**The elements maintained in the stack follow a consistent increasing or decreasing order.**

Topics:

1. Introduction to monotonic stacks.
2. Why ordinary stacks are insufficient for some problems.
3. Increasing monotonic stack.
4. Decreasing monotonic stack.
5. Strict monotonic order.
6. Non-strict monotonic order.
7. Maintaining monotonicity.
8. Removing invalid elements.
9. Pushing new elements.
10. Pop conditions.
11. Index-based monotonic stacks.
12. Value-based monotonic stacks.
13. Understanding stack invariants.
14. Complexity analysis.
15. Common mistakes.

**Conceptual milestone:** You should understand why maintaining an ordered stack helps answer nearest-element and boundary problems efficiently.

## 📖 Chapter 14 — Next Greater and Next Smaller Element Problems

**Objective:** Master important monotonic-stack applications.

Topics:

1. Next Greater Element.
2. Next Smaller Element.
3. Previous Greater Element.
4. Previous Smaller Element.
5. Nearest greater to the left.
6. Nearest greater to the right.
7. Nearest smaller to the left.
8. Nearest smaller to the right.
9. Left-to-right traversal.
10. Right-to-left traversal.
11. Index-based solutions.
12. Value-based solutions.
13. Duplicate handling.
14. Strict versus non-strict comparisons.
15. Complexity analysis.
16. Circular-array variations.

**Conceptual milestone:** You should be able to identify the nearest relevant element efficiently using monotonic-stack reasoning.

## 📖 Chapter 15 — Advanced Monotonic Stack Applications

**Objective:** Apply monotonic stacks to complex range and boundary problems.

Topics:

1. Stock Span Problem.
2. Daily Temperatures.
3. Largest Rectangle in Histogram.
4. Trapping Rain Water.
5. Sum of Subarray Minimums.
6. Sum of Subarray Maximums.
7. Contribution-based reasoning.
8. Previous and next smaller boundaries.
9. Previous and next greater boundaries.
10. Duplicate-element handling.
11. Boundary calculation.
12. Index-based processing.
13. Amortised complexity.
14. Correctness reasoning.
15. Advanced problem variations.

**Conceptual milestone:** You should understand how monotonic stacks turn repeated nearest-element searches into efficient linear-time algorithms.

**Scope note:** Some problems, such as Trapping Rain Water, also have two-pointer and prefix/suffix-based solutions. The objective is to compare approaches rather than assume that every solution requires a stack.

## 📖 Chapter 16 — Stack Correctness, Complexity and Debugging

**Objective:** Develop mathematical and engineering confidence in stack algorithms.

Topics:

1. Stack-operation correctness.
2. Loop invariants.
3. Stack invariants.
4. Push and pop reasoning.
5. Empty-stack conditions.
6. Overflow and underflow.
7. Expression-conversion correctness.
8. Expression-evaluation correctness.
9. Monotonicity invariants.
10. Amortised analysis.
11. Time complexity.
12. Auxiliary-space complexity.
13. Boundary errors.
14. Invalid expression handling.
15. Integer overflow.
16. Debugging stack states.
17. Testing strategies.

**Conceptual milestone:** You should be able to prove why a stack algorithm works and analyse its performance.

## 📖 Chapter 17 — Stacks in Systems Engineering and Real Applications

**Objective:** Connect stack concepts to real software systems.

Topics:

1. Runtime call stacks.
2. Compiler parsing.
3. Syntax analysis.
4. Expression evaluation engines.
5. Browser navigation.
6. Undo and redo systems.
7. Backtracking algorithms.
8. Depth-first search connections.
9. Operating-system execution contexts.
10. Stack memory.
11. Embedded-system considerations.
12. Stack overflow.
13. Memory constraints.
14. Debugging and stack traces.
15. Native Android development.
16. Systems engineering applications.

**Conceptual milestone:** You should understand how stack-based reasoning appears in programming-language execution and real software architecture.

## 📖 Chapter 18 — Stack Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent understanding and implementation ability.

Activities:

1. Stack fundamentals revision.
2. Array-based implementation.
3. Linked-list-based implementation.
4. Parentheses validation.
5. Expression conversion.
6. Expression evaluation.
7. Recursion tracing.
8. Monotonic-stack implementation.
9. Next Greater Element.
10. Stock Span.
11. Largest Rectangle in Histogram.
12. Complexity analysis.
13. Correctness proofs.
14. Debugging exercises.
15. AKTU-style questions.
16. GATE-style questions.
17. Coding interview problems.
18. Engineering project.

**Conceptual milestone:** You should independently design, implement, test and analyse stack-based algorithms.

---

# 🧩 4. Fundamental Concepts You Must Understand

## 4.1 What Makes a Stack Different?

A stack is a restricted-access linear data structure.

Unlike an ordinary array, where you can access elements using indices, a stack exposes a controlled interface.

Consider:

```text
Stack:

       40 ← TOP
       30
       20
       10
```

You cannot directly remove 10 using a normal stack operation.

You must first remove 40, then 30, then 20.

This restriction is intentional.

It creates predictable behaviour that makes stacks useful for nested operations and reverse-order processing.

## 4.2 Stack Operations

| Operation | Meaning | Typical Complexity |
|---|---|---:|
| Push | Insert an element | O(1) |
| Pop | Remove the top element | O(1) |
| Peek / Top | Read the top element | O(1) |
| IsEmpty | Check whether the stack is empty | O(1) |
| Size | Return the number of elements | O(1) |

These complexities assume a conventional stack implementation with maintained size information.

## 4.3 Stack Overflow

Stack overflow occurs when an implementation cannot accept another element because its available capacity has been exhausted.

For a fixed-capacity array stack:

```text
Capacity = 3

       30 ← TOP
       20
       10

Attempt Push(40)
```

The operation must be rejected or handled according to the implementation's error policy.

## 4.4 Stack Underflow

Stack underflow occurs when an attempt is made to remove or inspect an element from an empty stack.

Example:

```text
Empty Stack

Attempt Pop()
```

There is no element to remove.

A correct implementation must handle this safely.

---

# 💻 5. Stack Implementation Using Arrays

Let's build our first stack.

## 5.1 Representation

We need:

- An array to store elements.
- An integer `top` to track the last inserted element.
- A capacity to limit storage.

Initially:

```text
top = -1
```

Why?

Because valid array indices begin at zero.

When `top = -1`, no valid element exists.

## 5.2 Push Operation

Suppose:

```text
Stack Capacity = 5
top = -1
```

Push 10.

```cpp
top++;
arr[top] = 10;
```

Now:

```text
top = 0
```

Push 20.

```cpp
top++;
arr[top] = 20;
```

Now:

```text
       20 ← TOP
       10
```

## 5.3 Pop Operation

Suppose:

```text
       30 ← TOP
       20
       10
```

The top element is removed by decreasing the top index.

```cpp
top--;
```

The logical stack becomes:

```text
       20 ← TOP
       10
```

The old value may still physically remain in the array, but it is no longer part of the logical stack.

## 5.4 Complete C++ Implementation

```cpp
#include <iostream>
using namespace std;

class Stack {
private:
    static constexpr int CAPACITY = 100;

    int arr[CAPACITY];
    int topIndex;

public:
    Stack() {
        topIndex = -1;
    }

    bool isEmpty() const {
        return topIndex == -1;
    }

    bool isFull() const {
        return topIndex == CAPACITY - 1;
    }

    void push(int value) {
        if (isFull()) {
            cout << "Stack Overflow\n";
            return;
        }

        arr[++topIndex] = value;
    }

    void pop() {
        if (isEmpty()) {
            cout << "Stack Underflow\n";
            return;
        }

        topIndex--;
    }

    int peek() const {
        if (isEmpty()) {
            cout << "Stack is Empty\n";
            return -1;
        }

        return arr[topIndex];
    }

    int size() const {
        return topIndex + 1;
    }

    void display() const {
        for (int i = topIndex; i >= 0; i--) {
            cout << arr[i] << "\n";
        }
    }
};

int main() {
    Stack st;

    st.push(10);
    st.push(20);
    st.push(30);

    cout << "Top: " << st.peek() << "\n";

    st.pop();

    cout << "After Pop:\n";
    st.display();

    cout << "Size: " << st.size() << "\n";

    return 0;
}
```

Output:

```text
Top: 30
After Pop:
20
10
Size: 2
```

**Important:** Returning `-1` from `peek()` is only a demonstration convention and is ambiguous if `-1` is a valid stack value. A production-quality implementation should use an explicit error policy, such as `std::optional<int>`, an exception or a checked result.

---

# 🔗 6. Stack Implementation Using Linked Lists

An array-based stack has a fixed capacity in the implementation above.

A linked-list-based stack can grow dynamically as memory is available.

## 6.1 Representation

```text
top
 ↓
+------+     +------+     +------+
|  30  | --> |  20  | --> |  10  |
+------+     +------+     +------+
```

The top pointer identifies the first node.

## 6.2 Push

To push an element:

1. Create a new node.
2. Point the new node to the current top.
3. Update top to the new node.

```cpp
Node* newNode = new Node(value);

newNode->next = top;

top = newNode;
```

## 6.3 Pop

To pop:

1. Check whether the stack is empty.
2. Save the current top node.
3. Move top to the next node.
4. Delete the old node.

```cpp
Node* temp = top;

top = top->next;

delete temp;
```

## 6.4 Important Comparison

| Feature | Array Stack | Linked-List Stack |
|---|---|---|
| Storage | Array | Connected nodes |
| Capacity | Fixed in a fixed-array implementation | Limited by available memory and implementation limits |
| Push | O(1) | O(1) |
| Pop | O(1) | O(1) |
| Extra per-element memory | No link pointer | Link pointer |
| Allocation | Usually preallocated | Dynamic node allocation |
| Cache locality | Generally better | Generally weaker |

A linked-list implementation is not automatically superior.

Dynamic allocation has costs, and memory availability is not unlimited.

---

# 🔤 7. Balanced Parentheses and Symbol Matching

One of the most important stack applications is checking whether brackets are correctly matched.

Consider:

```text
{ [ ( ) ] }
```

This expression is balanced.

But:

```text
{ [ ( ] ) }
```

This expression is not balanced.

Why?

Because the closing brackets do not follow the correct nesting order.

## 7.1 Why Use a Stack?

When an opening bracket appears, we must remember it.

When a closing bracket appears, it must match the most recently encountered unmatched opening bracket.

That is exactly LIFO behaviour.

## 7.2 C++ Implementation

```cpp
#include <iostream>
#include <stack>
#include <string>
using namespace std;

bool isMatching(char open, char close) {
    return
        (open == '(' && close == ')') ||
        (open == '[' && close == ']') ||
        (open == '{' && close == '}');
}

bool isBalanced(const string& expression) {
    stack<char> st;

    for (char ch : expression) {

        if (ch == '(' || ch == '[' || ch == '{') {
            st.push(ch);
        }

        else if (ch == ')' || ch == ']' || ch == '}') {

            if (st.empty()) {
                return false;
            }

            if (!isMatching(st.top(), ch)) {
                return false;
            }

            st.pop();
        }
    }

    return st.empty();
}

int main() {
    string expression = "{[()]}";

    cout << (isBalanced(expression) ? "Balanced" : "Not Balanced");

    return 0;
}
```

Output:

```text
Balanced
```

Time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(n)
\]

The implementation assumes that all non-bracket characters can be ignored.

For a real expression parser, tokenisation and syntax rules require additional handling.

---

# 🧮 8. Infix, Prefix and Postfix Expressions

Now we enter a topic that is especially important for examinations and compiler fundamentals.

Mathematical expressions can be written in different notations.

Consider:

\[
A+B
\]

This is an infix expression.

The operator appears between its operands.

## 8.1 Infix Notation

```text
A + B
```

Examples:

```text
A + B
A * B
(A + B) * C
```

This is the notation most people use in mathematics.

## 8.2 Prefix Notation

The operator appears before its operands.

```text
+ A B
```

For:

\[
A+B*C
\]

Prefix notation:

```text
+ A * B C
```

## 8.3 Postfix Notation

The operator appears after its operands.

```text
A B +
```

For:

\[
A+B*C
\]

Postfix notation:

```text
A B C * +
```

## 8.4 Comparison

| Notation | Example |
|---|---|
| Infix | A + B |
| Prefix | + A B |
| Postfix | A B + |

Prefix and postfix expressions can represent operator order without requiring ordinary infix parentheses.

---

# 📐 9. Operator Precedence and Associativity

Before converting expressions, understand two concepts.

## 9.1 Operator Precedence

Precedence determines which operator is evaluated first.

For example:

\[
2+3*4
\]

Multiplication has higher precedence than addition.

Therefore:

\[
2+12=14
\]

Not:

\[
5*4=20
\]

A simplified precedence table:

| Operator | Typical Precedence |
|---|---:|
| Parentheses | Highest grouping priority |
| `^` | High in conventional expression exercises |
| `*`, `/`, `%` | Higher than addition |
| `+`, `-` | Lower than multiplication |

The exact rules depend on the expression language.

For example, `^` represents exponentiation in many mathematical exercises, but in C++ it is bitwise XOR.

## 9.2 Associativity

Associativity determines grouping when operators have the same precedence.

For example:

\[
A-B-C
\]

Subtraction is left-associative.

Therefore:

\[
(A-B)-C
\]

Exponentiation is conventionally right-associative in many mathematical expression conventions:

\[
A^{B^C}
\]

This is interpreted as:

\[
A^{(B^C)}
\]

**Important:** The exact precedence and associativity table must be defined by the expression language being parsed.

---

# 🔄 10. Infix-to-Postfix Conversion

Consider:

```text
A + B * C
```

We want:

```text
A B C * +
```

The algorithm uses a stack to temporarily hold operators.

Basic rules:

1. Operands go directly into the output.
2. Opening parentheses are pushed.
3. Closing parentheses cause operators to be popped until the matching opening parenthesis.
4. Operators are compared using precedence and associativity.
5. Remaining operators are popped at the end.

## Example

Input:

```text
A + B * C
```

Processing:

| Token | Stack | Output |
|---|---|---|
| A | Empty | A |
| + | + | A |
| B | + | AB |
| * | +, * | AB |
| C | +, * | ABC |
| End | Empty | ABC*+ |

Final postfix expression:

```text
ABC*+
```

The multiplication operator is processed before addition because it has higher precedence.

---

# 🧮 11. Postfix Expression Evaluation

Consider:

```text
2 3 * 4 +
```

We want to evaluate the expression.

Use a stack.

Rules:

- If the token is an operand, push it.
- If the token is a binary operator, pop the right operand first, then the left operand.
- Apply the operator.
- Push the result.

Dry run:

| Token | Stack |
|---|---|
| 2 | 2 |
| 3 | 2, 3 |
| * | 6 |
| 4 | 6, 4 |
| + | 10 |

Final answer:

\[
\boxed{10}
\]

The order of popping is important.

For subtraction:

```text
8 3 -
```

Pop:

```text
right = 3
left = 8
```

Calculate:

\[
8-3=5
\]

Not:

\[
3-8=-5
\]

## C++ Implementation

```cpp
#include <iostream>
#include <stack>
#include <sstream>
#include <string>
#include <stdexcept>
using namespace std;

int evaluatePostfix(const string& expression) {
    stack<int> st;
    stringstream ss(expression);

    string token;

    while (ss >> token) {

        if (token == "+" || token == "-" ||
            token == "*" || token == "/") {

            if (st.size() < 2) {
                throw runtime_error("Invalid expression");
            }

            int right = st.top();
            st.pop();

            int left = st.top();
            st.pop();

            int result = 0;

            if (token == "+") {
                result = left + right;
            }
            else if (token == "-") {
                result = left - right;
            }
            else if (token == "*") {
                result = left * right;
            }
            else {
                if (right == 0) {
                    throw runtime_error("Division by zero");
                }

                result = left / right;
            }

            st.push(result);
        }
        else {
            st.push(stoi(token));
        }
    }

    if (st.size() != 1) {
        throw runtime_error("Invalid expression");
    }

    return st.top();
}

int main() {
    cout << evaluatePostfix("2 3 * 4 +");

    return 0;
}
```

Output:

```text
10
```

This example supports whitespace-separated integer operands and basic binary operators.

A complete expression evaluator must also define behaviour for unary operators, exponentiation, numeric overflow and additional token types.

---

# 📚 12. Recursion and the Runtime Call Stack

Whenever a function is called, the program must keep track of information required to resume execution.

This includes information such as:

- Parameters.
- Local variables.
- Return information.
- Execution state.

A runtime call stack helps organise this information.

Consider:

```cpp
void first() {
    second();
}

void second() {
    third();
}

void third() {
    cout << "Hello";
}
```

Execution:

```text
main()
  ↓
first()
  ↓
second()
  ↓
third()
```

The functions must return in reverse order.

```text
third()
  ↓
second()
  ↓
first()
  ↓
main()
```

This is LIFO-like behaviour.

## 12.1 Recursive Example

```cpp
int factorial(int n) {
    if (n <= 1) {
        return 1;
    }

    return n * factorial(n - 1);
}
```

For:

```cpp
factorial(4)
```

The calls are:

```text
factorial(4)
factorial(3)
factorial(2)
factorial(1)
```

Then results return in reverse order:

```text
factorial(1) = 1
factorial(2) = 2
factorial(3) = 6
factorial(4) = 24
```

Each unfinished call must retain enough state to continue when the deeper call returns.

That is why recursion is closely related to stack memory.

---

# 📈 13. Introduction to Monotonic Stacks

Now we move beyond ordinary stack operations.

A monotonic stack maintains elements in a particular order.

There are two fundamental forms.

## 13.1 Monotonically Increasing Stack

Elements are maintained in increasing order from bottom to top.

Example:

```text
Bottom
  1
  3
  5
  8
Top
```

The values increase as we move upwards.

When a new value arrives, some existing elements may need to be removed to preserve the ordering.

## 13.2 Monotonically Decreasing Stack

Elements are maintained in decreasing order from bottom to top.

Example:

```text
Bottom
  9
  7
  4
  2
Top
```

The values decrease as we move upwards.

## 13.3 Why Is This Useful?

Suppose:

```text
[2, 1, 5, 3, 4]
```

For each element, we want to find the next greater element.

A brute-force solution searches forward for every element.

That can require:

\[
O(n^2)
\]

A monotonic stack can solve this in:

\[
O(n)
\]

The stack remembers elements that are still waiting for a greater value.

When a greater element arrives, it resolves those pending elements.

This is the central idea behind many monotonic-stack problems.

---

# 🔍 14. Next Greater Element

Consider:

```text
[2, 1, 5, 3, 4]
```

For every element, find the first greater element to its right.

Result:

```text
Element:       2   1   5   3   4
Next Greater:  5   5  -1   4  -1
```

Why?

- Next greater element of 2 is 5.
- Next greater element of 1 is 5.
- No greater element exists to the right of 5.
- Next greater element of 3 is 4.
- No greater element exists to the right of 4.

## C++ Implementation

```cpp
#include <iostream>
#include <vector>
#include <stack>
using namespace std;

vector<int> nextGreaterElement(const vector<int>& arr) {
    int n = static_cast<int>(arr.size());

    vector<int> answer(n, -1);
    stack<int> st;

    for (int i = 0; i < n; i++) {

        while (!st.empty() && arr[i] > arr[st.top()]) {

            int index = st.top();
            st.pop();

            answer[index] = arr[i];
        }

        st.push(i);
    }

    return answer;
}

int main() {
    vector<int> arr = {2, 1, 5, 3, 4};

    vector<int> answer = nextGreaterElement(arr);

    for (int value : answer) {
        cout << value << " ";
    }

    return 0;
}
```

Output:

```text
5 5 -1 4 -1
```

Notice that the stack stores indices rather than values.

This helps us remember which original array position must receive the answer.

Time complexity:

\[
O(n)
\]

Auxiliary space:

\[
O(n)
\]

---

# 📊 15. Advanced Monotonic Stack Applications

Important problems include:

| Problem | Main Concept |
|---|---|
| Next Greater Element | Monotonic stack |
| Next Smaller Element | Monotonic stack |
| Previous Greater Element | Monotonic stack |
| Previous Smaller Element | Monotonic stack |
| Stock Span | Previous greater boundary |
| Daily Temperatures | Next greater boundary |
| Largest Rectangle in Histogram | Nearest smaller boundaries |
| Sum of Subarray Minimums | Contribution counting |
| Sum of Subarray Maximums | Contribution counting |
| Circular Next Greater Element | Circular traversal and monotonic stack |

## 15.1 Largest Rectangle in Histogram

Imagine a histogram:

```text
        +---+
    +---|   |
    |   |   |       +---+
+---|   |   |   +---|   |
|   |   |   |   |   |   |
+---+---+---+---+---+---+
  2   1   5   6   2   3
```

Each number represents a bar height.

Your task is to find the largest rectangular area that can fit inside the histogram.

The formula is:

\[
Area=Height\times Width
\]

The challenge is finding the maximum width over which a particular bar can extend.

Monotonic stacks help identify the nearest smaller boundaries on both sides.

For a bar at index \(i\):

\[
Width=RightSmallerIndex-LeftSmallerIndex-1
\]

Then:

\[
Area=Height[i]\times Width
\]

This is one of the classic applications of monotonic stacks.

---

# 📐 16. Complexity Analysis

Let:

\[
n=\text{number of elements}
\]

| Operation / Algorithm | Typical Time Complexity | Auxiliary Space |
|---|---:|---:|
| Push | O(1) | O(1) per operation |
| Pop | O(1) | O(1) |
| Peek | O(1) | O(1) |
| Parentheses matching | O(n) | O(n) |
| Infix-to-postfix conversion | O(n) | O(n) |
| Postfix evaluation | O(n) | O(n) |
| Next Greater Element | O(n) | O(n) |
| Stock Span | O(n) | O(n) |
| Largest Rectangle in Histogram | O(n) | O(n) |

## Why Can a Monotonic Stack Be Linear?

At first glance, a monotonic-stack algorithm may contain a nested `while` loop.

That does not automatically mean its complexity is \(O(n^2)\).

Each index is pushed onto the stack once and popped at most once.

Therefore, the total number of pushes and pops is bounded by a constant multiple of \(n\).

Hence:

\[
\boxed{O(n)}
\]

This is an example of amortised analysis.

---

# 💻 17. C++20 Programming Standards

C++20 is the primary implementation language.

Important headers:

```cpp
#include <iostream>
#include <vector>
#include <stack>
#include <string>
#include <sstream>
#include <deque>
#include <algorithm>
#include <stdexcept>
#include <optional>
```

Use only the headers required by each implementation.

## Required Knowledge

- Arrays.
- Classes.
- Functions.
- `std::stack`.
- `std::vector`.
- `std::string`.
- Linked lists.
- Pointers.
- Recursion.
- Operator precedence.
- Hash-based structures where useful.
- Complexity analysis.

## Implementation Rules

Every significant problem should include:

1. Problem statement.
2. Input and output.
3. Constraints.
4. Brute-force intuition.
5. Brute-force implementation where applicable.
6. Complexity analysis.
7. Optimised approach.
8. C++ implementation.
9. Detailed stack-state dry run.
10. Correctness explanation.
11. Edge cases.
12. Common mistakes.
13. Alternative approaches where useful.
14. Independent challenge.

Always show the stack state when explaining an algorithm.

A stack problem without a dry run is often harder to understand than necessary.

---

# 🐍 18. Python Reference Implementations

Python provides a convenient way to understand stack behaviour using a list.

Example:

```python
stack = []

stack.append(10)
stack.append(20)
stack.append(30)

print(stack[-1])

stack.pop()

print(stack)
```

Output:

```text
30
[10, 20]
```

Python's list provides efficient append and pop operations at the end in typical implementations.

The underlying LIFO reasoning is the same as in C++.

---

# 🎓 19. Four Integrated Learning Perspectives

## 19.1 AKTU Examination Preparation

Prepare:

- Define a stack.
- Explain LIFO.
- Explain stack operations.
- Write push and pop algorithms.
- Implement stack using arrays.
- Implement stack using linked lists.
- Explain overflow and underflow.
- Convert infix expressions to postfix.
- Evaluate postfix expressions.
- Explain recursion using call stacks.
- Explain monotonic stacks.
- Analyse time and space complexity.

Practise diagrams, algorithms, expression-conversion tables and dry runs.

## 19.2 GATE Preparation

Develop analytical skills through:

- Stack operation tracing.
- Push and pop sequences.
- Expression conversion.
- Expression evaluation.
- Operator precedence.
- Recursion tracing.
- Call-stack behaviour.
- Stack complexity.
- Monotonic-stack reasoning.
- Output-prediction questions.

Practise MCQ, MSQ and NAT formats.

## 19.3 Industry and LeetCode Preparation

Practise:

- Valid Parentheses.
- Min Stack.
- Evaluate Reverse Polish Notation.
- Daily Temperatures.
- Next Greater Element I.
- Next Greater Element II.
- Stock Span Problem.
- Simplify Path.
- Remove All Adjacent Duplicates in String.
- Decode String.
- Largest Rectangle in Histogram.
- Sum of Subarray Minimums.
- Basic Calculator.
- Trapping Rain Water.

Progress through Easy, Medium and Hard problems.

## 19.4 Systems Engineering and Android Connections

Understand stack usage in:

- Program execution.
- Function-call management.
- Runtime stack frames.
- Compiler parsing.
- Expression evaluators.
- Debugging stack traces.
- Backtracking.
- Operating-system execution.
- Embedded systems.
- Native Android development.

An important distinction:

The C++ runtime call stack is managed by the execution environment and compiler conventions.

A `std::stack` object is a container adaptor used explicitly by your program.

Both follow stack-like behaviour, but they serve different roles.

---

# 🧪 20. Five Assessment Levels

## A1 — Concept Test

Evaluate:

- Stack fundamentals.
- LIFO behaviour.
- Stack operations.
- Stack representations.
- Overflow and underflow.
- Monotonic-stack concepts.

## A2 — Mathematical Test

Evaluate:

- Stack operation sequences.
- Expression precedence.
- Expression conversion.
- Expression evaluation.
- Complexity analysis.
- Amortised reasoning.

## A3 — Implementation Test

Evaluate:

- Array-based stack.
- Linked-list-based stack.
- Parentheses matching.
- Expression conversion.
- Postfix evaluation.
- Monotonic-stack algorithms.

## A4 — Problem-Solving Test

Evaluate:

- Brute-force development.
- Pattern recognition.
- Nearest-element problems.
- Stack invariants.
- Optimisation.
- Boundary conditions.
- Unfamiliar problems.

## A5 — Engineering Challenge

Evaluate:

- Implementation quality.
- Error handling.
- Memory safety.
- Expression parsing.
- Testing.
- Debugging.
- Performance.

---

# 📊 21. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied the concept |
| L1 | Concepts Understood | Can explain LIFO and stack operations |
| L2 | Implementation Completed | Can implement fundamental stack operations |
| L3 | Standard Problems Solved | Can solve familiar stack problems independently |
| L4 | Unfamiliar Problems Solved | Can recognise and apply advanced stack patterns |
| L5 | Advanced Mastery Demonstrated | Can design, prove and optimise complex stack-based algorithms |

Documentation completion and learner mastery must be tracked independently.

---

# 🧩 22. Problem Bank and Practice Requirements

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
4. Constraints.
5. Brute-force intuition.
6. Brute-force C++ implementation.
7. Complexity analysis.
8. Bottleneck identification.
9. Optimised approach.
10. Optimised C++ implementation.
11. Detailed stack-state dry run.
12. Correctness explanation.
13. Edge cases.
14. Common mistakes.
15. Related variations.
16. Independent challenge.

Avoid collecting duplicate problems simply to increase the problem count.

---

# 🏗️ 23. Engineering Challenge — Build a Stack-Based Expression Processing Engine

**Project Name:** Stack Expression and Syntax Engine

### Objective

Build a C++ application that demonstrates how stacks are used to process mathematical expressions and structured input.

### Required Features

1. Implement an array-based stack.
2. Implement a linked-list-based stack.
3. Support push and pop.
4. Support peek and size.
5. Detect overflow and underflow.
6. Validate balanced parentheses.
7. Convert infix expressions to postfix.
8. Convert infix expressions to prefix.
9. Evaluate postfix expressions.
10. Evaluate prefix expressions.
11. Support multiple-digit operands.
12. Handle invalid expressions.
13. Handle division-by-zero errors.
14. Display stack states during evaluation.
15. Analyse operation complexity.

### Advanced Features

1. Implement a minimum stack.
2. Implement Next Greater Element.
3. Implement Next Smaller Element.
4. Implement Stock Span.
5. Implement Daily Temperatures.
6. Implement Largest Rectangle in Histogram.
7. Add expression tokenisation.
8. Support unary operators.
9. Implement a basic syntax validator.
10. Add automated tests.

### Engineering Questions

After completing the project, answer:

- Why does LIFO make stacks suitable for nested expressions?
- Why must subtraction and division preserve operand order?
- How does recursion use the runtime call stack?
- Why is stack overflow different from stack underflow?
- Why can a monotonic stack solve nearest-greater-element problems efficiently?
- Why can a nested `while` loop still result in an \(O(n)\) algorithm?
- What is the difference between `std::stack` and the runtime call stack?
- How would you handle invalid mathematical expressions?
- How can a stack-based parser detect mismatched parentheses?
- What are the engineering trade-offs between array and linked-list stack implementations?

The project should demonstrate algorithmic understanding, correct expression handling and reliable implementation.

---

# 📁 24. Suggested Repository Organisation

```text
11-stacks-and-monotonic-stack/
│
├── README.md
│
├── concepts/
│   ├── stack-fundamentals.md
│   ├── stack-representation.md
│   ├── fundamental-stack-operations.md
│   ├── array-based-stack.md
│   ├── linked-list-based-stack.md
│   ├── stack-applications.md
│   ├── parentheses-and-symbol-matching.md
│   ├── expression-fundamentals.md
│   ├── infix-prefix-postfix-conversion.md
│   ├── expression-evaluation.md
│   ├── recursion-and-call-stack.md
│   ├── monotonic-stack-fundamentals.md
│   ├── next-greater-and-smaller-elements.md
│   ├── advanced-monotonic-stack-problems.md
│   └── correctness-and-complexity.md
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

# 🧠 25. Independent Learning Rules

Follow these rules throughout the module.

1. Understand LIFO before learning advanced stack patterns.
2. Draw the stack after every push and pop.
3. Never pop an empty stack.
4. Never access the top of an empty stack.
5. Understand the difference between overflow and underflow.
6. Implement stacks using both arrays and linked lists.
7. Understand operator precedence and associativity.
8. Never reverse operand order during postfix evaluation.
9. Understand why nested expressions require historical information.
10. Trace recursive function calls using stack frames.
11. Distinguish the runtime call stack from the Stack ADT.
12. Understand increasing and decreasing monotonic stacks.
13. Know whether an algorithm stores indices or values.
14. Understand strict versus non-strict comparisons.
15. Analyse amortised complexity.
16. Handle duplicate values correctly.
17. Test empty and single-element inputs.
18. Develop brute-force solutions before optimisation.
19. Explain every pop condition.
20. Prove that stack invariants remain valid.

---

# 🏁 26. Module Completion Criteria

You can consider Module 11 complete when you can independently demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain stacks and LIFO.
- [ ] Explain push, pop and peek.
- [ ] Understand overflow and underflow.
- [ ] Explain array-based stacks.
- [ ] Explain linked-list-based stacks.
- [ ] Understand recursion and call stacks.
- [ ] Explain monotonic stacks.

## Programming Ability

- [ ] Implement a stack using arrays.
- [ ] Implement a stack using linked lists.
- [ ] Validate balanced parentheses.
- [ ] Convert infix to postfix.
- [ ] Convert infix to prefix.
- [ ] Evaluate postfix expressions.
- [ ] Evaluate prefix expressions.
- [ ] Implement Next Greater Element.
- [ ] Implement Stock Span.
- [ ] Solve histogram problems.

## Algorithmic Understanding

- [ ] Understand stack invariants.
- [ ] Explain expression precedence.
- [ ] Trace recursive execution.
- [ ] Solve nearest-element problems.
- [ ] Handle duplicate values.
- [ ] Understand amortised analysis.
- [ ] Analyse time and auxiliary-space complexity.
- [ ] Prove important stack algorithms correct.

## Engineering Ability

- [ ] Implement safe stack operations.
- [ ] Handle invalid input.
- [ ] Understand memory-management considerations.
- [ ] Build an expression-processing engine.
- [ ] Test stack operations systematically.
- [ ] Complete the engineering challenge.
- [ ] Demonstrate mastery through A1–A5 assessments.

---

# 🚀 27. Final Mission

A stack looks like a simple collection of elements.

But its underlying principle appears throughout computer science.

Function calls depend on stack-like execution.

Recursive algorithms depend on remembered execution states.

Compilers use stacks to process expressions and nested structures.

Monotonic stacks solve complex nearest-element problems efficiently.

Systems software uses stack memory to manage execution.

A beginner knows how to push and pop.

A programmer knows how to apply stacks to practical problems.

A computer scientist understands LIFO, invariants and algorithmic complexity.

A systems engineer understands execution stacks, memory behaviour and the implementation trade-offs.

Your mission is to develop all four levels.

Remember:

- LIFO controls the order of processing.
- Push inserts an element.
- Pop removes the top element.
- Peek observes without removing.
- Expression conversion uses stacks to manage operators.
- Recursion relies on execution-state management.
- Monotonic stacks maintain useful ordering information.

**Understand the order. Control the state. Master the stack. Build the engineer.** 🚀
