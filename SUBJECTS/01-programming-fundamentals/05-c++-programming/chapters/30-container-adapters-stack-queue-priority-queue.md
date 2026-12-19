# 🚀 Chapter 30 — Container Adapters: Stack, Queue & Priority Queue

> **Engineering mindset:** A data structure does not just store data. It controls how data enters, how data leaves, and which element gets processed next. 🧠

---

# 🎯 1. Chapter Mission — What Are We Building?

C++ STL provides three important container adapters:

1. `std::stack`
2. `std::queue`
3. `std::priority_queue`

These adapters provide restricted interfaces over underlying containers.

Unlike `vector` or `list`, where you can access and manipulate elements through iterators and various operations, container adapters expose only operations relevant to a particular access policy.

### Learning Outcomes

By the end of this chapter, you should be able to:

- Explain container adapters.
- Understand LIFO and FIFO.
- Implement stack operations.
- Implement queue operations.
- Implement priority queue operations.
- Understand how container adapters use underlying containers.
- Analyse time complexity.
- Implement real-world simulations.
- Select the correct adapter for a programming problem.

### The Three Main Ideas

| Adapter | Access Principle | Main Idea |
|---|---|---|
| Stack | LIFO | Last In, First Out |
| Queue | FIFO | First In, First Out |
| Priority Queue | Priority-based | Highest-priority element first by default |

Let's understand them one by one. 🔥

---

# 🧩 PART A — CONTAINER ADAPTERS

## 2. What Is a Container Adapter?

A container adapter is a wrapper that provides a restricted interface over an underlying container.

It does not independently define an entirely new storage structure.

Instead, it uses an existing container and exposes operations according to a specific access policy.

### Example

```cpp
std::stack<int> numbers;
```

Here:

- `std::stack` is the adapter.
- `int` is the stored element type.
- `numbers` is the stack object.

The underlying container is `std::deque<int>` by default.

### Common Underlying Containers

| Adapter | Default Underlying Container |
|---|---|
| `std::stack` | `std::deque` |
| `std::queue` | `std::deque` |
| `std::priority_queue` | `std::vector` |

### Why Do We Need Adapters?

Imagine an application where developers should only:

- Add an element.
- Remove an element.
- Access the permitted next element.

Allowing arbitrary indexing or insertion in the middle may violate the intended behaviour.

Container adapters restrict operations and make the data structure's rules explicit.

**Engineering takeaway:** An adapter provides a controlled interface rather than exposing every operation of its underlying container.

---

# 📚 PART B — STACK

## 3. What Is a Stack?

A stack is a linear data structure that follows:

**LIFO — Last In, First Out.**

This means the element inserted last is removed first.

### Real-Life Example

Imagine a stack of plates. 🍽️

```text
       +-------+
       | Plate3|  ← Last inserted
       +-------+
       | Plate2|
       +-------+
       | Plate1|  ← First inserted
       +-------+
```

If you remove a plate, which one comes out first?

Plate3.

Because it was placed last.

This is exactly how a stack works.

### Stack Operations

| Operation | Meaning |
|---|---|
| `push()` | Insert an element |
| `pop()` | Remove the top element |
| `top()` | Access the top element |
| `empty()` | Check whether stack is empty |
| `size()` | Number of elements |

### Stack Diagram

Suppose we perform:

```text
push(10)
push(20)
push(30)
```

Stack becomes:

```text
       TOP
        |
     +------+
     |  30  |
     +------+
     |  20  |
     +------+
     |  10  |
     +------+
```

Now execute:

```text
pop()
```

The element `30` is removed.

Result:

```text
       TOP
        |
     +------+
     |  20  |
     +------+
     |  10  |
     +------+
```

---

## 4. Stack Implementation in C++

Header:

```cpp
#include <stack>
```

### Basic Program

