# 🐍 Chapter 25 — Iterators and Iterables

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Chapter:** 25 of 42  
> **Level:** Intermediate  
> **Focus:** Iterables, Iterators, Iteration Protocol, `iter()`, `next()`, `__iter__()`, `__next__()`, Custom Iterators, Stateful Iteration & Practical Applications

---

# 🎬 1. Welcome to the Python Engineering Meeting!

AREYYY TEAMMMMM! 😂🔥

Imagine karo tumhare paas ek list hai:

```python
numbers = [10, 20, 30, 40, 50]
```

Tum likhte ho:

```python
for number in numbers:

    print(number)
```

Output:

```text
10
20
30
40
50
```

Simple hai, right? 😎

Lekin director sahab ka sawaal:

**"Python ko kaise pata chala ki pehle 10 lena hai, phir 20, phir 30 aur finally iteration stop kar deni hai?"** 🤨

Kya `for` loop list ke andar manually jump karta hai?

Actually, Python ke paas ek standard mechanism hai:

# ITERATOR PROTOCOL! 🚀

Aaj hum isi mechanism ko detail mein samjhenge.

---

# 🎯 2. Learning Objectives

Chapter complete hone tak tum:

- Iteration define kar paoge.
- Iterable and iterator mein difference samjhoge.
- `iter()` function use kar paoge.
- `next()` function use kar paoge.
- `StopIteration` exception understand karoge.
- Iterator protocol explain kar paoge.
- `__iter__()` implement kar paoge.
- `__next__()` implement kar paoge.
- Custom iterator create kar paoge.
- Stateful iteration understand karoge.
- Iterator and generator ka relationship samjhoge.
- Memory-efficient processing design kar paoge.
- Real-world data processing systems mein iterators use kar paoge.

---

# 🧠 3. What Is Iteration?

Pehle basic concept clear karte hain.

**Iteration is the process of accessing elements from a collection or sequence one at a time.**

Example:

```python
languages = ["Python", "C", "C++", "Java"]

for language in languages:

    print(language)
```

Output:

```text
Python
C
C++
Java
```

Yahan loop collection ke elements ko one by one access kar raha hai.

### Real-World Examples

| System | Iteration Example |
|---|---|
| File Processing | Reading lines one by one |
| Database | Processing query results |
| Web Scraping | Processing extracted records |
| Log Analysis | Reading log entries |
| API Processing | Handling paginated responses |
| Data Science | Processing dataset records |
| Operating Systems | Traversing process information |

Iteration programming ka fundamental operation hai.

---

# 📦 4. Understanding Iterable

Ab pehla important term:

## 4.1 What Is an Iterable?

**An iterable is an object capable of providing an iterator through its `__iter__()` method, or through the legacy sequence iteration mechanism supported by Python.**

Simple language:

Aisa object jiske elements ko one by one access kiya ja sake.

### Common Iterable Objects

Python mein many built-in objects iterable hote hain:

```python
numbers = [1, 2, 3]

name = "Python"

coordinates = (10, 20)

unique_values = {1, 2, 3}

student = {
    "name": "Aman",
    "age": 20
}
```

These are iterable.

Other examples:

- Lists.
- Tuples.
- Strings.
- Sets.
- Dictionaries.
- Ranges.
- Files.
- Generators.

### Example

```python
for character in "PYTHON":

    print(character)
```

Output:

```text
P
Y
T
H
O
N
```

String iterable hai because its characters can be accessed one by one.

---

# ⚙️ 5. Understanding Iterator

Ab iterable se ek level aage.

## 5.1 What Is an Iterator?

**An iterator is an object that represents a stream of values and implements the iterator protocol through `__iter__()` and `__next__()` methods.**

Simple language:

Iterator ek aisa object hai jo next available value provide karta hai.

Example:

```python
numbers = [10, 20, 30]

iterator = iter(numbers)

print(next(iterator))

print(next(iterator))

print(next(iterator))
```

Output:

```text
10
20
30
```

Notice:

`iter()` ne list se iterator obtain kiya.

`next()` ne one by one values retrieve ki.

---

# 🔥 6. Iterable vs Iterator

Bhai, ye distinction bahut important hai! 😂

