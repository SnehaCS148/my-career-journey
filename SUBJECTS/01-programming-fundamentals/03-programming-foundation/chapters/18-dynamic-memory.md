# Chapter 18 — Dynamic Memory Allocation: malloc, calloc, realloc, free 🧠💻

> **Module 03 — C Programming Foundations**  
> **Part 04 — Data Handling & Memory Management**

---

# 1. Learning Objectives 🎯

Is chapter ke end tak tu:

- Static, automatic aur dynamically allocated memory ke differences samjhega.
- Stack and heap ko implementation perspective se understand karega.
- Runtime par memory allocate kar payega.
- `malloc()` use kar payega.
- `calloc()` use kar payega.
- `realloc()` se allocated memory resize kar payega.
- `free()` se allocated memory release kar payega.
- Memory leaks identify aur prevent kar payega.
- Dangling pointers aur use-after-free bugs understand karega.
- Double-free errors identify kar payega.
- Allocation failure handle kar payega.
- Dynamic arrays implement kar payega.
- Real-world memory-management problems solve kar payega.

**Engineering objective:** Runtime memory requirements ko safely manage karna using C's dynamic memory allocation facilities.

---

# 2. Why Do We Need Dynamic Memory Allocation? 🤔

Bhai, pehle ek situation imagine kar.

Tu ek Student Management System develop kar raha hai.

User application start karta hai aur bolta hai:

```text
How many students do you want to register?

Input: 5
```

Program ko 5 students ka data store karna hai.

Ab hum simple array bana sakte hain:

```c
int marks[5];
```

Lekin agla user enter karta hai:

```text
Input: 500
```

Ab problem! 😵

Array ka size pehle se fixed tha.

Ek approach:

```c
int marks[10000];
```

Lekin agar user sirf 5 students enter kare toh unnecessary capacity reserve kar di.

Aur agar 10,000 se zyada students aa gaye toh?

**We need memory that can be requested during program execution.**

Yahin Dynamic Memory Allocation ka role shuru hota hai! 🚀

## 2.1 Static-Size Array Problem

```c
int students[100];
```

Limit:

- Maximum capacity fixed hai.
- Runtime par array ka size change nahi kar sakte.
- Unused capacity waste ho sakti hai.
- Required capacity exceed ho sakti hai.

## 2.2 Dynamic Memory Solution

```c
int *students = malloc(n * sizeof *students);
```

Ab `n` runtime par decide ho sakta hai.

Example:

```text
User enters 5
      |
      v
Program requests memory
      |
      v
Memory allocation
      |
      v
Store 5 student records
```

😂 Matlab ab program bolega: "Jitni jagah chahiye, utni arrange karo!" 🤣

---

# 3. Understanding Memory Organization 🧠

C program execute hote waqt different types of storage use karta hai.

A common implementation model:

```text
+----------------------------------+
|          Program Memory          |
+----------------------------------+
|                                  |
|   Code / Text                    |
|                                  |
|   Static and Global Data         |
|                                  |
|   Heap (Common Implementation)   |
|                                  |
|   Stack (Common Implementation)  |
|                                  |
+----------------------------------+
```

**Important:** Stack and heap are common implementation concepts. The C language standard defines storage durations and allocation behaviour, not a mandatory physical memory layout.

Let's understand the major storage categories.

## 3.1 Automatic Storage Duration

Example:

```c
void display(void)
{
    int number = 10;
}
```

`number` has automatic storage duration.

Its lifetime is associated with execution leaving the block in which it is declared.

Common implementations often use stack memory for such objects.

## 3.2 Static Storage Duration

Example:

```c
int global_number = 100;

void counter(void)
{
    static int count = 0;

    count++;
}
```

Global variable and static local variable have static storage duration.

Their lifetimes extend throughout program execution.

## 3.3 Allocated Storage Duration

This is today's main topic!

Example:

```c
int *ptr = malloc(sizeof *ptr);
```

The allocated object exists until its allocated storage is released using `free()` or successfully reallocated in a way that ends the previous allocation's lifetime.

### Comparison Table

| Feature | Automatic | Static | Allocated |
|---|---|---|---|
| Lifetime | Block execution | Entire program execution | Until released or reallocated |
| Typical example | Local variable | Global/static variable | `malloc()` |
| Size decision | Based on declaration/execution context | Based on declaration | Runtime request |
| Explicit `free()` | No | No | Yes |
| Common implementation | Stack | Data/BSS regions | Heap |

---

# 4. Stack vs Heap — Practical Understanding 📦

Let's understand these terms from a common implementation perspective.

## Stack

Typically used for:

- Function call information.
- Automatic local variables.
- Parameters and temporary execution state.

Example:

```c
void calculate(void)
{
    int x = 10;
    int y = 20;
}
```

## Heap

Commonly used for dynamically allocated memory.

Example:

```c
int *ptr = malloc(sizeof *ptr);
```

### Conceptual Diagram

```text
       PROCESS MEMORY

+---------------------------+
|       Program Code        |
+---------------------------+
|     Global / Static       |
+---------------------------+
|                           |
|          HEAP             |
|                           |
|    Dynamic allocations    |
|                           |
+---------------------------+
|                           |
|          STACK            |
|                           |
|    Function execution     |
|    Automatic objects      |
|                           |
+---------------------------+
```

