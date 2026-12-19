# 🐍 Chapter 26 — Generators and Lazy Evaluation

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** Advanced Python Foundations  
> **Chapter:** 26 of 42  
> **Level:** Beginner → Intermediate → Engineering  
> **Focus:** Generators, `yield`, Lazy Evaluation, Generator Pipelines and Memory Efficiency

---

# 🎯 1. Chapter Mission — Aaj Kya Seekhne Wale Hain?

Yaar, ek situation imagine karo. 😎

Tumhare paas ek file hai jisme **10 million records** stored hain. Tumhe har record ko process karna hai, lekin tumhare laptop ki RAM limited hai. 💻

Ab agar tum saare records ek list mein load kar loge, toh memory consumption kaafi badh sakta hai. 😵

**Question:** Kya humein saare records ek saath memory mein rakhne ki zaroorat hai?

Bilkul nahi! 🚀

Hum ek record process kar sakte hain, phir next record, phir next record.

Isi concept ko efficiently implement karne mein Python ke **Generators** help karte hain. 🔥

## 📌 Learning Outcomes

Chapter complete karne ke baad tum:

- Generators aur iterators ka relationship explain kar paoge. 🧠
- `yield` aur `return` ka difference samajh paoge.
- Generator functions aur generator expressions likh paoge.
- Lazy evaluation ka practical use identify kar paoge.
- `yield from` ka use kar paoge.
- `send()`, `throw()` aur `close()` understand kar paoge.
- Large files aur data streams process kar paoge.
- Memory-efficient data pipelines design kar paoge. ⚙️

---

# 🧩 2. Generators Kya Hote Hain?

Python mein **Generator ek special type ka iterator hota hai**, jo values ko ek-ek karke produce karta hai. 🐍

Generator poori collection ko ek saath create karne ke bajaye values ko demand ke according generate karta hai.

Is approach ko **Lazy Evaluation** kehte hain. ⚡

### Simple Definition

A generator is a special iterator that produces values one at a time and preserves its execution state between successive yields.

### 🧠 Real-Life Analogy

Suppose tum restaurant mein ho. 🍕

Tumne 20 dishes order ki hain.

**Approach 1 — Eager Loading:**

Restaurant saari 20 dishes ek saath tumhari table par rakh deta hai. 🍽️

Table bhar jayegi, space waste hoga aur khana thanda bhi ho sakta hai. 😭

**Approach 2 — Lazy Loading:**

Restaurant ek dish serve karta hai. Tum use finish karte ho, phir next dish aati hai. 😎

Generator second approach ki tarah behave karta hai.

Values tabhi produce hoti hain jab consumer unhe request karta hai. 🚀

---

# 🔗 3. Connection with Previous Chapters

Chapter 24 mein humne Generator Expressions dekhe the.  
Chapter 25 mein humne Iterators aur Iterables deeply understand kiye the. 📚

Ab dono concepts ko connect karte hain.

| Concept | Meaning |
|---|---|
| Iterable | Object jiske elements iterate kiye ja sakte hain |
| Iterator | Object jo `next()` se values provide karta hai |
| Generator | Iterator implement karne ka convenient Python mechanism |
| Lazy Evaluation | Values ko demand par calculate karna |

### Example

```python
numbers = [10, 20, 30]

iterator = iter(numbers)

print(next(iterator))
print(next(iterator))
print(next(iterator))
```

**Output:**

```text
10
20
30
```

Yahan list iterable hai aur `iterator` iterator object hai. 🧠

Generator bhi iterator hota hai, lekin ise manually `__iter__()` aur `__next__()` implement karne ki zaroorat nahi hoti.

Python `yield` ke through generator behaviour automatically provide karta hai. 🔥

---

# ⚡ 4. Generator Function and `yield`

Python mein generator function woh function hota hai jisme `yield` statement use hota hai. 🐍

Normal function generally `return` ke through result deta hai.

Generator function `yield` ke through value produce karta hai aur execution state preserve karta hai.

### Normal Function

```python
def get_numbers():
    return [1, 2, 3, 4, 5]


result = get_numbers()

print(result)
```

**Output:**

```text
[1, 2, 3, 4, 5]
```

Yahan poori list ek saath create hoti hai. 📦

### Generator Function

```python
def get_numbers():
    yield 1
    yield 2
    yield 3
    yield 4
    yield 5


result = get_numbers()

print(result)
```

**Possible Output:**

```text
<generator object get_numbers at 0x...>
```

Notice karo! 😲

Function call karne par values immediately print nahi hui. Python ne generator object return kiya.

