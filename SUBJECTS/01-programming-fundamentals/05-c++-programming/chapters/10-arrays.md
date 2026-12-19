# 💻 Chapter 10 — Arrays and Multidimensional Arrays

> From Individual Variables to Structured Memory — Understanding How Programs Store and Process Collections of Data 📦🧠

---

# 🎯 1. Welcome to the World of Arrays!

Hey programmer! 👋💙

Let's start with a practical engineering problem.

Imagine tum ek university result management application develop kar rahe ho.

Application ko 10 students ke marks store karne hain.

One approach:

```cpp
int marks1 = 85;
int marks2 = 90;
int marks3 = 78;
int marks4 = 92;
int marks5 = 88;
int marks6 = 76;
int marks7 = 95;
int marks8 = 81;
int marks9 = 69;
int marks10 = 87;
```

This works.

But now imagine 10,000 students.

Will you create 10,000 separate variables?

Technically, you could, but it would be an extremely poor design. 😂

You would face problems:

- Too many variable names.
- Difficult data management.
- Repeated code.
- Difficult processing.
- Difficult searching.
- Difficult maintenance.

We need a better mechanism.

### The Solution: Arrays

Instead of creating separate variables, we can store multiple values of the same data type under one name.

```cpp
int marks[10] = {
    85, 90, 78, 92, 88,
    76, 95, 81, 69, 87
};
```

Now all ten marks are stored in one array.

One name. Multiple elements. Organised memory. 😎

## 🧠 Learning Outcomes

By the end of this chapter, you will be able to:

- Understand arrays and their purpose.
- Explain array declaration and initialisation.
- Understand array indexing.
- Access and modify array elements.
- Traverse arrays using loops.
- Understand contiguous memory allocation.
- Calculate basic array memory requirements.
- Perform insertion and deletion conceptually.
- Search and update array elements.
- Implement one-dimensional arrays.
- Understand two-dimensional arrays.
- Implement multidimensional arrays.
- Pass arrays to functions.
- Understand array limitations.
- Solve practical array-based problems.
- Build small applications using arrays.

Chalo, data ko organised form mein store karna seekhte hain! 🚀

---

# 2. What Is an Array?

### Definition

An array is a collection of elements of the same data type stored in contiguous memory locations and accessed using a common name and index.

Simple language:

**Array ek aisa data structure hai jo same data type ki multiple values ko ek common name ke under store karta hai.**

Example:

```cpp
int numbers[5] = {10, 20, 30, 40, 50};
```

Here:

- `numbers` is the array name.
- `int` is the element data type.
- `5` is the number of elements.
- `10, 20, 30, 40, 50` are the stored values.

### Visual Representation

```text
Array: numbers

Index:    0     1     2     3     4
       +-----+-----+-----+-----+-----+
Value: | 10  | 20  | 30  | 40  | 50  |
       +-----+-----+-----+-----+-----+
```

Notice something?

All elements share the same array name, but each element has a different index.

### Why Are Arrays Important?

Arrays are used in:

| Application | Array Usage |
|---|---|
| Student Management | Store marks of students |
| Image Processing | Store pixel values |
| Gaming | Store player positions or game states |
| Operating Systems | Maintain structured collections |
| Data Science | Store numerical datasets |
| Embedded Systems | Store sensor readings |
| Networking | Buffer incoming data |
| Audio Processing | Store audio samples |

Arrays are one of the fundamental building blocks of programming. 💙

---

# 3. Why Do We Need Arrays?

Let's compare two approaches.

## 3.1 Without Arrays

```cpp
int a = 10;
int b = 20;
int c = 30;
int d = 40;
int e = 50;
```

To print all values:

```cpp
std::cout << a << '\n';
std::cout << b << '\n';
std::cout << c << '\n';
std::cout << d << '\n';
std::cout << e << '\n';
```

Repeated code!

## 3.2 With Arrays

```cpp
int numbers[5] = {10, 20, 30, 40, 50};

for (int i = 0; i < 5; i++) {

    std::cout << numbers[i] << '\n';

}
```

Much cleaner!

### Advantages of Arrays

1. **Organised storage:** Multiple related values can be stored under one name.
2. **Easy traversal:** Loops can process all elements.
3. **Direct indexing:** Elements can be accessed using their positions.
4. **Memory locality:** Contiguous storage often improves cache efficiency.
5. **Simpler algorithms:** Searching, sorting and mathematical operations become easier to express.

### Limitations of Arrays

1. Built-in arrays have a fixed number of elements.
2. Their elements must have the same type.
3. Built-in arrays do not automatically perform bounds checking.
4. Insertion and deletion at arbitrary positions may require shifting elements.
5. Their size and lifetime need to be designed carefully.

**Engineering Lesson:** Arrays organise data, but choosing the right data structure depends on the problem.

---

# 4. Array Declaration

Let's learn how to create an array.

### Syntax

```cpp
data_type array_name[array_size];
```

Example:

```cpp
int marks[5];
```

Explanation:

| Component | Meaning |
|---|---|
| `int` | Data type |
| `marks` | Array name |
| `5` | Number of elements |

