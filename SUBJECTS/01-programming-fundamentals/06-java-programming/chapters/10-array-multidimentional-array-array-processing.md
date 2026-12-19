# 😂 Chapter 10 — Arrays, Multidimensional Arrays & Array Processing

### ☕ Java Programming Internship — Day 10

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Training Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Learn to store, access, search and process multiple values efficiently.

---

# 🎬 1. Welcome to Your New Internship Task!

Imagine tum ek software company mein internship kar rahe ho.

Your senior developer gives you a task:

> "Create a Student Marks Management System. It should store marks of 100 students and calculate their average, highest marks and lowest marks."

You open your laptop.

You start writing:

```java
int marks1 = 80;
int marks2 = 75;
int marks3 = 90;
int marks4 = 85;
int marks5 = 95;
```

Senior developer comes to your desk.

**Senior:** How many students?

**You:** 100, sir!

**Senior:** How many variables?

**You:** 100, sir!

**Senior:** What if tomorrow we have 10,000 students?

**You:** Sir, mujhe internship se permanent retirement chahiye. 😭

**Senior:** Relax. Java has arrays.

**You:** Arrays? Matlab fruit wala array? 🍎😂

**Senior:** No! Programming arrays.

And that's today's topic.

---

# 🎯 2. Learning Objectives

By the end of this chapter, you will understand:

1. What arrays are.
2. Why arrays are needed.
3. Array declaration and initialization.
4. Array indexing.
5. Accessing and updating elements.
6. Array length.
7. Array traversal.
8. Input and output of arrays.
9. Array processing.
10. Searching in arrays.
11. Minimum and maximum elements.
12. One-dimensional arrays.
13. Two-dimensional arrays.
14. Multidimensional arrays.
15. Jagged arrays.
16. Arrays of objects.
17. Array copying and common mistakes.
18. Basic array complexity.
19. Practical Student Marks Analyzer.

---

# 🧸 3. What Is an Array?

Imagine you have 5 boxes.

Each box stores one number.

```text
Box 1 → 10
Box 2 → 20
Box 3 → 30
Box 4 → 40
Box 5 → 50
```

Now imagine all these boxes belong to one organized container called `numbers`.

That's the basic idea of an array.

### Definition

An array is a fixed-size data structure in Java that stores multiple values of the same component type under a single variable name.

Simple language:

**Ek hi naam ke andar same type ki multiple values store karna = Array.**

### Without Array

```java
int marks1 = 80;

int marks2 = 75;

int marks3 = 90;

int marks4 = 85;

int marks5 = 95;
```

### With Array

```java
int[] marks = {80, 75, 90, 85, 95};
```

Much cleaner! ✨

### Visual Representation

```text
Array: marks

Index:     0     1     2     3     4
        ┌─────┬─────┬─────┬─────┬─────┐
Value:  │ 80  │ 75  │ 90  │ 85  │ 95  │
        └─────┴─────┴─────┴─────┴─────┘
```

Here:

- `marks` is the array variable.
- `0, 1, 2, 3, 4` are indexes.
- `80, 75, 90, 85, 95` are elements.
- The array contains 5 elements.

### Important Characteristics

| Characteristic | Explanation |
|---|---|
| Same Component Type | Stores values of a compatible component type |
| Fixed Length | Length cannot be changed after creation |
| Indexed Access | Elements are accessed using indexes |
| Zero-Based Indexing | First element is at index 0 |
| Object in Java | Arrays are objects |
| Contiguous? | Java does not guarantee that array elements occupy physically contiguous memory |

### Important Concept

Java arrays are objects, even when they store primitive values.

For example:

```java
int[] numbers = new int[5];
```

The array object is created at runtime, and the variable `numbers` holds a reference to it.

---

# 📦 4. Why Do We Need Arrays?

Imagine a school application stores marks for 1,000 students.

Without arrays:

```java
int marks1 = 80;

int marks2 = 90;

int marks3 = 75;
```

You would need many separate variables.

With arrays:

```java
int[] marks = new int[1000];
```

Now one array can store 1,000 integer values.

### Benefits of Arrays

1. Store multiple values under one variable name.
2. Reduce unnecessary variable declarations.
3. Access elements using indexes.
4. Process data using loops.
5. Simplify searching and sorting.
6. Represent tables and matrices using multidimensional arrays.

### Real-World Applications

Arrays are used in:

- Student management systems.
- Image processing.
- Games.
- Scientific calculations.
- Data processing.
- Matrix operations.
- Android applications.
- Operating-system utilities.

---

# 🔢 5. Array Indexing — The Most Important Concept

Imagine a school classroom.

Each student has a roll number.

Similarly, each array element has an index.

But Java starts indexing from ZERO!

Not one. ZERO! 😂

### Example

```java
int[] numbers = {10, 20, 30, 40, 50};
```

Visual representation:

```text
Index:     0     1     2     3     4
        ┌─────┬─────┬─────┬─────┬─────┐
Value:  │ 10  │ 20  │ 30  │ 40  │ 50  │
        └─────┴─────┴─────┴─────┴─────┘
```

Accessing elements:

```java
System.out.println(numbers[0]);
```

Output:

```text
10
```

```java
System.out.println(numbers[2]);
```

Output:

```text
30
```

```java
System.out.println(numbers[4]);
```

Output:

```text
50
```

### Why Does Indexing Start at Zero?

Java defines array indexes as zero-based.

The first element is at index 0.

For an array of length `n`, valid indexes are:

```text
0 to n - 1
```

For example:

```java
int[] numbers = new int[5];
```

Valid indexes:

```text
0, 1, 2, 3, 4
```

Invalid index:

```text
5
```

### ⚠️ ArrayIndexOutOfBoundsException

Incorrect:

```java
int[] numbers = {10, 20, 30};

System.out.println(numbers[3]);
```

This produces:

```text
ArrayIndexOutOfBoundsException
```

Why?

The array has only three elements.

Valid indexes are 0, 1 and 2.

Index 3 does not exist.