Values request karne par produce hongi. ⚡

### Values Retrieve Karna

```python
def get_numbers():
    yield 1
    yield 2
    yield 3


numbers = get_numbers()

print(next(numbers))
print(next(numbers))
print(next(numbers))
```

**Output:**

```text
1
2
3
```

Har `next()` call generator ko next `yield` tak execute karta hai. 🚀

---

# 🔍 5. `yield` vs `return`

Yeh difference exam aur interviews dono ke liye important hai. 🎯

| Feature | `return` | `yield` |
|---|---|---|
| Purpose | Function result return karta hai | Generator value produce karta hai |
| Execution | Function execution end karta hai | Execution temporarily suspend karta hai |
| State | Function normally finish ho jata hai | Local state preserve hoti hai |
| Multiple values | Usually collection ya multiple calls | Multiple yields possible |
| Result | Returned object | Generator iterator |
| Execution | Function call par execute hota hai | Generator iteration par execute hota hai |

### Example

```python
def normal_function():
    print("Starting")
    return 100
    print("Ending")


def generator_function():
    print("Starting")
    yield 100
    print("Ending")


print("Normal function:")
result = normal_function()
print(result)

print("\nGenerator function:")
result = generator_function()
print(next(result))
```

**Output:**

```text
Normal function:
Starting
100

Generator function:
Starting
100
```

Generator ke andar `"Ending"` execute nahi hua, kyunki generator abhi next `yield` tak resume nahi hua. 😎

### Important Observation

```python
def demo():
    yield 10
    yield 20

    print("Generator completed")


g = demo()

print(next(g))
print(next(g))
print(next(g))
```

**Output:**

```text
10
20
Generator completed
Traceback (most recent call last):
    ...
StopIteration
```

Third `next()` call generator ko resume karta hai. Function complete hota hai aur `StopIteration` raise hota hai. ⚡

---

# 🧠 6. Generator State Preservation

Generators ki sabse powerful property hai **State Preservation**. 🔥

Jab generator `yield` execute karta hai, Python uski execution state preserve karta hai.

Ismein relevant local variables aur execution position preserve rehte hain. 🧩

### Example

```python
def counter():
    count = 1

    while count <= 3:
        yield count
        count += 1


g = counter()

print(next(g))
print(next(g))
print(next(g))
```

**Output:**

```text
1
2
3
```

### Execution Understanding

| Call | Generator Action | Result |
|---|---|---|
| `next(g)` | First yield | 1 |
| `next(g)` | Resume, increment, next yield | 2 |
| `next(g)` | Resume, increment, next yield | 3 |
| `next(g)` | Loop ends | StopIteration |

Generator har baar beginning se execute nahi hota. 😎

Woh exactly us point se resume hota hai jahan previous `yield` ne execution suspend ki thi.

**Engineering Insight:** Stateful processing, streaming parsers aur incremental computation mein yeh behaviour extremely useful hai. ⚙️

---

# 🔄 7. StopIteration and Generator Completion

Iterator protocol ke according jab iterator ke paas further values nahi hoti, toh `StopIteration` exception raise hoti hai.

Generators bhi isi protocol ko follow karte hain. 🧠

### Example

```python
def colors():
    yield "Red"
    yield "Green"
    yield "Blue"


g = colors()

print(next(g))
print(next(g))
print(next(g))

print(next(g))
```

**Output:**

```text
Red
Green
Blue

StopIteration
```

### StopIteration Avoid Karna

`next()` ka second argument default value provide kar sakta hai. 😎

```python
def numbers():
    yield 10
    yield 20


g = numbers()

print(next(g, "Finished"))
print(next(g, "Finished"))
print(next(g, "Finished"))
```

**Output:**

```text
10
20
Finished
```

### Advanced Concept: Generator `return`

Generator ke andar `return` use karna allowed hai.

```python
def demo():
    yield 10
    return "Completed"


g = demo()

print(next(g))

try:
    next(g)
except StopIteration as error:
    print(error.value)
```

**Output:**

```text
10
Completed
```

Generator ka `return` execution terminate karta hai. Returned value `StopIteration.value` ke through available hoti hai. 🚀

---

# 🧮 8. Practical Generator Examples

Ab theory ko actual programming mein convert karte hain. 😎

## Example 1 — Countdown Generator

```python
def countdown(number):
    while number > 0:
        yield number
        number -= 1


for value in countdown(5):
    print(value)
```

**Output:**

```text
5
4
3
2
1
```

Yeh generator har iteration par ek number produce karta hai. 🔥

## Example 2 — Fibonacci Generator