```cpp
#include <iostream>
#include <stack>

int main() {

    std::stack<int> numbers;

    numbers.push(10);
    numbers.push(20);
    numbers.push(30);

    std::cout << "Top: "
              << numbers.top() << '\n';

    numbers.pop();

    std::cout << "New Top: "
              << numbers.top() << '\n';

    return 0;
}
```

Output:

```text
Top: 30
New Top: 20
```

### Understand the Code

```cpp
std::stack<int> numbers;
```

Creates an empty integer stack.

```cpp
numbers.push(10);
```

Adds `10` to the top.

```cpp
numbers.top();
```

Returns a reference to the top element.

```cpp
numbers.pop();
```

Removes the top element.

### Important Concept

`pop()` does not return the removed element.

If you need its value, first use `top()`.

Example:

```cpp
int value = numbers.top();
numbers.pop();

std::cout << value;
```

This is a common beginner mistake, so remember it! ⚠️

---

## 5. Stack Dry Run

Let's perform a complete dry run.

Operations:

```text
push(10)
push(20)
push(30)
pop()
push(40)
pop()
```

| Step | Operation | Stack (Bottom → Top) |
|---|---|---|
| 1 | `push(10)` | 10 |
| 2 | `push(20)` | 10, 20 |
| 3 | `push(30)` | 10, 20, 30 |
| 4 | `pop()` | 10, 20 |
| 5 | `push(40)` | 10, 20, 40 |
| 6 | `pop()` | 10, 20 |

Final stack:

```text
       TOP
        |
     +------+
     |  20  |
     +------+
     |  10  |
     +------+
```

Final top element:

```text
20
```

### Your Thinking Exercise 🧠

What happens if we perform:

```text
push(5)
push(10)
push(15)
pop()
pop()
push(20)
```

Try predicting the final stack before running the program.

This habit of tracing operations builds programming logic.

---

## 6. Stack Overflow and Underflow

Two important terms:

### Stack Overflow

Occurs when an insertion cannot be completed because the stack has reached its storage limit.

In a manually implemented fixed-size stack, pushing beyond capacity causes overflow.

A normal `std::stack` is dynamically backed by its underlying container, so it does not have a fixed capacity in the same sense.

Allocation failure is possible.

### Stack Underflow

Occurs when trying to remove or access an element from an empty stack.

Example:

```cpp
std::stack<int> numbers;

numbers.pop();
```

This is invalid usage.

Similarly:

```cpp
numbers.top();
```

Calling `top()` on an empty stack is invalid.

### Safe Practice

```cpp
if (!numbers.empty()) {
    std::cout << numbers.top();
    numbers.pop();
} else {
    std::cout << "Stack is empty";
}
```

**Engineering rule:** Check whether the stack is empty before accessing or removing its top element.

---

## 7. Stack Complexity

| Operation | Time Complexity |
|---|---|
| `push()` | O(1) amortized |
| `pop()` | O(1) |
| `top()` | O(1) |
| `empty()` | O(1) |
| `size()` | O(1) |

For the default deque-backed stack, end operations have constant-time complexity.

---

# 🧮 PART C — STACK APPLICATIONS

## 8. Application 1: Browser Back Navigation

Have you noticed how a browser's Back button works?

You visit:

```text
Page A → Page B → Page C → Page D
```

If you press Back:

```text
Page D → Page C
```

Press Back again:

```text
Page C → Page B
```

This resembles stack behaviour.

The most recently visited page is the first page returned to.

### Conceptual Implementation

```cpp
#include <iostream>
#include <stack>
#include <string>

int main() {

    std::stack<std::string> history;

    history.push("Google");
    history.push("YouTube");
    history.push("GitHub");
    history.push("Wikipedia");

    std::cout << "Current Page: "
              << history.top() << '\n';

    history.pop();

    std::cout << "After Back: "
              << history.top() << '\n';

    return 0;
}
```

Output:

```text
Current Page: Wikipedia
After Back: GitHub
```

This is a simplified model. Real browsers use more sophisticated navigation state, including forward history, multiple tabs and session restoration.

