# 🚀 Chapter 24 — Templates, Function Templates & Class Templates

> **Engineering mindset:** Write the logic once, make it work with multiple types, and keep the code maintainable. 🧠

---

# 🎯 1. Chapter Mission — Aaj Kya Seekhne Wale Hain?

Pichhle chapters mein tumne functions, classes, polymorphism aur operator overloading seekha.

Ab ek real programming problem dekhte hain.

Suppose tumhe two values add karne ke functions likhne hain:

```cpp
int add(int a, int b) {
    return a + b;
}

double add(double a, double b) {
    return a + b;
}

float add(float a, float b) {
    return a + b;
}
```

Ye function overloading hai, aur ye bilkul valid approach hai.

Lekin agar tumhe 30 compatible data types ke liye same logic implement karna pade, toh code duplication badh sakta hai.

C++ ek powerful feature provide karta hai:

**Templates!** 🔥

Templates ki help se hum generic code likh sakte hain jo different types ke saath work kar sake.

### Learning Outcomes

Is chapter ke baad tum:

1. Generic programming ka meaning samajh paoge.
2. Function templates create kar paoge.
3. Class templates implement kar paoge.
4. Multiple template parameters use kar paoge.
5. Template argument deduction samajh paoge.
6. Explicit template arguments provide kar paoge.
7. Function templates aur overloaded functions compare kar paoge.
8. Class templates ke practical applications develop kar paoge.
9. Template-based reusable components design kar paoge.

---

# 🧩 PART A — INTRODUCTION TO GENERIC PROGRAMMING

## 2. Generic Programming Kya Hai?

Generic programming ek programming approach hai jisme algorithms aur data structures ko specific data types ke liye hardcode karne ke bajaye reusable form mein design kiya jata hai.

Simple language mein:

**Logic same rahega, data type change ho sakta hai.**

Example:

```cpp
int a = 10;
int b = 20;

int result = a + b;
```

Ab:

```cpp
double a = 10.5;
double b = 20.5;

double result = a + b;
```

Operation same hai: addition.

Difference sirf data type ka hai.

Generic programming isi repeated logic ko reusable banane mein help karti hai.

### Real-Life Analogy 🧠

Imagine karo ek universal charging adapter hai.

Different devices ke connectors alag hain, lekin adapter multiple compatible devices ko support karta hai.

Similarly, template ek reusable code structure provide karta hai jo different suitable data types ke saath instantiate ho sakta hai.

### Where Is Generic Programming Used?

C++ Standard Template Library (STL) iska major example hai.

Examples:

| STL Component | Purpose |
|---|---|
| `std::vector` | Dynamic array |
| `std::stack` | Stack data structure |
| `std::queue` | Queue data structure |
| `std::map` | Key-value storage |
| `std::sort` | Sorting algorithm |
| `std::find` | Searching algorithm |

Tumne pehle STL ka naam suna hoga.

Ab samajh rahe ho ki templates uski foundation ka important part hain. 🚀

---

# ⚙️ PART B — FUNCTION TEMPLATES

## 3. Function Template Kya Hai?

Function template ek generic function definition hoti hai jo different data types ke liye functions generate karne mein help karti hai.

### Basic Syntax

```cpp
template <typename T>
return_type functionName(T parameter) {
    // Function body
}
```

Breakdown:

| Component | Meaning |
|---|---|
| `template` | Template declaration keyword |
| `typename` | Type parameter introduce karta hai |
| `T` | Template type parameter |
| `functionName` | Function ka naam |
| `T parameter` | Generic parameter |

`T` koi reserved keyword nahi hai. Ye programmer-selected identifier hai.

Tum `T`, `Type`, `DataType` ya koi suitable naam use kar sakte ho.

### First Function Template

```cpp
#include <iostream>

template <typename T>
T add(T a, T b) {
    return a + b;
}

int main() {
    std::cout << add(10, 20) << '\n';

    std::cout << add(10.5, 20.5) << '\n';

    return 0;
}
```

### Output

```text
30
41
```

Ek hi template definition different types ke saath use hui!

