# 🐍 Chapter 24 — Comprehensions & Advanced Data Processing

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 24 of 42  
> **Level:** Intermediate  
> **Focus:** List Comprehensions, Conditional Comprehensions, Nested Comprehensions, Dictionary Comprehensions, Set Comprehensions, Generator Expressions & Data Transformation

---

# 🎬 1. Welcome to the Python Engineering Meeting!

AREYYY TEAMMMMM! 😂🔥

Imagine karo tumhare paas 10,000 student records hain.

Tumhe:

- Sirf passed students filter karne hain.
- Unke marks calculate karne hain.
- Names uppercase mein convert karne hain.
- Unique departments identify karne hain.
- Department-wise student counts generate karne hain.

Ab kya har operation ke liye alag-alag 20-line loops likhoge? 😭

Likho, koi problem nahi. Python allow karta hai.

Lekin Python humein ek powerful technique deta hai:

# COMPREHENSIONS! 🚀

Comprehensions help us create new collections from existing iterables using concise expressions.

Aaj hum seekhenge ki Python mein data ko filter, transform aur organise efficiently kaise karte hain.

---

# 🎯 2. Learning Objectives

Chapter complete karne ke baad tum:

- List comprehensions likh paoge.
- Conditional filtering implement kar paoge.
- Nested comprehensions understand karoge.
- Dictionary comprehensions implement karoge.
- Set comprehensions use kar paoge.
- Generator expressions understand karoge.
- `map()` aur `filter()` ke saath comparisons karoge.
- Data transformation pipelines design kar paoge.
- Time and space complexity analyse kar paoge.
- Comprehensions ko practical engineering problems mein use kar paoge.

---

# 🧠 3. First Understand: What Is a Comprehension?

Let's start with a basic problem.

Suppose:

```python
numbers = [1, 2, 3, 4, 5]
```

Tumhe har number ka square calculate karke new list create karni hai.

## 3.1 Traditional Approach

```python
numbers = [1, 2, 3, 4, 5]

squares = []

for number in numbers:

    squares.append(number ** 2)

print(squares)
```

Output:

```text
[1, 4, 9, 16, 25]
```

Perfectly valid code! 👍

Lekin Python mein same operation shorter way mein likh sakte hain.

## 3.2 List Comprehension Approach

```python
numbers = [1, 2, 3, 4, 5]

squares = [number ** 2 for number in numbers]

print(squares)
```

Output:

```text
[1, 4, 9, 16, 25]
```

BHAIIII! 😂🔥

Same result, more concise syntax!

## 3.3 Definition

**List comprehension is a concise way to create a new list by applying an expression to items from an iterable, optionally filtering those items using a condition.**

General syntax:

```python
new_list = [expression for item in iterable]
```

Let's break it down:

| Component | Meaning |
|---|---|
| `expression` | Value to place in the new list |
| `item` | Current element |
| `iterable` | Source collection |
| `for` | Iteration mechanism |

Execution flow:

```text
       Source Iterable
              |
              v
        Read an item
              |
              v
       Apply expression
              |
              v
        Add to new list
              |
              v
          Next item
```

---

# ⚡ 4. Basic List Comprehensions

Let's practise different transformations.

## Example 1 — Squares

```python
numbers = [1, 2, 3, 4, 5]

squares = [x ** 2 for x in numbers]

print(squares)
```

Output:

```text
[1, 4, 9, 16, 25]
```

## Example 2 — Cubes

```python
numbers = [1, 2, 3, 4]

cubes = [x ** 3 for x in numbers]

print(cubes)
```

Output:

```text
[1, 8, 27, 64]
```

## Example 3 — Convert Names to Uppercase

```python
names = ["aman", "rahul", "sneha"]

uppercase_names = [name.upper() for name in names]

print(uppercase_names)
```

Output:

```text
['AMAN', 'RAHUL', 'SNEHA']
```