---

## 9. Application 2: Undo Operation

Think about a text editor.

You perform:

1. Type `A`.
2. Type `B`.
3. Type `C`.

Current text:

```text
ABC
```

Now press Undo.

The latest operation is reversed.

A stack can store previous operations.

```text
Undo Stack:

       TOP
        |
     Type C
     Type B
     Type A
```

Undo removes the latest operation.

This is one reason stack-based history is useful in software applications.

### Simplified Code

```cpp
#include <iostream>
#include <stack>
#include <string>

int main() {

    std::stack<std::string> actions;

    actions.push("Type A");
    actions.push("Type B");
    actions.push("Type C");

    std::cout << "Undo: "
              << actions.top() << '\n';

    actions.pop();

    std::cout << "Next Undo: "
              << actions.top() << '\n';

    return 0;
}
```

Output:

```text
Undo: Type C
Next Undo: Type B
```

---

## 10. Application 3: Balanced Parentheses

This is an important DSA problem. 🔥

Suppose we receive an expression:

```text
{[()]}
```

We need to determine whether the brackets are correctly balanced.

Valid examples:

```text
()
{}
[]
{[()]}
```

Invalid examples:

```text
(]
([)]
((()
```

### Why Is Stack Useful?

When an opening bracket appears, we push it.

When a closing bracket appears, we check whether it matches the most recently opened bracket.

This is LIFO behaviour.

### Algorithm

1. Create an empty stack.
2. Traverse the expression.
3. If an opening bracket appears, push it.
4. If a closing bracket appears:
   - Check whether the stack is empty.
   - If empty, expression is invalid.
   - Otherwise, compare the top opening bracket.
   - If it does not match, expression is invalid.
   - Otherwise, pop the opening bracket.
5. At the end, the stack must be empty.

### C++ Implementation

```cpp
#include <iostream>
#include <stack>
#include <string>

bool isMatching(char open, char close) {

    return (open == '(' && close == ')') ||
           (open == '{' && close == '}') ||
           (open == '[' && close == ']');
}

bool isBalanced(const std::string& expression) {

    std::stack<char> brackets;

    for (char ch : expression) {

        if (ch == '(' || ch == '{' || ch == '[') {

            brackets.push(ch);

        } else if (ch == ')' || ch == '}' || ch == ']') {

            if (brackets.empty()) {
                return false;
            }

            if (!isMatching(brackets.top(), ch)) {
                return false;
            }

            brackets.pop();
        }
    }

    return brackets.empty();
}

int main() {

    std::string expression = "{[()]}";

    if (isBalanced(expression)) {
        std::cout << "Balanced";
    } else {
        std::cout << "Not Balanced";
    }

    return 0;
}
```

Output:

```text
Balanced
```

### Dry Run

Expression:

```text
{[()]}
```

| Character | Operation | Stack |
|---|---|---|
| `{` | Push | `{` |
| `[` | Push | `{ [` |
| `(` | Push | `{ [ (` |
| `)` | Match and pop | `{ [` |
| `]` | Match and pop | `{` |
| `}` | Match and pop | Empty |

Final stack is empty.

Therefore, expression is balanced.

### Complexity

Time: O(n)

Space: O(n) in the worst case.

### Industry Connection

Similar stack-based validation logic is useful in:

- Expression parsers.
- Compiler syntax analysis.
- Configuration-file validation.
- Programming language tools.

---

# 🚶 PART D — QUEUE

## 11. What Is a Queue?

A queue is a linear data structure that follows:

**FIFO — First In, First Out.**

The element inserted first is removed first.

### Real-Life Example

Imagine a ticket counter. 🎫

```text
Front                         Rear

Person A → Person B → Person C
```

Person A arrived first.

Therefore, Person A is served first.

This is FIFO behaviour.

### Queue Operations