### Developer Rule

For an array of length `n`:

```java
numbers[n - 1]
```

is the last element.

---

# 🏗️ 6. Array Declaration

Now let's learn how to create arrays.

There are different ways to declare and initialize arrays.

## 6.1 Declaration

Syntax:

```java
dataType[] arrayName;
```

Example:

```java
int[] marks;

double[] prices;

char[] letters;

String[] names;
```

At this point, the array variables have been declared, but no array object has been created.

## 6.2 Array Creation

```java
int[] marks = new int[5];
```

This creates an integer array with 5 elements.

Java automatically initializes the elements with default values.

For an `int` array:

```text
[0, 0, 0, 0, 0]
```

For a `double` array:

```text
[0.0, 0.0, 0.0]
```

For a `boolean` array:

```text
[false, false, false]
```

For a reference-type array:

```text
[null, null, null]
```

### Important

Array elements receive default values.

But a local array variable itself must be initialized before use.

Incorrect:

```java
int[] marks;

System.out.println(marks[0]);
```

This produces a compilation error because the local variable `marks` has not been definitely assigned.

## 6.3 Declaration and Initialization Together

```java
int[] numbers = new int[5];
```

## 6.4 Direct Initialization

```java
int[] numbers = {10, 20, 30, 40, 50};
```

The array length is automatically determined from the number of elements.

## 6.5 Using the new Keyword

```java
int[] numbers = new int[]{10, 20, 30, 40, 50};
```

This form explicitly creates an array object with the given elements.

### Comparison

| Method | Example |
|---|---|
| Declaration | `int[] a;` |
| Creation | `a = new int[5];` |
| Direct initialization | `int[] a = {1, 2, 3};` |
| Explicit initialization | `int[] a = new int[]{1, 2, 3};` |

---

# ✏️ 7. Updating Array Elements

Suppose:

```java
int[] marks = {80, 75, 90, 85, 95};
```

Now you want to change the marks of the second student from 75 to 88.

You can write:

```java
marks[1] = 88;
```

Now the array becomes:

```text
[80, 88, 90, 85, 95]
```

### Complete Program

```java
public class Main {

    public static void main(String[] args) {

        int[] marks = {80, 75, 90, 85, 95};

        marks[1] = 88;

        System.out.println(marks[1]);

    }

}
```

Output:

```text
88
```

### Important

Array indexes identify positions, not values.

Changing:

```java
marks[1] = 88;
```

updates the second element.

It does not change the array's length.

---

# 📏 8. Array Length Property

Java provides a special property called `length`.

It tells you how many elements an array contains.

Example:

```java
int[] numbers = {10, 20, 30, 40, 50};

System.out.println(numbers.length);
```

Output:

```text
5
```

### Important Difference

For arrays:

```java
numbers.length
```

For Strings:

```java
name.length()
```

For collections such as ArrayList:

```java
list.size()
```

Do not confuse these.

### Example — Last Element

```java
int[] numbers = {10, 20, 30, 40, 50};

System.out.println(numbers[numbers.length - 1]);
```

Output:

```text
50
```

Why?

```text
Length = 5

Last index = 5 - 1 = 4
```

Therefore:

```java
numbers[4]
```

returns 50.

---

# 🔄 9. Array Traversal — Visit Every Element

Imagine a teacher wants to check the marks of every student.

Instead of checking manually, the program visits each element one by one.

This process is called array traversal.

### Definition

Array traversal is the process of accessing each element of an array, usually in sequence.

### Example

```java
public class Main {

    public static void main(String[] args) {

        int[] numbers = {10, 20, 30, 40, 50};

        for (int i = 0; i < numbers.length; i++) {

            System.out.println(numbers[i]);

        }

    }

}
```

Output:

```text
10
20
30
40
50
```

### Understand the Loop

```java
for (int i = 0; i < numbers.length; i++)
```

The loop starts at index 0.

It continues while the index is less than the array length.

It increases the index by one.

### Dry Run

| Iteration | i | Condition | Element |
|---|---:|---|---:|
| 1 | 0 | true | 10 |
| 2 | 1 | true | 20 |
| 3 | 2 | true | 30 |
| 4 | 3 | true | 40 |
| 5 | 4 | true | 50 |
| 6 | 5 | false | Stop |

### Why Use `i < numbers.length`?

Because the last valid index is:

```java
numbers.length - 1
```

Using `<` prevents accessing an invalid index.

---

# 🎒 10. Enhanced for Loop — The Cleaner Way

Remember Chapter 08?

We learned the enhanced for loop.

It is especially useful for processing array elements when you don't need their indexes.

### Example

```java
public class Main {

    public static void main(String[] args) {

        int[] numbers = {10, 20, 30, 40, 50};

        for (int number : numbers) {

            System.out.println(number);

        }

    }

}
```

Output:

```text
10
20
30
40
50
```

### Syntax

```java
for (dataType variable : array) {

    // Statements

}
```

### How It Works

Java takes each element from the array and assigns it to the loop variable.

### Traditional vs Enhanced for Loop

| Traditional for | Enhanced for |
|---|---|
| Uses index | Directly accesses elements |
| More control | Simpler syntax |
| Useful for updating positions | Useful for reading elements |
| Can traverse selected indexes | Normally traverses all elements |

### Important

If you need to modify array elements, use indexes.

Example:

```java
int[] numbers = {10, 20, 30};

for (int i = 0; i < numbers.length; i++) {

    numbers[i] = numbers[i] * 2;

}
```

Now:

```text
[20, 40, 60]
```

---

# ⌨️ 11. Taking Array Input From the User

Now let's make the program interactive.

Instead of writing values manually, we will ask the user to enter them.

