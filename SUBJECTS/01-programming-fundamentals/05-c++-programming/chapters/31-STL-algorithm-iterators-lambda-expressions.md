# 🚀 Chapter 31 — STL Algorithms, Iterators & Lambda Expressions

> **Engineering mindset:** Containers organise data, iterators provide access to data, algorithms process data, and lambda expressions let us define custom behaviour. 🧠

---

# 🎯 1. Chapter Mission — What Are We Building?

C++ Standard Template Library provides reusable algorithms that operate on ranges of elements.

Instead of manually implementing every operation, we can use standard algorithms.

In this chapter, we will explore:

1. STL Algorithms
2. Iterators and Iterator Categories
3. `sort()`
4. `find()` and `find_if()`
5. `count()` and `count_if()`
6. `reverse()`
7. `binary_search()`
8. `lower_bound()` and `upper_bound()`
9. `min_element()` and `max_element()`
10. `for_each()`
11. Lambda Expressions
12. Custom Comparators
13. Practical Data Processing

### Learning Outcomes

By the end of this chapter, you should be able to:

- Understand the relationship between containers, iterators and algorithms.
- Select appropriate STL algorithms.
- Understand iterator ranges.
- Sort collections.
- Search and count elements.
- Perform conditional operations.
- Write lambda expressions.
- Implement custom sorting logic.
- Understand algorithm complexity.
- Build practical data-processing applications.

---

# 🧩 PART A — UNDERSTANDING STL ALGORITHMS

## 2. What Are STL Algorithms?

STL algorithms are reusable functions that perform common operations on data ranges.

They are available primarily through:

```cpp
#include <algorithm>
```

Examples:

```cpp
std::sort()
std::find()
std::count()
std::reverse()
std::binary_search()
std::min_element()
std::max_element()
```

### Why Do We Need Them?

Suppose we have:

```cpp
std::vector<int> numbers = {
    50, 10, 40, 20, 30
};
```

We want to sort the numbers.

One approach is to implement a sorting algorithm manually.

Another approach:

```cpp
std::sort(numbers.begin(), numbers.end());
```

Output:

```text
10 20 30 40 50
```

One line performs the sorting operation.

But remember something important:

**STL algorithms do not magically know where your data is stored. They work through iterators.**

Let's understand this relationship.

---

## 3. Containers, Iterators and Algorithms

Three important components work together.

| Component | Responsibility |
|---|---|
| Container | Stores elements |
| Iterator | Provides access to elements |
| Algorithm | Performs operations on elements |

### Conceptual Flow

```text
       CONTAINER
      [10, 20, 30, 40]
            |
            v
         ITERATORS
      begin()   end()
            |
            v
         ALGORITHM
           sort()
            |
            v
       SORTED DATA
      [10, 20, 30, 40]
```