| Operation | Meaning |
|---|---|
| `push()` | Insert at rear |
| `pop()` | Remove from front |
| `front()` | Access front element |
| `back()` | Access rear element |
| `empty()` | Check whether empty |
| `size()` | Number of elements |

### Queue Diagram

Initially:

```text
Front                  Rear
  |                      |
  v                      v

+------+  +------+  +------+
|  10  |  |  20  |  |  30  |
+------+  +------+  +------+
```

Execute:

```text
pop()
```

The front element `10` is removed.

Result:

```text
Front           Rear
  |               |
  v               v

+------+  +------+
|  20  |  |  30  |
+------+  +------+
```

---

## 12. Queue Implementation in C++

Header:

```cpp
#include <queue>
```

### Basic Program

```cpp
#include <iostream>
#include <queue>

int main() {

    std::queue<int> numbers;

    numbers.push(10);
    numbers.push(20);
    numbers.push(30);

    std::cout << "Front: "
              << numbers.front() << '\n';

    std::cout << "Back: "
              << numbers.back() << '\n';

    numbers.pop();

    std::cout << "New Front: "
              << numbers.front() << '\n';

    return 0;
}
```

Output:

```text
Front: 10
Back: 30
New Front: 20
```

### Understand the Logic

```cpp
numbers.push(10);
```

Adds an element at the rear.

```cpp
numbers.front();
```

Returns the front element.

```cpp
numbers.back();
```

Returns the last element.

```cpp
numbers.pop();
```

Removes the front element.

Notice the difference from stack:

- Stack accesses the top.
- Queue accesses the front and back.

---

## 13. Queue Dry Run

Operations:

```text
push(10)
push(20)
push(30)
pop()
push(40)
pop()
```

| Step | Operation | Queue (Front → Rear) |
|---|---|---|
| 1 | `push(10)` | 10 |
| 2 | `push(20)` | 10, 20 |
| 3 | `push(30)` | 10, 20, 30 |
| 4 | `pop()` | 20, 30 |
| 5 | `push(40)` | 20, 30, 40 |
| 6 | `pop()` | 30, 40 |

Final queue:

```text
Front           Rear
  |               |
  v               v

+------+  +------+
|  30  |  |  40  |
+------+  +------+
```

### Your Thinking Exercise 🧠

Predict the output:

```text
push(5)
push(15)
push(25)
pop()
push(35)
```

Which element will be at the front?

Try it yourself before running the code.

---

## 14. Queue Underflow

Just like stack, queue operations must be performed safely.

Calling `pop()`, `front()` or `back()` on an empty queue is invalid.

Safe example:

```cpp
if (!numbers.empty()) {

    std::cout << numbers.front();

    numbers.pop();

} else {

    std::cout << "Queue is empty";
}
```

Always validate before accessing elements.

---

## 15. Queue Complexity

| Operation | Time Complexity |
|---|---|
| `push()` | O(1) |
| `pop()` | O(1) |
| `front()` | O(1) |
| `back()` | O(1) |
| `empty()` | O(1) |
| `size()` | O(1) |

---

# 🏢 PART E — QUEUE APPLICATIONS

## 16. Application 1: Printer Job Scheduling

Imagine an office with one printer.

Three documents arrive:

```text
Document A
Document B
Document C
```

The printer processes jobs in arrival order.

```text
Front                         Rear

A → B → C
```

After printing A:

```text
B → C
```

This is FIFO behaviour.

### C++ Simulation

```cpp
#include <iostream>
#include <queue>
#include <string>

int main() {

    std::queue<std::string> jobs;

    jobs.push("Report.pdf");
    jobs.push("Assignment.pdf");
    jobs.push("Invoice.pdf");

    while (!jobs.empty()) {

        std::cout << "Printing: "
                  << jobs.front() << '\n';

        jobs.pop();
    }

    return 0;
}
```

Output:

```text
Printing: Report.pdf
Printing: Assignment.pdf
Printing: Invoice.pdf
```

This is a simplified printer queue simulation.