| Iterable | Iterator |
|---|---|
| Provides an iterator | Produces values one at a time |
| Can be used with `for` | Can be consumed using `next()` |
| May be reusable | Usually maintains iteration state |
| Example: list | Example: `iter(list)` |
| Provides iteration capability | Implements iteration protocol |

### Visual Understanding

```text
          LIST
      [10, 20, 30]
           |
           |
           v
       iter(list)
           |
           v
        ITERATOR
           |
           |
           v
        next()
           |
           v
           10
           |
           v
        next()
           |
           v
           20
           |
           v
        next()
           |
           v
           30
```

### Important Observation

List itself is iterable.

But a normal list is not an iterator.

Check:

```python
numbers = [10, 20, 30]

print(hasattr(numbers, "__iter__"))

print(hasattr(numbers, "__next__"))
```

Output:

```text
True
False
```

Now:

```python
iterator = iter(numbers)

print(hasattr(iterator, "__iter__"))

print(hasattr(iterator, "__next__"))
```

Output:

```text
True
True
```

---

# 🔍 7. Understanding iter()

Python ka built-in `iter()` function kisi iterable se iterator obtain karta hai.

Syntax:

```python
iterator = iter(iterable)
```

Example:

```python
languages = ["Python", "Java", "C++"]

iterator = iter(languages)

print(iterator)
```

Output approximately:

```text
<list_iterator object at ...>
```

Actual memory address system-dependent hota hai.

### Important

`iter()` normally iterable object ko consume nahi karta.

It obtains an iterator.

Example:

```python
numbers = [1, 2, 3]

iterator = iter(numbers)

print(numbers)
```

Output:

```text
[1, 2, 3]
```

Original list remains unchanged.

---

# ⏭️ 8. Understanding next()

`next()` function iterator se next available value retrieve karta hai.

Syntax:

```python
next(iterator)
```

Example:

```python
numbers = [10, 20, 30]

iterator = iter(numbers)

print(next(iterator))

print(next(iterator))

print(next(iterator))
```

Output:

```text
10
20
30
```

### What Happens After the Last Element?

```python
print(next(iterator))
```

Raises:

```text
StopIteration
```

Bhai, ye error nahi hai in the sense of unexpected program failure.

Ye iterator protocol ka normal signal hai ki iterator ke paas ab aur values nahi hain.

---

# 🛑 9. Understanding StopIteration

`StopIteration` is a built-in exception used to indicate that an iterator has no more values to provide.

Example:

```python
numbers = [1, 2]

iterator = iter(numbers)

print(next(iterator))

print(next(iterator))

print(next(iterator))
```

Output:

```text
1
2
Traceback ...
StopIteration
```

## 9.1 Handling StopIteration

```python
numbers = [10, 20]

iterator = iter(numbers)

while True:

    try:

        value = next(iterator)

        print(value)

    except StopIteration:

        break
```

Output:

```text
10
20
```

### Another Way: Default Value

`next()` ek optional default argument bhi accept karta hai.

```python
numbers = [10, 20]

iterator = iter(numbers)

print(next(iterator, "Finished"))

print(next(iterator, "Finished"))

print(next(iterator, "Finished"))
```

Output:

```text
10
20
Finished
```

When iterator is exhausted, supplied default value return hoti hai instead of raising `StopIteration`.

---

# ⚙️ 10. The Iterator Protocol

Ab actual Python internals samjhte hain! 🧠🔥

Python iterator protocol two special methods par based hai:

1. `__iter__()`
2. `__next__()`

## 10.1 The __iter__() Method

`__iter__()` iterator object return karta hai.

For a standard iterator, it generally returns itself.

```python
def __iter__(self):

    return self
```

## 10.2 The __next__() Method

`__next__()` next available value return karta hai.

Agar values finish ho gayi hain, toh:

```python
raise StopIteration
```

execute karta hai.

### Iterator Protocol Diagram

```text
             ITERABLE
                 |
                 v
             iter(obj)
                 |
                 v
          obj.__iter__()
                 |
                 v
              ITERATOR
                 |
                 v
             next(obj)
                 |
                 v
          obj.__next__()
                 |
           ┌─────┴─────┐
           |           |
           v           v
      Next Value   StopIteration
           |           |
           v           v
       Continue      Stop
```