### Compiler Internally Kya Karta Hai?

Conceptually, jab compiler ye calls dekhta hai:

```cpp
add(10, 20);
add(10.5, 20.5);
```

Toh template arguments deduce karke suitable specializations instantiate karta hai.

Conceptual view:

```cpp
int add(int a, int b) {
    return a + b;
}

double add(double a, double b) {
    return a + b;
}
```

Ye explanation understanding ke liye hai. Compiler actual implementation mein template instantiation aur optimisation ke additional steps perform kar sakta hai.

**Important:** Template ka matlab runtime par automatically har possible data type handle karna nahi hai. Required template specializations generally compilation ke time instantiate hoti hain.

---

## 4. `typename` vs `class`

Function template declaration mein dono keywords use kar sakte ho:

```cpp
template <typename T>
T add(T a, T b) {
    return a + b;
}
```

Equivalent form:

```cpp
template <class T>
T add(T a, T b) {
    return a + b;
}
```

Dono examples mein meaning same hai.

### Remember

`typename` aur `class` dono type template parameters introduce kar sakte hain.

Lekin template ke kuch dependent-name contexts mein `typename` ka special role bhi hota hai. Us advanced topic ko abhi skip karte hain.

---

## 5. Function Template With Multiple Data Types

Ab thoda practical level increase karte hain. 🔥

Suppose tumhe two values mein se maximum find karna hai.

```cpp
#include <iostream>

template <typename T>
T maximum(T a, T b) {
    return (a > b) ? a : b;
}

int main() {
    std::cout << maximum(10, 20) << '\n';

    std::cout << maximum(4.5, 8.2) << '\n';

    return 0;
}
```

Output:

```text
20
8.2
```

Lekin yahan ek limitation hai.

```cpp
maximum(10, 20.5);
```

Kya hoga?

Compiler `T` ko first argument se `int` aur second argument se `double` deduce karne ki koshish karega.

Same template parameter `T` ke liye conflicting deductions milengi.

Result: compilation error.

### Solution 1 — Explicit Type Conversion

```cpp
maximum<double>(10, 20.5);
```

Yahan hum explicitly `T = double` specify kar rahe hain.

### Solution 2 — Two Template Parameters

```cpp
#include <iostream>

template <typename T1, typename T2>
void displayValues(T1 a, T2 b) {
    std::cout << a << '\n';
    std::cout << b << '\n';
}

int main() {
    displayValues(10, 20.5);

    return 0;
}
```

Output:

```text
10
20.5
```

Ab `T1` aur `T2` independently deduce ho sakte hain.

**Engineering takeaway:** Template parameters ka design function ki requirements ke according karo.

---

## 6. Template Argument Deduction

Template argument deduction ka matlab compiler arguments ke basis par template parameters ke types determine karta hai.

Example:

```cpp
template <typename T>
void display(T value) {
    std::cout << value << '\n';
}
```

Calls:

```cpp
display(10);
display(10.5);
display('A');
```

Compiler generally deduce karega:

| Call | Deducted Type |
|---|---|
| `display(10)` | `int` |
| `display(10.5)` | `double` |
| `display('A')` | `char` |

### Explicit Template Arguments

Kabhi-kabhi tum compiler ko type explicitly batana chahte ho.

```cpp
display<double>(10);
```

Yahan template parameter `T` explicitly `double` hai.

Function argument `10` ko parameter type `double` ke according convert kiya ja sakta hai.

### Important Difference

```cpp
display(10);
```

Compiler deduction karta hai.

```cpp
display<double>(10);
```

Programmer explicitly template argument provide karta hai.

---

## 7. Function Templates and Overloading

Ek interesting feature: function templates bhi overload ho sakte hain.

Example:

```cpp
#include <iostream>

template <typename T>
void show(T value) {
    std::cout << "Template function: "
              << value << '\n';
}

void show(int value) {
    std::cout << "Normal integer function: "
              << value << '\n';
}

int main() {
    show(10);
    show(10.5);

    return 0;
}
```

Output:

```text
Normal integer function: 10
Template function: 10.5
```