This is a conceptual diagram, not a guaranteed physical arrangement.

### Key Difference

```c
int x = 10;
```

Automatic object in a typical local-variable implementation.

```c
int *p = malloc(sizeof *p);
```

Pointer object may be automatic, but the memory it points to has allocated storage duration.

**Important distinction:** The pointer variable and the dynamically allocated object are two separate objects.

---

# 5. What Is Dynamic Memory Allocation? 🚀

## Definition

**Dynamic Memory Allocation is the process of requesting and managing memory during program execution.**

C provides four important standard library functions:

| Function | Purpose |
|---|---|
| `malloc()` | Allocates memory |
| `calloc()` | Allocates memory and initializes all bits to zero |
| `realloc()` | Changes the size of an existing allocation |
| `free()` | Releases allocated memory |

These functions are declared in:

```c
#include <stdlib.h>
```

Memory allocation functions return pointers to allocated storage or a null pointer when allocation fails.

Let's study each function deeply.

---

# 6. malloc() — Memory Allocation 🔥

Bhai, `malloc()` is the foundation of dynamic memory allocation.

## Definition

`malloc()` allocates a requested number of bytes and returns a pointer to the allocated storage.

### Syntax

```c
void *malloc(size_t size);
```

Example:

```c
int *ptr = malloc(sizeof(int));
```

Here:

- `malloc()` requests memory.
- `sizeof(int)` calculates the required number of bytes.
- Returned pointer is assigned to `ptr`.

In C, conversion from `void *` to an object pointer type is automatic.

**Important:** `malloc()` does not initialize allocated memory. Its contents are indeterminate.

## 6.1 First malloc() Program

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int *ptr = malloc(sizeof *ptr);

    if (ptr == NULL)
    {
        printf("Memory allocation failed!\n");
        return 1;
    }

    *ptr = 100;

    printf("Value = %d\n", *ptr);

    free(ptr);

    return 0;
}
```

Output:

```text
Value = 100
```

### Line-by-Line Explanation

```c
#include <stdlib.h>
```

Provides declaration of `malloc()` and `free()`.

```c
int *ptr = malloc(sizeof *ptr);
```

Requests enough memory for one integer.

```c
if (ptr == NULL)
```

Checks whether allocation failed.

```c
*ptr = 100;
```

Stores 100 in the allocated integer object.

```c
free(ptr);
```

Releases the allocated storage.

### Memory Visualization

After allocation:

```text
ptr
 |
 v
+----------------+
| Allocated int  |
|       ?        |
+----------------+
```

After:

```c
*ptr = 100;
```

```text
ptr
 |
 v
+----------------+
|      100       |
+----------------+
```

After:

```c
free(ptr);
```

The allocated storage is released.

Do not access the former object through the old pointer.

---

# 7. Why sizeof Is Important with malloc() 📏

Consider:

```c
int *ptr = malloc(4);
```

This assumes an integer requires 4 bytes.

But C does not guarantee that `sizeof(int)` is always 4.

Better:

```c
int *ptr = malloc(sizeof *ptr);
```

Or:

```c
int *ptr = malloc(sizeof(int));
```

The first approach is particularly convenient because it automatically follows the pointed-to type if the declaration changes.

### Professional Rule

Prefer:

```c
type *ptr = malloc(count * sizeof *ptr);
```

instead of hardcoding byte counts.

---

# 8. Dynamic Array Using malloc() 📊

Now the real power!

Suppose user wants an array of `n` integers.

We don't know `n` at compile time.

We can request memory at runtime.

### Program

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    size_t n;

    printf("Enter number of elements: ");

    if (scanf("%zu", &n) != 1)
    {
        printf("Invalid input.\n");
        return 1;
    }

    if (n == 0 || n > 100000)
    {
        printf("Invalid array size.\n");
        return 1;
    }

    int *arr = malloc(n * sizeof *arr);

    if (arr == NULL)
    {
        printf("Memory allocation failed.\n");
        return 1;
    }

    for (size_t i = 0; i < n; i++)
    {
        printf("Enter element %zu: ", i + 1);

        if (scanf("%d", &arr[i]) != 1)
        {
            printf("Invalid input.\n");
            free(arr);
            return 1;
        }
    }

    printf("\nArray elements:\n");

    for (size_t i = 0; i < n; i++)
    {
        printf("%d ", arr[i]);
    }

    printf("\n");

    free(arr);

    return 0;
}
```

Example input:

```text
Enter number of elements: 3

Enter element 1: 10
Enter element 2: 20
Enter element 3: 30
```

Output:

```text
Array elements:
10 20 30
```

### Execution Flow

```text
       Start
         |
         v
  Read array size n
         |
         v
  Validate n
         |
         v
  Request memory
         |
         v
   Allocation OK?
      /      \
    No        Yes
    |          |
    v          v
  Error    Input values
               |
               v
          Process array
               |
               v
          Display output
               |
               v
           free(arr)
               |
               v
              End
```

### Complexity

For `n` elements:

- Allocation request: implementation-dependent.
- Input: O(n).
- Traversal: O(n).
- Storage: O(n).

### Important Engineering Detail

The multiplication:

```c
n * sizeof *arr
```

must not overflow `size_t`.

In this example, `n` is restricted to a modest maximum. General-purpose allocation code should explicitly check:

```c
if (n > SIZE_MAX / sizeof *arr)
{
    /* Requested size would overflow. */
}
```

`SIZE_MAX` is available through `<stdint.h>` on implementations that provide it.

---

# 9. calloc() — Contiguous Allocation with Zeroed Bits 🧊

Ab doosra function!

## Definition

`calloc()` allocates space for an array of elements and initializes all allocated bytes to zero.

### Syntax

```c
void *calloc(size_t count, size_t size);
```

Parameters:

- `count` → Number of elements.
- `size` → Size of each element in bytes.

### Example

```c
int *ptr = calloc(5, sizeof *ptr);
```

Requests storage for five integers.

All allocated bytes are initialized to zero.

### Program

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int *arr = calloc(5, sizeof *arr);

    if (arr == NULL)
    {
        printf("Allocation failed.\n");
        return 1;
    }

    for (int i = 0; i < 5; i++)
    {
        printf("%d ", arr[i]);
    }

    printf("\n");

    free(arr);

    return 0;
}
```

Typical output on ordinary systems:

```text
0 0 0 0 0
```

**Technical precision:** `calloc()` guarantees all bits in the allocated storage are zero. The C standard does not universally guarantee that an all-bits-zero representation corresponds to every possible type's semantic zero value. For ordinary integer arrays on mainstream systems, the displayed result is zero.

### Memory Visualization

```text
calloc(5, sizeof(int))

+------+------+------+------+------+
|  0   |  0   |  0   |  0   |  0   |
+------+------+------+------+------+
```

### malloc() vs calloc()

| Feature | malloc() | calloc() |
|---|---|---|
| Arguments | Total bytes | Count and element size |
| Initialization | No initialization | All bits zero |
| Typical use | General allocation | Array allocation |
| Return type | `void *` | `void *` |

### When to Use Which?

Use `malloc()` when you intend to initialize the allocated objects yourself.

Use `calloc()` when you want allocated storage with all bits initially zero and that representation is appropriate for your intended use.

😂 `malloc()` bolta hai: "Room mil gaya, ab furniture khud la!"  
`calloc()` bolta hai: "Room ke andar sab bytes zero kar diye!" 🤣

---

# 10. realloc() — Resizing Allocated Memory 📈

Ab aaya dynamic memory ka superstar!

Suppose initially:

```c
int *arr = malloc(3 * sizeof *arr);
```

You allocate space for 3 integers.

Later user wants to store 10 integers.

Kya karein?

`realloc()`!

## Definition

`realloc()` attempts to change the size of a previously allocated memory block.

### Syntax

```c
void *realloc(void *ptr, size_t new_size);
```

It may:

- Extend the existing allocation in place.
- Move the allocation to a new location.
- Fail and return NULL while leaving the original allocation unchanged for a nonzero requested size.

**Important:** On successful reallocation, the old pointer must no longer be used to access the allocation. Use the returned pointer.

## 10.1 Basic Example

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int *arr = malloc(3 * sizeof *arr);

    if (arr == NULL)
    {
        printf("Allocation failed.\n");
        return 1;
    }

    arr[0] = 10;
    arr[1] = 20;
    arr[2] = 30;

    int *temp = realloc(arr, 5 * sizeof *arr);

    if (temp == NULL)
    {
        printf("Reallocation failed.\n");
        free(arr);
        return 1;
    }

    arr = temp;

    arr[3] = 40;
    arr[4] = 50;

    for (int i = 0; i < 5; i++)
    {
        printf("%d ", arr[i]);
    }

    printf("\n");

    free(arr);

    return 0;
}
```

Output:

```text
10 20 30 40 50
```

### Why Use a Temporary Pointer?

Incorrect approach:

```c
arr = realloc(arr, new_size);
```

If reallocation fails for a nonzero size, `realloc()` returns NULL while the original allocation remains valid.

Assigning directly to `arr` loses the original pointer and can cause a memory leak.

Better:

```c
int *temp = realloc(arr, new_size);

if (temp == NULL)
{
    /* Original arr remains valid. */
}
else
{
    arr = temp;
}
```

### Memory Visualization

Before:

```text
arr
 |
 v
+------+------+------+
|  10  |  20  |  30  |
+------+------+------+
```

After successful resizing:

```text
arr
 |
 v
+------+------+------+------+------+
|  10  |  20  |  30  |  ?   |  ?   |
+------+------+------+------+------+
```

The additional storage is uninitialized.

### Important realloc() Rules

1. Pass a pointer returned by a compatible allocation function, or NULL.
2. On successful nonzero reallocation, use the returned pointer.
3. Existing data is preserved up to the smaller of old and new sizes.
4. Newly added bytes are uninitialized.
5. If nonzero reallocation fails, the original allocation remains valid.
6. Do not use the old pointer after successful reallocation.
7. Handle zero-size requests separately; their behaviour has changed across C standards and implementations.

**Professional recommendation:** If you want to release memory, call `free()` explicitly rather than using `realloc(ptr, 0)`.

---

# 11. free() — Releasing Allocated Memory 🧹

Memory allocation is only half the job.

A responsible programmer must release memory when it is no longer required.

## Definition

`free()` releases storage previously allocated by a compatible allocation function.

### Syntax

```c
free(ptr);
```