### Example

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        40, 10, 30, 20
    };

    std::sort(
        numbers.begin(),
        numbers.end()
    );

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 20 30 40
```

### Understand the Two Iterators

```cpp
numbers.begin()
```

Returns an iterator to the first element.

```cpp
numbers.end()
```

Returns an iterator representing the position immediately after the last element.

Important:

`end()` does not point to the last element.

It is a past-the-end iterator and must not be dereferenced.

### Iterator Range

Most STL algorithms operate on a half-open range:

```cpp
[first, last)
```

This means:

- `first` is included.
- `last` is excluded.

Example:

```cpp
std::sort(
    numbers.begin(),
    numbers.end()
);
```

All elements are included because `end()` is the position after the last element.

---

# 🔍 PART B — ITERATORS

## 4. What Is an Iterator?

An iterator is an object that provides a way to access elements in a container.

It behaves similarly to a pointer in many situations.

Example:

```cpp
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 30
    };

    std::vector<int>::iterator it;

    for (it = numbers.begin();
         it != numbers.end();
         ++it) {

        std::cout << *it << " ";
    }

    return 0;
}
```

Output:

```text
10 20 30
```

### Understanding the Syntax

```cpp
std::vector<int>::iterator it;
```

Declares an iterator for a vector of integers.

```cpp
it = numbers.begin();
```

Positions it at the first element.

```cpp
*it
```

Accesses the element.

```cpp
++it
```

Moves the iterator forward.

```cpp
it != numbers.end()
```

Checks whether traversal has reached the end.

### Modern Alternative: `auto`

Instead of writing the complete iterator type:

```cpp
auto it = numbers.begin();
```

The compiler deduces the iterator type.

This is particularly useful with complicated STL types.

---

## 5. Iterator Categories

Not all iterators support the same operations.

C++ defines different iterator categories.

| Iterator Category | Main Capability |
|---|---|
| Input Iterator | Read elements while moving forward |
| Output Iterator | Write elements while moving forward |
| Forward Iterator | Repeated forward traversal |
| Bidirectional Iterator | Forward and backward traversal |
| Random Access Iterator | Jump directly by an offset |
| Contiguous Iterator | Elements occupy contiguous memory |

### Container Examples

| Container | Iterator Capability |
|---|---|
| `vector` | Random access and contiguous |
| `array` | Random access and contiguous |
| `deque` | Random access |
| `list` | Bidirectional |
| `set` | Bidirectional |
| `map` | Bidirectional |

### Why Does This Matter?

Suppose you write:

```cpp
std::sort(
    numbers.begin(),
    numbers.end()
);
```

This works with vector.

But:

```cpp
std::list<int> numbers = {
    40, 10, 30, 20
};

std::sort(
    numbers.begin(),
    numbers.end()
);
```

This does not compile.

Why?

Because `std::sort()` requires random-access iterators.

A list provides bidirectional iterators.

### Correct Approach for List

Use its member function:

```cpp
numbers.sort();
```

Example:

```cpp
#include <iostream>
#include <list>

int main() {

    std::list<int> numbers = {
        40, 10, 30, 20
    };

    numbers.sort();

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 20 30 40
```

**Engineering takeaway:** Before choosing an algorithm, check whether the container's iterator category satisfies the algorithm's requirements.

---

# ⚡ PART C — SORTING ALGORITHMS

## 6. `std::sort()`

`std::sort()` arranges elements according to a comparison rule.

Header:

```cpp
#include <algorithm>
```

Syntax:

```cpp
std::sort(first, last);
```

### Example

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        50, 10, 40, 20, 30
    };

    std::sort(
        numbers.begin(),
        numbers.end()
    );

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
10 20 30 40 50
```

### Complexity

`std::sort()` has O(n log n) complexity.

The C++ Standard requires O(n log n) comparisons.

Its implementation is not mandated to use one particular sorting algorithm. Common implementations use introspective sorting techniques.

---

## 7. Sorting in Descending Order

By default:

```cpp
std::sort(
    numbers.begin(),
    numbers.end()
);
```

Sorts in ascending order.

For descending order:

```cpp
std::sort(
    numbers.begin(),
    numbers.end(),
    std::greater<int>()
);
```

Header:

```cpp
#include <functional>
```

Complete example:

```cpp
#include <algorithm>
#include <functional>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 50, 20, 40, 30
    };

    std::sort(
        numbers.begin(),
        numbers.end(),
        std::greater<int>()
    );

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
50 40 30 20 10
```

### Understand the Comparator

`std::greater<int>()` tells the sorting algorithm to order elements using the greater-than comparison.

We will create our own comparators later.

---

## 8. Sorting a Vector of Student Marks

Let's solve a realistic problem.

Suppose a college application stores marks:

```cpp
std::vector<int> marks = {
    75, 90, 60, 85, 95
};
```

We need to arrange them from highest to lowest.

```cpp
#include <algorithm>
#include <functional>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> marks = {
        75, 90, 60, 85, 95
    };

    std::sort(
        marks.begin(),
        marks.end(),
        std::greater<int>()
    );

    for (int mark : marks) {
        std::cout << mark << " ";
    }

    return 0;
}
```

Output:

```text
95 90 85 75 60
```

### Dry Run

Initial:

```text
75 90 60 85 95
```

After sorting:

```text
95 90 85 75 60
```

The sorting algorithm handles the rearrangement.

You do not need to manually implement selection sort or bubble sort for this task.

---

# 🔎 PART D — SEARCHING ALGORITHMS

## 9. `std::find()`

`std::find()` searches for a specific value within a range.

Syntax:

```cpp
std::find(first, last, value);
```

Example:

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 30, 40
    };

    auto it = std::find(
        numbers.begin(),
        numbers.end(),
        30
    );

    if (it != numbers.end()) {
        std::cout << "Found: " << *it;
    } else {
        std::cout << "Not Found";
    }

    return 0;
}
```

Output:

```text
Found: 30
```

### How Does It Work?

1. Starts from the first iterator.
2. Compares each element with the target.
3. Returns an iterator to the matching element.
4. Returns `last` if no match exists.

### Complexity

O(n) comparisons in the worst case.

### Important

`std::find()` does not require sorted data.

It performs a linear search.

---

## 10. `std::find_if()`

Sometimes we do not want to search for an exact value.

We want to search according to a condition.

Example:

Find the first number greater than 50.

Use:

```cpp
std::find_if()
```

Syntax:

```cpp
std::find_if(first, last, condition);
```

### Example

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 60, 40, 80
    };

    auto it = std::find_if(
        numbers.begin(),
        numbers.end(),
        [](int value) {
            return value > 50;
        }
    );

    if (it != numbers.end()) {
        std::cout << "Found: " << *it;
    }

    return 0;
}
```