## Example 4 — Calculate String Lengths

```python
words = ["Python", "Java", "C++"]

lengths = [len(word) for word in words]

print(lengths)
```

Output:

```text
[6, 4, 3]
```

## Example 5 — Convert Temperatures

```python
celsius = [0, 10, 20, 30]

fahrenheit = [
    (temp * 9 / 5) + 32
    for temp in celsius
]

print(fahrenheit)
```

Output:

```text
[32.0, 50.0, 68.0, 86.0]
```

### 🧠 Engineering Insight

Comprehensions are useful for:

- Data transformation.
- Cleaning input data.
- Formatting records.
- Extracting information.
- Preparing datasets.
- Processing API responses.

---

# 🎯 5. Conditional List Comprehensions

Ab maan lo humein sirf even numbers chahiye.

Original list:

```python
numbers = [1, 2, 3, 4, 5, 6, 7, 8]
```

Expected result:

```text
[2, 4, 6, 8]
```

Traditional approach:

```python
even_numbers = []

for number in numbers:

    if number % 2 == 0:

        even_numbers.append(number)
```

Comprehension approach:

```python
even_numbers = [
    number
    for number in numbers
    if number % 2 == 0
]
```

Output:

```text
[2, 4, 6, 8]
```

## 5.1 Syntax

```python
new_list = [
    expression
    for item in iterable
    if condition
]
```

Important:

`if condition` decides whether an item should be included.

## Example 1 — Odd Numbers

```python
numbers = [1, 2, 3, 4, 5, 6]

odd_numbers = [
    x for x in numbers
    if x % 2 != 0
]

print(odd_numbers)
```

Output:

```text
[1, 3, 5]
```

## Example 2 — Passed Students

```python
marks = [35, 78, 90, 22, 65, 30]

passed = [
    mark for mark in marks
    if mark >= 40
]

print(passed)
```

Output:

```text
[78, 90, 65]
```

## Example 3 — Filter Long Words

```python
words = ["AI", "Python", "Computer", "OS", "Engineering"]

long_words = [
    word for word in words
    if len(word) > 5
]

print(long_words)
```

Output:

```text
['Python', 'Computer', 'Engineering']
```

---

# 🔀 6. Conditional Expressions Inside Comprehensions

Ek aur interesting situation!

Suppose humein numbers ko positive ya negative classify karna hai.

```python
numbers = [-5, 10, -2, 8, 0]
```

Expected output:

```text
['Negative', 'Positive', 'Negative', 'Positive', 'Zero']
```

Use conditional expression:

```python
labels = [
    "Positive" if x > 0
    else "Negative" if x < 0
    else "Zero"
    for x in numbers
]

print(labels)
```

Output:

```text
['Negative', 'Positive', 'Negative', 'Positive', 'Zero']
```

## 6.1 Understand the Difference

These two structures look similar but work differently.

### Filtering Condition

```python
[x for x in numbers if x > 0]
```

It decides whether an element should be included.

### Conditional Expression

```python
["Positive" if x > 0 else "Non-positive" for x in numbers]
```

It decides what value should be generated for each element.

### Director's Warning 😂

"Team, agar `if` aur `if-else` ka difference nahi samjha, toh production code mein filter ki jagah transformation kar doge! Meeting mein chai milegi, promotion nahi!" ☕🤣

---

# 🪆 7. Nested List Comprehensions

Now let's go one level deeper!

Suppose:

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]
```

Tumhe matrix ke saare elements ek single list mein chahiye.

Expected:

```text
[1, 2, 3, 4, 5, 6, 7, 8, 9]
```

Traditional approach:

```python
flat = []

for row in matrix:

    for value in row:

        flat.append(value)

print(flat)
```

Comprehension:

```python
flat = [
    value
    for row in matrix
    for value in row
]