This declares an array capable of storing five integers.

### More Examples

```cpp
float prices[10];

char letters[26];

double temperatures[7];

bool status[4];
```

### Important

The size of a built-in array must be a valid compile-time constant expression.

For example:

```cpp
const int SIZE = 5;

int numbers[SIZE];
```

This is valid because `SIZE` is a constant expression.

However, standard C++ does not support variable-length built-in arrays as a language feature.

This is not standard C++:

```cpp
int n;

std::cin >> n;

int numbers[n];
```

Some compilers accept it as an extension, but portable C++ code should use a compile-time array size or a dynamic container such as `std::vector`.

---

# 5. Array Initialisation

Declaration creates an array.

Initialisation assigns its initial element values.

Let's explore different ways.

## 5.1 Initialisation at Declaration

```cpp
int numbers[5] = {10, 20, 30, 40, 50};
```

All five elements receive values.

## 5.2 Partial Initialisation

```cpp
int numbers[5] = {10, 20};
```

What about the remaining elements?

For this initialisation, remaining elements are value-initialised to zero.

Result:

```text
10 20 0 0 0
```

## 5.3 Size Inference

```cpp
int numbers[] = {10, 20, 30, 40};
```

The compiler determines the size from the initializer.

Array size = 4.

## 5.4 Zero Initialisation

```cpp
int numbers[5] = {};
```

All elements are zero-initialised.

## 5.5 Initialisation Using a Loop

```cpp
#include <iostream>

int main() {

    int numbers[5];

    for (int i = 0; i < 5; i++) {

        numbers[i] = (i + 1) * 10;

    }

    return 0;
}
```

Result:

```text
10 20 30 40 50
```

### Important Difference

Consider:

```cpp
int numbers[5];
```

When this is an ordinary local automatic array, its integer elements are not automatically initialised to zero.

Reading an element before assigning a valid value can result in undefined behaviour.

Always initialise elements before reading them.

---

# 6. Array Indexing

Now comes one of the most important concepts in arrays.

### Definition

Array indexing is the process of accessing an individual array element using its position.

In C++, array indexing starts from **zero**.

This is called zero-based indexing.

Example:

```cpp
int numbers[5] = {10, 20, 30, 40, 50};
```

Visual representation:

```text
Index:     0     1     2     3     4
        +-----+-----+-----+-----+-----+
Value:  | 10  | 20  | 30  | 40  | 50  |
        +-----+-----+-----+-----+-----+
```

### Accessing Elements

```cpp
std::cout << numbers[0];
```

Output:

```text
10
```

```cpp
std::cout << numbers[2];
```

Output:

```text
30
```

```cpp
std::cout << numbers[4];
```

Output:

```text
50
```

### Why Does Indexing Start at Zero?

Array indexing in C++ is based on pointer arithmetic.

For an array `numbers`, the expression:

```cpp
numbers[i]
```

is defined in terms of:

```cpp
*(numbers + i)
```

The first element is at offset zero from the beginning of the array.

This is why the first element has index 0.

### Important Formula

For an array containing `n` elements:

```text
Valid indexes: 0 to n - 1
```

If size = 5:

```text
Valid indexes: 0, 1, 2, 3, 4
```

### Common Beginner Mistake

Incorrect:

```cpp
int numbers[5];

numbers[5] = 100;
```

The valid indexes are 0 through 4.

Index 5 is outside the array's valid range.

Accessing it using built-in array indexing causes undefined behaviour.

C++ does not automatically perform bounds checking for built-in arrays.

---

# 7. Updating Array Elements

Arrays allow individual elements to be modified.

Example:

```cpp
int numbers[5] = {10, 20, 30, 40, 50};

numbers[2] = 100;
```

Now the array becomes:

```text
10 20 100 40 50
```

### Practical Example

```cpp
#include <iostream>

int main() {

    int marks[5] = {80, 85, 90, 75, 88};

    marks[1] = 95;

    for (int i = 0; i < 5; i++) {

        std::cout << marks[i] << " ";

    }

    return 0;
}
```

Output:

```text
80 95 90 75 88
```

The element at index 1 was updated.

---

# 8. Traversing an Array

Now let's understand a very important programming operation.

### Definition

Array traversal is the process of visiting each element of an array to perform an operation.

Examples:

- Displaying elements.
- Calculating sum.
- Finding maximum.
- Searching for a value.
- Updating elements.

### Traversal Using a For Loop

```cpp
#include <iostream>

int main() {

    int numbers[5] = {10, 20, 30, 40, 50};

    for (int i = 0; i < 5; i++) {

        std::cout << numbers[i] << " ";

    }

    return 0;
}
```

Output:

```text
10 20 30 40 50
```

### How Does It Work?

The loop variable `i` represents the current index.

| Iteration | `i` | Accessed Element |
|---|---:|---:|
| 1 | 0 | 10 |
| 2 | 1 | 20 |
| 3 | 2 | 30 |
| 4 | 3 | 40 |
| 5 | 4 | 50 |

The loop visits every valid element.

### Traversal Using Range-Based For Loop

Modern C++ provides a simpler syntax:

```cpp
for (int number : numbers) {

    std::cout << number << " ";

}
```

Output:

```text
10 20 30 40 50
```

This is called a range-based for loop.

It is useful when you need to process every element without requiring its index.

### Important

If you need to modify the original elements, use a reference:

```cpp
for (int& number : numbers) {

    number *= 2;

}
```

This modifies the actual array elements.

Without `&`, the loop variable receives a copy.

---

# 9. Memory Representation of Arrays

Now let's think like computer engineers. 🧠

An array is not just a visual row of boxes.

It has an actual memory layout.

Consider:

```cpp
int numbers[5] = {10, 20, 30, 40, 50};
```

Assume, for illustration, that an integer occupies 4 bytes and the array begins at address 1000.

Memory representation:

```text
Address      Index      Value
--------------------------------
1000          0          10
1004          1          20
1008          2          30
1012          3          40
1016          4          50
```

Notice the address difference?

Each integer occupies 4 bytes in this example.

Therefore, each next element begins 4 bytes later.

### Important Formula

For a one-dimensional array:

```text
Address of A[i] = Base Address + i × Size of Element
```

Mathematically:

```text
LOC(A[i]) = BA + i × w
```

Where:

- `LOC(A[i])` = Address of element at index `i`.
- `BA` = Base address of the array.
- `i` = Element index.
- `w` = Size of each element in bytes.

### Example

Given:

```text
Base Address = 1000
Element Size = 4 bytes
Index = 3
```

Then:

```text
LOC(A[3]) = 1000 + 3 × 4

           = 1000 + 12

           = 1012
```

Address = 1012.

### Why Is Contiguous Memory Important?

Because array elements are stored next to each other.

This makes address calculation straightforward and supports efficient sequential traversal.

It also helps CPU caches exploit spatial locality in many workloads.

**Industry Connection:** Contiguous arrays are widely used in image processing, numerical computing, embedded systems and performance-sensitive software.

---

# 10. The `sizeof` Operator with Arrays

C++ provides the `sizeof` operator to determine the size of an object or type in bytes.

Example:

```cpp
#include <iostream>

int main() {

    int numbers[5];

    std::cout << sizeof(numbers);

    return 0;
}
```

If `sizeof(int)` is 4 on the platform, output will be:

```text
20
```

Because:

```text
5 × 4 = 20 bytes
```

### Calculate Number of Elements

For an actual built-in array:

```cpp
std::size_t count = sizeof(numbers) / sizeof(numbers[0]);
```

This gives the number of elements while `numbers` is still an actual array expression.

Modern C++ also provides:

```cpp
#include <iterator>

std::size_t count = std::size(numbers);
```

### Important Warning

When a built-in array is passed to a function, its parameter is adjusted to a pointer.

Inside that function, `sizeof` on the parameter gives the pointer size, not the original array size.

We will understand this in the function section.

---

# 11. Basic Operations on One-Dimensional Arrays

Let's now move from storing values to solving problems with them.

## 11.1 Insertion Concept

Suppose an array contains:

```text
10 20 30 40 50
```

You want to insert `25` at index 2.

The elements from index 2 onward must shift right.

Result:

```text
10 20 25 30 40 50
```

For a fixed built-in array, you must ensure there is an unused slot available.

### Example

```cpp
#include <iostream>

int main() {

    int numbers[6] = {10, 20, 30, 40, 50};

    int size = 5;
    int position = 2;
    int value = 25;

    for (int i = size; i > position; i--) {

        numbers[i] = numbers[i - 1];

    }

    numbers[position] = value;

    size++;

    for (int i = 0; i < size; i++) {

        std::cout << numbers[i] << " ";

    }

    return 0;
}
```

Output:

```text
10 20 25 30 40 50
```

### Why Shift from Right to Left?

If you shift from left to right, you may overwrite values before moving them.

Moving from right to left preserves the original elements.

## 11.2 Deletion Concept

Original array:

```text
10 20 30 40 50
```

Delete the element at index 2.

Elements after that position shift left.

Result:

```text
10 20 40 50
```

### Example

```cpp
#include <iostream>

int main() {

    int numbers[5] = {10, 20, 30, 40, 50};

    int size = 5;
    int position = 2;

    for (int i = position; i < size - 1; i++) {

        numbers[i] = numbers[i + 1];

    }

    size--;

    for (int i = 0; i < size; i++) {

        std::cout << numbers[i] << " ";

    }

    return 0;
}
```

Output:

```text
10 20 40 50
```

### Important

The physical array capacity is still five elements.

We reduced the logical size to four.

The unused final slot still exists but is no longer part of the active collection.

---

# 12. Searching in an Array

Suppose we have:

```cpp
int numbers[5] = {10, 20, 30, 40, 50};
```

We want to find whether `30` exists.

One simple method is linear search.

### Definition

Linear search checks array elements sequentially until the target is found or the array is exhausted.

### Example

```cpp
#include <iostream>

int main() {

    int numbers[5] = {10, 20, 30, 40, 50};

    int target = 30;

    int position = -1;

    for (int i = 0; i < 5; i++) {

        if (numbers[i] == target) {

            position = i;

            break;

        }

    }

    if (position != -1) {

        std::cout << "Found at index "
                  << position;

    }
    else {

        std::cout << "Not Found";

    }

    return 0;
}
```