Fibonacci sequence mein next number previous two numbers ka sum hota hai. 🧠

Sequence:

```text
0, 1, 1, 2, 3, 5, 8, 13, 21...
```

Generator implementation:

```python
def fibonacci(limit):
    first, second = 0, 1

    for _ in range(limit):
        yield first

        first, second = second, first + second


for number in fibonacci(10):
    print(number, end=" ")
```

**Output:**

```text
0 1 1 2 3 5 8 13 21 34
```

### Complexity Analysis

| Metric | Complexity |
|---|---|
| Time | O(n) |
| Generator state | O(1) |
| Total output storage | O(n) if collected into a list |

Generator internally sirf current sequence state maintain karta hai. 🔥

Agar tum output ko list mein convert kar doge, toh list ki memory bhi consume hogi.

---

# 🔗 9. Generator Expressions

Chapter 24 mein humne comprehensions aur generator expressions ka introduction dekha tha. 📚

Generator expression concise syntax mein generator create karta hai.

### List Comprehension

```python
squares = [x * x for x in range(5)]

print(squares)
```

**Output:**

```text
[0, 1, 4, 9, 16]
```

Yeh poori list immediately create karta hai. 📦

### Generator Expression

```python
squares = (x * x for x in range(5))

print(squares)
```

**Possible Output:**

```text
<generator object <genexpr> at 0x...>
```

Values demand par calculate hongi. ⚡

### Values Consume Karna

```python
squares = (x * x for x in range(5))

for value in squares:
    print(value)
```

**Output:**

```text
0
1
4
9
16
```

### List vs Generator Expression

| Feature | List Comprehension | Generator Expression |
|---|---|---|
| Syntax | `[]` | `()` |
| Evaluation | Eager | Lazy |
| Memory | Stores results | Produces results on demand |
| Reusability | Can iterate repeatedly | Usually one-shot |
| Access | Indexing supported | No direct indexing |
| Best use | Need complete collection | Streaming or one-pass processing |

### Practical Comparison

```python
numbers = range(1, 1000001)

# Generator expression
squares = (number * number for number in numbers)

# Consume only first five values
for _ in range(5):
    print(next(squares))
```

**Output:**

```text
1
4
9
16
25
```

Notice karo! 😲

Humne one million values ka generator create kiya, lekin sirf five values consume ki.

Baaki values calculate hi nahi hui. 🚀

---

# 🐢 10. Lazy Evaluation

**Lazy Evaluation** ka meaning hai computation ko tab tak delay karna jab tak result actually required na ho.

Generators iska ek important example hain. ⚡

### Eager Evaluation

```python
numbers = [x * x for x in range(5)]

print("List created")
```

List ke saare elements creation ke time calculate ho gaye.

### Lazy Evaluation

```python
numbers = (x * x for x in range(5))

print("Generator created")
```

Generator create hua, lekin values abhi calculate nahi hui.

```python
print(next(numbers))
```

**Output:**

```text
0
```

Ab sirf required value calculate hui. 😎

### Where Is Lazy Evaluation Useful?

| Area | Application |
|---|---|
| Big Data | Large datasets process karna |
| Log Processing | Logs line-by-line read karna |
| Networking | Incoming data streams |
| Data Engineering | ETL pipelines |
| APIs | Paginated records process karna |
| Machine Learning | Batch-based data preparation |
| Systems Programming | Incremental processing |

### ⚠️ Important Limitation

Generator ka matlab automatically constant-memory processing nahi hota.

Consider:

```python
data = [1, 2, 3, 4, 5]

generator = (x * 2 for x in data)
```

Yahan generator lazy hai, lekin original `data` list already memory mein present hai.

Generator output collection avoid karta hai; woh source data ki memory automatically free nahi karta. 🧠

---

# 🔀 11. The `yield from` Statement

Python mein `yield from` ek generator ko doosre iterable ya generator se values delegate karne deta hai.

Simple language mein: ek generator apne andar doosre iterable ki values directly yield kar sakta hai. 🔥

### Without `yield from`

```python
def first():
    yield 1
    yield 2


def combined():
    for value in first():
        yield value

    yield 3
    yield 4


for number in combined():
    print(number)
```

**Output:**

```text
1
2
3
4
```

### With `yield from`

```python
def first():
    yield 1
    yield 2


def combined():
    yield from first()

    yield 3
    yield 4


for number in combined():
    print(number)
```

**Output:**

```text
1
2
3
4
```

Code shorter aur cleaner ho gaya. 😎

### Multiple Iterables