Real printing systems may also consider priority, cancellation, device status and job scheduling policies.

---

## 17. Application 2: Customer Service Queue

Imagine a customer-support system.

Customers arrive and wait for service.

```text
Customer A → Customer B → Customer C
```

The first customer is served first.

### Practical Requirements

- Add new customers.
- Serve the next customer.
- Display the next customer.
- Display waiting count.

### C++ Implementation

```cpp
#include <iostream>
#include <queue>
#include <string>

int main() {

    std::queue<std::string> customers;

    customers.push("Aman");
    customers.push("Rahul");
    customers.push("Priya");

    std::cout << "Next Customer: "
              << customers.front() << '\n';

    customers.pop();

    std::cout << "Remaining: "
              << customers.size() << '\n';

    std::cout << "Next Customer: "
              << customers.front() << '\n';

    return 0;
}
```

Output:

```text
Next Customer: Aman
Remaining: 2
Next Customer: Rahul
```

---

# 🔄 PART F — PRIORITY QUEUE

## 18. What Is a Priority Queue?

A priority queue is a container adapter in which elements are accessed according to priority rather than insertion order.

By default, C++ `std::priority_queue` behaves as a max-heap.

This means the largest element is available at the top.

Header:

```cpp
#include <queue>
```

### Real-Life Example

Imagine a task-management system.

Tasks have priorities:

| Task | Priority |
|---|---:|
| Email | 2 |
| Server Failure | 10 |
| Documentation | 3 |
| Database Alert | 8 |

Which task should be processed first?

Server Failure.

Because it has the highest priority.

This is priority-based access.

### Important Difference

| Structure | Removal Rule |
|---|---|
| Stack | Last inserted |
| Queue | First inserted |
| Priority Queue | Highest priority by default |

---

## 19. Priority Queue Implementation

### Basic Example

```cpp
#include <iostream>
#include <queue>

int main() {

    std::priority_queue<int> numbers;

    numbers.push(10);
    numbers.push(50);
    numbers.push(20);
    numbers.push(40);

    std::cout << "Top: "
              << numbers.top();

    return 0;
}
```

Output:

```text
Top: 50
```

Why?

Because the default priority queue exposes the largest element first.

### Internal Structure

A priority queue is commonly implemented using a heap.

Default `std::priority_queue` uses a max-heap arrangement.

Conceptual representation:

```text
          50
         /  \
       40    20
      /
    10
```

The largest element is at the root.

Important: The internal arrangement is not necessarily a completely sorted array.

Only the heap ordering property is maintained.

---

## 20. Priority Queue Operations

| Operation | Purpose |
|---|---|
| `push()` | Insert an element |
| `pop()` | Remove highest-priority element |
| `top()` | Access highest-priority element |
| `empty()` | Check whether empty |
| `size()` | Number of elements |

### Example

```cpp
#include <iostream>
#include <queue>

int main() {

    std::priority_queue<int> pq;

    pq.push(30);
    pq.push(10);
    pq.push(50);
    pq.push(20);

    while (!pq.empty()) {

        std::cout << pq.top() << " ";

        pq.pop();
    }

    return 0;
}
```

Output:

```text
50 30 20 10
```

Notice something:

Insertion order was:

```text
30, 10, 50, 20
```

Removal order was:

```text
50, 30, 20, 10
```

The highest value was removed first.

---

## 21. Min-Heap Priority Queue

By default, priority queue gives the largest element first.

But what if we want the smallest element first?

We can use `std::greater`.

```cpp
#include <iostream>
#include <queue>
#include <vector>
#include <functional>

int main() {

    std::priority_queue<
        int,
        std::vector<int>,
        std::greater<int>
    > pq;

    pq.push(30);
    pq.push(10);
    pq.push(50);
    pq.push(20);

    while (!pq.empty()) {

        std::cout << pq.top() << " ";

        pq.pop();
    }

    return 0;
}
```

Output:

```text
10 20 30 50
```

### Understand the Template Parameters

```cpp
std::priority_queue<
    int,
    std::vector<int>,
    std::greater<int>
>
```

| Parameter | Meaning |
|---|---|
| `int` | Element type |
| `std::vector<int>` | Underlying container |
| `std::greater<int>` | Comparison policy |

This creates a min-heap.

### Memory Trick 🧠

```cpp
std::priority_queue<int>
```

Default: Max-heap.

```cpp
std::priority_queue<
    int,
    std::vector<int>,
    std::greater<int>
>
```

Min-heap.

---

## 22. Priority Queue Complexity

| Operation | Time Complexity |
|---|---|
| `push()` | O(log n) |
| `pop()` | O(log n) |
| `top()` | O(1) |
| `empty()` | O(1) |
| `size()` | O(1) |

Why is insertion O(log n)?

Because inserting an element into a heap may require restoring the heap property through upward adjustment.

Why is deletion O(log n)?

Because removing the root may require restoring heap order through downward adjustment.

---

# ⚖️ PART G — COMPLETE COMPARISON

## 23. Stack vs Queue vs Priority Queue

| Feature | Stack | Queue | Priority Queue |
|---|---|---|---|
| Access Principle | LIFO | FIFO | Priority |
| Insert | `push()` | `push()` | `push()` |
| Remove | `pop()` | `pop()` | `pop()` |
| Access | `top()` | `front()` / `back()` | `top()` |
| Default Structure | Deque | Deque | Vector |
| Insert Complexity | O(1) | O(1) | O(log n) |
| Remove Complexity | O(1) | O(1) | O(log n) |
| Access Complexity | O(1) | O(1) | O(1) |

### Which One Should You Choose?

| Requirement | Suitable Adapter |
|---|---|
| Reverse order processing | Stack |
| Undo operation | Stack |
| Balanced parentheses | Stack |
| First-come-first-served processing | Queue |
| Printer jobs | Queue |
| BFS traversal | Queue |
| Highest-priority task first | Priority Queue |
| Minimum-cost selection | Min-heap priority queue |

---

# 🧠 PART H — INDUSTRY REALITY CHECK

## 24. Hypothetical Engineering Scenario: Task Processing Engine

Imagine karo tum ek background task-processing service develop kar rahe ho.

Application receives different jobs:

```text
Job A → Priority 2
Job B → Priority 9
Job C → Priority 4
Job D → Priority 7
```

The system should process high-priority jobs first.

### Requirement Analysis

- Tasks must be stored.
- Highest-priority task should be selected.
- New tasks may arrive continuously.
- Processed tasks must be removed.

### Data Structure Selection

Use:

```cpp
std::priority_queue<int>
```

For a real task-processing system, the element would generally be a task object containing an ID, priority, metadata and processing information.

### Root-Cause Scenario

Suppose developers use a normal queue instead of a priority queue.

Tasks are processed in arrival order.

A critical task may remain behind less important tasks.

This is a scheduling-policy mismatch.

### Solution Design

Use a priority queue with an appropriate comparison policy.

### Testing Strategy

Test:

1. Different priority values.
2. Equal priorities.
3. Continuous task insertion.
4. Empty queue behaviour.
5. Processing order.
6. Large task volumes.

### Important Production Considerations

A priority queue alone does not provide:

- Thread safety.
- Task persistence.
- Automatic retries.
- Fairness guarantees.
- Cancellation of arbitrary tasks.

A production task scheduler may need additional mechanisms.

**Engineering takeaway:** Choosing a container is only one part of designing a reliable processing system.

---

# 🧪 PART I — HANDS-ON CODING LAB

## 25. Level 1 — Beginner Problems

### Problem 1: Stack Manager

Use:

```cpp
std::stack<int>
```

Requirements:

- Push five numbers.
- Display the top.
- Remove two elements.
- Display the new top.
- Check whether stack is empty.

### Problem 2: Customer Queue