print(flat)
```

Output:

```text
[1, 2, 3, 4, 5, 6, 7, 8, 9]
```

## 7.1 Nested Comprehension Structure

```python
[
    expression
    for outer_item in outer_iterable
    for inner_item in inner_iterable
]
```

Execution order traditional nested loops jaisa hi hota hai.

Outer loop pehle execute hota hai.

Inner loop uske andar execute hota hai.

## Example 2 — Matrix Elements Greater Than 5

```python
matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
]

result = [
    value
    for row in matrix
    for value in row
    if value > 5
]

print(result)
```

Output:

```text
[6, 7, 8, 9]
```

## Example 3 — Generate Coordinate Pairs

```python
coordinates = [
    (x, y)
    for x in range(3)
    for y in range(2)
]

print(coordinates)
```

Output:

```text
[(0, 0), (0, 1),
 (1, 0), (1, 1),
 (2, 0), (2, 1)]
```

### Engineering Application

Nested comprehensions useful hain:

- Matrix processing.
- Coordinate generation.
- Flattening nested data.
- Processing grouped records.
- Creating combinations.

### Important Warning ⚠️

Nested comprehensions readability reduce kar sakti hain.

Agar logic complicated ho, normal loops use karo.

Code short hona aur code understandable hona same baat nahi hai!

---

# 📚 8. Dictionary Comprehensions

Ab lists ke baad dictionaries ki baari!

Suppose:

```python
numbers = [1, 2, 3, 4]
```

Humein dictionary chahiye:

```python
{
    1: 1,
    2: 4,
    3: 9,
    4: 16
}
```

Traditional approach:

```python
squares = {}

for number in numbers:

    squares[number] = number ** 2

print(squares)
```

Dictionary comprehension:

```python
squares = {
    number: number ** 2
    for number in numbers
}

print(squares)
```

Output:

```text
{1: 1, 2: 4, 3: 9, 4: 16}
```

## 8.1 Syntax

```python
new_dictionary = {
    key_expression: value_expression
    for item in iterable
}
```

## Example 1 — Number and Cube Mapping

```python
numbers = [1, 2, 3, 4]

cubes = {
    x: x ** 3
    for x in numbers
}

print(cubes)
```

Output:

```text
{1: 1, 2: 8, 3: 27, 4: 64}
```

## Example 2 — Student Marks

```python
students = ["Aman", "Rahul", "Sneha"]

marks = [85, 78, 92]

student_marks = {
    name: score
    for name, score in zip(students, marks)
}

print(student_marks)
```

Output:

```text
{'Aman': 85, 'Rahul': 78, 'Sneha': 92}
```

## Example 3 — Conditional Dictionary Comprehension

```python
marks = {
    "Aman": 85,
    "Rahul": 32,
    "Sneha": 92,
    "Riya": 28
}

passed_students = {
    name: score
    for name, score in marks.items()
    if score >= 40
}

print(passed_students)
```

Output:

```text
{'Aman': 85, 'Sneha': 92}
```

### Industry Applications

- Transform API responses.
- Create lookup tables.
- Convert records into indexed mappings.
- Filter configuration values.
- Build aggregated data structures.

---

# 🧮 9. Set Comprehensions

Ab unique values ki baat karte hain!

Suppose:

```python
numbers = [1, 2, 2, 3, 3, 4, 4, 5]
```

Humein unique squares chahiye.

Set comprehension:

```python
squares = {
    x ** 2
    for x in numbers
}

print(squares)
```

Output:

```text
{1, 4, 9, 16, 25}
```

Notice:

Duplicate values automatically remove ho gaye.

## 9.1 Syntax

```python
new_set = {
    expression
    for item in iterable
}
```

## Example 1 — Unique Word Lengths

```python
words = ["cat", "dog", "apple", "banana"]

lengths = {
    len(word)
    for word in words
}

print(lengths)
```

Output:

```text
{3, 5, 6}
```

## Example 2 — Unique Even Numbers

```python
numbers = [1, 2, 2, 3, 4, 4, 5, 6]