```python
def numbers():
    yield from [1, 2, 3]
    yield from (4, 5, 6)


for number in numbers():
    print(number)
```

**Output:**

```text
1
2
3
4
5
6
```

### Important Understanding

`yield from` sirf syntactic shortcut nahi hai.

Generator delegation ke dauran values, exceptions aur generator completion ke saath related behaviour ko bhi forward kar sakta hai.

Advanced coroutine-style programming mein yeh particularly useful hai. ⚙️

---

# 📡 12. Generator Methods — `send()`, `throw()` and `close()`

Ab thoda advanced Python aane wala hai. 😎

Generator sirf values produce nahi karta; appropriate situations mein uske saath communication bhi ki ja sakti hai.

Python generators three important methods provide karte hain:

1. `send()`
2. `throw()`
3. `close()`

## 12.1 `send()`

`send()` generator ke suspended `yield` expression ko value send karta hai.

### Example

```python
def receiver():
    value = yield "Ready"
    yield f"Received: {value}"


g = receiver()

print(next(g))
print(g.send("Hello"))
```

**Output:**

```text
Ready
Received: Hello
```

### Execution

1. Generator start hua.
2. First `yield` ne `"Ready"` produce kiya.
3. Generator suspend ho gaya.
4. `send("Hello")` ne suspended `yield` expression ko `"Hello"` value di.
5. Value `value` variable mein assign hui.
6. Next `yield` ne result produce kiya.

**Important:** Generator start hone se pehle `send(non-None)` call karoge, toh `TypeError` aayega. Initial startup ke liye `next(g)` ya `send(None)` use karo. ⚠️

## 12.2 `throw()`

`throw()` suspended generator ke andar exception raise karta hai.

```python
def processor():
    try:
        yield "Processing started"
    except ValueError:
        yield "Invalid value received"


g = processor()

print(next(g))
print(g.throw(ValueError))
```

**Output:**

```text
Processing started
Invalid value received
```

Generator ne exception catch ki aur processing continue ki. 🧠

Agar exception handle nahi hoti, toh woh caller tak propagate kar sakti hai.

## 12.3 `close()`

`close()` generator ko terminate karne ke liye `GeneratorExit` raise karta hai.

```python
def demo():
    try:
        yield 1
        yield 2
    finally:
        print("Cleanup completed")


g = demo()

print(next(g))

g.close()
```

**Output:**

```text
1
Cleanup completed
```

`close()` cleanup operations perform karne ka opportunity deta hai. 🔥

### ⚠️ Important Rule

Generator ko close karne ke baad uske andar normal yielding continue nahi karni chahiye.

`GeneratorExit` ko ignore karke yield karne par `RuntimeError` aa sakta hai.

---

# 🧹 13. Generator Cleanup and Resource Management

Production code mein generators files, database cursors aur network streams ke saath kaam kar sakte hain.

Aise cases mein cleanup bahut important hai. ⚙️

### Example — File Processing

```python
def read_lines(path):
    with open(path, "r", encoding="utf-8") as file:
        for line in file:
            yield line.rstrip("\n")
```

Usage:

```python
for line in read_lines("application.log"):
    print(line)
```

File `with` block ke through manage hoti hai.

Jab generator iteration complete karta hai ya generator properly close hota hai, context manager cleanup perform karta hai.

### Explicit Closing

```python
generator = read_lines("application.log")

try:
    print(next(generator))
finally:
    generator.close()
```

Yeh especially useful hai jab tum generator ko early stop kar rahe ho.

**Engineering Rule:** Resource lifecycle ko predictable rakho. File handles aur database connections ko garbage collection ke bharose mat chhodo. 🔐

---

# 🏭 14. Generator Pipelines

Ab actual engineering-style programming dekhte hain. 🚀

Generator pipelines mein multiple generators ek sequence mein data process karte hain.

Har stage input receive karti hai, processing perform karti hai aur next stage ko output provide karti hai.

### Example: Data Processing Pipeline

```python
def read_numbers():
    for number in range(1, 11):
        yield number


def filter_even(numbers):
    for number in numbers:
        if number % 2 == 0:
            yield number


def square_numbers(numbers):
    for number in numbers:
        yield number * number


pipeline = square_numbers(
    filter_even(
        read_numbers()
    )
)


for value in pipeline:
    print(value)
```

**Output:**

```text
4
16
36
64
100
```

### Pipeline Architecture

```text
       SOURCE DATA
            |
            v
      read_numbers()
            |
            v
      filter_even()
            |
            v
      square_numbers()
            |
            v
         OUTPUT
```

Har stage values ko one-by-one process kar rahi hai. ⚡