### Technical Definition

An iterator must implement:

- `__iter__()` returning an iterator.
- `__next__()` returning the next item or raising `StopIteration` when exhausted.

---

# 🧑‍💻 11. Creating Your First Custom Iterator

Ab bhai, built-in list iterator toh use kar liya.

Lekin agar apna iterator create karna ho toh?

Let's build one! 😂🔥

Requirement:

Create an iterator that generates numbers from 1 to 5.

## 11.1 Implementation

```python
class CountIterator:

    def __init__(self, limit):

        self.current = 1

        self.limit = limit

    def __iter__(self):

        return self

    def __next__(self):

        if self.current > self.limit:

            raise StopIteration

        value = self.current

        self.current += 1

        return value


counter = CountIterator(5)

for number in counter:

    print(number)
```

Output:

```text
1
2
3
4
5
```

## 11.2 Understanding the Code

### Step 1

```python
self.current = 1
```

Initial position set ki.

### Step 2

```python
self.limit = limit
```

Maximum number store kiya.

### Step 3

```python
def __iter__(self):

    return self
```

Object itself iterator hai.

### Step 4

```python
def __next__(self):
```

Next value produce karne ka method.

### Step 5

```python
if self.current > self.limit:

    raise StopIteration
```

Check karta hai ki iteration complete hui ya nahi.

### Step 6

```python
value = self.current

self.current += 1

return value
```

Current value return hoti hai aur state update ho jaati hai.

### Director's Reaction 😂

"Excellent team! Ab tum sirf iterator use nahi kar rahe. Tum apna iterator engine bana rahe ho!" 🚀

---

# 🧠 12. Understanding Stateful Iteration

Custom iterator mein ek important property hoti hai:

**It maintains its current iteration state.**

Example:

```python
numbers = [10, 20, 30, 40]

iterator = iter(numbers)

print(next(iterator))

print(next(iterator))
```

Output:

```text
10
20
```

Iterator ab next value ke liye ready hai.

```python
print(next(iterator))
```

Output:

```text
30
```

It does not start from the beginning.

Why?

Because iterator internally current iteration position maintain karta hai.

### Important Concept

An iterator is generally a single-pass object.

Once exhausted, normal built-in iterators remain exhausted.

Example:

```python
numbers = [1, 2, 3]

iterator = iter(numbers)

print(list(iterator))

print(list(iterator))
```

Output:

```text
[1, 2, 3]
[]
```

First conversion ne iterator consume kar liya.

Second conversion ke time no elements remain.

### Reusable Iterable vs Exhausted Iterator

```python
numbers = [1, 2, 3]

print(list(numbers))

print(list(numbers))
```

Output:

```text
[1, 2, 3]
[1, 2, 3]
```

List reusable iterable hai.

Each iteration can obtain a fresh iterator.

---

# 🔁 13. How Does a for Loop Work Internally?

Ab finally sabse important question ka answer! 😂

Tum likhte ho:

```python
numbers = [10, 20, 30]

for number in numbers:

    print(number)
```

Conceptually, Python performs operations similar to:

```python
numbers = [10, 20, 30]

iterator = iter(numbers)

while True:

    try:

        number = next(iterator)

    except StopIteration:

        break

    print(number)
```

Output:

```text
10
20
30
```

### Behind the Scenes

1. Python obtains an iterator.
2. Python requests the next value.
3. Loop body executes.
4. Python requests another value.
5. When `StopIteration` occurs, the loop ends.

**Important:** This is a conceptual explanation of the iteration protocol, not a literal translation of every internal bytecode instruction.

### Engineering Insight

This is why many different objects can work with `for` loops.

Python does not need a separate loop implementation for every collection type.

It uses a common iteration protocol.

---

# 📂 14. Iterating Over Different Data Types

Let's test different built-in iterables.

## 14.1 List

```python
numbers = [1, 2, 3]

for item in numbers:

    print(item)
```

## 14.2 Tuple

```python
coordinates = (10, 20, 30)

for value in coordinates:

    print(value)
```

## 14.3 String