Use:

```cpp
std::queue<std::string>
```

Requirements:

- Add five customers.
- Serve the first customer.
- Display the next customer.
- Display remaining count.

### Problem 3: Priority Manager

Use:

```cpp
std::priority_queue<int>
```

Requirements:

- Insert five priorities.
- Display highest priority.
- Remove the highest priority.
- Display remaining priorities.

---

## 26. Level 2 — Intermediate Problems

### Problem 4: Undo System

Build a simple undo simulator.

Use a stack to store operations.

Requirements:

- Add operation.
- Undo last operation.
- Display latest operation.
- Handle empty history.

### Problem 5: Printer Job Manager

Use a queue.

Requirements:

- Add print jobs.
- Process next job.
- Display waiting jobs count.
- Handle empty queue.

### Problem 6: Emergency Priority Manager

Use a priority queue.

Requirements:

- Add emergency cases with priority values.
- Process highest-priority case.
- Display remaining cases.

For this educational simulation, larger numeric values represent higher priority.

Real emergency triage requires domain-specific rules and must not be reduced to arbitrary numeric ordering.

---

## 27. Level 3 — Engineering Challenge 🔥

### Challenge: Mini Operating System Scheduler Simulator

Build a simplified task scheduler using a priority queue.

Each task should have:

```cpp
struct Task {
    int id;
    int priority;
};
```

Requirements:

1. Accept task ID and priority.
2. Insert tasks into a priority queue.
3. Process the highest-priority task.
4. Display processing order.
5. Handle empty scheduler.
6. Test tasks with equal priorities.

### Bonus Challenge

Modify the scheduler so that:

- Smaller priority number means higher priority.
- Equal-priority tasks are processed according to arrival order.

Hint: You may need a custom comparator and an additional sequence number.

### What You Will Learn

- Structs.
- Priority queues.
- Custom comparison.
- Scheduling logic.
- Data structure selection.

This challenge prepares you for more advanced topics in operating systems and DSA.

---

# 📝 PART J — AKTU EXAM PREPARATION

## 28. Important Definitions

### Stack

A linear data structure that follows Last In, First Out (LIFO).

### Queue

A linear data structure that follows First In, First Out (FIFO).

### Priority Queue

A data structure in which elements are accessed according to their priority.

### Container Adapter

A wrapper that provides a restricted interface over an underlying container.

### Stack Overflow

An insertion failure caused by exceeding the capacity of a bounded stack implementation.

### Stack Underflow

An invalid attempt to remove or access an element from an empty stack.

### Heap

A specialised tree-based structure that maintains a parent-child ordering property.

### Max-Heap

A heap in which each parent is greater than or equal to its children.

### Min-Heap

A heap in which each parent is less than or equal to its children.

---

## 29. Important AKTU-Style Questions

### Short Answer Questions

1. Define stack.
2. Explain LIFO.
3. Define queue.
4. Explain FIFO.
5. What is a priority queue?
6. What is stack overflow?
7. What is stack underflow?
8. Differentiate between stack and queue.
9. What is a max-heap?
10. What is a min-heap?

### Long Answer Questions

1. Explain stack operations with a suitable C++ program.
2. Explain queue operations with a suitable example.
3. Explain priority queue and its operations.
4. Differentiate between stack, queue and priority queue.
5. Explain the applications of stack.
6. Explain the applications of queue.
7. Explain max-heap and min-heap.
8. Explain container adapters in STL.

### Programming Questions

1. Implement stack using STL.
2. Implement queue using STL.
3. Implement a priority queue.
4. Implement balanced parentheses checking.
5. Implement a printer queue simulation.
6. Implement a min-heap using priority_queue.

---

# 🎯 PART K — INTERVIEW & GATE CONCEPTS

## 30. Important Interview Questions

**Q1. What is LIFO?**

Last In, First Out. The last inserted element is removed first.

**Q2. What is FIFO?**