Agar pipeline properly designed hai, toh intermediate complete lists create karne ki requirement nahi hoti.

**Industry Connection:** Data engineering, log processing aur ETL workflows mein streaming pipelines kaafi common hain. 🔥

---

# 📦 15. Chunk Processing — Large Files Ko Efficiently Handle Karna

Suppose ek file mein millions of records hain.

Agar poori file ko `read()` se memory mein load karoge, toh memory consumption file size ke saath grow karega. 😵

Ek alternative hai chunk-based processing.

### Chunk Generator

```python
def read_chunks(file_object, chunk_size=1024):
    while True:
        chunk = file_object.read(chunk_size)

        if not chunk:
            break

        yield chunk
```

Usage:

```python
with open("large_file.txt", "r", encoding="utf-8") as file:
    for chunk in read_chunks(file, 100):
        print(chunk)
```

Yeh file ko maximum approximately 100 characters ke chunks mein read karega, last chunk smaller ho sakta hai.

### Important Distinction

Text-mode `read(100)` characters read karta hai, bytes nahi.

Binary-mode mein `read(100)` 100 bytes tak read karta hai. 🧠

Large binary files ke liye:

```python
def read_binary_chunks(file_object, chunk_size=4096):
    while True:
        chunk = file_object.read(chunk_size)

        if not chunk:
            break

        yield chunk


with open("large_file.bin", "rb") as file:
    for chunk in read_binary_chunks(file):
        process_chunk = len(chunk)
        print("Processed bytes:", process_chunk)
```

Yahan `process_chunk` sirf demonstration ke liye chunk size store karta hai.

Real applications mein isi point par hashing, compression, parsing ya upload processing perform ki ja sakti hai. ⚙️

---

# 🏢 16. Industry Reality Check — Production Log Processing

Ab maan lo ek hypothetical cloud application hai jo continuously application logs generate karti hai.

Application ka log file size daily increase ho raha hai. 📈

Engineering team ko error records identify karne hain.

### 🔴 Problem

Developer ne yeh implementation likhi:

```python
def get_errors(path):
    with open(path, "r", encoding="utf-8") as file:
        lines = file.readlines()

    return [
        line for line in lines
        if "ERROR" in line
    ]
```

### Issue

`readlines()` poori file ko memory mein load karta hai.

Agar file bahut large hai, toh memory pressure increase ho sakta hai. 😵

### 🟢 Improved Generator-Based Design

```python
def get_errors(path):
    with open(path, "r", encoding="utf-8") as file:
        for line in file:
            if "ERROR" in line:
                yield line.rstrip("\n")
```

Usage:

```python
for error in get_errors("application.log"):
    print(error)
```

### Root-Cause Analysis

| Area | Observation |
|---|---|
| Input | Large log file |
| Original design | Complete file loaded into memory |
| Bottleneck | High memory consumption |
| Improved design | Line-by-line processing |
| Benefit | Avoids storing the complete output collection |
| Limitation | Each individual line and other processing state still consume memory |

### Testing Strategy

1. Small file par output verify karo. 🧪
2. Empty file test karo.
3. File containing no errors test karo.
4. Very large file par memory profile karo.
5. File missing hone par exception handling verify karo.
6. Early termination ke case mein resource cleanup test karo.

### Trade-Off

Generator-based processing memory-efficient ho sakti hai, lekin debugging aur repeated iteration comparatively complex ho sakti hai.

Aur agar tumhe results repeatedly access karne hain, toh list better choice ho sakti hai. ⚖️

**Engineering Lesson:** Correct data structure selection performance engineering ka important part hai.

---

# ⚖️ 17. List vs Iterator vs Generator

Interview aur practical engineering dono ke liye yeh comparison yaad rakho. 🎯

| Feature | List | Iterator | Generator |
|---|---|---|---|
| Stores all output | Yes | Not necessarily | Not necessarily |
| Lazy production | No | Depends on implementation | Yes |
| `next()` support | No | Yes | Yes |
| Indexing | Yes | Generally no | No |
| Reusable | Yes | Usually one-pass | Usually one-pass |
| Custom implementation | Collection | Iterator protocol | `yield` function or expression |
| State management | Collection state | Implementation-dependent | Automatically preserved |
| Memory | Depends on stored items | Depends on implementation | Usually small internal state |

### When Should You Use What?

**List use karo jab:**
- Complete data required ho.
- Indexing frequently karni ho.
- Data repeatedly traverse karna ho. 📦

**Iterator use karo jab:**
- Existing iterable ko consume karna ho.
- Sequential processing karni ho. 🔄