even_numbers = {
    x for x in numbers
    if x % 2 == 0
}

print(even_numbers)
```

Output:

```text
{2, 4, 6}
```

### Important

Sets do not guarantee insertion-order iteration.

Isliye output ka displayed order different ho sakta hai.

---

# 🔄 10. Generator Expressions

Ab aata hai memory-efficient processing ka interesting concept! 😎

Suppose tumhare paas 10 million numbers hain.

Tumhe unka square calculate karna hai.

List comprehension:

```python
squares = [x ** 2 for x in range(10_000_000)]
```

Problem?

A complete list memory mein create ho jayegi.

Agar tumhe saare results ek saath store karne ki zaroorat nahi hai, toh generator expression useful ho sakta hai.

## 10.1 Definition

**A generator expression creates a generator object that produces values lazily, one at a time, as they are requested.**

Syntax:

```python
generator = (
    expression
    for item in iterable
)
```

Notice:

List comprehension uses square brackets.

Generator expression uses parentheses.

## 10.2 Example

```python
squares = (
    x ** 2
    for x in range(5)
)

print(squares)
```

Output:

```text
<generator object ...>
```

It does not immediately display all calculated values.

To retrieve values:

```python
print(list(squares))
```

Output:

```text
[0, 1, 4, 9, 16]
```

## 10.3 Lazy Evaluation

Generator values are produced when requested.

Example:

```python
squares = (
    x ** 2
    for x in range(5)
)

print(next(squares))

print(next(squares))

print(next(squares))
```

Output:

```text
0
1
4
```

Each `next()` requests another value.

## 10.4 Generator in a Loop

```python
squares = (
    x ** 2
    for x in range(5)
)

for value in squares:

    print(value)
```

Output:

```text
0
1
4
9
16
```

## 10.5 Generator Expression with sum()

This is particularly useful:

```python
total = sum(
    x ** 2
    for x in range(100)
)

print(total)
```

The generator supplies values to `sum()` one at a time.

A separate list of all squares is not created.

### Memory Comparison

| List Comprehension | Generator Expression |
|---|---|
| Creates a list | Creates a generator |
| Stores generated elements | Produces elements on demand |
| Useful when results need reuse | Useful for one-pass processing |
| Usually uses more memory for large results | Usually uses less memory |

### Important Technical Note

Generators are generally single-pass iterators.

Once exhausted, they do not automatically restart.

---

# ⚔️ 11. List Comprehension vs map() vs filter()

Python provides other data-processing tools too.

Let's compare them.

## 11.1 Using map()

`map()` applies a function to each item of an iterable.

```python
numbers = [1, 2, 3, 4]

squares = list(
    map(lambda x: x ** 2, numbers)
)

print(squares)
```

Output:

```text
[1, 4, 9, 16]
```

Equivalent comprehension:

```python
squares = [
    x ** 2
    for x in numbers
]
```

## 11.2 Using filter()

`filter()` selects elements for which a function returns a truthy result.

```python
numbers = [1, 2, 3, 4, 5, 6]

even_numbers = list(
    filter(lambda x: x % 2 == 0, numbers)
)