First In, First Out. The first inserted element is removed first.

**Q3. Does stack::pop() return the removed element?**

No. It only removes the top element.

**Q4. What does queue::front() return?**

It provides access to the first element.

**Q5. What is the default behaviour of std::priority_queue?**

It behaves as a max-heap, exposing the largest element at the top.

**Q6. How do you create a min-heap using priority_queue?**

Use `std::greater<T>` as the comparison type.

**Q7. What is the underlying container of stack by default?**

`std::deque`.

**Q8. What is the underlying container of queue by default?**

`std::deque`.

**Q9. What is the underlying container of priority_queue by default?**

`std::vector`.

**Q10. Why is priority_queue insertion O(log n)?**

Because heap ordering may need to be restored after insertion.

**Q11. Which data structure is used in BFS?**

Queue.

**Q12. Which data structure is useful for DFS?**

Stack, either explicitly or through recursion.

---

# 📌 31. Chapter Summary — What Must Stay in Your Mind?

| Structure | Principle | Main Access |
|---|---|---|
| Stack | LIFO | Top |
| Queue | FIFO | Front |
| Priority Queue | Priority-based | Highest priority |

### Important Operations

| Stack | Queue | Priority Queue |
|---|---|---|
| `push()` | `push()` | `push()` |
| `pop()` | `pop()` | `pop()` |
| `top()` | `front()` | `top()` |
| `empty()` | `empty()` | `empty()` |
| `size()` | `size()` | `size()` |

### Complexity Revision

| Operation | Stack | Queue | Priority Queue |
|---|---:|---:|---:|
| Insert | O(1) | O(1) | O(log n) |
| Remove | O(1) | O(1) | O(log n) |
| Access | O(1) | O(1) | O(1) |

---

# 🧠 32. Final Engineering Mindset

Yaar, ab tak humne STL containers ka ek important journey complete kiya hai. ❤️

### Chapter 27 — Sequence Containers
We learned how elements are stored and accessed in sequences.

### Chapter 28 — Associative Containers
We learned how data can be organised using ordered keys.

### Chapter 29 — Unordered Containers
We learned how hashing enables fast average lookup.

### Chapter 30 — Container Adapters
We learned how access order can be controlled.

Ab tumhe data structure choose karte waqt ye questions poochhne chahiye:

- Kya latest element pehle process karna hai?
- Kya oldest element pehle process karna hai?
- Kya highest-priority element pehle process karna hai?
- Kya random access chahiye?
- Kya sorted keys chahiye?
- Kya average lookup performance important hai?

Ye questions programming problems ko understand karne mein help karenge.

**A good programmer knows how to use a data structure. A good engineer knows why that data structure is appropriate for the problem.** 🚀

### Chapter Completion Checklist

- [ ] Container adapters samjhe.
- [ ] Stack implement kiya.
- [ ] LIFO dry run kiya.
- [ ] Stack overflow/underflow samjha.
- [ ] Balanced parentheses program banaya.
- [ ] Queue implement ki.
- [ ] FIFO dry run kiya.
- [ ] Printer queue simulation banayi.
- [ ] Priority queue implement ki.
- [ ] Max-heap samjha.
- [ ] Min-heap implement kiya.
- [ ] Stack, queue and priority queue compare kiye.
- [ ] At least three practical problems solve kiye.

---

# ⏭️ NEXT CHAPTER 31 — STL ALGORITHMS, ITERATORS & LAMBDA EXPRESSIONS

Next chapter mein hum STL ka ek extremely useful part explore karenge.

Ab tak humne containers mein data store karna seekha.

Next, hum seekhenge data ko efficiently process kaise karte hain:

- `sort()`
- `find()`
- `count()`
- `reverse()`
- `binary_search()`
- `lower_bound()`
- `upper_bound()`
- Iterators
- Lambda expressions
- Custom sorting

Aur sabse interesting part:

**How can we write powerful operations without manually implementing every loop?** 🔥