**Generator use karo jab:**
- Values on-demand produce karni ho.
- Large data stream process karna ho.
- Custom iteration logic implement karni ho. 🚀

---

# ⏱️ 18. Time and Space Complexity

Generator use karne se algorithm ki time complexity automatically improve nahi hoti.

Yeh distinction samajhna bahut important hai. 🧠

Consider:

```python
def squares(n):
    for number in range(n):
        yield number * number
```

| Metric | Complexity |
|---|---|
| Producing all n values | O(n) |
| Producing one value | O(1) |
| Generator's retained state | O(1) for this example |
| Collecting all values into a list | O(n) additional storage |

### Example: Memory Comparison

```python
numbers = [x * x for x in range(100000)]
```

Yeh list approximately 100,000 result objects/references store karegi.

```python
numbers = (x * x for x in range(100000))
```

Yeh generator result collection store nahi karega.

However, generator ke source iterable aur processing operations ki memory requirements alag ho sakti hain. ⚠️

### Benchmarking

Performance compare karne ke liye:

```python
import time
import tracemalloc


def list_version(n):
    return [x * x for x in range(n)]


def generator_version(n):
    return (x * x for x in range(n))


tracemalloc.start()

start = time.perf_counter()
data = list_version(100000)
list_time = time.perf_counter() - start

_, list_peak = tracemalloc.get_traced_memory()
tracemalloc.stop()


tracemalloc.start()

start = time.perf_counter()
data = generator_version(100000)

# Consume the generator for a fairer comparison
total = sum(data)

generator_time = time.perf_counter() - start

_, generator_peak = tracemalloc.get_traced_memory()
tracemalloc.stop()


print("List time:", list_time)
print("Generator time:", generator_time)

print("List peak memory:", list_peak)
print("Generator peak memory:", generator_peak)
```

### Benchmarking Warning

Yeh demonstration useful hai, lekin production benchmark nahi.

Different workloads, Python versions, object sizes aur system conditions results change kar sakte hain.

Generator creation ko list construction ke saath compare karna fair nahi hoga agar generator ko consume hi na kiya jaye. ⚖️

---

# 🚨 19. Common Generator Mistakes

Ab kuch mistakes jo beginners aur experienced developers dono kar sakte hain. 😅

### Mistake 1 — Generator Exhaustion

```python
numbers = (x for x in range(3))

print(list(numbers))
print(list(numbers))
```

**Output:**

```text
[0, 1, 2]
[]
```

Generator consume ho chuka hai.

Same generator ko dobara iterate karne se values reset nahi hoti. ⚠️

### Mistake 2 — `yield` Bhool Jana

```python
def numbers():
    return 1
    return 2
```

Yeh generator nahi hai.

Function first `return` par terminate ho jayega.

### Mistake 3 — Generator Ko List Samajhna

```python
def numbers():
    yield 10
    yield 20


g = numbers()

print(g[0])
```

**Result:** `TypeError`

Generator directly indexable nahi hota.

### Mistake 4 — Generator Ko Reusable Samajhna

```python
g = (x for x in range(5))

for x in g:
    print(x)

for x in g:
    print(x)
```

Second loop mein output nahi aayega.

Agar repeat iteration chahiye, toh fresh generator create karo.

### Mistake 5 — Huge Object Yield Karna

```python
def bad_generator():
    huge_list = [0] * 10000000
    yield huge_list
```

Yeh generator hai, lekin huge list phir bhi memory consume karegi. 😭

Generator use karna alone memory efficiency guarantee nahi karta.

### Mistake 6 — Resource Cleanup Ignore Karna

File ya database resource use karne wale generator ko early stop karte waqt cleanup strategy define karo.

Context managers aur explicit closing appropriate situations mein use karo. 🔐

---

# 🧪 20. Practical Laboratory

Ab actual coding practice! 💻🔥

## Lab 1 — Even Number Generator

**Task:** 1 se 50 tak even numbers generate karo.

Expected output:

```text
2 4 6 8 10 ... 50
```

## Lab 2 — Prime Number Generator

**Task:** Given limit tak prime numbers generate karo.

Hint: Divisibility check ke liye square root tak checking sufficient hai.

## Lab 3 — Fibonacci Generator

**Task:** User se number of terms lo aur Fibonacci sequence generate karo.

## Lab 4 — Word Generator

**Task:** Ek sentence ke words ko one-by-one yield karo.

Expected input:

```text
Python is an amazing programming language
```

Expected output:

```text
Python
is
an
amazing
programming
language
```

## Lab 5 — File Log Filter