Example:

```c
int *ptr = malloc(sizeof *ptr);

if (ptr == NULL)
{
    return 1;
}

*ptr = 100;

free(ptr);

ptr = NULL;
```

### Why Set Pointer to NULL?

After freeing the allocation:

```c
ptr = NULL;
```

This prevents accidental use through this particular pointer variable.

But remember:

Setting one pointer to NULL does not update other pointers that might refer to the same released object.

### Memory Visualization

Before:

```text
ptr
 |
 v
+----------------+
| Allocated data |
+----------------+
```

After:

```c
free(ptr);
ptr = NULL;
```

```text
ptr
 |
 v
NULL
```

### Important Rules

- Free only valid allocated pointers.
- Do not free stack variables.
- Do not free global/static objects.
- Do not free the same allocation twice.
- Do not access an object after freeing its storage.
- After successful `realloc()`, do not free the old pointer separately.

---

# 12. Dynamic Memory Allocation Lifecycle 🔄

Now connect all four functions.

```text
             START
               |
               v
        Request Memory
               |
               v
            malloc()
               |
               v
        Allocation Success?
            /       \
          No         Yes
          |           |
          v           v
        Handle      Use Memory
        Failure         |
                        v
                  Need More Space?
                    /       \
                  Yes        No
                   |          |
                   v          |
                realloc()     |
                   |          |
                   v          |
              Check Result    |
                   |          |
                   +----------+
                        |
                        v
                     free()
                        |
                        v
                       END
```

### Memory Management Principle

**Every successful allocation should have a clearly defined ownership and release strategy.**

Ye industry-level habit hai, mere bhai! 🛡️

---

# 13. Memory Leak 💧

A memory leak occurs when allocated memory is no longer reachable or usable by the program, but has not been released.

Example:

```c
#include <stdlib.h>

int main(void)
{
    int *ptr = malloc(sizeof *ptr);

    if (ptr == NULL)
    {
        return 1;
    }

    ptr = NULL;

    return 0;
}
```

Problem:

Allocated memory was not released.

Original pointer was overwritten with NULL.

The program has lost its access path to the allocation.

### Memory Visualization

Before:

```text
ptr
 |
 v
+----------------+
| Allocated data |
+----------------+
```

After:

```c
ptr = NULL;
```

```text
ptr → NULL

Allocated block still exists,
but program has lost its pointer.
```

### Correct Version

```c
#include <stdlib.h>

int main(void)
{
    int *ptr = malloc(sizeof *ptr);

    if (ptr == NULL)
    {
        return 1;
    }

    free(ptr);
    ptr = NULL;

    return 0;
}
```

### Real-World Impact

Memory leaks in long-running programs can lead to:

- Increasing memory consumption.
- Reduced performance.
- Allocation failures.
- Service instability.
- Application crashes.

---

# 14. Dangling Pointer 🪤

A dangling pointer is a pointer that refers to an object whose lifetime has ended.

Example:

```c
int *ptr = malloc(sizeof *ptr);

if (ptr == NULL)
{
    return 1;
}

*ptr = 100;

free(ptr);

/* ptr is now dangling */
```

The pointer variable still contains its previous pointer value, but the allocated object's lifetime has ended.

Incorrect:

```c
printf("%d", *ptr);
```

This is use-after-free and causes undefined behaviour.

### Correct Practice

```c
free(ptr);
ptr = NULL;
```

Remember:

NULL assignment helps prevent accidental access through that variable, but it cannot repair other aliases.

---

# 15. Double Free Error 💀

Double free occurs when the same allocated block is released more than once.

Incorrect:

```c
int *ptr = malloc(sizeof *ptr);

if (ptr == NULL)
{
    return 1;
}

free(ptr);

free(ptr);  // Invalid
```

This produces undefined behaviour.

### Correct

```c
free(ptr);
ptr = NULL;

free(ptr);  // Safe: free(NULL) does nothing
```

### Important

This is only safe because the pointer variable was set to NULL.

If another pointer still refers to the freed allocation, it remains dangling.

---

# 16. Use-After-Free 🐛

This is a serious memory-safety bug.

Example:

```c
int *ptr = malloc(sizeof *ptr);

if (ptr == NULL)
{
    return 1;
}

*ptr = 50;

free(ptr);

printf("%d", *ptr);  // Invalid
```

The object no longer exists after release.

Accessing it is undefined behaviour.

### Real-World Consequences

Depending on the program and environment, use-after-free can cause:

- Crashes.
- Data corruption.
- Incorrect program behaviour.
- Security vulnerabilities.

**Engineering rule:** Never access allocated storage after it has been released.

---

# 17. Allocation Failure Handling 🚨

Memory allocation is not guaranteed to succeed.

For example:

```c
int *ptr = malloc(1000000000ULL * sizeof *ptr);
```

This request may fail depending on the environment and available resources.

Always check:

```c
if (ptr == NULL)
{
    printf("Allocation failed.\n");
    return 1;
}
```

### Professional Rule

Never assume `malloc()`, `calloc()` or `realloc()` will always succeed.

Also validate requested sizes before multiplying them.

Example:

```c
#include <stdint.h>
#include <stdlib.h>

int *allocate_array(size_t n)
{
    if (n > SIZE_MAX / sizeof(int))
    {
        return NULL;
    }

    return malloc(n * sizeof(int));
}
```