### Example — Input and Display Marks

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int[] marks = new int[5];

        for (int i = 0; i < marks.length; i++) {

            System.out.print("Enter marks of student " + (i + 1) + ": ");

            marks[i] = sc.nextInt();

        }

        System.out.println("\nStudent Marks:");

        for (int i = 0; i < marks.length; i++) {

            System.out.println("Student " + (i + 1) + ": " + marks[i]);

        }

        sc.close();

    }

}
```

### Sample Input

```text
Enter marks of student 1: 80
Enter marks of student 2: 75
Enter marks of student 3: 90
Enter marks of student 4: 85
Enter marks of student 5: 95
```

### Output

```text
Student Marks:

Student 1: 80
Student 2: 75
Student 3: 90
Student 4: 85
Student 5: 95
```

### Important Engineering Point

The array size is fixed when created.

If the user enters a number of students, you can use that value to create the array dynamically at runtime:

```java
int totalStudents = sc.nextInt();

int[] marks = new int[totalStudents];
```

The size is chosen at runtime, but it cannot be changed afterward.

---

# 🧮 12. Array Processing — Calculate Sum and Average

Now let's process actual data.

Suppose:

```text
Marks = [80, 75, 90, 85, 95]
```

We want:

- Total marks.
- Average marks.

### Formula

```text
Sum = Addition of all elements

Average = Sum / Number of elements
```

### Java Program

```java
public class Main {

    public static void main(String[] args) {

        int[] marks = {80, 75, 90, 85, 95};

        int sum = 0;

        for (int i = 0; i < marks.length; i++) {

            sum = sum + marks[i];

        }

        double average = (double) sum / marks.length;

        System.out.println("Total Marks: " + sum);

        System.out.println("Average Marks: " + average);

    }

}
```

Output:

```text
Total Marks: 425
Average Marks: 85.0
```

### Dry Run

| i | marks[i] | Sum Before | Sum After |
|---:|---:|---:|---:|
| 0 | 80 | 0 | 80 |
| 1 | 75 | 80 | 155 |
| 2 | 90 | 155 | 245 |
| 3 | 85 | 245 | 330 |
| 4 | 95 | 330 | 425 |

Average:

```text
425 / 5 = 85
```

### Why Use `(double)`?

Without converting to `double`, integer division could discard the fractional part.

Example:

```java
int sum = 425;

int count = 6;

double average = sum / count;
```

This performs integer division first:

```text
425 / 6 = 70
```

The result becomes:

```text
70.0
```

Correct:

```java
double average = (double) sum / count;
```

Now the result preserves the decimal portion.

---

# 🏆 13. Finding Maximum and Minimum Elements

Imagine your teacher wants to know:

- Who scored the highest marks?
- Who scored the lowest marks?

We can find both using loops.

### Example Array

```text
[80, 75, 90, 85, 95]
```

### Java Program

```java
public class Main {

    public static void main(String[] args) {

        int[] marks = {80, 75, 90, 85, 95};

        int maximum = marks[0];

        int minimum = marks[0];

        for (int i = 1; i < marks.length; i++) {

            if (marks[i] > maximum) {

                maximum = marks[i];

            }

            if (marks[i] < minimum) {

                minimum = marks[i];

            }

        }

        System.out.println("Highest Marks: " + maximum);

        System.out.println("Lowest Marks: " + minimum);

    }

}
```

Output:

```text
Highest Marks: 95
Lowest Marks: 75
```

### Understand the Logic

Initially:

```java
maximum = marks[0];

minimum = marks[0];
```

Both are 80.

Then Java checks every remaining element.

If a value is greater than the current maximum, maximum gets updated.

If a value is smaller than the current minimum, minimum gets updated.

### Dry Run

| Element | Current Maximum | Current Minimum |
|---:|---:|---:|
| 80 | 80 | 80 |
| 75 | 80 | 75 |
| 90 | 90 | 75 |
| 85 | 90 | 75 |
| 95 | 95 | 75 |

### Complexity

The loop visits each element once.

Time complexity:

```text
O(n)
```

Auxiliary space complexity:

```text
O(1)
```

We use only a fixed number of extra variables.

---

# 🔍 14. Searching in Arrays

Imagine your teacher asks:

"Is student number 90 present in the marks list?"

We need to search for a value.

There are different searching techniques.

Let's begin with Linear Search.

## 14.1 Linear Search

### Definition

Linear search is a searching technique that checks array elements sequentially until the target is found or the array ends.

### Example

```java
public class Main {

    public static void main(String[] args) {

        int[] numbers = {10, 20, 30, 40, 50};

        int target = 30;

        int position = -1;

        for (int i = 0; i < numbers.length; i++) {

            if (numbers[i] == target) {

                position = i;

                break;

            }

        }

        if (position != -1) {

            System.out.println("Element found at index: " + position);

        } else {

            System.out.println("Element not found");

        }

    }

}
```

Output:

```text
Element found at index: 2
```

### How Does It Work?

Target:

```text
30
```

Array:

```text
[10, 20, 30, 40, 50]
```

Java checks:

```text
10 == 30? No.

20 == 30? No.

30 == 30? Yes!
```

Search stops.

### Complexity

| Case | Time Complexity |
|---|---|
| Best Case | O(1) |
| Average Case | O(n) |
| Worst Case | O(n) |

Linear search works even if the array is unsorted.

We will study Binary Search and other searching algorithms in the DSA module.

---

# 🔃 15. Reversing an Array

Suppose:

```text
Original:

[10, 20, 30, 40, 50]
```

We want:

```text
Reversed:

[50, 40, 30, 20, 10]
```

### Java Program

```java
public class Main {

    public static void main(String[] args) {

        int[] numbers = {10, 20, 30, 40, 50};

        int left = 0;

        int right = numbers.length - 1;

        while (left < right) {

            int temp = numbers[left];

            numbers[left] = numbers[right];

            numbers[right] = temp;

            left++;

            right--;

        }

        for (int number : numbers) {

            System.out.print(number + " ");

        }

    }

}
```

Output:

```text
50 40 30 20 10
```

### Understand the Logic

We use two pointers:

- `left` starts at the first element.
- `right` starts at the last element.

We swap them.

Then:

- Move left forward.
- Move right backward.

Continue until they meet or cross.

### Visual Explanation

```text
Before:

[10, 20, 30, 40, 50]
  ↑              ↑
 left           right

After first swap:

[50, 20, 30, 40, 10]
      ↑      ↑
     left  right

After second swap:

[50, 40, 30, 20, 10]
          ↑
       middle
```

### Complexity

Time complexity:

```text
O(n)
```

Auxiliary space complexity:

```text
O(1)
```

This reverses the original array in place.

---

# 🧱 16. Arrays of Different Data Types

Java arrays can store different component types.

Examples:

### Integer Array

```java
int[] numbers = {10, 20, 30};
```

### Double Array

```java
double[] prices = {10.5, 20.5, 30.5};
```

### Character Array

```java
char[] letters = {'A', 'B', 'C'};
```

### Boolean Array

```java
boolean[] status = {true, false, true};
```

### String Array

```java
String[] names = {"Aman", "Rahul", "Sneha"};
```

### Important Rule

An array has one component type.

You cannot directly store unrelated values of different types in an `int[]`.

---

# 🪟 17. Two-Dimensional Arrays

Now imagine a classroom.

It has:

- 3 rows.
- 4 columns.

You want to store the marks of students according to their row and column positions.

A one-dimensional array is not the most natural representation.

We can use a two-dimensional array.

### Definition

A two-dimensional array is an array whose elements are references to one-dimensional arrays, commonly used to represent tables and matrices.

### Visual Representation

```text
             COLUMN
          0    1    2
       ┌────┬────┬────┐
ROW 0  │ 10 │ 20 │ 30 │
       ├────┼────┼────┤
ROW 1  │ 40 │ 50 │ 60 │
       ├────┼────┼────┤
ROW 2  │ 70 │ 80 │ 90 │
       └────┴────┴────┘
```

### Declaration

```java
int[][] matrix;
```

### Creation

```java
int[][] matrix = new int[3][3];
```

This creates an outer array containing three row references, with each row initialized as an integer array of length three.

### Initialization

```java
int[][] matrix = {

    {10, 20, 30},

    {40, 50, 60},

    {70, 80, 90}

};
```

### Accessing Elements

```java
System.out.println(matrix[0][0]);
```

Output:

```text
10
```

```java
System.out.println(matrix[1][2]);
```

Output:

```text
60
```

```java
System.out.println(matrix[2][1]);
```

Output:

```text
80
```

### Understand the Indexing

```java
matrix[row][column]
```

Example:

```java
matrix[1][2]
```

Means:

- Row index = 1.
- Column index = 2.

---

# 🔄 18. Traversing a Two-Dimensional Array

Now we need to print every element.

We use nested loops.

Remember Chapter 08? 😂

Outer loop → Rows.

Inner loop → Columns.

### Example

```java
public class Main {

    public static void main(String[] args) {

        int[][] matrix = {

            {10, 20, 30},

            {40, 50, 60},

            {70, 80, 90}

        };

        for (int i = 0; i < matrix.length; i++) {

            for (int j = 0; j < matrix[i].length; j++) {

                System.out.print(matrix[i][j] + " ");

            }

            System.out.println();

        }

    }

}
```

Output:

```text
10 20 30
40 50 60
70 80 90
```

### Understand the Length Properties

For a two-dimensional array:

```java
matrix.length
```

returns the number of rows.

```java
matrix[i].length
```

returns the number of elements in row `i`.

### Why Use `matrix[i].length`?

Because Java supports rows of different lengths.

We should not assume every row has the same number of columns.

---

# ⌨️ 19. Taking Input in a Two-Dimensional Array

Let's create a matrix using user input.

### Java Program

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int[][] matrix = new int[2][3];

        System.out.println("Enter matrix elements:");

        for (int i = 0; i < matrix.length; i++) {

            for (int j = 0; j < matrix[i].length; j++) {

                matrix[i][j] = sc.nextInt();

            }

        }

        System.out.println("Matrix:");

        for (int i = 0; i < matrix.length; i++) {

            for (int j = 0; j < matrix[i].length; j++) {

                System.out.print(matrix[i][j] + " ");

            }

            System.out.println();

        }

        sc.close();

    }

}
```

### Sample Input

```text
10 20 30
40 50 60
```

### Output

```text
Matrix:

10 20 30
40 50 60
```

### Applications

Two-dimensional arrays are useful for:

- Matrix calculations.
- Seating arrangements.
- Chess boards.
- Image pixel grids.
- Game maps.
- Spreadsheet-like data.

---

# 🧊 20. Multidimensional Arrays

What if we need more than two dimensions?

For example:

- Multiple classrooms.
- Each classroom has rows.
- Each row has seats.

We can use a three-dimensional array.

### Definition

A multidimensional array is an array whose elements are themselves arrays.

Java supports arrays of arrays, so dimensions can have different lengths.

### Three-Dimensional Array

Syntax:

```java
int[][][] data = new int[2][3][4];
```

This represents:

- 2 groups.
- 3 rows in each group.
- 4 elements in each row.

### Visual Representation

```text
Group 0

       Row 0
    ┌──┬──┬──┬──┐
    │  │  │  │  │
    └──┴──┴──┴──┘

       Row 1
    ┌──┬──┬──┬──┐
    │  │  │  │  │
    └──┴──┴──┴──┘

       Row 2
    ┌──┬──┬──┬──┐
    │  │  │  │  │
    └──┴──┴──┴──┘


Group 1

       Row 0
    ┌──┬──┬──┬──┐
    │  │  │  │  │
    └──┴──┴──┴──┘

       Row 1
    ┌──┬──┬──┬──┐
    │  │  │  │  │
    └──┴──┴──┴──┘

       Row 2
    ┌──┬──┬──┬──┐
    │  │  │  │  │
    └──┴──┴──┴──┘
```

### Accessing Elements

```java
data[0][1][2] = 50;
```

This means:

- First group.
- Second row.
- Third element.

Remember, every index starts from zero.

### Example