**Task:** File se sirf `ERROR` containing lines generate karo.

## Lab 6 — Chunk Processing

**Task:** Large text file ko fixed-size character chunks mein process karo.

## Lab 7 — Generator Pipeline

**Task:** Numbers generate karo, even numbers filter karo aur unke squares produce karo.

---

# 🎓 21. AKTU Semester Examination Preparation

Exam point of view se definitions, differences, working aur code-based questions important hain. 📚

## Important Short Questions

**Q1. What is a generator in Python?**

A generator is a special iterator that produces values one at a time using the `yield` keyword and preserves its execution state between yields.

**Q2. What is the purpose of `yield`?**

`yield` produces a value and suspends generator execution while preserving its state.

**Q3. What is lazy evaluation?**

Lazy evaluation is a technique in which computation is delayed until the result is actually required.

**Q4. What is StopIteration?**

`StopIteration` is an exception raised by an iterator when no more elements are available.

**Q5. What is a generator expression?**

A generator expression is a concise way to create a generator using parentheses.

Example:

```python
squares = (x * x for x in range(5))
```

## Important Long Questions

1. Explain generators in Python with suitable examples.
2. Differentiate between `yield` and `return`.
3. Explain lazy evaluation and its advantages.
4. Differentiate between list comprehension and generator expression.
5. Explain generator functions and generator expressions.
6. Explain `yield from` with an example.
7. Explain how generators help in memory-efficient programming.
8. Write a Python program to generate Fibonacci numbers using a generator.

## Important Programming Questions

- Generate even numbers using a generator.
- Generate Fibonacci sequence using `yield`.
- Read a file line-by-line using a generator.
- Filter records using generator expressions.
- Create a generator to calculate squares of numbers.

---

# 🎤 22. Interview Questions and Answers

### Q1. Is every generator an iterator?

Yes. Every generator object implements the iterator protocol.

### Q2. Is every iterator a generator?

No. Iterators can be implemented manually using `__iter__()` and `__next__()`.

### Q3. Can a generator return a value?

Yes. A generator can use `return` to terminate execution. Its returned value becomes the value of the resulting `StopIteration` exception.

### Q4. Can we restart a generator?

An exhausted generator cannot be restarted. Create a new generator object by calling the generator function again.

### Q5. What is the advantage of generators?

They allow on-demand value production, often avoiding the need to store an entire output collection in memory.

### Q6. What happens when a generator is exhausted?

It raises `StopIteration` when another value is requested.

### Q7. What is the difference between `yield` and `yield from`?

`yield` produces an individual value. `yield from` delegates iteration to another iterable or generator.

### Q8. Can generators be infinite?

Yes. A generator can produce values indefinitely, provided its execution continues.

Example:

```python
def infinite_counter():
    number = 0

    while True:
        yield number
        number += 1


counter = infinite_counter()

for _ in range(5):
    print(next(counter))
```

**Output:**

```text
0
1
2
3
4
```

### Q9. Does a generator always use less memory than a list?

No. It depends on the source data and processing logic. A generator avoids storing the complete output collection, but other objects can still consume significant memory.

### Q10. What are `send()`, `throw()` and `close()`?

They are generator methods used to send values, inject exceptions and terminate generators respectively.

---

# 🧠 23. Multiple Choice Questions

**Q1. Which keyword is used to create a generator function?**

A. `return`  
B. `yield`  
C. `generate`  
D. `iterator`

**Answer:** B — `yield` ✅

**Q2. What does a generator return when called?**

A. List  
B. Tuple  
C. Generator object  
D. Integer

**Answer:** C — Generator object ✅

**Q3. Which exception indicates that an iterator has no more values?**

A. ValueError  
B. TypeError  
C. StopIteration  
D. IndexError

**Answer:** C — StopIteration ✅

**Q4. Which evaluation strategy is commonly associated with generators?**

A. Eager  
B. Lazy  
C. Static  
D. Recursive

**Answer:** B — Lazy ✅

**Q5. Which method sends a value into a suspended generator?**

A. `append()`  
B. `send()`  
C. `insert()`  
D. `write()`

**Answer:** B — `send()` ✅

**Q6. Which keyword delegates iteration to another iterable?**

A. `yield from`  
B. `return from`  
C. `next from`  
D. `iterate`

**Answer:** A — `yield from` ✅

**Q7. Can an exhausted generator be reused?**

A. Yes  
B. No  
C. Only with `return`  
D. Only with `append`

**Answer:** B — No ✅

**Q8. Which method requests generator termination?**

A. `stop()`  
B. `terminate()`  
C. `close()`  
D. `finish()`