This protects against multiplication overflow.

---

# 18. Dynamic Two-Dimensional Arrays 📊

Now let's build a matrix dynamically.

Suppose the user enters:

```text
Rows = 2
Columns = 3
```

We need storage for six integers.

One simple approach is a single contiguous allocation.

### Program

```c
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

int main(void)
{
    size_t rows = 2;
    size_t cols = 3;

    if (rows == 0 || cols == 0 ||
        rows > SIZE_MAX / cols ||
        rows * cols > SIZE_MAX / sizeof(int))
    {
        printf("Invalid dimensions.\n");
        return 1;
    }

    int *matrix = malloc(rows * cols * sizeof *matrix);

    if (matrix == NULL)
    {
        printf("Allocation failed.\n");
        return 1;
    }

    int value = 10;

    for (size_t i = 0; i < rows; i++)
    {
        for (size_t j = 0; j < cols; j++)
        {
            matrix[i * cols + j] = value;
            value += 10;
        }
    }

    for (size_t i = 0; i < rows; i++)
    {
        for (size_t j = 0; j < cols; j++)
        {
            printf("%d ", matrix[i * cols + j]);
        }

        printf("\n");
    }

    free(matrix);

    return 0;
}
```

Output:

```text
10 20 30
40 50 60
```

### Address Calculation

For row-major storage:

```c
matrix[i * cols + j]
```

The index is:

```text
i × number_of_columns + j
```

### Visualization

```text
+------+------+------+
|  10  |  20  |  30  |
+------+------+------+
|  40  |  50  |  60  |
+------+------+------+
```

All six elements occupy one contiguous allocation.

### Complexity

- Allocation: implementation-dependent.
- Filling: O(rows × cols).
- Traversal: O(rows × cols).
- Storage: O(rows × cols).

---

# 19. Building a Dynamic Array — Mini Project 🚀

Ab ek proper engineering implementation karte hain!

## Project: Dynamic Integer Array

Requirements:

1. Start with a small capacity.
2. Add elements.
3. Increase capacity when needed.
4. Preserve existing elements.
5. Release memory at the end.

### Complete Program

```c
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

int main(void)
{
    size_t capacity = 2;
    size_t size = 0;

    int *arr = malloc(capacity * sizeof *arr);

    if (arr == NULL)
    {
        printf("Initial allocation failed.\n");
        return 1;
    }

    int input;

    while (1)
    {
        printf("Enter a number (-1 to stop): ");

        if (scanf("%d", &input) != 1)
        {
            printf("Invalid input.\n");
            free(arr);
            return 1;
        }

        if (input == -1)
        {
            break;
        }

        if (size == capacity)
        {
            if (capacity > SIZE_MAX / 2)
            {
                printf("Capacity limit reached.\n");
                free(arr);
                return 1;
            }

            size_t new_capacity = capacity * 2;

            if (new_capacity > SIZE_MAX / sizeof *arr)
            {
                printf("Allocation size overflow.\n");
                free(arr);
                return 1;
            }

            int *temp = realloc(
                arr,
                new_capacity * sizeof *arr
            );

            if (temp == NULL)
            {
                printf("Memory expansion failed.\n");
                free(arr);
                return 1;
            }

            arr = temp;
            capacity = new_capacity;

            printf("Capacity increased to %zu\n", capacity);
        }

        arr[size] = input;
        size++;
    }

    printf("\nStored elements:\n");

    for (size_t i = 0; i < size; i++)
    {
        printf("%d ", arr[i]);
    }

    printf("\n");

    printf("Total elements: %zu\n", size);

    printf("Final capacity: %zu\n", capacity);

    free(arr);

    return 0;
}
```

### Example Execution

```text
Enter a number (-1 to stop): 10
Enter a number (-1 to stop): 20
Enter a number (-1 to stop): 30
Capacity increased to 4
Enter a number (-1 to stop): 40
Enter a number (-1 to stop): 50
Capacity increased to 8
Enter a number (-1 to stop): -1

Stored elements:
10 20 30 40 50

Total elements: 5
Final capacity: 8
```

### Internal Working

Initial:

```text
capacity = 2
size = 0

[ ? ][ ? ]
```

After two elements:

```text
capacity = 2
size = 2

[10][20]
```

Next element requires more space.

Capacity doubles:

```text
capacity = 4
size = 2

[10][20][ ? ][ ? ]
```

More elements:

```text
capacity = 8
size = 5

[10][20][30][40][50][ ? ][ ? ][ ? ]
```

### Why Double Capacity?

If capacity grows geometrically, appending elements has amortized O(1) time per insertion.

A single resize may take O(n), but resizing does not happen on every insertion.

This is a common design strategy in dynamic-array implementations.

---

# 20. Memory Ownership — Professional Engineering Concept 🛡️

Bhai, ye topic real software development mein bahut important hai.

Memory ownership answers:

**Which part of the program is responsible for releasing an allocation?**

Consider:

```c
int *create_number(void)
{
    int *ptr = malloc(sizeof *ptr);

    if (ptr == NULL)
    {
        return NULL;
    }

    *ptr = 100;

    return ptr;
}
```

The function creates allocated memory and returns its pointer.

The caller receives responsibility for releasing it.