Output:

```text
Found: 60
```

Notice:

```cpp
[](int value) {
    return value > 50;
}
```

This is a lambda expression.

Don't worry if it looks unfamiliar. We will understand lambda expressions step by step.

---

# 🔢 PART E — COUNTING ALGORITHMS

## 11. `std::count()`

`std::count()` counts how many times a particular value appears.

Syntax:

```cpp
std::count(first, last, value);
```

Example:

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 10, 30, 10, 40
    };

    int result = std::count(
        numbers.begin(),
        numbers.end(),
        10
    );

    std::cout << result;

    return 0;
}
```

Output:

```text
3
```

### Complexity

O(n).

---

## 12. `std::count_if()`

Counts elements satisfying a condition.

Example:

Count numbers greater than 50.

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        20, 60, 80, 30, 90
    };

    int result = std::count_if(
        numbers.begin(),
        numbers.end(),
        [](int value) {
            return value > 50;
        }
    );

    std::cout << "Count: " << result;

    return 0;
}
```

Output:

```text
Count: 3
```

### Practical Use Cases

- Count passed students.
- Count failed transactions.
- Count products below a price threshold.
- Count sensor readings outside a safe range.

---

# 🔄 PART F — OTHER IMPORTANT ALGORITHMS

## 13. `std::reverse()`

Reverses the order of elements.

Syntax:

```cpp
std::reverse(first, last);
```

Example:

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 30, 40, 50
    };

    std::reverse(
        numbers.begin(),
        numbers.end()
    );

    for (int value : numbers) {
        std::cout << value << " ";
    }

    return 0;
}
```

Output:

```text
50 40 30 20 10
```

Complexity:

O(n).

---

## 14. `std::binary_search()`

Binary search finds whether a value exists in a sorted range.

Syntax:

```cpp
std::binary_search(first, last, value);
```

It returns a Boolean.

### Example

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 30, 40, 50
    };

    bool found = std::binary_search(
        numbers.begin(),
        numbers.end(),
        30
    );

    if (found) {
        std::cout << "Element Found";
    } else {
        std::cout << "Element Not Found";
    }

    return 0;
}
```

Output:

```text
Element Found
```

### Important Requirement ⚠️