Output:

```text
Found at index 2
```

### Complexity

In the worst case, linear search checks all `n` elements.

Time complexity:

```text
O(n)
```

We will explore searching algorithms in greater detail in DSA.

---

# 13. Two-Dimensional Arrays

Now imagine storing student marks for multiple subjects.

One-dimensional array:

```cpp
int marks[5];
```

This stores five integers.

But what if we have:

- 3 students.
- 4 subjects.
- Marks for every student in every subject.

A two-dimensional array can represent this tabular data.

### Definition

A two-dimensional array is an array organised into rows and columns.

### Syntax

```cpp
data_type array_name[rows][columns];
```

Example:

```cpp
int marks[3][4];
```

This creates:

- 3 rows.
- 4 columns.
- 12 integer elements.

### Visual Representation

```text
             Columns
          0    1    2    3
       +----+----+----+----+
Row 0  | 80 | 85 | 90 | 75 |
       +----+----+----+----+
Row 1  | 70 | 88 | 92 | 81 |
       +----+----+----+----+
Row 2  | 95 | 90 | 89 | 94 |
       +----+----+----+----+
```

### Declaration and Initialisation

```cpp
int marks[3][4] = {

    {80, 85, 90, 75},

    {70, 88, 92, 81},

    {95, 90, 89, 94}

};
```

Each row contains four elements.

### Accessing Elements

```cpp
std::cout << marks[0][0];
```

Output:

```text
80
```

```cpp
std::cout << marks[1][2];
```

Output:

```text
92
```

Remember:

```text
array[row][column]
```

Both row and column indexing start at zero.

---

# 14. Traversing a Two-Dimensional Array

Now we need two loops.

Why?

Because we have two dimensions:

- Rows.
- Columns.

The outer loop controls rows.

The inner loop controls columns.

### Example

```cpp
#include <iostream>

int main() {

    int matrix[3][3] = {

        {1, 2, 3},

        {4, 5, 6},

        {7, 8, 9}

    };

    for (int i = 0; i < 3; i++) {

        for (int j = 0; j < 3; j++) {

            std::cout << matrix[i][j] << " ";

        }

        std::cout << '\n';

    }

    return 0;
}
```

Output:

```text
1 2 3
4 5 6
7 8 9
```

### Understanding the Logic

Outer loop:

```cpp
for (int i = 0; i < 3; i++)
```

Controls rows.

Inner loop:

```cpp
for (int j = 0; j < 3; j++)
```

Controls columns.

Element access:

```cpp
matrix[i][j]
```

### Dry Run

| `i` | `j` | Accessed Element |
|---:|---:|---|
| 0 | 0 | `matrix[0][0]` |
| 0 | 1 | `matrix[0][1]` |
| 0 | 2 | `matrix[0][2]` |
| 1 | 0 | `matrix[1][0]` |
| 1 | 1 | `matrix[1][1]` |
| 1 | 2 | `matrix[1][2]` |
| 2 | 0 | `matrix[2][0]` |
| 2 | 1 | `matrix[2][1]` |
| 2 | 2 | `matrix[2][2]` |

Total elements:

```text
3 × 3 = 9
```

---

# 15. Row-Major Memory Representation

Important concept for computer science examinations! 🎓

C++ stores multidimensional built-in arrays in row-major order.

This means all elements of the first row are stored first, followed by the second row, and so on.

Consider:

```cpp
int matrix[2][3] = {

    {10, 20, 30},

    {40, 50, 60}

};
```

Logical representation:

```text
10  20  30
40  50  60
```

Memory order:

```text
10 → 20 → 30 → 40 → 50 → 60
```

### Address Calculation

For a two-dimensional array with `C` columns:

```text
Address(A[i][j]) =
Base Address + ((i × C) + j) × w
```

Where:

- `i` = Row index.
- `j` = Column index.
- `C` = Number of columns.
- `w` = Size of each element.
- Base Address = Starting address.

### Example

Given:

```text
Base Address = 1000
Rows = 2
Columns = 3
Element Size = 4 bytes
Find address of A[1][2]
```

Formula:

```text
Address(A[1][2]) =
1000 + ((1 × 3) + 2) × 4

= 1000 + (3 + 2) × 4

= 1000 + 20

= 1020
```

Answer:

```text
1020
```

This formula is extremely useful in array address-calculation problems.

---

# 16. Three-Dimensional Arrays

Now let's move one level further.

A three-dimensional array can represent data arranged across three dimensions.

Example:

```cpp
int data[2][3][4];
```

This represents:

- 2 blocks.
- 3 rows per block.
- 4 columns per row.

Total elements:

```text
2 × 3 × 4 = 24
```

### Visual Mental Model

Think of a collection of two-dimensional matrices.

```text
Block 0             Block 1

+----+----+         +----+----+
|    |    |         |    |    |
+----+----+         +----+----+
|    |    |         |    |    |
+----+----+         +----+----+
|    |    |         |    |    |
+----+----+         +----+----+
```