```java
public class Main {

    public static void main(String[] args) {

        int[][][] data = new int[2][2][2];

        data[0][0][0] = 10;

        data[0][0][1] = 20;

        data[0][1][0] = 30;

        data[0][1][1] = 40;

        data[1][0][0] = 50;

        data[1][0][1] = 60;

        data[1][1][0] = 70;

        data[1][1][1] = 80;

        for (int i = 0; i < data.length; i++) {

            for (int j = 0; j < data[i].length; j++) {

                for (int k = 0; k < data[i][j].length; k++) {

                    System.out.print(data[i][j][k] + " ");

                }

                System.out.println();

            }

            System.out.println();

        }

    }

}
```

Output:

```text
10 20
30 40

50 60
70 80
```

### Important

Java does not limit arrays to exactly three dimensions.

You can declare arrays with more dimensions, although very high-dimensional structures are often difficult to manage and may be better represented using other data structures.

---

# 🧩 21. Jagged Arrays — Rows With Different Lengths

This is a very interesting feature of Java.

Imagine a school has three classrooms.

- Classroom 1 has 2 students.
- Classroom 2 has 4 students.
- Classroom 3 has 3 students.

All rows do not have the same number of elements.

Java supports this using jagged arrays.

### Definition

A jagged array is an array of arrays in which different inner arrays can have different lengths.

### Example

```java
int[][] students = new int[3][];

students[0] = new int[2];

students[1] = new int[4];

students[2] = new int[3];
```

Visual representation:

```text
Row 0: [10] [20]

Row 1: [30] [40] [50] [60]

Row 2: [70] [80] [90]
```

### Complete Program

```java
public class Main {

    public static void main(String[] args) {

        int[][] numbers = {

            {10, 20},

            {30, 40, 50, 60},

            {70, 80, 90}

        };

        for (int i = 0; i < numbers.length; i++) {

            for (int j = 0; j < numbers[i].length; j++) {

                System.out.print(numbers[i][j] + " ");

            }

            System.out.println();

        }

    }

}
```

Output:

```text
10 20
30 40 50 60
70 80 90
```

### Why Is It Useful?

Jagged arrays are useful when:

- Different students have different numbers of subjects.
- Different departments have different employee counts.
- Different rows contain different numbers of values.
- Data is naturally irregular.

---

# 🧮 22. Matrix Operations Using Two-Dimensional Arrays

Now let's perform actual mathematical operations.

## 22.1 Matrix Addition

Suppose:

```text
Matrix A:

1 2
3 4

Matrix B:

5 6
7 8
```

Addition:

```text
6  8
10 12
```

### Java Program

```java
public class Main {

    public static void main(String[] args) {

        int[][] a = {

            {1, 2},

            {3, 4}

        };

        int[][] b = {

            {5, 6},

            {7, 8}

        };

        int[][] sum = new int[2][2];

        for (int i = 0; i < 2; i++) {

            for (int j = 0; j < 2; j++) {

                sum[i][j] = a[i][j] + b[i][j];

            }

        }

        System.out.println("Matrix Addition:");

        for (int i = 0; i < 2; i++) {

            for (int j = 0; j < 2; j++) {

                System.out.print(sum[i][j] + " ");

            }

            System.out.println();

        }

    }

}
```

Output:

```text
Matrix Addition:

6 8
10 12
```

### Important Rule

For matrix addition, both matrices must have the same dimensions.

## 22.2 Matrix Transpose

Transpose means converting rows into columns and columns into rows.

Original:

```text
1 2 3
4 5 6
```

Transpose:

```text
1 4
2 5
3 6
```

### Java Program

```java
public class Main {

    public static void main(String[] args) {

        int[][] matrix = {

            {1, 2, 3},

            {4, 5, 6}

        };

        int rows = matrix.length;

        int columns = matrix[0].length;

        int[][] transpose = new int[columns][rows];

        for (int i = 0; i < rows; i++) {

            for (int j = 0; j < columns; j++) {

                transpose[j][i] = matrix[i][j];

            }

        }

        for (int i = 0; i < transpose.length; i++) {

            for (int j = 0; j < transpose[i].length; j++) {

                System.out.print(transpose[i][j] + " ");

            }

            System.out.println();

        }

    }

}
```

Output:

```text
1 4
2 5
3 6
```

---

# 📦 23. Arrays of Objects

Remember our OOP chapters?

We learned classes and objects.

Now we can combine arrays with objects.

Imagine you want to store 3 student objects.

Instead of creating separate variables:

```java
Student s1;

Student s2;

Student s3;
```

You can create:

```java
Student[] students = new Student[3];
```

### Example

```java
class Student {

    String name;

    int marks;

    Student(String name, int marks) {

        this.name = name;

        this.marks = marks;

    }

}

public class Main {

    public static void main(String[] args) {

        Student[] students = new Student[3];

        students[0] = new Student("Aman", 85);

        students[1] = new Student("Rahul", 90);

        students[2] = new Student("Sneha", 95);

        for (int i = 0; i < students.length; i++) {

            System.out.println(students[i].name + " - " + students[i].marks);

        }

    }

}
```

Output:

```text
Aman - 85
Rahul - 90
Sneha - 95
```

### Very Important Concept

This statement:

```java
Student[] students = new Student[3];
```

creates an array of three references.

It does not automatically create three Student objects.

Initially:

```text
[null, null, null]
```

We create individual Student objects separately.

### Common Error

Incorrect:

```java
Student[] students = new Student[3];

System.out.println(students[0].name);
```

This causes `NullPointerException` because `students[0]` is initially null.

Correct:

```java
students[0] = new Student("Aman", 85);
```

---

# 📋 24. Copying Arrays

Suppose you have:

```java
int[] original = {10, 20, 30};
```

Now you want another array containing the same values.

There are different ways to copy arrays.

## 24.1 Assignment Is Not a Copy

```java
int[] original = {10, 20, 30};

int[] copy = original;
```

This does not create a new array.

Both variables refer to the same array object.

Example:

```java
copy[0] = 100;

System.out.println(original[0]);
```