```python
language = "Python"

for character in language:

    print(character)
```

## 14.4 Dictionary

```python
student = {
    "name": "Aman",
    "age": 20,
    "course": "CSE"
}

for key in student:

    print(key)
```

Output:

```text
name
age
course
```

Dictionary iteration normally produces keys.

Values:

```python
for value in student.values():

    print(value)
```

Key-value pairs:

```python
for key, value in student.items():

    print(key, value)
```

## 14.5 Range

```python
for number in range(1, 6):

    print(number)
```

`range` is an iterable object that represents an arithmetic progression of integers.

It does not need to store a complete list of all numbers.

---

# 🔄 15. Iterable Does Not Always Mean Stored Collection

This is a very important conceptual point.

Consider:

```python
numbers = range(1, 1_000_000)
```

This object represents a range of numbers.

It does not create a million-element list.

Similarly, generators can produce values when requested.

Therefore:

- Iterable describes iteration capability.
- Iterator describes the object that supplies values.
- A collection is one possible source of iteration.
- Iteration does not require a complete pre-existing list of values.

### Real-World Connection

Large log files, database results and streaming data often need to be processed incrementally.

Creating a huge list unnecessarily can consume significant memory.

---

# 🏗️ 16. Custom Iterator — Even Number Generator

Let's create something more practical.

Requirement:

Generate even numbers up to a specified limit.

```python
class EvenNumberIterator:

    def __init__(self, limit):

        self.current = 0

        self.limit = limit

    def __iter__(self):

        return self

    def __next__(self):

        if self.current > self.limit:

            raise StopIteration

        value = self.current

        self.current += 2

        return value


even_numbers = EvenNumberIterator(10)

for number in even_numbers:

    print(number)
```

Output:

```text
0
2
4
6
8
10
```

### Dry Run

| Iteration | Current | Returned Value |
|---|---:|---:|
| 1 | 0 | 0 |
| 2 | 2 | 2 |
| 3 | 4 | 4 |
| 4 | 6 | 6 |
| 5 | 8 | 8 |
| 6 | 10 | 10 |
| 7 | 12 | StopIteration |

Notice that the iterator stores only its current state and limit.

It does not need to build a complete list of even numbers.

---

# 🧩 17. Building a Custom Iterable

Ab ek interesting distinction!

Previously, our custom iterator returned itself from `__iter__()`.

But what if we want an iterable that can create a fresh iterator every time?

Let's build a custom collection.

```python
class NumberCollection:

    def __init__(self, numbers):

        self.numbers = numbers

    def __iter__(self):

        return iter(self.numbers)


collection = NumberCollection([10, 20, 30])

for number in collection:

    print(number)


for number in collection:

    print(number)
```

Output:

```text
10
20
30
10
20
30
```

### Why Does It Restart?

Because every call to:

```python
iter(collection)
```

creates a new iterator over the underlying list.

### Compare Both Designs

| Custom Iterator | Custom Iterable |
|---|---|
| Maintains iteration state itself | Provides an iterator |
| Usually returns `self` | Can create a fresh iterator |
| Generally single-pass | Often reusable |
| Implements `__next__()` | May only need `__iter__()` |

---

# 🏢 18. Industry Reality Check — Large Log File Processor

Now imagine ek hypothetical monitoring system hai.

Application logs generate karti hai.

File mein millions of lines ho sakti hain.

Requirement:

- File read karni hai.
- Error messages identify karne hain.
- Matching lines process karni hain.
- Entire file memory mein load nahi karni.

## Step 1 — Sample Log File

Imagine `application.log` contains:

```text
INFO: Application started
INFO: User logged in
ERROR: Database connection failed
INFO: Request completed
ERROR: Payment processing failed
```

## Step 2 — Read File Incrementally

```python
with open("application.log", "r", encoding="utf-8") as file:

    for line in file:

        if "ERROR" in line:

            print(line.strip())
```

Output:

```text
ERROR: Database connection failed
ERROR: Payment processing failed
```

## Step 3 — Create a Reusable Error Iterator

```python
class ErrorIterator:

    def __init__(self, file_object):

        self.file = file_object

    def __iter__(self):

        return self

    def __next__(self):

        for line in self.file:

            if "ERROR" in line:

                return line.strip()

        raise StopIteration
```