### Declaration and Initialisation

```cpp
int data[2][2][3] = {

    {

        {1, 2, 3},

        {4, 5, 6}

    },

    {

        {7, 8, 9},

        {10, 11, 12}

    }

};
```

### Accessing an Element

```cpp
std::cout << data[1][0][2];
```

Output:

```text
9
```

### Traversing a Three-Dimensional Array

We need three nested loops.

```cpp
#include <iostream>

int main() {

    int data[2][2][3] = {

        {

            {1, 2, 3},

            {4, 5, 6}

        },

        {

            {7, 8, 9},

            {10, 11, 12}

        }

    };

    for (int i = 0; i < 2; i++) {

        for (int j = 0; j < 2; j++) {

            for (int k = 0; k < 3; k++) {

                std::cout << data[i][j][k] << " ";

            }

            std::cout << '\n';

        }

        std::cout << '\n';

    }

    return 0;
}
```

Output:

```text
1 2 3
4 5 6

7 8 9
10 11 12
```

### Where Are Multidimensional Arrays Used?

- Image and video processing.
- Scientific simulations.
- Matrix calculations.
- Spatial data.
- Game maps and grids.
- Tensor-like numerical representations.

---

# 17. Passing Arrays to Functions

Remember Chapter 09?

We learned that functions accept parameters.

Now let's pass arrays to functions.

Consider:

```cpp
void display(int numbers[], int size);
```

This function accepts an array-like parameter and its size.

### Complete Example

```cpp
#include <iostream>

void display(int numbers[], int size) {

    for (int i = 0; i < size; i++) {

        std::cout << numbers[i] << " ";

    }

}

int main() {

    int values[5] = {10, 20, 30, 40, 50};

    display(values, 5);

    return 0;
}
```

Output:

```text
10 20 30 40 50
```

### Important Concept — Array-to-Pointer Adjustment

When a function parameter is declared like:

```cpp
void display(int numbers[]);
```

It is adjusted to:

```cpp
void display(int* numbers);
```

This means the function does not automatically receive the original array's size.

That's why we pass the size separately.

### Why Is This Important?

Because inside the function:

```cpp
sizeof(numbers)
```

returns the size of the pointer parameter, not the complete original array.

This is a common source of bugs.

### Passing a Two-Dimensional Array

For a built-in two-dimensional array, the compiler needs the column dimension to calculate element addresses.

Example:

```cpp
void display(int matrix[][3], int rows) {

    for (int i = 0; i < rows; i++) {

        for (int j = 0; j < 3; j++) {

            std::cout << matrix[i][j] << " ";

        }

        std::cout << '\n';

    }

}
```

The column count is part of the parameter's type.

---

# 18. Arrays and Functions — Returning Results

A built-in array cannot be returned directly by value as a normal function return type.

But we can return other objects that contain array-like data, such as `std::array` or `std::vector`.

Modern C++ example:

```cpp
#include <array>

std::array<int, 3> createNumbers() {

    return {10, 20, 30};

}
```

This returns an `std::array` object by value.

### Why Is This Useful?

Standard library containers provide safer and more convenient interfaces than raw built-in arrays in many application-level situations.

We will study the Standard Template Library in a later course section.

---

# 19. Character Arrays — Introduction

An array can also store characters.

Example:

```cpp
char letters[5] = {'H', 'E', 'L', 'L', 'O'};
```

This contains five characters.

A traditional C-style string requires an additional null character:

```cpp
char name[] = "AMAN";
```

Its storage includes:

```text
'A' 'M' 'A' 'N' '\0'
```

The null character marks the end of the string.

### Important

C++ also provides `std::string`, which is generally more convenient for text processing.

Example:

```cpp
#include <iostream>
#include <string>

int main() {

    std::string name = "Aman";

    std::cout << name;

    return 0;
}
```

We'll explore strings in detail in Chapter 11.

---

# 20. Built-In Arrays vs `std::array` vs `std::vector`

As you move toward professional C++, you will encounter different array-like containers.

Let's briefly distinguish them.

| Feature | Built-in Array | `std::array` | `std::vector` |
|---|---|---|---|
| Size | Fixed | Fixed | Dynamically resizable |
| Bounds checking | No automatic checking | `at()` available | `at()` available |
| Standard library type | No | Yes | Yes |
| Memory representation | Contiguous | Contiguous | Contiguous elements |
| Size information | Not retained in pointer parameters | Available through `.size()` | Available through `.size()` |
| Typical use | Low-level or interop scenarios | Fixed-size collections | Dynamic collections |

### Example — Built-In Array

```cpp
int numbers[3] = {10, 20, 30};
```

### Example — `std::array`

```cpp
#include <array>

std::array<int, 3> numbers = {10, 20, 30};
```

### Example — `std::vector`

```cpp
#include <vector>

std::vector<int> numbers = {10, 20, 30};

numbers.push_back(40);
```

Notice the difference?

`std::vector` can grow dynamically.

**For modern C++ application code, prefer standard containers when they fit the requirement.** Built-in arrays remain important for understanding memory layout, language fundamentals and low-level interfaces.