print(even_numbers)
```

Output:

```text
[2, 4, 6]
```

Equivalent comprehension:

```python
even_numbers = [
    x for x in numbers
    if x % 2 == 0
]
```

## 11.3 Comparison Table

| Feature | Comprehension | map() | filter() |
|---|---|---|---|
| Transformation | Yes | Yes | Not its primary purpose |
| Filtering | Yes | No | Yes |
| Output | Collection | Iterator | Iterator |
| Readability | Often concise | Good with named functions | Good with named predicates |
| Lazy evaluation | Generator expression | Yes | Yes |

### Engineering Recommendation

Use whichever makes the intent clearest.

Comprehensions are excellent for straightforward transformations and filtering.

Named functions with `map()` or `filter()` may be clearer when reusable transformation or predicate functions already exist.

---

# 🔬 12. Data Processing Pipeline

Ab real-world data processing ka ek simple workflow design karte hain.

Suppose API se user records aaye:

```python
users = [
    {"name": "Aman", "age": 21, "active": True},
    {"name": "Rahul", "age": 17, "active": False},
    {"name": "Sneha", "age": 22, "active": True},
    {"name": "Riya", "age": 19, "active": True}
]
```

Requirements:

1. Active users filter karo.
2. Unke names uppercase karo.
3. Unki ages extract karo.

## Step 1 — Filter Active Users

```python
active_users = [
    user
    for user in users
    if user["active"]
]
```

## Step 2 — Extract Names

```python
names = [
    user["name"].upper()
    for user in active_users
]
```

## Step 3 — Extract Ages

```python
ages = [
    user["age"]
    for user in active_users
]
```

Output:

```text
['AMAN', 'SNEHA', 'RIYA']

[21, 22, 19]
```

### Combine the Operations

```python
active_names = [
    user["name"].upper()
    for user in users
    if user["active"]
]

print(active_names)
```

Output:

```text
['AMAN', 'SNEHA', 'RIYA']
```

### Why Is This Useful?

This pattern appears in:

- API response processing.
- ETL pipelines.
- Analytics.
- Data cleaning.
- Backend services.
- Report generation.

ETL means:

- Extract.
- Transform.
- Load.

Comprehensions can help with transformation and filtering stages.

---

# 🏢 13. Industry Reality Check — Student Analytics System

Now imagine ek hypothetical university analytics application build ho rahi hai. 🎓

System receives student records:

```python
students = [
    {"name": "Aman", "marks": 85, "department": "CSE"},
    {"name": "Rahul", "marks": 32, "department": "ECE"},
    {"name": "Sneha", "marks": 92, "department": "CSE"},
    {"name": "Riya", "marks": 67, "department": "IT"},
    {"name": "Karan", "marks": 28, "department": "ECE"}
]
```

Requirements:

- Passed students identify karo.
- Failed students identify karo.
- Student names uppercase karo.
- Department-wise unique values extract karo.
- Passed students ka name-to-marks mapping create karo.
- Average marks calculate karo.

## Step 1 — Passed Students

```python
passed = [
    student
    for student in students
    if student["marks"] >= 40
]
```

## Step 2 — Failed Students

```python
failed = [
    student
    for student in students
    if student["marks"] < 40
]
```

## Step 3 — Uppercase Names

```python
names = [
    student["name"].upper()
    for student in students
]
```

## Step 4 — Unique Departments

```python
departments = {
    student["department"]
    for student in students
}
```

## Step 5 — Passed Student Mapping

```python
passed_marks = {
    student["name"]: student["marks"]
    for student in students
    if student["marks"] >= 40
}
```

## Step 6 — Average Marks

```python
average = (
    sum(student["marks"] for student in students)
    / len(students)
)