Usage:

```python
with open("application.log", "r", encoding="utf-8") as file:

    errors = ErrorIterator(file)

    for error in errors:

        print(error)
```

## Step 4 — Engineering Analysis

| Requirement | Solution |
|---|---|
| Process one line at a time | File iterator |
| Avoid loading entire file | Incremental iteration |
| Filter errors | Conditional check |
| Stop after file ends | `StopIteration` |
| Ensure file cleanup | Context manager |

### Root-Cause Scenario

Suppose a developer writes:

```python
with open("application.log", "r") as file:

    lines = file.readlines()
```

For a very large file, this loads all lines into memory.

Potential problem:

- High memory usage.
- Increased memory pressure.
- Possible memory exhaustion.

Alternative:

```python
with open("application.log", "r") as file:

    for line in file:

        process(line)
```

This supports incremental processing.

### Testing Strategy

Test:

1. Empty file.
2. File containing no errors.
3. File containing one error.
4. File containing multiple errors.
5. Very large file.
6. File encoding issues.
7. File access errors.

### Production Reality

This is a simplified educational simulation.

A real log processing system may additionally require structured logging, timestamps, severity parsing, rotation handling, asynchronous processing, backpressure and monitoring.

---

# ⚡ 19. Iterator vs Generator — Important Connection

Bhai, tumne Chapter 24 mein generator expressions padhe the.

Ab connect karte hain!

A generator is a convenient way to create an iterator.

Example:

```python
def count():

    yield 1

    yield 2

    yield 3


iterator = count()

print(next(iterator))

print(next(iterator))

print(next(iterator))
```

Output:

```text
1
2
3
```

Generator automatically handles much of the iterator protocol.

You don't manually write `__iter__()` and `__next__()`.

### Comparison

| Iterator | Generator |
|---|---|
| Implements iterator protocol | Automatically provides iterator behaviour |
| Can be written using a class | Can be written using `yield` |
| State management is manual in custom classes | Execution state is maintained automatically |
| More control over complex behaviour | Often simpler for sequential value generation |

### Important

Every generator is an iterator.

But not every iterator is a generator.

---

# ⚠️ 20. Common Mistakes and Debugging

## Mistake 1 — Calling next() on an Iterable Directly

Incorrect:

```python
numbers = [1, 2, 3]

print(next(numbers))
```

A normal list is iterable, but it is not an iterator.

Correct:

```python
iterator = iter(numbers)

print(next(iterator))
```

## Mistake 2 — Forgetting __iter__()

A custom iterator must provide the iterator protocol correctly.

## Mistake 3 — Forgetting StopIteration

If a custom iterator has no more values, it must signal exhaustion by raising `StopIteration`.

## Mistake 4 — Returning the Same Iterator After Exhaustion

A normal exhausted iterator does not automatically restart.

Create a fresh iterator when a fresh traversal is required.

## Mistake 5 — Confusing Iterator and Iterable

A list and an iterator over that list are different objects with different responsibilities.

## Mistake 6 — Consuming a Generator or Iterator Accidentally

Calling `list(iterator)` consumes it.

Be careful when reusing the same iterator.

## Mistake 7 — Modifying a Collection During Iteration

Modifying a collection while iterating over it can lead to unexpected behaviour.

Prefer creating a new collection or using an explicit safe update strategy.

## Mistake 8 — Ignoring Resource Lifecycle

A file iterator depends on an open file.

Use a context manager to ensure the file is closed when processing finishes.

---

# 🎓 21. AKTU Examination Preparation

## Important Short Answer Questions

1. Define iteration.
2. What is an iterable?
3. What is an iterator?
4. Differentiate iterable and iterator.
5. What is the purpose of `iter()`?
6. What is the purpose of `next()`?
7. Define `StopIteration`.
8. What is the iterator protocol?
9. Explain `__iter__()`.
10. Explain `__next__()`.
11. What is a custom iterator?
12. What is stateful iteration?
13. Is a list an iterator?
14. Is a generator an iterator?
15. How does a `for` loop use iterators?

## Important Long Answer Questions