Output:

```text
100
```

Why?

Both references point to the same array.

## 24.2 Using clone()

```java
int[] original = {10, 20, 30};

int[] copy = original.clone();

copy[0] = 100;

System.out.println(original[0]);

System.out.println(copy[0]);
```

Output:

```text
10
100
```

For a one-dimensional primitive array, `clone()` creates a separate array containing copied primitive values.

For arrays of objects or multidimensional arrays, cloning is shallow: the outer array is copied, but references to nested arrays or objects are shared.

## 24.3 Using Arrays.copyOf()

```java
import java.util.Arrays;

public class Main {

    public static void main(String[] args) {

        int[] original = {10, 20, 30};

        int[] copy = Arrays.copyOf(original, original.length);

        System.out.println(Arrays.toString(copy));

    }

}
```

Output:

```text
[10, 20, 30]
```

## 24.4 Using System.arraycopy()

Java also provides:

```java
System.arraycopy(
    original,
    0,
    copy,
    0,
    original.length
);
```

This copies elements from one array to another.

### Comparison

| Method | Description |
|---|---|
| Assignment | Copies the reference, not the array |
| clone() | Creates a shallow array copy |
| Arrays.copyOf() | Creates a new array with selected length |
| System.arraycopy() | Copies a range of elements |

---

# 🧠 25. Arrays and Memory — Engineering Perspective

Let's understand how arrays relate to memory.

Example:

```java
int[] numbers = new int[5];
```

Conceptually:

```text
Stack Frame                  Heap

numbers ───────────────────► Array Object
                              ┌────┬────┬────┬────┬────┐
                              │ 0  │ 0  │ 0  │ 0  │ 0  │
                              └────┴────┴────┴────┴────┘
```

This is a simplified conceptual representation.

### Important Concepts

- The array variable holds a reference to the array object.
- The array object stores its elements.
- An array has a fixed length.
- Array elements have a common component type.
- Arrays are objects and are created at runtime.

### Are Java Array Elements Always Contiguous in Physical Memory?

The Java language specification does not guarantee physical memory layout.

Do not assume that Java arrays behave exactly like C arrays at the implementation level.

### Why Does This Matter?

Understanding references and arrays helps when learning:

- Memory management.
- Object references.
- Garbage collection.
- Data structures.
- Performance.
- Java Virtual Machine internals.

---

# ⚡ 26. Array Time Complexity

Now think like a software engineer.

Different array operations require different amounts of work.

| Operation | Typical Time Complexity |
|---|---|
| Access by index | O(1) |
| Update by index | O(1) |
| Traverse entire array | O(n) |
| Linear search | O(n) |
| Find minimum | O(n) |
| Find maximum | O(n) |
| Reverse array | O(n) |
| Copy n elements | O(n) |

### Why Is Array Access O(1)?

Example:

```java
numbers[3]
```

Java can access the element directly using its index.

It does not need to search through all previous elements.

Therefore, indexed access has constant-time complexity under the usual array operation model.

### Important

O(1) does not mean an operation takes zero time.

It means the operation's cost does not grow proportionally with the array length.

---

# ⚠️ 27. Common Array Mistakes

Let's debug some beginner errors.

## Bug 01 — Incorrect Index

Incorrect:

```java
int[] numbers = {10, 20, 30};

System.out.println(numbers[3]);
```

Problem:

Valid indexes are 0, 1 and 2.

Correct:

```java
System.out.println(numbers[2]);
```

## Bug 02 — Using <= Instead of <

Incorrect:

```java
for (int i = 0; i <= numbers.length; i++) {

    System.out.println(numbers[i]);

}
```

When `i` becomes equal to the array length, the index becomes invalid.

Correct:

```java
for (int i = 0; i < numbers.length; i++) {

    System.out.println(numbers[i]);

}
```

## Bug 03 — Null Array Reference

```java
int[] numbers = null;

System.out.println(numbers.length);
```

This causes:

```text
NullPointerException
```

Why?

The variable does not refer to an array object.

## Bug 04 — Confusing Array Length With Last Index

For:

```java
int[] numbers = new int[5];
```

Length:

```java
numbers.length
```

is 5.

Last index:

```java
numbers.length - 1
```

is 4.

## Bug 05 — Forgetting to Create Inner Arrays

```java
int[][] matrix = new int[2][];

matrix[0][0] = 10;
```

This causes `NullPointerException`.

Why?

The outer array has two elements, but both initially contain null references.

Correct:

```java
int[][] matrix = new int[2][];

matrix[0] = new int[3];

matrix[1] = new int[3];

matrix[0][0] = 10;
```

## Bug 06 — Integer Division in Average

Incorrect:

```java
double average = sum / count;
```

If both variables are integers, integer division happens first.

Correct:

```java
double average = (double) sum / count;
```

## Bug 07 — Assuming Array Assignment Creates a Copy

Incorrect assumption:

```java
int[] copy = original;
```

This copies the reference.

Use:

```java
int[] copy = original.clone();
```

when you need a separate one-dimensional array copy.

---

# 🏢 28. Industry Reality Check — Hypothetical Production Incident

## Scenario: Student Management Application Displays Incorrect Results

Imagine your company develops a university result management system.

The application stores marks of students in arrays.

One day, the application reports an incorrect class average.

Your senior developer assigns you to investigate.

### Step 1 — Understand the Requirement

The application should:

- Store marks.
- Calculate total.
- Calculate average.
- Find maximum and minimum.
- Display valid results.

### Step 2 — Inspect the Code

```java
int[] marks = {80, 75, 90, 85, 95};

int sum = 0;

for (int i = 0; i <= marks.length; i++) {

    sum += marks[i];

}
```

### Step 3 — Identify the Root Cause

The loop uses:

```java
i <= marks.length
```

This allows `i` to become equal to the array length.

But the last valid index is:

```java
marks.length - 1
```

Therefore, the program attempts to access an invalid index.

### Step 4 — Correct the Code