**Answer:** C — `close()` ✅

---

# 🏗️ 24. Engineering Challenges

Ab tumhe beginner-level examples se aage jaana hai. 😎

### Challenge 1 — Streaming CSV Processor

Ek CSV file ko line-by-line read karne wala generator implement karo.

Requirements:
- Header handling.
- Empty row filtering.
- Invalid record handling.
- Memory-efficient processing.

### Challenge 2 — API Pagination Generator

Hypothetical API ke paginated results ko generator ke through process karo.

Requirements:
- Next-page handling.
- Empty response handling.
- Error handling.
- Retry strategy ka design.

### Challenge 3 — Log Analytics Pipeline

Ek generator pipeline implement karo jo:

1. Log lines read kare.
2. Error records filter kare.
3. Error categories identify kare.
4. Summary counts produce kare.

### Challenge 4 — Large Dataset Processor

Ek large dataset ke records ko chunks mein process karo.

Requirements:
- Configurable chunk size.
- Empty input handling.
- Memory measurement.
- Processing time measurement.

**Remember:** Production engineering mein sirf code run karna enough nahi hota. Testing, observability, error handling aur resource management bhi equally important hain. 🚀

---

# 📋 25. Chapter Summary

Aaj humne Python generators ke core concepts cover kiye. 🎯

| Topic | Key Learning |
|---|---|
| Generator | Special iterator |
| `yield` | Value produce and suspend |
| `return` | Function/generator execution terminate |
| State Preservation | Execution state survives suspension |
| StopIteration | Signals exhaustion |
| Generator Expression | Concise generator creation |
| Lazy Evaluation | Demand-based computation |
| `yield from` | Delegated iteration |
| `send()` | Value sent into suspended generator |
| `throw()` | Exception injected into generator |
| `close()` | Generator termination request |
| Generator Pipeline | Multiple stages of lazy processing |
| Chunk Processing | Incremental data handling |

### Final Checklist

- [ ] Generator function explain kar sakta hoon.
- [ ] `yield` aur `return` distinguish kar sakta hoon.
- [ ] Generator state preservation explain kar sakta hoon.
- [ ] `StopIteration` handle kar sakta hoon.
- [ ] Generator expressions likh sakta hoon.
- [ ] Lazy evaluation explain kar sakta hoon.
- [ ] `yield from` use kar sakta hoon.
- [ ] `send()`, `throw()` aur `close()` understand karta hoon.
- [ ] File-processing generator implement kar sakta hoon.
- [ ] Generator pipeline design kar sakta hoon.

---

# 🌍 26. Career Connection — Why Should an Engineer Care?

Generators sirf Python interview ka topic nahi hain. 🔥

Yeh tumhari software engineering thinking ko improve karte hain.

Jab tum large datasets, logs, network streams ya continuous input process karte ho, tab tumhe decide karna hota hai:

- Data kab load karna hai?
- Kitna data memory mein rakhna hai?
- Processing kaise stream karni hai?
- Errors ko kaise isolate karna hai?
- Resources ko kab release karna hai?

Yeh decisions real engineering systems ka part hain. ⚙️

Open-source systems projects mein bhi incremental processing aur resource-efficient design useful skills hain.

**Career takeaway:** Ek strong engineer sirf output generate nahi karta; woh yeh bhi sochta hai ki output generate karne mein kitni memory, CPU aur system resources consume honge. 🧠🚀

---

# 📚 27. Reference Documentation

- Python Official Documentation — Generators: https://docs.python.org/3/reference/expressions.html#yield-expressions
- Python Official Documentation — Iterator Types: https://docs.python.org/3/library/stdtypes.html#iterator-types
- Python Official Documentation — Functional Programming HOWTO: https://docs.python.org/3/howto/functional.html
- Python Official Documentation — `itertools`: https://docs.python.org/3/library/itertools.html
- Python Official Documentation — `tracemalloc`: https://docs.python.org/3/library/tracemalloc.html

---

# 🎉 Chapter 26 Completed!

Yaar, ab tum sirf Python mein loops aur functions nahi likh rahe. 😎

Ab tum samajh rahe ho ki Python internally iteration, state preservation, lazy computation aur streaming ko kaise handle karta hai. 🐍🔥

**Next Chapter 27 — Decorators and Closures**

Agla chapter aur interesting hone wala hai! Hum seekhenge ki existing functions ke behaviour ko modify ya extend kaise karte hain — bina original function ke code ko directly change kiye. 🪄🚀

**Keep Coding. Keep Debugging. Keep Building.** 💻❤️