---

# 21. Practical Engineering Project — Student Marks Analyzer

Ab ek proper practical application banate hain! 🎓

### Problem Statement

Create a program that:

1. Stores marks of N students.
2. Calculates total marks.
3. Calculates average.
4. Finds the highest marks.
5. Finds the lowest marks.
6. Counts passed and failed students.

### Implementation

```cpp
#include <iostream>
#include <iomanip>

int main() {

    const int SIZE = 5;

    int marks[SIZE] = {85, 92, 38, 76, 90};

    int total = 0;

    int highest = marks[0];

    int lowest = marks[0];

    int passed = 0;

    int failed = 0;

    for (int i = 0; i < SIZE; i++) {

        total += marks[i];

        if (marks[i] > highest) {

            highest = marks[i];

        }

        if (marks[i] < lowest) {

            lowest = marks[i];

        }

        if (marks[i] >= 40) {

            passed++;

        }
        else {

            failed++;

        }

    }

    double average = static_cast<double>(total) / SIZE;

    std::cout << "Total: " << total << '\n';

    std::cout << "Average: "
              << std::fixed
              << std::setprecision(2)
              << average << '\n';

    std::cout << "Highest: " << highest << '\n';

    std::cout << "Lowest: " << lowest << '\n';

    std::cout << "Passed: " << passed << '\n';

    std::cout << "Failed: " << failed << '\n';

    return 0;
}
```

### Expected Output

```text
Total: 381
Average: 76.20
Highest: 92
Lowest: 38
Passed: 4
Failed: 1
```

### Engineering Analysis

Let's understand how the program works.

**Step 1 — Storage**

```cpp
int marks[SIZE] = {85, 92, 38, 76, 90};
```

Stores student marks.

**Step 2 — Traversal**

```cpp
for (int i = 0; i < SIZE; i++)
```

Visits every student.

**Step 3 — Aggregation**

```cpp
total += marks[i];
```

Accumulates marks.

**Step 4 — Comparison**

```cpp
if (marks[i] > highest)
```

Updates the maximum value.

**Step 5 — Classification**

```cpp
if (marks[i] >= 40)
```

Counts pass and fail results.

### What Did You Build?

A small data-processing application using arrays, loops and conditions.

This is exactly how programming concepts combine to solve practical problems.

---

# 22. Practical Engineering Project — Matrix Addition

Let's create another useful project.

### Problem Statement

Two matrices of the same dimensions are given.

Calculate their sum.

Example:

```text
Matrix A:

1 2
3 4

Matrix B:

5 6
7 8
```

Result:

```text
6  8
10 12
```

### Implementation

```cpp
#include <iostream>

int main() {

    const int ROWS = 2;

    const int COLS = 2;

    int A[ROWS][COLS] = {

        {1, 2},

        {3, 4}

    };

    int B[ROWS][COLS] = {

        {5, 6},

        {7, 8}

    };

    int result[ROWS][COLS];

    for (int i = 0; i < ROWS; i++) {

        for (int j = 0; j < COLS; j++) {

            result[i][j] = A[i][j] + B[i][j];

        }

    }

    std::cout << "Result Matrix:\n";

    for (int i = 0; i < ROWS; i++) {

        for (int j = 0; j < COLS; j++) {

            std::cout << result[i][j] << " ";

        }

        std::cout << '\n';

    }

    return 0;
}
```

### Expected Output

```text
Result Matrix:

6 8
10 12
```

### Engineering Insight

Matrix addition requires corresponding elements to be added.

Therefore, both matrices must have compatible dimensions.

The nested loops naturally represent the row-column structure.

---

# 23. Industry Reality Check — Array Boundary Bug

Let's simulate a hypothetical engineering scenario. 🏢

### Context

A sensor-processing application stores 100 readings.

```cpp
int readings[100];
```

A developer writes:

```cpp
for (int i = 0; i <= 100; i++) {

    process(readings[i]);

}
```

### What Is the Problem?

The valid indexes are:

```text
0 to 99
```

But the loop also accesses:

```cpp
readings[100]
```

That is outside the array's valid range.

Accessing it causes undefined behaviour.

Possible symptoms include:

- Incorrect values.
- Unexpected program behaviour.
- Memory corruption.
- Crashes.
- Bugs that appear only in certain builds.

### Root-Cause Analysis

An engineer checks:

1. What is the declared array size?
2. What are the valid index boundaries?
3. Is the loop condition correct?
4. Are all accesses within bounds?
5. Can sanitizers detect the invalid access?

### Correct Implementation

```cpp
for (int i = 0; i < 100; i++) {

    process(readings[i]);

}
```

Or:

```cpp
constexpr int SIZE = 100;

for (int i = 0; i < SIZE; i++) {

    process(readings[i]);

}
```

### Testing

A boundary test should verify:

- First valid index: 0.
- Last valid index: 99.
- Invalid index: 100.

Tools such as AddressSanitizer can help detect many out-of-bounds memory accesses during testing.

### Trade-Off

Built-in arrays provide efficient, predictable storage but do not perform automatic bounds checking.