1. Explain iterable and iterator with suitable examples.
2. Differentiate iterable and iterator.
3. Explain the iterator protocol.
4. Explain `iter()` and `next()` functions.
5. Explain `StopIteration` with an example.
6. Develop a custom iterator in Python.
7. Explain how a `for` loop works internally.
8. Explain stateful iteration.
9. Differentiate custom iterator and generator.
10. Explain file iteration and its practical applications.

## Important Programming Questions

1. Create an iterator for numbers from 1 to 10.
2. Create an iterator for even numbers.
3. Create a custom iterable class.
4. Demonstrate `iter()` and `next()`.
5. Handle `StopIteration`.
6. Create an iterator over a collection.
7. Read a file line by line.
8. Build a custom log-filtering iterator.
9. Demonstrate iterator exhaustion.
10. Compare iterator and generator behaviour.

---

# 🎤 22. Interview Preparation

### Q1. What is an iterable?

An object that can provide an iterator, usually through `__iter__()`.

### Q2. What is an iterator?

An object implementing `__iter__()` and `__next__()` to produce values sequentially.

### Q3. What is the difference between iterable and iterator?

An iterable provides an iterator. An iterator produces values and maintains iteration state.

### Q4. Is a list an iterator?

No. A normal list is iterable but does not implement `__next__()`.

### Q5. What does iter() do?

It obtains an iterator from an iterable.

### Q6. What does next() do?

It retrieves the next value from an iterator.

### Q7. What is StopIteration?

It signals that an iterator has no more values.

### Q8. What is the iterator protocol?

The protocol requires `__iter__()` and `__next__()` methods.

### Q9. How does a for loop work?

It obtains an iterator, requests values repeatedly and stops when iteration is exhausted.

### Q10. Can an iterator be reused?

An iterator can continue from its current state, but an exhausted iterator generally cannot restart. A new iterator should be created for a fresh traversal.

### Q11. Is a generator an iterator?

Yes. Generator objects implement the iterator protocol.

### Q12. Why are iterators useful?

They support incremental processing and avoid requiring an entire result collection to be materialised.

---

# 🧩 23. Knowledge Check — MCQs

**Q1. Which function obtains an iterator from an iterable?**

A. `next()`  
B. `iter()`  
C. `range()`  
D. `list()`

**Q2. Which function retrieves the next iterator value?**

A. `iter()`  
B. `print()`  
C. `next()`  
D. `input()`

**Q3. Which exception indicates that an iterator is exhausted?**

A. `IndexError`  
B. `ValueError`  
C. `StopIteration`  
D. `KeyError`

**Q4. Which method is required to obtain an iterator?**

A. `__start__()`  
B. `__iter__()`  
C. `__begin__()`  
D. `__loop__()`

**Q5. Which method retrieves the next value in the iterator protocol?**

A. `__next__()`  
B. `__value__()`  
C. `__get__()`  
D. `__read__()`

**Q6. Is a normal Python list an iterator?**

A. Yes  
B. No  
C. Only when empty  
D. Only when sorted

**Q7. What does a generator object implement?**

A. Only a list protocol  
B. Iterator protocol  
C. Database protocol  
D. File protocol only

**Q8. What happens when an exhausted iterator is consumed again?**

A. It automatically restarts  
B. It produces no more values  
C. It becomes a list  
D. It raises `ValueError` automatically

**Q9. Which statement about a for loop is correct?**

A. It cannot work with generators  
B. It uses the iteration protocol  
C. It only works with lists  
D. It always creates a complete list

**Q10. Which is a useful application of iterators?**

A. Incremental file processing  
B. Only arithmetic  
C. Only string formatting  
D. Only class inheritance

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | C |
| Q3 | C |
| Q4 | B |
| Q5 | A |
| Q6 | B |
| Q7 | B |
| Q8 | B |
| Q9 | B |
| Q10 | A |

---

# 🚀 24. Engineering Challenges

AB AAYEGA MAZAAAA! 😂💻

## Challenge 1 — Number Iterator

Create a custom iterator that produces numbers from 1 to 100.

## Challenge 2 — Even Number Iterator

Generate only even numbers up to a specified limit.

## Challenge 3 — Reverse Iterator