The range must be sorted according to the same ordering used by the search.

For ordinary ascending order, sort in ascending order before searching.

### Complexity

O(log n) comparisons for random-access iterators.

For other iterator categories, iterator movement may require linear time overall.

---

## 15. `std::lower_bound()`

Returns an iterator to the first element that is not less than the target.

For ascending sorted data, this means:

**First element greater than or equal to the target.**

Example:

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 30, 40, 50
    };

    auto it = std::lower_bound(
        numbers.begin(),
        numbers.end(),
        25
    );

    if (it != numbers.end()) {
        std::cout << *it;
    }

    return 0;
}
```

Output:

```text
30
```

Why?

Because 30 is the first element that is not less than 25.

---

## 16. `std::upper_bound()`

Returns an iterator to the first element strictly greater than the target.

Example:

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 30, 30, 30, 40, 50
    };

    auto it = std::upper_bound(
        numbers.begin(),
        numbers.end(),
        30
    );

    if (it != numbers.end()) {
        std::cout << *it;
    }

    return 0;
}
```

Output:

```text
40
```

### Lower Bound vs Upper Bound

| Function | Meaning |
|---|---|
| `lower_bound(30)` | First element >= 30 |
| `upper_bound(30)` | First element > 30 |

### Find Frequency Using Both

This is a useful problem-solving trick.

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 30, 30, 30, 40, 50
    };

    auto first = std::lower_bound(
        numbers.begin(),
        numbers.end(),
        30
    );

    auto last = std::upper_bound(
        numbers.begin(),
        numbers.end(),
        30
    );

    std::cout << "Frequency: "
              << std::distance(first, last);

    return 0;
}
```

Output:

```text
Frequency: 3
```

Because the range between lower and upper bound contains all occurrences of 30.

---

## 17. `std::min_element()` and `std::max_element()`

These algorithms return iterators to the minimum and maximum elements.

Example:

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> marks = {
        70, 90, 55, 85, 95
    };

    auto minimum = std::min_element(
        marks.begin(),
        marks.end()
    );

    auto maximum = std::max_element(
        marks.begin(),
        marks.end()
    );

    std::cout << "Minimum: "
              << *minimum << '\n';

    std::cout << "Maximum: "
              << *maximum << '\n';

    return 0;
}
```

Output:

```text
Minimum: 55
Maximum: 95
```

### Complexity

O(n) comparisons.

### Important Edge Case

If the range is empty, both algorithms return the end iterator.

Always check before dereferencing.

---

## 18. `std::for_each()`

Applies an operation to every element in a range.

Syntax:

```cpp
std::for_each(first, last, function);
```

Example:

```cpp
#include <algorithm>
#include <iostream>
#include <vector>

int main() {

    std::vector<int> numbers = {
        10, 20, 30
    };

    std::for_each(
        numbers.begin(),
        numbers.end(),
        [](int value) {
            std::cout << value * 2 << " ";
        }
    );

    return 0;
}
```

Output:

```text
20 40 60
```

The lambda receives each element and prints its doubled value.

---

# 🧠 PART G — LAMBDA EXPRESSIONS

## 19. What Is a Lambda Expression?

A lambda expression is an anonymous function that can be defined directly where it is needed.

It is especially useful when an algorithm requires a custom operation or condition.

Example:

```cpp
[](int x) {
    return x > 10;
}
```

This lambda accepts an integer and returns `true` when it is greater than 10.

### General Syntax

```cpp
[capture](parameters) -> return_type {
    // Function body
};
```

Let's understand every component.

| Component | Meaning |
|---|---|
| `[capture]` | Variables accessed from surrounding scope |
| `(parameters)` | Input parameters |
| `-> return_type` | Optional explicit return type |
| `{ body }` | Function implementation |

### Simple Lambda

```cpp
auto greet = []() {
    std::cout << "Hello C++";
};

greet();
```

Output:

```text
Hello C++
```

Here:

- `[]` means no captured variables.
- `()` means no parameters.
- `{}` contains the function body.

### Lambda With Parameters

```cpp
auto add = [](int a, int b) {
    return a + b;
};

std::cout << add(10, 20);
```

Output:

```text
30
```

### Lambda With Return Type

```cpp
auto divide = [](double a, double b) -> double {
    return a / b;
};
```

Explicit return type is optional when the compiler can deduce it.

---

## 20. Understanding Lambda Capture

Capture allows a lambda to access variables from the surrounding scope.

Consider:

```cpp
int multiplier = 5;

auto operation = [multiplier](int value) {
    return value * multiplier;
};
```

Here, `multiplier` is captured by value.

### Capture by Value

```cpp
int x = 10;

auto show = [x]() {
    std::cout << x;
};
```

The lambda stores its own copy of `x`.

Changing the original variable later does not automatically change that captured copy.

### Capture by Reference

```cpp
int x = 10;

auto update = [&x]() {
    x += 5;
};

update();

std::cout << x;
```

Output:

```text
15
```

The lambda modifies the original variable.

### Capture Comparison

| Syntax | Meaning |
|---|---|
| `[]` | Capture nothing |
| `[x]` | Capture x by value |
| `[&x]` | Capture x by reference |
| `[=]` | Capture used local variables by value |
| `[&]` | Capture used local variables by reference |
| `[this]` | Capture the current object pointer |
| `[*this]` | Capture a copy of the current object (C++17) |

### Important Safety Note ⚠️

A lambda that captures a local variable by reference must not outlive that variable.

Otherwise, using the captured reference can cause undefined behaviour.

---

## 21. Mutable Lambda

A lambda that captures variables by value cannot normally modify its captured copies because its call operator is const by default.

Use `mutable` to allow modification of those copies.

Example:

```cpp
int count = 0;

auto counter = [count]() mutable {
    count++;
    return count;
};

std::cout << counter() << '\n';
std::cout << counter() << '\n';

std::cout << count;
```

Output:

```text
1
2
0
```

Why does the original variable remain zero?

Because the lambda captured its own copy.

`mutable` allows modifying that captured copy, not the original variable.

---

# ⚙️ PART H — CUSTOM COMPARATORS

## 22. Sorting With Lambda Expressions

Now we combine two important concepts:

- `std::sort()`
- Lambda expressions

Suppose student records contain names and marks.

```cpp
struct Student {
    std::string name;
    int marks;
};
```

We want to sort students by marks in descending order.

### Complete Example

```cpp
#include <algorithm>
#include <iostream>
#include <string>
#include <vector>

struct Student {
    std::string name;
    int marks;
};

int main() {

    std::vector<Student> students = {
        {"Aman", 85},
        {"Rahul", 92},
        {"Priya", 78},
        {"Neha", 95}
    };

    std::sort(
        students.begin(),
        students.end(),
        [](const Student& a, const Student& b) {
            return a.marks > b.marks;
        }
    );

    for (const auto& student : students) {
        std::cout << student.name
                  << " : "
                  << student.marks
                  << '\n';
    }

    return 0;
}
```

Output:

```text
Neha : 95
Rahul : 92
Aman : 85
Priya : 78
```

### Understand the Comparator

```cpp
[](const Student& a, const Student& b) {
    return a.marks > b.marks;
}
```

The comparator tells the sorting algorithm how two students should be ordered.

For descending marks:

```cpp
a.marks > b.marks
```

For ascending marks:

```cpp
a.marks < b.marks
```

### Important Comparator Rule

A sorting comparator must establish a strict weak ordering.

In simple terms, it should define a consistent ordering relationship.

Do not use:

```cpp
return a.marks >= b.marks;
```

This violates the required strict comparison properties.

Use:

```cpp
return a.marks > b.marks;
```

---

# 🏢 PART I — INDUSTRY REALITY CHECK

## 23. Hypothetical Engineering Scenario: Student Analytics Module