Example:

```c
int *number = create_number();

if (number == NULL)
{
    return 1;
}

printf("%d\n", *number);

free(number);
```

### Ownership Contract

```text
create_number()
       |
       v
 Allocates memory
       |
       v
 Returns pointer
       |
       v
 Caller owns allocation
       |
       v
 Caller uses memory
       |
       v
 Caller calls free()
```

### Important Design Questions

Whenever you design a function that returns or accepts pointers, define:

1. Who owns the memory?
2. Who releases it?
3. How long is it valid?
4. Can the function retain the pointer?
5. Can the pointer be NULL?
6. Can multiple pointers refer to the same allocation?

These questions prevent many memory-management bugs.

---

# 21. Common Dynamic Memory Mistakes 🐛

| Mistake | Problem | Correct Practice |
|---|---|---|
| Ignoring NULL | Allocation failure may be mishandled | Check return value |
| Missing `free()` | Memory leak | Release owned allocations |
| Double `free()` | Undefined behaviour | Free exactly once |
| Use after `free()` | Undefined behaviour | Stop using released objects |
| Direct `realloc()` assignment | Can lose original allocation on failure | Use temporary pointer |
| Wrong allocation size | Insufficient storage | Use `sizeof *ptr` |
| Integer overflow in size | Incorrect allocation request | Validate multiplication |
| Freeing stack memory | Invalid operation | Free only valid allocated pointers |
| Assuming malloc initializes | Reads indeterminate contents | Initialize explicitly |
| Ignoring ownership | Conflicting release responsibilities | Document ownership |

---

# 22. Debugging Dynamic Memory with Sanitizers 🔬

Professional engineers use tools to detect memory-management bugs.

### Compile with GCC

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -g \
-fsanitize=address,undefined \
main.c -o main
```

### Run

```bash
./main
```

AddressSanitizer can detect several problems, including:

- Heap buffer overflow.
- Use-after-free.
- Double free.
- Some memory leaks, depending on platform and configuration.

UndefinedBehaviorSanitizer detects various forms of undefined behaviour.

### Valgrind

Where available:

```bash
valgrind --leak-check=full ./main
```

It can help identify memory leaks and invalid memory accesses.

### Debugging Workflow

1. Reproduce the problem.
2. Compile with warnings.
3. Enable sanitizers.
4. Inspect allocation and release paths.
5. Verify ownership.
6. Check array bounds.
7. Test failure conditions.
8. Fix the root cause.
9. Run regression tests.

**Important:** Sanitizers and memory-analysis tools help detect bugs, but they cannot prove the absence of all memory errors.

---

# 23. Industrial Applications of Dynamic Memory Allocation 🏭

Dynamic allocation is important when software cannot know all memory requirements in advance.

## A. Operating Systems

Used in appropriate subsystems for:

- Dynamic kernel objects.
- Data structures.
- Buffer management.
- Runtime resource allocation.

Kernel allocation uses specialized APIs and constraints; ordinary user-space `malloc()` is not used directly in kernel code.

## B. Databases

Used for:

- Query execution structures.
- Buffer pools.
- Temporary result sets.
- Dynamic records and indexes.

## C. Networking

Used for:

- Packet buffers.
- Connection state.
- Variable-length messages.
- Protocol parsing.

## D. Game Engines

Used for:

- Resource management.
- Runtime objects.
- Scene data.
- Asset processing.

Performance-sensitive engines often use custom allocators, memory pools and arenas instead of calling general-purpose allocation functions for every object.

## E. Embedded Systems

Dynamic allocation can be used, but requires careful consideration.

Many embedded projects prefer static allocation or memory pools because of:

- Predictable memory usage.
- Fragmentation concerns.
- Real-time constraints.
- Limited RAM.

## F. Compilers

Dynamic memory is useful for:

- Syntax tree nodes.
- Symbol tables.
- Intermediate representations.
- Temporary compilation structures.

---

# 24. AKTU Examination Preparation 🎓

## Important Definitions

**Q1. What is dynamic memory allocation?**

Dynamic memory allocation is the process of requesting memory during program execution.

**Q2. What is malloc()?**

`malloc()` allocates a requested number of bytes and returns a pointer to the allocated storage.

**Q3. What is calloc()?**

`calloc()` allocates storage for an array and initializes all allocated bytes to zero.

**Q4. What is realloc()?**

`realloc()` attempts to resize a previously allocated memory block.

**Q5. What is free()?**

`free()` releases memory allocated through compatible allocation functions.

**Q6. What is a memory leak?**

A memory leak occurs when allocated memory is not released and the program loses its ability to manage that allocation.

**Q7. What is a dangling pointer?**

A pointer that refers to an object whose lifetime has ended.

**Q8. What is double free?**

Releasing the same allocated memory block more than once.

## Important AKTU-Style Questions

These are practice questions, not claimed official previous-year questions.

### 2 Marks

1. Define dynamic memory allocation.
2. What is malloc()?
3. What is calloc()?
4. What is realloc()?
5. What is free()?
6. Define memory leak.
7. Define dangling pointer.
8. What is use-after-free?
9. What is double free?
10. Differentiate between stack and heap as common implementation concepts.

### 5 Marks

1. Explain malloc() with a program.
2. Differentiate between malloc() and calloc().
3. Explain realloc() with an example.
4. Explain free() and its importance.
5. Explain memory leaks and dangling pointers.
6. Write a program to allocate an array dynamically.
7. Explain stack and heap memory.
8. Explain dynamic two-dimensional array allocation.

### 10 Marks

1. Explain dynamic memory allocation functions with suitable examples.
2. Explain malloc(), calloc(), realloc() and free() in detail.
3. Write a C program to create and process a dynamic array.
4. Explain memory leaks, dangling pointers, double free and use-after-free.
5. Explain dynamic memory allocation for a two-dimensional array.
6. Design a dynamic array using malloc() and realloc().

### AKTU Answer-Writing Strategy

For a 10-mark question:

1. Definition.
2. Need for dynamic memory allocation.
3. Syntax of relevant functions.
4. Explain function parameters and return values.
5. Memory diagram.
6. Complete C program.
7. Output.
8. Advantages and limitations.
9. Memory-safety precautions.

---

# 25. GATE CSE and Interview Practice 🧠

## Question 1 — Predict the Output

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int *ptr = malloc(sizeof *ptr);

    if (ptr == NULL)
    {
        return 1;
    }

    *ptr = 50;

    printf("%d", *ptr);

    free(ptr);

    return 0;
}
```