Kyun?

For `show(10)`, non-template function exact match hai, so it is preferred over the otherwise equally good template specialization.

For `show(10.5)`, integer overload requires a conversion, while template overload is an exact match.

### Important Note

Function template overload resolution detailed rules follow karta hai.

Har situation mein non-template function automatically win nahi karta. Best viable function selection ke rules apply hote hain.

---

# 🏗️ PART C — CLASS TEMPLATES

## 8. Class Template Kya Hai?

Ab tak humne generic functions dekhe.

Lekin suppose tumhe ek reusable class create karni hai jo different types ka data store kar sake.

Example:

- Integer container
- Double container
- Character container
- String container

Kya har type ke liye separate class banaoge?

```cpp
class IntegerBox {};
class DoubleBox {};
class StringBox {};
```

Unnecessary duplication!

Class templates is problem ko solve karte hain.

### Basic Syntax

```cpp
template <typename T>
class ClassName {
private:
    T data;

public:
    void setData(T value) {
        data = value;
    }

    T getData() const {
        return data;
    }
};
```

### First Class Template

```cpp
#include <iostream>
#include <string>

template <typename T>
class Box {
private:
    T value;

public:
    Box(T v) : value(v) {}

    void display() const {
        std::cout << value << '\n';
    }
};

int main() {
    Box<int> intBox(100);

    Box<double> doubleBox(45.67);

    Box<std::string> stringBox("Hello C++");

    intBox.display();
    doubleBox.display();
    stringBox.display();

    return 0;
}
```

Output:

```text
100
45.67
Hello C++
```

### Understanding `Box<int>`

```cpp
Box<int> intBox(100);
```

Yahan:

- `Box` is the class template.
- `int` is the template argument.
- `Box<int>` is a specialization generated from the primary template.
- `intBox` is an object of that specialization.

Similarly:

```cpp
Box<double> doubleBox(45.67);
```

Yahan `T = double`.

**Important:** `Box<int>` aur `Box<double>` different class specializations hain.

---

## 9. Class Template With Multiple Parameters

Suppose tum ek class banana chahte ho jo key aur value dono store kare.

Example:

```text
Student ID → Student Name
101        → Aman
102        → Rahul
```

Yahan ID integer hai aur name string.

Ek single template parameter sufficient nahi hoga.

### Complete Example

```cpp
#include <iostream>
#include <string>

template <typename K, typename V>
class Pair {
private:
    K key;
    V value;

public:
    Pair(K k, V v)
        : key(k), value(v) {}

    void display() const {
        std::cout << key << " : "
                  << value << '\n';
    }
};

int main() {
    Pair<int, std::string> student(
        101, "Aman"
    );

    Pair<std::string, double> product(
        "Laptop", 55000.0
    );

    student.display();
    product.display();

    return 0;
}
```

Output:

```text
101 : Aman
Laptop : 55000
```

### Real Engineering Connection

Generic key-value structures databases, configuration systems aur application frameworks mein useful hote hain.

STL ka `std::pair` bhi do values ko combine karne ka standard generic type provide karta hai.

---

## 10. Class Template Member Functions Outside the Class

Ab thoda professional code structure samajhte hain.

Class template ke member functions class ke bahar define kiye ja sakte hain.

Example:

```cpp
#include <iostream>

template <typename T>
class Calculator {
private:
    T a;
    T b;

public:
    Calculator(T x, T y);

    T add() const;
};

template <typename T>
Calculator<T>::Calculator(T x, T y)
    : a(x), b(y) {
}

template <typename T>
T Calculator<T>::add() const {
    return a + b;
}

int main() {
    Calculator<int> c1(10, 20);

    Calculator<double> c2(5.5, 4.5);

    std::cout << c1.add() << '\n';
    std::cout << c2.add() << '\n';

    return 0;
}
```

Output:

```text
30
10
```

### Syntax Ko Samjho

```cpp
template <typename T>
T Calculator<T>::add() const
```

Important parts:

- `template <typename T>` template parameter declaration hai.
- `Calculator<T>` templated class specialization ko refer karta hai.
- `::` scope resolution operator hai.
- `add()` member function hai.

**Remember:** Template definitions ko generally use karne wali translation unit ke liye available hona chahiye. Isi wajah se template code commonly header files mein define kiya jata hai.

---

# 🧠 PART D — PRACTICAL TEMPLATE DESIGN

## 11. Practical Project — Generic Storage Container

Ab ek real programming problem solve karte hain.

Suppose tumhe ek simple storage container banana hai.

Requirements:

- Ek value store karni hai.
- Value update karni hai.
- Stored value retrieve karni hai.
- Different data types support karne hain.

### Complete Program

```cpp
#include <iostream>
#include <string>

template <typename T>
class Storage {
private:
    T data;

public:
    Storage(const T& value)
        : data(value) {}

    void update(const T& value) {
        data = value;
    }

    const T& get() const {
        return data;
    }

    void display() const {
        std::cout << "Stored value: "
                  << data << '\n';
    }
};

int main() {
    Storage<int> age(20);

    Storage<std::string> name("Aman");

    Storage<double> percentage(85.5);

    age.display();
    name.display();
    percentage.display();

    age.update(21);

    age.display();

    return 0;
}
```

Output:

```text
Stored value: 20
Stored value: Aman
Stored value: 85.5
Stored value: 21
```

### Engineering Analysis

Notice karo:

- Storage class ka logic reusable hai.
- Data type template argument ke basis par select hota hai.
- Same implementation multiple specializations ke liye use ho sakti hai.

Lekin ek limitation bhi hai.

`T` type ko assignment aur stream insertion operations support karne honge for this particular implementation.

Har possible C++ type ke saath ye class automatically work nahi karegi.

**Generic code ka matlab unrestricted code nahi. It means reusable code with defined type requirements.**

---

## 12. Template Constraints — Har Type Compatible Nahi Hota

Ye concept mind buildup ke liye important hai. 🧠

Example:

```cpp
template <typename T>
T add(T a, T b) {
    return a + b;
}
```

Kya ye function har data type ke liye work karega?

Nahi!

`T` ke liye `+` operation valid hona chahiye.

Example:

```cpp
add(10, 20);
```

Works.

```cpp
add(2.5, 3.5);
```

Works.

Lekin kisi custom class mein `operator+` defined nahi hai, toh template instantiation fail ho sakti hai.

### Type Requirements

Generic programming mein type requirements important hain.

| Operation | Type Requirement |
|---|---|
| `a + b` | Addition supported |
| `a > b` | Greater-than comparison supported |
| `data = value` | Assignment supported |
| `std::cout << data` | Stream insertion supported |

C++20 introduced **Concepts**, which allow template requirements to be expressed more explicitly.

Hum Concepts ko advanced generic programming ke context mein later study karenge.

---

# 🏢 PART E — INDUSTRY REALITY CHECK

## 13. Hypothetical Engineering Scenario: Reusable Data Processing Module

Imagine karo tum ek native data-processing module bana rahe ho.

Module ko different numeric types process karne hain:

- Integer sensor readings
- Floating-point measurements
- Long integer timestamps

### Initial Implementation

```cpp
int processInteger(int value) {
    return value * 2;
}

double processDouble(double value) {
    return value * 2;
}

float processFloat(float value) {
    return value * 2;
}
```

Problem:

Same logic repeated hai.

### Root Cause

- Duplicated implementation.
- Changes multiple functions mein karne padenge.
- Testing workload increase ho sakta hai.
- Maintenance complicated ho sakti hai.

### Improved Design

```cpp
template <typename T>
T process(T value) {
    return value * 2;
}
```

Now:

```cpp
process(10);
process(10.5);
process(5.5f);
```

Same generic implementation different numeric types ke saath work kar sakti hai.

### Engineering Decision

Lekin ek important detail:

`T` ke arithmetic behaviour aur result type ko samajhna zaroori hai.

For example, integer arithmetic overflow, floating-point precision aur conversion rules still apply.

Templates type-related code duplication reduce karte hain; they do not automatically make arithmetic safe.