Imagine karo tum ek college analytics application develop kar rahe ho.

Application stores thousands of student records.

Each record contains:

- Student ID.
- Student name.
- Marks.
- Attendance percentage.

### Requirements

1. Sort students by marks.
2. Find the highest scorer.
3. Count students who passed.
4. Find students with attendance below 75%.
5. Search for a particular ID.
6. Display the top-performing students.

### Data Structure

```cpp
std::vector<Student> students;
```

### Step 1 — Sort Students

```cpp
std::sort(
    students.begin(),
    students.end(),
    [](const Student& a, const Student& b) {
        return a.marks > b.marks;
    }
);
```

### Step 2 — Find Highest Scorer

After sorting, the first element has the highest marks.

```cpp
if (!students.empty()) {
    std::cout << students.front().name;
}
```

Alternatively, use `std::max_element()`.

### Step 3 — Count Passed Students

```cpp
int passed = std::count_if(
    students.begin(),
    students.end(),
    [](const Student& student) {
        return student.marks >= 40;
    }
);
```

### Step 4 — Find Low Attendance Students

```cpp
auto it = std::find_if(
    students.begin(),
    students.end(),
    [](const Student& student) {
        return student.attendance < 75.0;
    }
);
```

### Step 5 — Search Student by ID

```cpp
auto it = std::find_if(
    students.begin(),
    students.end(),
    [](const Student& student) {
        return student.id == 101;
    }
);
```

### Root-Cause Analysis

Suppose the analytics module becomes slow when processing 1 million records.

Possible reasons:

- Sorting the complete collection repeatedly.
- Repeating linear searches.
- Unnecessary copying of student records.
- Expensive comparator operations.
- Poor data access patterns.

### Engineering Improvements

- Sort once and reuse the sorted data when appropriate.
- Use `std::unordered_map` for frequent ID-based lookups if its trade-offs fit.
- Pass large records by reference.
- Avoid unnecessary allocations.
- Profile before optimising.

### Testing Strategy

Test:

- Empty collection.
- One student.
- Duplicate marks.
- Equal attendance values.
- Missing student ID.
- Large datasets.
- Boundary values such as 39, 40 and 41 marks.

### Engineering Takeaway

STL algorithms make code concise, but good engineering still requires correct data structures, appropriate complexity and careful testing. 🚀

---

# 🧪 PART J — HANDS-ON CODING LAB

## 24. Level 1 — Beginner Problems

### Problem 1: Sort Numbers

Use `std::sort()`.

Requirements:

- Accept 10 integers.
- Sort ascending.
- Sort descending.
- Display both results.

### Problem 2: Search an Element

Use `std::find()`.

Requirements:

- Store numbers in a vector.
- Accept a target.
- Search for the target.
- Display its position if found.

Remember that iterator distance from `begin()` gives the zero-based position.

### Problem 3: Count Even Numbers

Use `std::count_if()`.

Condition:

```cpp
value % 2 == 0
```

Display the number of even elements.

### Problem 4: Find Minimum and Maximum

Use:

```cpp
std::min_element()
std::max_element()
```

Handle an empty vector safely.

---

## 25. Level 2 — Intermediate Problems

### Problem 5: Student Result Analyzer

Create a student structure.

Requirements:

- Store student names and marks.
- Sort by marks.
- Find highest marks.
- Find lowest marks.
- Count passing students.
- Display students scoring above 80.

### Problem 6: Custom Product Sorting

Create:

```cpp
struct Product {
    std::string name;
    double price;
};
```

Requirements:

- Sort by price ascending.
- Sort by price descending.
- Find the most expensive product.
- Count products below a given price.

### Problem 7: Word Filtering

Requirements:

- Store words in a vector.
- Use `find_if()` to find the first word longer than five characters.
- Use `count_if()` to count words beginning with a particular letter.
- Sort words alphabetically.

---

## 26. Level 3 — Engineering Challenge 🔥