print(average)
```

Output:

```text
60.8
```

## Engineering Analysis

| Requirement | Python Feature |
|---|---|
| Filter passed students | Conditional list comprehension |
| Filter failed students | Conditional list comprehension |
| Transform names | List comprehension |
| Unique departments | Set comprehension |
| Create name-to-marks mapping | Dictionary comprehension |
| Calculate average | Generator expression with `sum()` |

### Root-Cause Analysis Scenario

Suppose analytics output mein duplicate departments dikh rahe hain.

Possible root cause:

The implementation used a list rather than a set for unique department extraction.

Solution:

Use set comprehension.

### Testing Strategy

Test:

1. Empty student records.
2. Missing marks.
3. Invalid marks.
4. Duplicate names.
5. Boundary marks such as 39 and 40.
6. Empty department values.
7. Large datasets.

### Production Reality

This is an educational simulation.

A real analytics service should validate incoming records, define missing-value policies, handle duplicate identities, consider database-side aggregation where appropriate and avoid loading unnecessarily large datasets into memory.

---

# 📈 14. Time and Space Complexity

Now let's connect comprehensions with DSA! 🧠🔥

Suppose:

```python
numbers = [1, 2, 3, 4, 5]
```

And:

```python
squares = [x ** 2 for x in numbers]
```

If there are `n` elements:

- Each element is processed once.
- The output contains `n` elements.

Therefore:

| Metric | Complexity |
|---|---|
| Time | O(n) |
| Additional output space | O(n) |

## 14.1 Filtering

```python
even = [
    x for x in numbers
    if x % 2 == 0
]
```

Time complexity:

O(n)

Output space:

O(k), where `k` is the number of selected elements.

## 14.2 Nested Comprehensions

```python
pairs = [
    (x, y)
    for x in range(n)
    for y in range(m)
]
```

Time complexity:

O(n × m)

Output space:

O(n × m)

## 14.3 Generator Expressions

```python
squares = (
    x ** 2
    for x in range(n)
)
```

Generator object itself uses small fixed overhead, excluding the source iterable and generated values currently in use.

It does not materialise all `n` results.

Time to consume all generated values:

O(n)

### Important

A generator is not automatically faster.

It is particularly useful when lazy evaluation and lower materialisation costs matter.

---

# ⚠️ 15. Common Mistakes and Debugging

## Mistake 1 — Confusing Filtering and Transformation

Filtering:

```python
[x for x in numbers if x > 5]
```

Transformation:

```python
[x * 2 for x in numbers]
```

## Mistake 2 — Using Parentheses When You Need a List

```python
result = (x * 2 for x in numbers)
```

This creates a generator, not a list.

## Mistake 3 — Forgetting Set Uniqueness

Set comprehensions automatically discard duplicate values.

## Mistake 4 — Dictionary Key Collisions

If multiple generated entries have the same key, later values overwrite earlier values.

## Mistake 5 — Overcomplicated Nested Comprehensions

If comprehension becomes difficult to read, use normal loops or helper functions.

## Mistake 6 — Consuming a Generator Twice

```python
numbers = (x for x in range(5))

print(list(numbers))