```java
for (int i = 0; i < marks.length; i++) {

    sum += marks[i];

}
```

### Step 5 — Identify Another Possible Bug

Consider:

```java
double average = sum / marks.length;
```

If both operands are integers, integer division occurs first.

Correct:

```java
double average = (double) sum / marks.length;
```

### Step 6 — Test

| Test Case | Expected Result |
|---|---|
| One student | Correct single-element average |
| All equal marks | Average equals each mark |
| Different marks | Correct average |
| Empty array | Handle without division |
| Invalid marks | Reject values outside allowed range |

### Step 7 — Production Engineering Considerations

A real result-management system must also consider:

- Data validation.
- Student identity.
- Missing records.
- Database persistence.
- Large datasets.
- Concurrent updates.
- Audit history.
- Authorization.

For large or frequently changing datasets, a database or collection may be more appropriate than one fixed-size array.

### 💼 Career Connection

Array processing is fundamental to:

- Android development.
- Image processing.
- Data analysis.
- Game development.
- Operating-system utilities.
- Search and sorting algorithms.
- Scientific computing.

**Arrays are one of the foundations on which more advanced data structures and algorithms are built.**

---

# 🧪 29. Practical Internship Lab — Student Marks Analyzer

Now your senior developer gives you a proper assignment.

### Project Requirement

Build a Student Marks Analyzer.

The application should:

1. Accept the number of students.
2. Accept marks for each student.
3. Validate marks between 0 and 100.
4. Calculate total marks.
5. Calculate average.
6. Find highest marks.
7. Find lowest marks.
8. Count passed students.
9. Count failed students.
10. Display the report.

### Step 1 — Create Main.java

### Step 2 — Implement the Code

```java
import java.util.Scanner;

public class Main {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter total students: ");

        int totalStudents = sc.nextInt();

        if (totalStudents <= 0) {

            System.out.println("Invalid student count.");

            sc.close();

            return;

        }

        int[] marks = new int[totalStudents];

        int sum = 0;

        int passed = 0;

        int failed = 0;

        for (int i = 0; i < marks.length; i++) {

            System.out.print("Enter marks for student " + (i + 1) + ": ");

            int value = sc.nextInt();

            if (value < 0 || value > 100) {

                System.out.println("Invalid marks. Enter again.");

                i--;

                continue;

            }

            marks[i] = value;

            sum += marks[i];

            if (marks[i] >= 40) {

                passed++;

            } else {

                failed++;

            }

        }

        int maximum = marks[0];

        int minimum = marks[0];

        for (int i = 1; i < marks.length; i++) {

            if (marks[i] > maximum) {

                maximum = marks[i];

            }

            if (marks[i] < minimum) {

                minimum = marks[i];

            }

        }

        double average = (double) sum / totalStudents;

        System.out.println("\n===== STUDENT REPORT =====");

        System.out.println("Total Students: " + totalStudents);

        System.out.println("Total Marks: " + sum);

        System.out.println("Average Marks: " + average);

        System.out.println("Highest Marks: " + maximum);

        System.out.println("Lowest Marks: " + minimum);

        System.out.println("Passed Students: " + passed);

        System.out.println("Failed Students: " + failed);

        sc.close();

    }

}
```

### Step 3 — Sample Input

```text
Enter total students: 5

Enter marks for student 1: 80
Enter marks for student 2: 75
Enter marks for student 3: 90
Enter marks for student 4: 35
Enter marks for student 5: 95
```

### Step 4 — Expected Output

```text
===== STUDENT REPORT =====

Total Students: 5
Total Marks: 375
Average Marks: 75.0
Highest Marks: 95
Lowest Marks: 35
Passed Students: 4
Failed Students: 1
```

### Step 5 — Engineering Review

Ask yourself:

- Why did we use an array?
- Why is the array length fixed?
- Why did we use two loops?
- Why did we initialize maximum and minimum using `marks[0]`?
- Why did we use `double` for average?
- Why do we validate marks?
- What happens when the student count is zero?

### Step 6 — Complexity Analysis

Let `n` represent the number of students.

Input loop:

```text
O(n)
```

Maximum and minimum calculation:

```text
O(n)
```

Total time complexity:

```text
O(n)
```

Auxiliary space complexity, excluding the input array:

```text
O(1)
```

The array itself requires:

```text
O(n)
```

space.

---

# 🧰 30. Professional Coding Practices

### Rule 01 — Use Meaningful Names

Bad:

```java
int[] a = {10, 20, 30};
```

Better:

```java
int[] studentMarks = {10, 20, 30};
```

### Rule 02 — Use Array Length

Avoid hardcoding the number of elements.

Bad:

```java
for (int i = 0; i < 5; i++) {
```

Better:

```java
for (int i = 0; i < numbers.length; i++) {
```

### Rule 03 — Validate Input

Do not assume users will always enter valid values.

### Rule 04 — Avoid Unnecessary Array Copies

Copy arrays when you need independent storage, not merely because you can.

### Rule 05 — Prefer Appropriate Data Structures

Arrays have fixed lengths.

If the number of elements must grow or shrink frequently, consider using collections such as `ArrayList`.

### Rule 06 — Separate Responsibilities

Use methods for:

- Calculating average.
- Finding maximum.
- Finding minimum.
- Searching.
- Displaying results.

This makes your application easier to maintain and test.

---

# 🎓 31. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define an array in Java.
2. What is array indexing?
3. Why does array indexing start from zero?
4. What is the default value of an integer array?
5. What is the length property?
6. Define array traversal.
7. What is a two-dimensional array?
8. Define multidimensional array.
9. What is a jagged array?
10. What is ArrayIndexOutOfBoundsException?
11. What is an array of objects?
12. What is linear search?
13. What is array copying?

## Important 5-Mark Questions

1. Explain array declaration and initialization.
2. Explain array traversal with an example.
3. Explain one-dimensional arrays.
4. Explain two-dimensional arrays with a program.
5. Explain jagged arrays.
6. Explain arrays of objects.
7. Explain linear search.
8. Write a program to find the maximum and minimum array elements.
9. Explain array copying methods.
10. Explain the difference between traditional and enhanced for loops.