### Challenge: Mini Data Analytics Engine

Build a simple analytics application using STL algorithms.

Each record should contain:

```cpp
struct Employee {
    int id;
    std::string name;
    double salary;
    int experience;
};
```

Requirements:

1. Store employee records in a vector.
2. Sort employees by salary.
3. Find the highest-paid employee.
4. Find the lowest-paid employee.
5. Count employees with more than five years of experience.
6. Find an employee by ID.
7. Filter employees with salary above a specified amount.
8. Use lambda expressions for custom conditions.

### Bonus Challenge

Sort employees using two conditions:

1. Higher salary first.
2. If salaries are equal, lower employee ID first.

Hint:

```cpp
std::sort(
    employees.begin(),
    employees.end(),
    [](const Employee& a, const Employee& b) {
        if (a.salary != b.salary) {
            return a.salary > b.salary;
        }

        return a.id < b.id;
    }
);
```

### What You Will Learn

- Data modelling.
- Custom sorting.
- Lambda expressions.
- Conditional algorithms.
- Iterator usage.
- Practical data processing.

---

# 📝 PART K — AKTU EXAM PREPARATION

## 27. Important Definitions

### STL Algorithm

An STL algorithm is a reusable function that performs operations on elements in a specified iterator range.

### Iterator

An iterator is an object that provides a mechanism to access and traverse elements of a container.

### Lambda Expression

A lambda expression is an anonymous function that can be defined directly within an expression.

### Iterator Range

An iterator range is generally represented as `[first, last)`, including the first iterator and excluding the last.

### Comparator

A comparator is a function or callable object that defines the ordering relationship between elements.

### Random Access Iterator

An iterator that supports direct movement by an arbitrary offset.

---

## 28. Important AKTU-Style Questions

### Short Answer Questions

1. What are STL algorithms?
2. Define iterator.
3. What is a lambda expression?
4. Explain iterator categories.
5. What is the purpose of `std::sort()`?
6. Differentiate between `find()` and `find_if()`.
7. What is `count_if()`?
8. Explain `lower_bound()` and `upper_bound()`.
9. What is a comparator?
10. What is iterator invalidation?

### Long Answer Questions

1. Explain STL algorithms with suitable examples.
2. Explain different iterator categories.
3. Explain `sort()`, `find()` and `count()` with programs.
4. Explain binary search and its STL implementation.
5. Explain lambda expressions with examples.
6. Explain capture clauses in lambda expressions.
7. Explain custom comparators with a suitable program.
8. Discuss the relationship between containers, iterators and algorithms.

### Programming Questions

1. Write a program to sort an array using STL.
2. Write a program to find an element using `find()`.
3. Write a program to count elements satisfying a condition.
4. Write a program using `lower_bound()` and `upper_bound()`.
5. Sort student records using a lambda comparator.
6. Implement a program using `min_element()` and `max_element()`.

---

# 🎯 PART L — INTERVIEW & GATE CONCEPTS

## 29. Important Interview Questions

**Q1. What are STL algorithms?**

Reusable functions that perform operations on iterator ranges.

**Q2. What is the relationship between containers and algorithms?**

Containers store data, iterators provide access to ranges, and algorithms process those ranges.

**Q3. What is the complexity of std::sort()?**

O(n log n) comparisons.

**Q4. Why does std::sort() not work with std::list?**

Because it requires random-access iterators, whereas list provides bidirectional iterators.

**Q5. What is the difference between find() and find_if()?**

`find()` searches for a specific value. `find_if()` searches according to a supplied condition.

**Q6. What is the difference between lower_bound() and upper_bound()?**

`lower_bound()` finds the first element not less than the target. `upper_bound()` finds the first element greater than the target.

**Q7. What is a lambda expression?**

An anonymous callable expression that can capture variables from its surrounding scope.

**Q8. What is capture by reference?**

It allows a lambda to access and potentially modify the original captured variable.

**Q9. Why are lambda expressions useful with STL algorithms?**