### Testing Strategy

Test cases:

| Input | Expected Behaviour |
|---|---|
| Positive integer | Correct multiplication |
| Negative integer | Correct signed result |
| Floating-point value | Expected precision |
| Zero | Zero |
| Large integer | Overflow considerations |
| Unsupported custom type | Appropriate compile-time diagnostic |

### Trade-Offs

**Advantages:**

- Reusable code.
- Compile-time type checking.
- Less duplicated logic.
- Supports generic libraries.
- Can enable efficient type-specific code generation.

**Limitations:**

- Compiler errors can become complex.
- Template instantiations can increase binary size.
- Compile times may increase.
- Type requirements must be understood.
- Poorly designed templates can become difficult to maintain.

**Industry takeaway:** Generic programming is valuable when it improves reuse without sacrificing readability or type safety.

---

# 🧪 PART F — HANDS-ON CODING LAB

## 14. Level 1 — Foundation Problems

### Problem 1: Generic Addition

Create a function template:

```cpp
add(a, b)
```

Test with:

- `int`
- `float`
- `double`

### Problem 2: Generic Maximum

Create a function template that returns the greater of two values.

Test:

```cpp
maximum(10, 20);
maximum(5.5, 2.5);
```

### Problem 3: Generic Swap

Create a function template:

```cpp
swapValues(a, b);
```

Use references so that original variables are modified.

Hint:

```cpp
template <typename T>
void swapValues(T& a, T& b);
```

### Problem 4: Multiple Template Parameters

Create a function that accepts:

- Integer ID
- String name
- Double percentage

Print all values.

---

## 15. Level 2 — Application Problems

### Problem 5: Generic Box

Create:

```cpp
Box<int>
Box<double>
Box<std::string>
```

Requirements:

- Store one value.
- Update the value.
- Retrieve the value.
- Display the value.

### Problem 6: Generic Pair

Create a class template that stores two different data types.

Example:

```cpp
Pair<int, std::string> student(101, "Aman");
```

### Problem 7: Generic Calculator

Create a class template supporting:

- Addition
- Subtraction
- Multiplication
- Division

Think about division by zero and the type of returned result.

---

## 16. Level 3 — Engineering Challenge 🔥

### Challenge: Generic Inventory System

Design a generic inventory container.

Requirements:

1. Store a collection of values.
2. Support different data types.
3. Add new values.
4. Display all values.
5. Search for a value.
6. Return the number of stored items.
7. Handle empty storage safely.

Start with a class template:

```cpp
template <typename T>
class Inventory {
    // Your implementation
};
```

Test with:

```cpp
Inventory<int> productIds;
Inventory<double> productPrices;
Inventory<std::string> productNames;
```

### Bonus Challenges

- Add a function template to calculate the maximum value.
- Add support for custom classes.
- Define what operations the stored type must support.
- Compare your implementation with `std::vector<T>`.

**Mind-building question:** Why would an engineer use `std::vector<T>` instead of creating a custom generic dynamic array from scratch?

Think about memory management, testing, reliability and maintenance.

---

# 📝 PART G — AKTU EXAM PREPARATION

## 17. Important Definitions

### Generic Programming

Generic programming is a programming paradigm that allows algorithms and data structures to be written independently of specific data types.

### Template

A template is a C++ feature used to define generic functions and classes that can operate with different data types.

### Function Template

A function template defines a generic function that can be instantiated for different types.

### Class Template

A class template defines a generic class that can be instantiated with different template arguments.

### Template Instantiation

Template instantiation is the process by which the compiler generates a specialization from a template for particular template arguments when required.

---

## 18. Important AKTU-Style Questions

### Short Answer Questions

1. What is generic programming?
2. Define template in C++.
3. What is a function template?
4. What is a class template?
5. Differentiate between `typename` and `class` in template parameter declarations.
6. What is template argument deduction?
7. What is explicit template argument specification?
8. What is template instantiation?
9. Can a function template have multiple template parameters?
10. Why are templates useful in STL?

### Long Answer Questions