Standard containers such as `std::array` and `std::vector` offer checked access through `.at()`.

**Industry Lesson:** Array indexing mistakes are small coding errors that can create serious memory-safety problems.

---

# 24. Array Time Complexity — How Efficient Is the Operation?

Now let's connect arrays with algorithm analysis.

| Operation | Typical Time Complexity |
|---|---|
| Access by index | O(1) |
| Update by index | O(1) |
| Linear search | O(n) |
| Traversal | O(n) |
| Insert at end when a free slot exists | O(1) |
| Insert at beginning | O(n) |
| Delete from beginning | O(n) |

### Why Is Array Access O(1)?

Because the address can be calculated directly:

```text
Address = Base + Index × Element Size
```

The computer does not need to search through all preceding elements.

### Why Is Insertion at the Beginning O(n)?

Because existing elements generally need to shift right to make room.

### Why Is Searching O(n)?

Without additional information about the data, linear search may need to inspect every element.

This is the foundation of understanding data-structure performance.

---

# 25. Practical Laboratory — Build Your Array Skills

Ab actual coding practice! 😂💙

For every problem:

1. Identify what data needs to be stored.
2. Decide the array size.
3. Determine valid indexes.
4. Decide how to traverse.
5. Write the logic.
6. Test normal and boundary cases.

## Lab 01 — Array Input and Output

Accept five integers and display them.

## Lab 02 — Sum of Array Elements

Input:

```text
10 20 30 40 50
```

Output:

```text
150
```

## Lab 03 — Average of Elements

Calculate the average of N integers.

Use floating-point division.

## Lab 04 — Maximum Element

Find the largest element in an array.

## Lab 05 — Minimum Element

Find the smallest element in an array.

## Lab 06 — Linear Search

Search for a target value and return its index.

## Lab 07 — Count Even and Odd Elements

Count the number of even and odd values.

## Lab 08 — Reverse an Array

Input:

```text
10 20 30 40 50
```

Output:

```text
50 40 30 20 10
```

## Lab 09 — Copy an Array

Copy all elements from one array to another.

## Lab 10 — Second Largest Element

Find the second-largest distinct value.

Think carefully about duplicates and arrays containing fewer than two distinct values.

## Lab 11 — Insert an Element

Insert a value at a specified index.

Check whether sufficient capacity exists.

## Lab 12 — Delete an Element

Delete the element at a specified index.

Validate the index before shifting.

## Lab 13 — Frequency Counter

Count how many times a target value appears.

## Lab 14 — Merge Two Arrays

Combine two arrays into a third array.

## Lab 15 — Matrix Addition

Add two matrices.

## Lab 16 — Matrix Transpose

Convert rows into columns.

## Lab 17 — Matrix Diagonal Sum

Calculate the sum of the main diagonal of a square matrix.

## Lab 18 — Matrix Multiplication

Implement matrix multiplication.

Remember: the number of columns in the first matrix must equal the number of rows in the second matrix.

## Lab 19 — Student Marks Analyzer

Build the complete project from Section 21.

## Lab 20 — Matrix Search

Search for a target value in a two-dimensional matrix.

---

# 26. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define an array.
2. Why are arrays required?
3. What is array indexing?
4. Why does array indexing start from zero in C++?
5. Define array traversal.
6. What is array initialisation?
7. What is a one-dimensional array?
8. What is a two-dimensional array?
9. What is a multidimensional array?
10. Explain contiguous memory allocation.
11. What is row-major order?
12. What is the purpose of `sizeof`?
13. What happens during array insertion?
14. What happens during array deletion?
15. Define linear search.
16. How are arrays passed to functions?
17. What are the limitations of built-in arrays?

## Important Long Questions

1. Explain arrays and their advantages with suitable examples.
2. Explain declaration and initialisation of one-dimensional arrays.
3. Explain array traversal using loops.
4. Explain memory representation of one-dimensional arrays.
5. Explain insertion and deletion operations in arrays.
6. Explain two-dimensional arrays with examples.
7. Explain row-major memory representation.
8. Explain three-dimensional arrays.
9. Discuss the advantages and limitations of arrays.
10. Explain how arrays are passed to functions.

## Important Programming Questions

- Find the sum and average of array elements.
- Find the maximum and minimum element.
- Reverse an array.
- Search for an element.
- Insert an element at a specified position.
- Delete an element from an array.
- Find the second-largest element.
- Add two matrices.
- Find matrix transpose.
- Multiply two matrices.
- Calculate diagonal sums.

---

# 27. GATE-Oriented Conceptual Questions 🧠

### Q1. What is the first valid index of a built-in C++ array?

**Answer:** 0.

### Q2. What is the last valid index of an array of size N?

**Answer:** N - 1.

### Q3. What is the typical time complexity of array access by index?

**Answer:** O(1).

### Q4. What is the time complexity of linear search in the worst case?

**Answer:** O(n).

### Q5. How are built-in multidimensional arrays stored in C++?

**Answer:** Row-major order.

### Q6. How many elements are present in `int A[3][4]`?

**Answer:**

```text
3 × 4 = 12
```

### Q7. What is the address formula for a one-dimensional array?