## Important 10-Mark Questions

1. Explain arrays in Java with declaration, initialization and examples.
2. Explain one-dimensional and multidimensional arrays.
3. Explain two-dimensional arrays with suitable programs.
4. Write a Java program to calculate the sum and average of array elements.
5. Write a Java program to find the largest and smallest elements in an array.
6. Explain jagged arrays with a suitable example.
7. Write a Java program to perform matrix addition.
8. Write a Java program to transpose a matrix.
9. Explain linear search using arrays.
10. Explain array traversal and different array-processing operations.

### AKTU Answer-Writing Strategy

For a 10-mark array question:

1. Introduction.
2. Definition.
3. Syntax.
4. Diagram.
5. Explanation.
6. Java program.
7. Dry run.
8. Output.
9. Applications.
10. Complexity, where relevant.

For multidimensional arrays, clearly explain row and column indexing.

For programming questions, include correct array bounds.

---

# 🧩 32. Internship Assignments

Your senior developer has assigned three tasks.

Don't immediately search for solutions.

First understand the problem and design the algorithm.

## 🟢 Assignment 01 — Beginner

### Task: Array Statistics Calculator

Create a Java program that:

1. Accepts 10 integers.
2. Displays all elements.
3. Calculates sum.
4. Calculates average.
5. Finds maximum.
6. Finds minimum.
7. Counts even numbers.
8. Counts odd numbers.

Requirements:

- Use arrays.
- Use loops.
- Use conditional statements.
- Handle negative numbers.

Skills tested:

- Array traversal.
- Accumulation.
- Searching for minimum and maximum.
- Conditional logic.

## 🟡 Assignment 02 — Intermediate

### Task: Matrix Calculator

Build a program that performs:

1. Matrix addition.
2. Matrix subtraction.
3. Matrix transpose.
4. Matrix row sums.
5. Matrix column sums.

Requirements:

- Use two-dimensional arrays.
- Use nested loops.
- Validate matrix dimensions.
- Display results in matrix format.

Skills tested:

- Matrix representation.
- Nested loops.
- Index manipulation.
- Arithmetic operations.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Student Performance Management System

Build an application that:

1. Accepts multiple students.
2. Stores their names.
3. Stores marks for five subjects.
4. Calculates total marks.
5. Calculates percentage.
6. Determines pass or fail.
7. Assigns grades.
8. Finds the class topper.
9. Finds the class average.
10. Displays all student reports.

Requirements:

- Use arrays of objects.
- Use methods for calculations.
- Use one-dimensional and two-dimensional arrays where appropriate.
- Validate every subject's marks.
- Handle invalid input.
- Test boundary conditions.

Skills tested:

- Arrays.
- OOP.
- Methods.
- Nested loops.
- Data processing.
- Program architecture.
- Testing.

---

# 🧠 33. Final Knowledge Check

Answer without looking at the notes.

1. What is an array?
2. Why do we use arrays?
3. Explain zero-based indexing.
4. What is the difference between array declaration and creation?
5. What is the default value of an integer array?
6. What is the length property?
7. Explain array traversal.
8. Differentiate between for and enhanced for loops.
9. How do you find the maximum element?
10. Explain linear search.
11. What is a two-dimensional array?
12. What does `matrix.length` return?
13. What does `matrix[i].length` return?
14. What is a jagged array?
15. What is an array of objects?
16. Why does array assignment not create a copy?
17. Differentiate between shallow and deep copying.
18. What is ArrayIndexOutOfBoundsException?
19. What is the time complexity of linear search?
20. What is the time complexity of accessing an array element by index?

---

# 🏁 34. Internship Day 10 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Array concept | Understand fixed-size data storage |
| Declaration | Declare arrays |
| Initialization | Create and initialize arrays |
| Indexing | Access elements correctly |
| Updating | Modify array elements |
| Length | Determine array size |
| Traversal | Visit all elements |
| Enhanced for | Process elements simply |
| Input | Accept array values |
| Sum and Average | Process numerical data |
| Minimum and Maximum | Find extreme values |
| Linear Search | Search array elements |
| Reversal | Reverse arrays |
| 2D Arrays | Represent matrices |
| 3D Arrays | Represent multidimensional data |
| Jagged Arrays | Handle unequal row lengths |
| Object Arrays | Store object references |
| Array Copying | Understand reference vs copy |
| Complexity | Analyze basic array operations |
| Debugging | Identify array errors |
| Testing | Verify boundary cases |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned how to store and process multiple values using arrays.

You now understand:

- One-dimensional arrays.
- Array declaration and initialization.
- Indexing.
- Traversal.
- Array processing.
- Sum and average.
- Maximum and minimum.
- Linear search.
- Array reversal.
- Two-dimensional arrays.
- Three-dimensional arrays.
- Jagged arrays.
- Arrays of objects.
- Array copying.
- Basic complexity analysis.

### 🏅 Remember This!

A beginner stores every value in a separate variable.

A programmer organizes related values using arrays.

An engineer chooses the right data structure, understands its limitations and designs efficient operations around it.

**Arrays are one of the fundamental building blocks of programming and will become extremely important when you start Data Structures and Algorithms.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 11 — Strings, StringBuilder & StringBuffer

Imagine your application needs to store:

```text
Hello Java Developer!
```

Can you use an integer array?

Technically, you can store character codes, but Java gives us a much better solution.

Meet: **String!** 💬

In the next chapter, we will learn:

- What Strings are.
- String declaration and initialization.
- String immutability.
- String pool.
- String comparison.
- `==` vs `.equals()`.
- Important String methods.
- String concatenation.
- StringBuilder.
- StringBuffer.
- Mutable vs immutable objects.
- Practical text-processing application.

And yes, we will investigate why changing a String sometimes creates a completely new object! 😂

**See you in Internship Day 11!** ☕💻