print(list(numbers))
```

The second output is:

```text
[]
```

The generator is already exhausted.

## Mistake 7 — Assuming Generator Expressions Always Save All Memory

They avoid storing generated output as a complete collection, but the source iterable may itself consume memory.

## Mistake 8 — Ignoring Invalid Input

This can fail:

```python
ages = [
    user["age"]
    for user in users
]
```

If some records do not contain `"age"`, a `KeyError` occurs.

Production code should validate records or define explicit missing-data handling.

---

# 🎓 16. AKTU Examination Preparation

## Important Short Answer Questions

1. Define list comprehension.
2. Write the syntax of list comprehension.
3. What is conditional list comprehension?
4. What is nested list comprehension?
5. Define dictionary comprehension.
6. Define set comprehension.
7. What is a generator expression?
8. Define lazy evaluation.
9. Differentiate list comprehension and generator expression.
10. What is the purpose of `map()`?
11. What is the purpose of `filter()`?
12. What is a data processing pipeline?
13. Explain the use of `zip()`.
14. Explain time complexity of list comprehension.

## Important Long Answer Questions

1. Explain list comprehension with suitable examples.
2. Explain conditional list comprehension.
3. Explain nested list comprehension.
4. Explain dictionary comprehension with a program.
5. Explain set comprehension with an example.
6. Explain generator expressions and lazy evaluation.
7. Differentiate list comprehension and generator expression.
8. Compare comprehension, `map()` and `filter()`.
9. Explain data transformation using comprehensions.
10. Analyse time and space complexity of comprehensions.

## Important Programming Questions

1. Generate squares using list comprehension.
2. Filter even and odd numbers.
3. Generate cubes using dictionary comprehension.
4. Extract unique word lengths using set comprehension.
5. Flatten a two-dimensional list.
6. Generate coordinate pairs using nested comprehension.
7. Filter passed students.
8. Generate a name-to-marks dictionary.
9. Calculate a sum using a generator expression.
10. Build a student analytics system.

---

# 🎤 17. Interview Preparation

### Q1. What is list comprehension?

A concise way to create lists by transforming and optionally filtering elements from an iterable.

### Q2. What is the general syntax?

```python
[expression for item in iterable if condition]
```

### Q3. What is dictionary comprehension?

A concise way to create dictionaries using key-value expressions and iteration.

### Q4. What is set comprehension?

A concise way to create sets using an iterable and expression.

### Q5. What is a generator expression?

An expression that creates a generator producing values lazily.

### Q6. What is lazy evaluation?

Values are calculated when requested instead of all being calculated and stored immediately.

### Q7. What is the difference between a list and a generator?

A list stores its elements, while a generator produces elements on demand.

### Q8. Can comprehensions be nested?

Yes. Multiple `for` clauses can be used to process nested iterables.

### Q9. What happens if dictionary comprehension generates duplicate keys?

Later values overwrite earlier values for the same key.

### Q10. When should you avoid comprehensions?

When the logic becomes complicated enough that normal loops would be clearer.

---

# 🧩 18. Knowledge Check — MCQs

**Q1. Which brackets are used for list comprehension?**

A. `{}`  
B. `[]`  
C. `()`  
D. `<>`

**Q2. Which comprehension creates a dictionary?**

A. List comprehension  
B. Set comprehension  
C. Dictionary comprehension  
D. Generator expression

**Q3. Which comprehension automatically removes duplicate values?**

A. List  
B. Set  
C. Dictionary  
D. None

**Q4. Which syntax creates a generator expression?**

A. `[]`  
B. `{}`  
C. `()`  
D. `<>`

**Q5. Which built-in function applies a function to iterable elements?**

A. `map()`  
B. `input()`  
C. `print()`  
D. `open()`

**Q6. Which function filters elements based on a predicate?**

A. `map()`  
B. `filter()`  
C. `len()`  
D. `sum()`

**Q7. What is lazy evaluation?**

A. Immediate calculation of all values  
B. Calculation when values are requested  
C. Deleting values  
D. Sorting values

**Q8. What is the time complexity of a simple comprehension processing n elements with constant-time work per element?**

A. O(1)  
B. O(log n)  
C. O(n)  
D. O(n²)

**Q9. What happens when a generator is exhausted?**

A. It automatically restarts  
B. It produces no more values  
C. It becomes a list  
D. It deletes the source iterable

**Q10. What happens when duplicate keys are generated in a dictionary comprehension?**

A. Python always raises an error  
B. The dictionary stores duplicate keys  
C. Later values overwrite earlier values  
D. All entries disappear

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | C |
| Q3 | B |
| Q4 | C |
| Q5 | A |
| Q6 | B |
| Q7 | B |
| Q8 | C |
| Q9 | B |
| Q10 | C |

---

# 🚀 19. Engineering Challenges

Ab asli practice shuru! 😂💻

## Challenge 1 — Marks Processor

Given a list of marks:

- Extract passed marks.
- Extract failed marks.
- Generate percentage labels.
- Calculate average.

Use comprehensions and generator expressions.

## Challenge 2 — Text Analytics

Given a paragraph:

- Extract words.
- Convert them to lowercase.
- Remove empty tokens.
- Generate unique words.
- Calculate word lengths.

## Challenge 3 — Matrix Processor

Given a matrix:

- Flatten the matrix.
- Extract even elements.
- Calculate row sums.
- Generate coordinate pairs.

## Challenge 4 — API Response Transformer

Given a list of user dictionaries:

- Extract active users.
- Generate uppercase names.
- Build an ID-to-name dictionary.
- Extract unique departments.

## Challenge 5 — Log Processor

Given sample log records:

- Filter error entries.
- Extract timestamps.
- Generate unique error categories.
- Count error occurrences.

## Challenge 6 — Large Data Generator

Create a generator expression that produces squares for a large range.

Consume it using:

- `sum()`
- `max()`
- A `for` loop

Observe the difference between materialising a list and lazy processing.

## Challenge 7 — Companion OS Data Pipeline

Create a simulated collection of device records:

```python
devices = [
    {"name": "Phone A", "battery": 85, "online": True},
    {"name": "Laptop B", "battery": 40, "online": False},
    {"name": "Tablet C", "battery": 95, "online": True}
]
```

Requirements:

1. Filter online devices.
2. Extract device names.
3. Identify low-battery devices.
4. Build a device-to-battery mapping.
5. Calculate average battery percentage.

Document your approach and test edge cases.

---

# 🏁 20. Chapter Mastery Checklist

- [ ] I understand list comprehensions.
- [ ] I can transform collections using comprehensions.
- [ ] I can filter elements using conditions.
- [ ] I understand conditional expressions.
- [ ] I can write nested comprehensions.
- [ ] I can flatten nested lists.
- [ ] I can create dictionaries using comprehensions.
- [ ] I can create sets using comprehensions.
- [ ] I understand generator expressions.
- [ ] I understand lazy evaluation.
- [ ] I can use `map()`.
- [ ] I can use `filter()`.
- [ ] I understand `zip()`.
- [ ] I can design data transformation pipelines.
- [ ] I understand time and space complexity.
- [ ] I can decide when to use loops instead of comprehensions.

---

# 🔗 21. References & Further Learning

1. [Python Official Documentation — Data Structures](https://docs.python.org/3/tutorial/datastructures.html)
2. [Python Official Documentation — List Comprehensions](https://docs.python.org/3/tutorial/datastructures.html#list-comprehensions)
3. [Python Official Documentation — Generator Expressions](https://docs.python.org/3/reference/expressions.html#generator-expressions)
4. [Python Official Documentation — Built-in Functions](https://docs.python.org/3/library/functions.html)
5. [Python Official Documentation — Iterators](https://docs.python.org/3/library/stdtypes.html#iterator-types)

---

# 🎉 CHAPTER 24 COMPLETE!

AREYYYY BHAIIII! 😂🔥🔥

Aaj tumne Python data processing ka ek powerful toolkit learn kar liya.

Quick revision:

| Concept | Purpose |
|---|---|
| List Comprehension | Create and transform lists |
| Conditional Comprehension | Filter elements |
| Nested Comprehension | Process nested iterables |
| Dictionary Comprehension | Create mappings |
| Set Comprehension | Create unique collections |
| Generator Expression | Produce values lazily |
| `map()` | Apply a function |
| `filter()` | Select matching elements |
| `zip()` | Combine corresponding iterable elements |

## 🧠 Today's Engineering Takeaway

Comprehensions are not just shortcuts.

They are expressive tools for collection transformation and data processing.

But remember:

**Readable code beats unnecessarily clever code.** 😎

Agar 2-line comprehension samajhne mein 10 minutes lag rahe hain, toh normal loop likh do. Engineer ka kaam code ko understandable banana hai, puzzle banana nahi! 😂

---

# ⏭️ NEXT CHAPTER: Chapter 25 — Iterators and Iterables

Next session mein hum explore karenge:

- Iterable objects.
- Iterator objects.
- `iter()`.
- `next()`.
- The iterator protocol.
- `__iter__()`.
- `__next__()`.
- Custom iterators.
- Iteration internals.
- Stateful iteration.
- Practical iterator design.

Aur bhai, ek interesting baat: `for` loop ke peeche bhi iterator protocol hi kaam karta hai! 👀🔥

Next chapter mein Python ke iteration engine ko andar se samjhenge.