1. Explain function templates with a suitable program.
2. Explain class templates with a suitable program.
3. Differentiate between function templates and class templates.
4. Explain multiple template parameters with an example.
5. Explain template argument deduction.
6. Discuss advantages and limitations of generic programming.

### Programming Questions

1. Write a function template to swap two values.
2. Write a function template to find the maximum of two values.
3. Implement a generic class to store a value.
4. Create a class template with two different type parameters.
5. Write a generic calculator using class templates.

---

# 🎯 PART H — INTERVIEW & GATE CONCEPTS

## 19. Interview Questions

**Q1. What is the main purpose of templates?**

To write reusable generic code for different compatible types.

**Q2. Are templates runtime polymorphism?**

No. Templates primarily support compile-time generic programming.

**Q3. What is the difference between function overloading and function templates?**

Function overloading defines multiple functions with different parameter lists. Function templates define generic functions that can be instantiated for suitable types.

**Q4. Can a class template have multiple parameters?**

Yes.

Example:

```cpp
template <typename T, typename U>
class Pair {};
```

**Q5. Can template parameters be deduced when creating a class template object?**

Yes, in suitable cases through Class Template Argument Deduction (CTAD), introduced in C++17.

**Q6. What is the difference between a template and a template specialization?**

A template is the generic definition. A specialization provides an implementation for particular template arguments.

**Q7. Does a template automatically support every data type?**

No. The type must satisfy the operations and requirements used by the template.

**Q8. What is STL?**

The Standard Template Library is a collection of generic containers, algorithms, iterators and related components provided by the C++ standard library.

---

# 📌 20. Chapter Summary — What Must Stay in Your Mind?

| Concept | Key Takeaway |
|---|---|
| Generic Programming | Type-independent reusable design |
| Function Template | Generic function |
| Class Template | Generic class |
| `typename` | Introduces a type template parameter |
| Multiple Parameters | Supports different types in one template |
| Deduction | Compiler determines template arguments |
| Explicit Arguments | Programmer specifies template arguments |
| Instantiation | Generates a required specialization |
| STL | Major practical use of templates |
| Type Requirements | Operations must be valid for the selected types |

---

# 🧠 21. Final Engineering Mindset

Yaar, ek baar apni learning journey dekho. ❤️

Initially tumne basic variables aur functions seekhe.

Phir:

- Classes and Objects
- Constructors and Destructors
- Inheritance
- Polymorphism
- Operator Overloading
- Copying and Resource Management

Aur ab tum generic programming seekh rahe ho.

Ye concepts ek doosre se connected hain.

Ab tum sirf ek particular problem ka solution nahi likh rahe; tum reusable components design karne ki direction mein progress kar rahe ho.

### Three Questions Before You Finish

1. Kya tum ek function template bina notes dekhe likh sakte ho?
2. Kya tum ek class template implement kar sakte ho?
3. Kya tum explain kar sakte ho ki template har possible type ke saath automatically work kyun nahi karta?

Agar teeno ka answer yes hai, toh chapter ka core objective achieve ho raha hai. 🏆

### Chapter Completion Checklist

- [ ] Generic programming samjha.
- [ ] Function template implement kiya.
- [ ] Multiple template parameters use kiye.
- [ ] Template argument deduction samjha.
- [ ] Explicit template arguments use kiye.
- [ ] Class template implement kiya.
- [ ] Member functions outside class define kiye.
- [ ] Type requirements samjhe.
- [ ] At least three coding problems solve kiye.

---

## ⏭️ NEXT CHAPTER 25 — EXCEPTION HANDLING & CUSTOM EXCEPTIONS

Next chapter mein hum ek important engineering problem solve karenge:

**What happens when your program encounters an unexpected situation?**

Invalid input, file opening failure, memory allocation failure, division-related errors aur custom application errors ko systematically handle kaise karte hain?

Hum `try`, `throw`, `catch`, standard exceptions aur custom exception classes explore karenge.

Ab coding sirf successful execution tak limited nahi rahegi. Hum failure handling bhi engineer karna seekhenge. 😎⚙️