<details>
<summary>🤫 Reveal Answer</summary>

```text
50
```

The program allocates an integer, stores 50, prints it and releases the allocation.

</details>

## Question 2 — Identify the Bug

```c
int *ptr = malloc(sizeof *ptr);

if (ptr == NULL)
{
    return 1;
}

free(ptr);

printf("%d", *ptr);
```

<details>
<summary>🤫 Reveal Answer</summary>

Use-after-free.

The allocated object's lifetime ended after `free(ptr)`.

Dereferencing the pointer afterward is undefined behaviour.

</details>

## Question 3 — realloc()

What is the main danger in:

```c
ptr = realloc(ptr, new_size);
```

<details>
<summary>🤫 Reveal Answer</summary>

If `realloc()` fails for a nonzero size, it returns NULL and leaves the original allocation unchanged.

Direct assignment overwrites the only pointer to that allocation, potentially causing a memory leak.

Use a temporary pointer.

</details>

## Question 4 — malloc() vs calloc()

Which function initializes all allocated bytes to zero?

<details>
<summary>🤫 Reveal Answer</summary>

`calloc()`.

Remember: zeroed bytes are not universally guaranteed to represent semantic zero for every possible C type.

</details>

## Question 5 — Complexity

A dynamic array doubles its capacity whenever it becomes full.

What is the amortized time complexity of appending one element?

<details>
<summary>🤫 Reveal Answer</summary>

**O(1) amortized time per append.**

An individual resize can cost O(n), but geometric growth spreads that cost across many insertions.

</details>

---

# 26. Internship Simulation — Dynamic Student Record Manager 💼

## Project Name

**Dynamic Student Record Management System**

### Problem Statement

Build a C program that stores a runtime-determined number of student records.

The application should support adding, displaying and resizing student records.

### Functional Requirements

1. Dynamically allocate student-record storage.
2. Store student ID.
3. Store student name.
4. Store marks.
5. Add new student records.
6. Resize storage when capacity is reached.
7. Display all records.
8. Release all allocated memory.
9. Handle allocation failures.
10. Validate user input.

### Suggested Structure

```c
typedef struct
{
    int id;
    char name[50];
    float marks;
} Student;
```

### Suggested Interface

```c
Student *create_students(size_t capacity);

int resize_students(
    Student **students,
    size_t *capacity,
    size_t new_capacity
);

void display_students(
    const Student *students,
    size_t count
);

void destroy_students(Student **students);
```

### Technical Requirements

- Use `malloc()` for initial allocation.
- Use `realloc()` for expansion.
- Use a temporary pointer during reallocation.
- Validate allocation sizes.
- Define clear ownership rules.
- Do not access released memory.
- Handle invalid input.
- Use `const` where appropriate.

### Acceptance Criteria

| Criteria | Weight |
|---|---:|
| Correct dynamic allocation | 15 |
| Correct structure implementation | 10 |
| Correct realloc() handling | 15 |
| Memory cleanup | 15 |
| NULL handling | 10 |
| Input validation | 10 |
| Edge-case testing | 10 |
| Code organization | 5 |
| README documentation | 10 |
| Total | 100 |

### Deliverables

```text
dynamic-student-manager/
│
├── main.c
├── student.c
├── student.h
├── tests/
│   └── test_cases.md
└── README.md
```

---

# 27. Ultimate Dynamic Memory Practice Bank 🏋️

## Level 1 — Beginner 🟢

1. Allocate one integer using malloc().
2. Store and display a value dynamically.
3. Allocate five integers using malloc().
4. Initialize a dynamic array.
5. Allocate memory using calloc().
6. Resize an array using realloc().
7. Release memory using free().
8. Find the sum of a dynamic array.
9. Find the maximum dynamic-array element.
10. Count positive and negative elements.

## Level 2 — Intermediate 🟡