**Answer:**

```text
LOC(A[i]) = BA + i × w
```

### Q8. What is the address formula for a two-dimensional row-major array?

**Answer:**

```text
LOC(A[i][j]) =
BA + ((i × C) + j) × w
```

### Q9. What happens when an array is passed to a function through a built-in array parameter?

**Answer:** The parameter is adjusted to a pointer type.

### Q10. Does `sizeof` inside such a function return the original array size?

**Answer:** No. It returns the size of the pointer parameter.

### Q11. What is the time complexity of inserting an element at the beginning of an array?

**Answer:** O(n), due to shifting.

### Q12. What is the difference between capacity and logical size?

**Answer:** Capacity represents available storage, while logical size represents the number of currently active elements.

---

# 28. Interview Questions 💼

**Q1. What is an array?**

An array stores multiple elements of the same type in contiguous memory locations.

**Q2. Why does array indexing start from zero?**

Because an index represents an offset from the first element.

**Q3. What is the difference between an array and an individual variable?**

An individual variable stores one object, while an array stores a fixed sequence of elements under one name.

**Q4. Why is array access O(1)?**

Because the element address can be calculated directly from its index.

**Q5. Why is insertion at the beginning expensive?**

Because existing elements must generally be shifted.

**Q6. What is row-major order?**

A memory layout in which elements of each row are stored consecutively.

**Q7. What is the difference between `std::array` and `std::vector`?**

`std::array` has a fixed size, while `std::vector` can dynamically resize.

**Q8. What is an out-of-bounds access?**

An attempt to access an element outside the valid index range.

**Q9. Why should array size be passed separately to a function?**

Because a built-in array parameter is adjusted to a pointer and does not retain the original array's element count.

**Q10. Where are arrays used in systems programming?**

They are used in buffers, image data, sensor readings, memory management structures and many performance-sensitive operations.

---

# 🏆 29. Chapter Completion Checklist

Before moving to Chapter 11, verify that you can:

- [ ] Define arrays.
- [ ] Explain why arrays are needed.
- [ ] Declare arrays.
- [ ] Initialise arrays.
- [ ] Understand zero-based indexing.
- [ ] Access array elements.
- [ ] Update array elements.
- [ ] Traverse arrays using loops.
- [ ] Understand contiguous memory.
- [ ] Calculate element addresses.
- [ ] Use `sizeof`.
- [ ] Insert elements.
- [ ] Delete elements.
- [ ] Search elements.
- [ ] Implement one-dimensional arrays.
- [ ] Implement two-dimensional arrays.
- [ ] Understand row-major order.
- [ ] Implement three-dimensional arrays.
- [ ] Pass arrays to functions.
- [ ] Understand array parameter adjustment.
- [ ] Differentiate built-in arrays, `std::array` and `std::vector`.
- [ ] Build a Student Marks Analyzer.
- [ ] Implement matrix addition.
- [ ] Identify out-of-bounds errors.
- [ ] Understand basic array time complexity.

---

# ❤️ 30. Final Takeaway — You Have Started Thinking in Data Structures!

Yaar, pause for a second. 😭💙

Aaj humne individual variables se aage badhkar collections of data manage karna seekha.

Ab tum samajh sakte ho:

- Multiple values ek array mein kaise store hoti hain.
- Indexing kaise work karti hai.
- Memory addresses kaise calculate hote hain.
- Loops arrays ko kaise traverse karte hain.
- Nested loops matrices ko kaise process karte hain.
- Insertion aur deletion kaise work karte hain.
- Array operations ki time complexity kaise analyse hoti hai.

Aur sabse important:

**Ab tum Data Structures and Algorithms ki language samajhna start kar rahe ho.** 🧠🔥

### Golden Engineering Principle

> **Choosing how data is organised is just as important as choosing how an algorithm processes it.**

Arrays simple dikhte hain, but their memory layout and performance characteristics are fundamental to systems programming.

Isi foundation par tum aage linked lists, stacks, queues, trees, graphs aur advanced algorithms samjhoge.

Mistakes karna normal hai. Indexing mein confusion hona normal hai. Pehle dry run karo, memory diagram banao, phir code likho.

Confidence build hota hai jab tum samajhne lagte ho ki computer actually kya kar raha hai. ❤️

---

# 🚀 NEXT CHAPTER

# Chapter 11 — C++ Strings and String Processing

Ab tak humne numbers, arrays aur memory organisation explore ki.

But applications sirf numbers process nahi karti.

Imagine:

- User names.
- Email addresses.
- Password input.
- Search queries.
- Chat messages.
- File paths.
- Text documents.

In sabko process karne ke liye humein strings chahiye.

Next chapter mein hum explore karenge:

- Character arrays.
- C-style strings.
- Null terminator.
- `std::string`.
- String declaration and initialisation.
- String input and output.
- String concatenation.
- String comparison.
- String length.
- Character access.
- String traversal.
- Common string operations.
- Practical text-processing problems.

And yes, hum ek small text-processing application bhi build karenge! 💬

**Next stop: Strings — because software doesn't just process data, it also understands and manipulates text.** 💻❤️