Create an iterator that returns list elements in reverse order.

## Challenge 4 — Countdown Iterator

Create a countdown iterator.

Example:

```text
5
4
3
2
1
```

## Challenge 5 — Fibonacci Iterator

Create a custom iterator that produces Fibonacci numbers up to a specified limit.

## Challenge 6 — File Processor

Read a large text file line by line.

Do not load the complete file into a list.

## Challenge 7 — Companion OS Device Iterator

Create a custom iterable that processes device records one by one.

Example:

```python
devices = [
    {"name": "Phone", "online": True},
    {"name": "Laptop", "online": False},
    {"name": "Tablet", "online": True}
]
```

Requirements:

- Iterate over devices.
- Filter offline devices.
- Maintain current position.
- Raise `StopIteration` when complete.
- Test repeated traversal.

## Challenge 8 — API Pagination Simulator

Create an iterator that simulates fetching API pages.

Requirements:

- Maintain current page.
- Return one page at a time.
- Stop after the final page.
- Handle empty pages.

Clearly distinguish the educational simulation from an actual network API client.

---

# 🏁 25. Chapter Mastery Checklist

- [ ] I understand iteration.
- [ ] I understand iterable objects.
- [ ] I understand iterator objects.
- [ ] I can differentiate iterable and iterator.
- [ ] I can use `iter()`.
- [ ] I can use `next()`.
- [ ] I understand `StopIteration`.
- [ ] I understand the iterator protocol.
- [ ] I can implement `__iter__()`.
- [ ] I can implement `__next__()`.
- [ ] I can create custom iterators.
- [ ] I understand stateful iteration.
- [ ] I understand iterator exhaustion.
- [ ] I understand how `for` loops use iterators.
- [ ] I can iterate over files.
- [ ] I understand the relationship between iterators and generators.
- [ ] I can design incremental data-processing systems.

---

# 🔗 26. References & Further Learning

1. [Python Official Documentation — Iterator Types](https://docs.python.org/3/library/stdtypes.html#iterator-types)
2. [Python Official Documentation — Iterator Protocol](https://docs.python.org/3/library/stdtypes.html#typeiter)
3. [Python Official Documentation — iter()](https://docs.python.org/3/library/functions.html#iter)
4. [Python Official Documentation — next()](https://docs.python.org/3/library/functions.html#next)
5. [Python Official Documentation — Iterators and Generators](https://docs.python.org/3/howto/functional.html#iterators)

---

# 🎉 CHAPTER 25 COMPLETE!

AREYYYY BHAIIII! 😂🔥🔥

Aaj tumne Python ke `for` loop ke peeche ka actual mechanism samajh liya!

Quick revision:

| Concept | Meaning |
|---|---|
| Iteration | Elements ko one by one process karna |
| Iterable | Iterator provide karne wala object |
| Iterator | Next values produce karne wala object |
| `iter()` | Iterator obtain karna |
| `next()` | Next value retrieve karna |
| `StopIteration` | Iteration complete hone ka signal |
| `__iter__()` | Iterator return karna |
| `__next__()` | Next value produce karna |
| Stateful Iteration | Current position maintain karna |
| Generator | Convenient iterator implementation |

## 🧠 The Big Engineering Takeaway

A Python `for` loop does not require every object to be a list.

It requires an object that supports iteration.

This common protocol makes Python flexible and allows collections, files, generators and custom objects to work with the same loop syntax.

**One protocol. Many iterable objects. One consistent programming model.** 🚀

---

# ⏭️ NEXT CHAPTER: Chapter 26 — Generators and Lazy Evaluation

Bhai, Chapter 25 mein humne iterator manually implement kiya.

Next chapter mein hum dekhenge ki Python `yield` ke through iterator creation ko kitna simple bana deta hai! 😂

Topics:

- Generator functions.
- `yield`.
- `yield from`.
- Generator state.
- Lazy evaluation.
- Generator expressions.
- `send()`.
- `throw()`.
- `close()`.
- Generator pipelines.
- Memory-efficient processing.
- Practical streaming applications.

Aur haan, next chapter mein ek real engineering question solve karenge:

**"How can we process millions of records without loading all of them into memory?"** 🧠🔥