They allow custom conditions and comparison logic to be defined directly where the algorithm is called.

**Q10. What is a strict weak ordering?**

A consistent ordering relation required by sorting algorithms and many ordered operations.

**Q11. Does binary_search() work on unsorted data?**

Its required ordering precondition is not satisfied if the range is unsorted according to the search comparator.

**Q12. What does std::reverse() do?**

It reverses the order of elements in a range.

---

# 📌 30. Chapter Summary — What Must Stay in Your Mind?

| Algorithm | Purpose | Typical Complexity |
|---|---|---|
| `sort()` | Sort elements | O(n log n) |
| `find()` | Search value | O(n) |
| `find_if()` | Search by condition | O(n) |
| `count()` | Count matching values | O(n) |
| `count_if()` | Count by condition | O(n) |
| `reverse()` | Reverse a range | O(n) |
| `binary_search()` | Search sorted range | O(log n) comparisons |
| `lower_bound()` | First element not less than target | O(log n) comparisons |
| `upper_bound()` | First element greater than target | O(log n) comparisons |
| `min_element()` | Find minimum | O(n) |
| `max_element()` | Find maximum | O(n) |
| `for_each()` | Apply operation to each element | O(n) |

### Important Concepts

- Containers store elements.
- Iterators identify positions and ranges.
- Algorithms operate on iterator ranges.
- Lambda expressions provide custom behaviour.
- `std::sort()` requires random-access iterators.
- `std::list` provides its own `sort()` member function.
- Binary search requires correctly sorted data.
- Comparators must establish strict weak ordering.
- Reference captures require lifetime awareness.

---

# 🧠 31. Final Engineering Mindset

Yaar, ek important progression notice karo. ❤️

### Chapter 26 — STL Introduction
We learned the major components of STL.

### Chapter 27 — Sequence Containers
We learned how to organise sequential data.

### Chapter 28 — Associative Containers
We learned key-based ordered storage.

### Chapter 29 — Unordered Containers
We learned hashing and fast average lookup.

### Chapter 30 — Container Adapters
We learned controlled access through stack, queue and priority queue.

### Chapter 31 — Algorithms, Iterators & Lambdas
We learned how to process data efficiently using reusable operations.

Now think like an engineer:

Suppose a problem asks you to find the top five employees by salary.

You should be able to reason:

1. What data structure should store employees?
2. Which algorithm can sort them?
3. What comparator defines salary ordering?
4. How can the first five results be displayed?
5. What is the complexity?
6. Is sorting the complete collection necessary for this workload?

That is the kind of thinking that makes you comfortable with programming.

**Don't aim to memorise every STL function. Aim to understand what problem each function solves and when it is appropriate.** 🚀

### Chapter Completion Checklist

- [ ] STL algorithms samjhe.
- [ ] Iterator ranges samjhe.
- [ ] Iterator categories samjhe.
- [ ] `sort()` implement kiya.
- [ ] `find()` and `find_if()` implement kiya.
- [ ] `count()` and `count_if()` implement kiya.
- [ ] `reverse()` implement kiya.
- [ ] `binary_search()` implement kiya.
- [ ] `lower_bound()` and `upper_bound()` implement kiya.
- [ ] `min_element()` and `max_element()` implement kiya.
- [ ] Lambda expressions samjhe.
- [ ] Capture by value and reference samjha.
- [ ] Custom comparator implement kiya.
- [ ] Student Analytics project complete kiya.

---

# ⏭️ NEXT CHAPTER 32 — MODERN C++ INTRODUCTION: C++11 AND BEYOND

Next chapter mein hum modern C++ ki journey start karenge.

Hum explore karenge:

- C++11 revolution.
- Modern C++ standards.
- Language evolution.
- Better syntax and safer programming.
- Modern library features.
- Backward compatibility.
- Why modern C++ matters in professional software development.

Ab hum traditional C++ se modern C++ engineering ki taraf move karenge. 🔥