1. Create a dynamic array whose size is entered by the user.
2. Build a dynamic calculator history.
3. Implement dynamic string storage.
4. Create a dynamic two-dimensional matrix.
5. Resize a dynamic matrix.
6. Build a dynamic student record manager.
7. Implement a dynamic array with automatic capacity growth.
8. Create a function that allocates and returns an array.
9. Implement safe memory cleanup.
10. Build a simple dynamic inventory system.

## Level 3 — Advanced 🔴

1. Implement a vector-like dynamic array.
2. Implement a dynamically growing string buffer.
3. Build a dynamic stack.
4. Build a dynamic queue.
5. Implement a linked list using dynamic allocation.
6. Build a memory-allocation tracker for your own allocations.
7. Detect and repair a memory leak.
8. Diagnose a use-after-free bug using AddressSanitizer.
9. Implement a dynamic record-storage engine.
10. Explore arena allocation and memory pools.

---

# 28. Chapter Assessment 🧪

## Part A — Conceptual Questions

**Q1.** Define dynamic memory allocation.

**Q2.** Explain malloc() and calloc().

**Q3.** Explain realloc() with syntax.

**Q4.** What is the purpose of free()?

**Q5.** Differentiate between stack and heap.

**Q6.** Explain memory leaks.

**Q7.** What is a dangling pointer?

**Q8.** Explain double free and use-after-free.

**Q9.** Why should allocation failure be checked?

**Q10.** Explain memory ownership.

## Part B — Predict the Output

**Q11.**

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int *p = malloc(sizeof *p);

    if (p == NULL)
    {
        return 1;
    }

    *p = 25;

    printf("%d", *p);

    free(p);

    return 0;
}
```

**Q12.**

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int *p = calloc(3, sizeof *p);

    if (p == NULL)
    {
        return 1;
    }

    printf("%d %d %d", p[0], p[1], p[2]);

    free(p);

    return 0;
}
```

**Q13.** Identify the issue:

```c
int *p = malloc(5 * sizeof *p);

if (p == NULL)
{
    return 1;
}

p = realloc(p, 10 * sizeof *p);
```

Assume the second allocation fails.

## Part C — Coding Challenges

**Q14.** Write a program to allocate and process an integer array dynamically.

**Q15.** Write a program to resize an array using realloc().

**Q16.** Implement a dynamic two-dimensional matrix.

**Q17.** Build a dynamic student record manager.

**Q18.** Implement a dynamic array with automatic capacity growth.

---

# 29. Hidden Answer Key 🔐

<details>
<summary>🎯 Reveal output answers</summary>

**Q11:**

```text
25
```

**Q12:**

```text
0 0 0
```

For ordinary integer implementations, all-bits-zero represents integer zero.

**Q13:**

The original pointer is overwritten by the NULL result if reallocation fails.

The original allocation remains allocated, but the program loses its pointer to it.

Use a temporary pointer instead.

</details>

---

# 30. Mastery Checklist ✅

- [ ] Understand automatic storage duration.
- [ ] Understand static storage duration.
- [ ] Understand allocated storage duration.
- [ ] Understand stack and heap as common implementation concepts.
- [ ] Use malloc().
- [ ] Use calloc().
- [ ] Use realloc().
- [ ] Use free().
- [ ] Check allocation failures.
- [ ] Validate allocation sizes.
- [ ] Create dynamic arrays.
- [ ] Create dynamic matrices.
- [ ] Understand memory ownership.
- [ ] Prevent memory leaks.
- [ ] Prevent double free.
- [ ] Prevent use-after-free.
- [ ] Understand dangling pointers.
- [ ] Use AddressSanitizer.
- [ ] Build a dynamic array.
- [ ] Complete the Dynamic Student Record Manager.

---

# 31. What's Next? 🚀

## Chapter 19 — Structures, Unions, Enumerations & typedef

Bhai, ab hum C ke data organization concepts mein enter karenge! 😂

Ab tak humne individual integers, arrays, strings aur dynamically allocated memory handle ki.

Next chapter mein hum related data ko meaningful structures mein organize karenge.

Topics:

- Structures and structure variables.
- Structure declaration and initialization.
- Accessing members using `.`.
- Structure pointers and `->`.
- Nested structures.
- Arrays of structures.
- Passing structures to functions.
- Self-referential structures.
- Unions and memory sharing.
- Enumerations and named constants.
- `typedef` and custom type names.
- Padding and alignment.
- Real-world record-management applications.

Aur haan, structures + pointers + dynamic allocation combine karke proper linked-list foundations bhi prepare karenge! 🔥

---

# Final Engineering Advice ❤️

Memory allocation ka matlab sirf `malloc()` likh dena nahi hai.

Professional C programming mein allocation ke saath ownership, lifetime, bounds, initialization aur cleanup sab define karna padta hai.

Har allocation ke waqt ye questions pooch:

1. Kitni memory chahiye?
2. Size calculation overflow toh nahi karegi?
3. Allocation fail hui toh kya hoga?
4. Memory ka owner kaun hai?
5. Memory kitni der tak valid rahegi?
6. Kya resize karna padega?
7. Memory kab release hogi?
8. Kya koi pointer freed memory ko access kar sakta hai?

**Allocate → Validate → Initialize → Use → Resize if required → Release.**

Yahi disciplined memory management hai. 🛡️💻

> Dynamic memory gives a program flexibility. Correct ownership and lifetime management make that flexibility safe.

Keep coding, mere future systems engineer! 😂🚀
