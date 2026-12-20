# 🧬 Module 22 — Compile-Time and Runtime Polymorphism

> **Stage IV — Inheritance and Polymorphism** 🚀  
> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering** 💻  
> **Module ID:** `STAGE-IV-M22`  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development  
> **Technical Track:** Static polymorphism, dynamic polymorphism, overloading, overriding, templates, generics and duck typing  
> **Professional Track:** Extensible API design and implementation-independent software development

---

# 🌟 1. Module Introduction

Imagine you are developing a payment application. 📱

Your application supports three payment methods:

- UPI. 💸
- Credit card. 💳
- Digital wallet. 👛

A customer selects a payment method and clicks:

**PAY NOW.**

Now think about what happens internally.

The application performs the same general operation:

```text
processPayment()
```

But the actual behaviour differs:

```text
UPI          → Process UPI payment
Credit Card  → Process card payment
Wallet       → Process wallet payment
```

The operation is conceptually the same, but its implementation changes.

How can software achieve this?

Welcome to **POLYMORPHISM**. 🧬

## 🧠 1.1 Understanding the word

Polymorphism comes from two Greek roots:

- **Poly** = Many.
- **Morph** = Forms.

Therefore:

**Polymorphism means many forms.**

In programming, polymorphism allows one interface, operation or abstraction to work with different types or implementations.

### Visualisation — One command, multiple behaviours

```text
                   PROCESS PAYMENT
                          |
             +------------+------------+
             |            |            |
             ▼            ▼            ▼
            UPI          CARD        WALLET
             |            |            |
             ▼            ▼            ▼
         UPI API      BANK API     WALLET API
             |            |            |
             ▼            ▼            ▼
         PAYMENT      PAYMENT      PAYMENT
         COMPLETE     COMPLETE     COMPLETE
```

One general operation.

Different implementations.

That is the central idea.

## 🎯 1.2 Learning Objectives

By completing this module, you should be able to:

1. Define polymorphism.
2. Understand why polymorphism is useful.
3. Differentiate compile-time and runtime polymorphism.
4. Understand static binding and dynamic binding.
5. Understand function overloading.
6. Understand operator overloading.
7. Understand function overriding.
8. Understand method overriding.
9. Understand subtype polymorphism.
10. Understand parametric polymorphism.
11. Understand ad-hoc polymorphism.
12. Understand templates and generics.
13. Understand duck typing.
14. Understand protocol-based polymorphism.
15. Understand virtual functions in C++.
16. Understand interface-based polymorphism in Java.
17. Understand Python's dynamic dispatch.
18. Understand polymorphism in C#, TypeScript, Kotlin, Swift, Go and Rust.
19. Compare polymorphic mechanisms across languages.
20. Design extensible software APIs.
21. Test different implementations through common contracts.
22. Identify situations where polymorphism is unnecessary.

---

# 📚 2. Prerequisites and Knowledge Connections

This module connects several earlier concepts.

| Previous Module | Connection |
|---|---|
| Module 01 | Understanding OOP |
| Module 02 | Programming paradigms |
| Module 03 | Object identity, state and behaviour |
| Module 04 | Inheritance and abstraction |
| Module 05 | Object-oriented analysis |
| Module 06 | Choosing programming paradigms |
| Module 07 | Classes and objects |
| Module 08 | Encapsulation |
| Module 09 | Constructors |
| Module 10 | Object lifetime |
| Module 11 | Static and instance members |
| Module 12 | Abstract Data Types and contracts |
| Modules 13–18 | Memory, ownership and object lifecycle |
| Module 19 | Inheritance |
| Module 20 | Interfaces and mixins |
| Module 21 | Association, aggregation and composition |

### The learning progression

Module 19:

**A Dog IS AN Animal.**

Module 20:

**A Smartphone can implement Camera and Network capabilities.**

Module 21:

**A Student enrols in a Course.**

Module 22:

**Different objects can respond to the same operation in different ways.**

That final idea is polymorphism. 🧠

---

# 🧩 3. Why Do We Need Polymorphism?

Let's start with a problem.

Suppose you build a payment application without polymorphism.

You might write:

```cpp
if (paymentType == "UPI") {
    // Process UPI
}
else if (paymentType == "CARD") {
    // Process card
}
else if (paymentType == "WALLET") {
    // Process wallet
}
```

This works for three payment methods.

But imagine your application supports:

- UPI.
- Credit card.
- Debit card.
- Net banking.
- Digital wallet.
- International payments.
- Cryptocurrency payments.

Your conditional logic becomes increasingly complicated.

Every time you introduce a new payment provider, you may need to modify existing code.

This creates maintenance problems.

### Without polymorphism

```text
                 PAYMENT SYSTEM
                       |
                IF / ELSE LOGIC
                       |
          +------------+------------+
          |            |            |
          ▼            ▼            ▼
         UPI          CARD        WALLET
```

### With polymorphism

```text
                 PAYMENT SYSTEM
                       |
                       ▼
                PAYMENT CONTRACT
                       |
          +------------+------------+
          |            |            |
          ▼            ▼            ▼
         UPI          CARD        WALLET
```

The payment system works with a common abstraction.

Each payment implementation handles its own behaviour.

### Professional benefit

Polymorphism helps us build systems that are:

- Extensible.
- Maintainable.
- Reusable.
- Testable.
- Loosely coupled.
- Easier to integrate with new implementations.

---

# 🧠 4. Understanding Polymorphism Through an Everyday Example

Imagine you have a universal remote control. 📺

It has a button:

```text
POWER
```

You can use that operation with different compatible devices:

- Television.
- Projector.
- Music system.

The operation is conceptually the same.

But each device performs its own implementation.

```text
                POWER BUTTON
                      |
          +-----------+-----------+
          |           |           |
          ▼           ▼           ▼
          TV       PROJECTOR   MUSIC SYSTEM
          |           |           |
          ▼           ▼           ▼
       TV ON      PROJECTOR ON  MUSIC ON
```

This is a useful mental model for polymorphism.

However, in actual software, the relationship must be represented through appropriate types, contracts or dispatch mechanisms.

---

# 🧬 5. Types of Polymorphism

There are several forms of polymorphism.

For this module, we will organise them into two broad learning categories.

## 5.1 Compile-Time Polymorphism

Also called:

- Static polymorphism.
- Early-binding polymorphism.

The compiler determines which implementation to use during compilation or through compile-time mechanisms.

Examples:

- Function overloading.
- Operator overloading.
- Templates in C++.
- Generic programming.

## 5.2 Runtime Polymorphism

Also called:

- Dynamic polymorphism.
- Late-binding polymorphism.
- Dynamic dispatch in relevant language models.

The implementation is selected during program execution according to the actual runtime object or dispatch mechanism.

Examples:

- Virtual functions in C++.
- Method overriding through base-class references in Java.
- Overridden methods in Python.
- Interface dispatch in Java and C#.
- Dynamic protocol dispatch in relevant language mechanisms.

### Complete visualisation

```text
                    POLYMORPHISM
                         |
              +----------+----------+
              |                     |
              ▼                     ▼
       COMPILE-TIME              RUNTIME
       POLYMORPHISM           POLYMORPHISM
              |                     |
       +------+-------+       +-----+------+
       |      |       |       |            |
       ▼      ▼       ▼       ▼            ▼
   FUNCTION OPERATOR TEMPLATES OVERRIDING  DYNAMIC
  OVERLOAD OVERLOAD          /INTERFACES  DISPATCH
```

### Comparison

| Property | Compile-Time | Runtime |
|---|---|---|
| Selection | During compilation or compile-time instantiation | During execution |
| Common mechanisms | Overloading, templates | Virtual methods, interface dispatch |
| Typical dispatch | Static | Dynamic |
| Runtime flexibility | Depends on mechanism; often less dynamic | Supports runtime-selected implementations |
| Examples | C++ templates, function overloading | C++ virtual functions, Java overriding |

**Important:** These are broad conceptual categories. Different languages implement their mechanisms differently, and not every form of polymorphism fits perfectly into a single binary classification.

---

# ⚙️ 6. Function Overloading

Let's begin with one of the easiest forms of compile-time polymorphism.

## 6.1 Definition

Function overloading means defining multiple functions with the same name but different parameter lists.

The compiler selects the appropriate overload based on the arguments and overload-resolution rules.

### Everyday example

Imagine a machine called:

```text
CALCULATE
```

It can receive:

- Two integers.
- Three integers.
- Two floating-point numbers.

The operation name remains the same.

The input changes.

## 6.2 C++ example

```cpp
#include <iostream>
using namespace std;

class Calculator {
public:

    int add(int a, int b) {
        return a + b;
    }

    int add(int a, int b, int c) {
        return a + b + c;
    }

    double add(double a, double b) {
        return a + b;
    }
};

int main() {

    Calculator calc;

    cout << calc.add(10, 20) << endl;

    cout << calc.add(10, 20, 30) << endl;

    cout << calc.add(10.5, 20.5) << endl;

    return 0;
}
```

### Output

```text
30
60
31
```

## 6.3 How does the compiler decide?

Consider:

```cpp
calc.add(10, 20);
```

The compiler examines the available overloads.

```text
add(int, int)
add(int, int, int)
add(double, double)
```

The first overload is the best match.

For:

```cpp
calc.add(10, 20, 30);
```

The three-parameter overload is selected.

For:

```cpp
calc.add(10.5, 20.5);
```

The floating-point overload is selected.

### Visualisation

```text
             add()
               |
       +-------+-------+
       |       |       |
       ▼       ▼       ▼
     add(2)  add(3)  add(double)
       |       |       |
       ▼       ▼       ▼
      30      60      31
```

## 6.4 Important rules of function overloading

Functions can be overloaded by changing:

- Number of parameters.
- Parameter types.
- Parameter order.

Example:

```cpp
void display(int value);

void display(double value);

void display(string value);

void display(int value, double price);
```

### Can we overload only by changing the return type?

No.

This is invalid:

```cpp
int calculate(int x);

double calculate(int x);
```

The parameter lists are identical.

The compiler cannot select between them based on the return type alone.

### Can parameter names differ?

Changing parameter names does not create a new overload.

These declarations have the same parameter signature:

```cpp
void show(int age);

void show(int marks);
```

They cannot coexist as separate overloads in the same scope.

### C++ overload resolution

Overload resolution considers:

1. Candidate functions.
2. Viable functions.
3. Implicit conversions.
4. Conversion ranking.
5. Best viable candidate.

If there is no unique best candidate, the call may be ambiguous.

---

# 🧮 7. Operator Overloading

You already know operators such as:

```cpp
+
-
*
/
==
<
```

They perform operations on built-in types.

But what if you create your own class?

For example:

```cpp
class Complex {
};
```

What should this mean?

```cpp
c1 + c2
```

C++ allows us to define suitable operator behaviour for user-defined types.

This is called **operator overloading**.

## 7.1 Definition

Operator overloading allows an operator to be given a suitable implementation for user-defined types.

### Everyday analogy

Imagine the `+` operator.

For integers:

```text
10 + 20 = 30
```

For strings:

```text
"Hello" + "World"
```

The operation has different type-specific behaviour.

C++ allows suitable user-defined operator overloads.

## 7.2 C++ example — Complex numbers

A complex number has two parts:

\[
z=a+bi
\]

Where:

- \(a\) is the real part.
- \(b\) is the imaginary part.
- \(i^2=-1\).

Suppose:

\[
z_1=2+3i
\]

\[
z_2=4+5i
\]

Then:

\[
z_1+z_2=(2+4)+(3+5)i
\]

\[
z_1+z_2=6+8i
\]

Let's implement it.

```cpp
#include <iostream>
using namespace std;

class Complex {
public:
    int real;
    int imaginary;

    Complex(int r, int i)
        : real(r), imaginary(i) {}

    Complex operator+(const Complex& other) const {

        return Complex(
            real + other.real,
            imaginary + other.imaginary
        );
    }

    void display() const {
        cout << real
             << " + "
             << imaginary
             << "i\n";
    }
};

int main() {

    Complex c1(2, 3);
    Complex c2(4, 5);

    Complex result = c1 + c2;

    result.display();

    return 0;
}
```

Output:

```text
6 + 8i
```

### What happened internally?

This expression:

```cpp
c1 + c2
```

is handled through the overloaded `operator+` member function.

Conceptually:

```cpp
c1.operator+(c2);
```

The compiler applies the language's operator-expression and overload-resolution rules.

### Important operator-overloading rules

In C++:

- You cannot invent completely new operator symbols.
- You cannot change an operator's precedence.
- You cannot change its associativity.
- You cannot change the number of operands required by an operator.
- At least one operand must involve a user-defined type for an overloaded operator.
- Some operators cannot be overloaded, such as `.` and `::`.

Operator overloading should preserve intuitive meaning.

Do not overload `+` to delete a database record. 😭

That would make the code extremely confusing.

---

# 🧠 8. Function Overloading vs Function Overriding

Students frequently confuse these two concepts.

Let's separate them.

## 8.1 Function overloading

Same function name.

Different parameter lists.

```cpp
class Calculator {
public:
    int add(int a, int b) {
        return a + b;
    }

    double add(double a, double b) {
        return a + b;
    }
};
```

## 8.2 Function overriding

A derived class provides its own implementation of an inherited virtual function.

```cpp
class Animal {
public:
    virtual void sound() {
        cout << "Animal sound\n";
    }
};

class Dog : public Animal {
public:
    void sound() override {
        cout << "Dog barks\n";
    }
};
```

### Comparison

| Feature | Overloading | Overriding |
|---|---|---|
| Function name | Same | Same |
| Parameters | Different overload signatures | Matching override signature, subject to language rules |
| Inheritance required | No | Yes, for class-based overriding |
| Main purpose | Multiple ways to call an operation | Specialised implementation |
| C++ dispatch | Normally compile-time overload resolution | Runtime dispatch when virtual dispatch applies |
| Example | `add(int,int)` and `add(double,double)` | `Animal::sound()` and `Dog::sound()` |

### Memory trick

**Overloading = Same name, different inputs.**

**Overriding = Derived class changes inherited virtual behaviour.**

---

# 🧬 9. Understanding Runtime Polymorphism

Now we reach the heart of this module.

Imagine:

```text
             ANIMAL
                |
       +--------+--------+
       |        |        |
       ▼        ▼        ▼
      DOG      CAT      COW
```

Each animal can make a sound.

But their sounds differ.

```text
DOG → Bark
CAT → Meow
COW → Moo
```

We want to call:

```cpp
animal.sound();
```

And let the actual object determine the implementation.

This is runtime polymorphism.

## 9.1 Definition

Runtime polymorphism allows an operation to be dispatched to an appropriate implementation during program execution, commonly according to the actual runtime type of an object.

In C++, virtual functions provide the standard mechanism for runtime dispatch through base-class pointers or references.

---

# ⚙️ 10. Virtual Functions in C++

## 10.1 What is a virtual function?

A virtual function is a member function declared with the `virtual` keyword in a base class that can be overridden in derived classes.

When called through a suitable base-class pointer or reference, the derived implementation can be selected dynamically.

### Example

```cpp
#include <iostream>
using namespace std;

class Animal {
public:
    virtual void sound() {
        cout << "Animal makes a sound\n";
    }
};

class Dog : public Animal {
public:
    void sound() override {
        cout << "Dog barks\n";
    }
};

class Cat : public Animal {
public:
    void sound() override {
        cout << "Cat meows\n";
    }
};

int main() {

    Dog dog;
    Cat cat;

    Animal* animal;

    animal = &dog;
    animal->sound();

    animal = &cat;
    animal->sound();

    return 0;
}
```

### Output

```text
Dog barks
Cat meows
```

### Let's understand this slowly.

First:

```cpp
Animal* animal;
```

We create a pointer that can point to an `Animal` object or an appropriately derived object.

Then:

```cpp
animal = &dog;
```

The pointer refers to a `Dog`.

Next:

```cpp
animal->sound();
```

Because `sound()` is virtual, the call dispatches to `Dog::sound()`.

Later:

```cpp
animal = &cat;
```

The pointer now refers to a `Cat`.

The same expression:

```cpp
animal->sound();
```

dispatches to `Cat::sound()`.

### The magic

```text
                ANIMAL POINTER
                      |
               +------+------+
               |             |
               ▼             ▼
              DOG           CAT
               |             |
               ▼             ▼
          DOG::sound()  CAT::sound()
               |             |
               ▼             ▼
              BARK          MEOW
```

One base-class interface.

Multiple runtime behaviours.

---

# 🧠 11. Static Binding vs Dynamic Binding

This distinction is essential.

## 11.1 Static binding

Static binding means that the target operation is selected through compile-time rules rather than runtime virtual dispatch.

Example:

```cpp
class Animal {
public:
    void sound() {
        cout << "Animal sound\n";
    }
};

class Dog : public Animal {
public:
    void sound() {
        cout << "Dog bark\n";
    }
};

int main() {

    Dog dog;

    Animal* animal = &dog;

    animal->sound();

    return 0;
}
```

Output:

```text
Animal sound
```

Why?

Because `sound()` is not virtual.

The compiler resolves the call using the static type of the expression, which is `Animal*`.

## 11.2 Dynamic binding

Now declare the base method virtual.

```cpp
virtual void sound()
```

The call can dispatch to the implementation associated with the actual runtime object.

Output:

```text
Dog bark
```

### Visual comparison

```text
STATIC BINDING
──────────────

Animal* → Dog

Call sound()

        |
        ▼

Animal::sound()


DYNAMIC BINDING
───────────────

Animal* → Dog

Call sound()

        |
        ▼

Runtime dispatch

        |
        ▼

Dog::sound()
```

### Comparison

| Static Binding | Dynamic Binding |
|---|---|
| Target determined by compile-time rules | Target selected through runtime dispatch |
| Common for non-virtual C++ methods | Common for virtual C++ methods |
| Does not require a runtime polymorphic call | Requires an applicable dynamic dispatch mechanism |
| Often easier to optimise | May involve dispatch overhead |

---

# 🧬 12. The `override` Keyword

C++ provides the `override` specifier.

Example:

```cpp
class Animal {
public:
    virtual void sound() {
        cout << "Animal sound\n";
    }
};

class Dog : public Animal {
public:
    void sound() override {
        cout << "Dog bark\n";
    }
};
```

Why use `override`?

It tells the compiler:

> I intend this function to override a virtual function from a base class.

If the function does not actually override an appropriate base-class virtual function, compilation fails.

This catches mistakes.

### Example of a mistake

```cpp
class Animal {
public:
    virtual void sound() {}
};

class Dog : public Animal {
public:
    void sounds() override {}
};
```

This fails because `sounds()` does not override `sound()`.

### Professional recommendation

Use `override` for intended C++ virtual overrides.

It improves correctness and maintainability.

---

# 🧠 13. The `final` Keyword

C++ allows a virtual function or class to be marked `final`.

This prevents further overriding or derivation as appropriate.

Example:

```cpp
class Animal {
public:
    virtual void sound() final {
        cout << "Animal sound\n";
    }
};
```

A derived class cannot override that function.

A class can also be final:

```cpp
class Dog final {
};
```

Another class cannot derive from `Dog`.

This is useful when an extension point should be closed deliberately.

---

# 🧬 14. Abstract Classes and Pure Virtual Functions

An abstract class defines an abstraction that is not intended to be instantiated directly.

In C++, a class is abstract if it has at least one pure virtual function that has not been implemented as required.

## 14.1 Pure virtual function

Syntax:

```cpp
virtual void draw() = 0;
```

The `= 0` indicates a pure virtual function.

### Example

```cpp
#include <iostream>
using namespace std;

class Shape {
public:
    virtual void draw() = 0;

    virtual ~Shape() = default;
};

class Circle : public Shape {
public:
    void draw() override {
        cout << "Drawing Circle\n";
    }
};

class Rectangle : public Shape {
public:
    void draw() override {
        cout << "Drawing Rectangle\n";
    }
};

int main() {

    Circle circle;
    Rectangle rectangle;

    Shape* shape = &circle;
    shape->draw();

    shape = &rectangle;
    shape->draw();

    return 0;
}
```

Output:

```text
Drawing Circle
Drawing Rectangle
```

### Why can we not create a Shape object?

Because `Shape` does not provide a complete implementation of every required pure virtual operation.

The class defines a contract for concrete derived classes.

### Visualisation

```text
                  SHAPE
              ABSTRACT CLASS
                     |
          +----------+----------+
          |                     |
          ▼                     ▼
        CIRCLE               RECTANGLE
          |                     |
          ▼                     ▼
      draw()                 draw()
          |                     |
          ▼                     ▼
     Circle drawing       Rectangle drawing
```

### Important C++ detail

A pure virtual function can still have a definition outside the class, but the class remains abstract if the function remains pure.

Also, an abstract class can contain constructors, data members and concrete methods.

---

# ⚠️ 15. Virtual Destructors

This is especially important in C++.

Suppose you delete a derived object through a base-class pointer.

```cpp
class Animal {
public:
    ~Animal() {
        cout << "Animal destroyed\n";
    }
};

class Dog : public Animal {
public:
    ~Dog() {
        cout << "Dog destroyed\n";
    }
};
```

Now:

```cpp
Animal* animal = new Dog();

delete animal;
```

If the base destructor is non-virtual, deleting a derived object through a base pointer results in undefined behaviour.

A polymorphic base class intended for deletion through base pointers should generally have a virtual destructor.

### Correct implementation

```cpp
class Animal {
public:
    virtual ~Animal() {
        cout << "Animal destroyed\n";
    }
};

class Dog : public Animal {
public:
    ~Dog() override {
        cout << "Dog destroyed\n";
    }
};
```

Now destruction occurs correctly through the virtual destructor mechanism.

### Professional rule

If a class is designed to be used polymorphically and may be deleted through a base pointer, give it a virtual destructor.

An alternative design is to prevent deletion through the base interface where appropriate.

---

# 🧠 16. Upcasting and Downcasting

These concepts help us understand relationships between base and derived types.

## 16.1 Upcasting

Upcasting converts a derived-class pointer or reference into a base-class pointer or reference.

```cpp
Dog dog;

Animal* animal = &dog;
```

This is generally safe for a public, unambiguous base relationship.

### Visualisation

```text
       DOG
        |
        | UPCAST
        ▼
      ANIMAL
```

## 16.2 Downcasting

Downcasting attempts to convert a base-class pointer or reference to a derived-class pointer or reference.

```cpp
Animal* animal = new Dog();

Dog* dog = dynamic_cast<Dog*>(animal);
```

With a polymorphic base class, `dynamic_cast` can check the runtime type.

For pointer casts, failure returns `nullptr`.

For reference casts, failure throws `std::bad_cast`.

### Example

```cpp
#include <iostream>
using namespace std;

class Animal {
public:
    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void bark() {
        cout << "Woof!\n";
    }
};

int main() {

    Animal* animal = new Dog();

    Dog* dog = dynamic_cast<Dog*>(animal);

    if (dog != nullptr) {
        dog->bark();
    }

    delete animal;

    return 0;
}
```

### Important engineering principle

Do not use downcasting everywhere to compensate for poor architecture.

Prefer designing useful common interfaces where possible.

---

# 🧬 17. Parametric Polymorphism — Templates and Generics

Not all polymorphism is about inheritance.

Another important form is parametric polymorphism.

## 17.1 What is parametric polymorphism?

Parametric polymorphism allows a function or data structure to work with different types through type parameters.

Imagine a container that can store:

- Integers.
- Floating-point numbers.
- Strings.
- Custom objects.

Instead of writing separate container implementations for every type, we can use a generic implementation.

### Visualisation

```text
                 GENERIC CONTAINER
                         |
          +--------------+--------------+
          |              |              |
          ▼              ▼              ▼
        INTEGER        STRING         FLOAT
          |              |              |
          ▼              ▼              ▼
       Container      Container      Container
       <int>          <string>       <double>
```

## 17.2 C++ function template

```cpp
#include <iostream>
using namespace std;

template <typename T>
T add(T a, T b) {
    return a + b;
}

int main() {

    cout << add<int>(10, 20) << endl;

    cout << add<double>(10.5, 20.5) << endl;

    return 0;
}
```

Output:

```text
30
31
```

The function template describes a family of functions.

The compiler can instantiate appropriate specialisations based on the template arguments and deduction rules.

## 17.3 C++ class template

```cpp
#include <iostream>
using namespace std;

template <typename T>
class Box {
private:
    T value;

public:
    Box(T v) : value(v) {}

    T getValue() const {
        return value;
    }
};

int main() {

    Box<int> integerBox(100);

    Box<string> stringBox("Hello");

    cout << integerBox.getValue() << endl;

    cout << stringBox.getValue() << endl;

    return 0;
}
```

Output:

```text
100
Hello
```

### What did we achieve?

One class template.

Different concrete types.

Reusable type-safe implementation.

---

# 🧬 18. Ad-Hoc Polymorphism

Ad-hoc polymorphism means that a common operation can have different implementations for different types through mechanisms such as overloading.

Example:

```cpp
int add(int a, int b);

double add(double a, double b);
```

The operation is conceptually similar, but the implementation is selected according to the argument types.

Function overloading is a common example.

Operator overloading is another.

### Remember

Ad-hoc polymorphism and parametric polymorphism are different concepts.

| Ad-Hoc Polymorphism | Parametric Polymorphism |
|---|---|
| Different implementations for different types | One generic implementation parameterised by types |
| Often uses overloading | Often uses templates or generics |
| Example: overloaded `add()` | Example: `Box<T>` |

---

# 🐍 19. Duck Typing in Python

Now let's explore a fascinating feature of Python.

Python often focuses on what an object can do rather than requiring it to belong to a particular inheritance hierarchy.

This is called duck typing.

## 19.1 The famous analogy

> If it walks like a duck and quacks like a duck, treat it like a duck.

In programming:

If an object provides the operations your code requires, it may be usable without explicitly inheriting from a particular base class.

### Example

```python
class Dog:

    def sound(self):
        print("Woof!")


class Cat:

    def sound(self):
        print("Meow!")


class Robot:

    def sound(self):
        print("Robot sound!")


def make_sound(entity):
    entity.sound()


dog = Dog()
cat = Cat()
robot = Robot()

make_sound(dog)
make_sound(cat)
make_sound(robot)
```

Output:

```text
Woof!
Meow!
Robot sound!
```

Notice something.

`Dog`, `Cat` and `Robot` do not need to inherit from a common `Animal` class.

They only need to provide the expected `sound()` operation for this example.

### Visualisation

```text
             make_sound()
                   |
       +-----------+-----------+
       |           |           |
       ▼           ▼           ▼
      DOG         CAT         ROBOT
       |           |           |
       ▼           ▼           ▼
    sound()      sound()     sound()
       |           |           |
       ▼           ▼           ▼
      WOOF        MEOW       ROBOT SOUND
```

### Important

Duck typing can make software flexible.

However, if an object does not provide the required method, the operation may fail at runtime.

Good documentation, testing and static typing can help manage this risk.

---

# 🧩 20. Protocol-Based Polymorphism

Some languages provide explicit or implicit behavioural contracts.

These contracts can allow different types to be used through a common abstraction.

Examples:

- Java interfaces.
- C# interfaces.
- Python protocols.
- Swift protocols.
- Go interfaces.
- Rust traits.
- C++ concepts and abstract base classes.

These mechanisms differ in their rules and runtime behaviour.

## 20.1 Python Protocol example

```python
from typing import Protocol


class Drawable(Protocol):

    def draw(self) -> None:
        ...


class Circle:

    def draw(self) -> None:
        print("Drawing circle")


class Square:

    def draw(self) -> None:
        print("Drawing square")


def render(shape: Drawable) -> None:
    shape.draw()


render(Circle())
render(Square())
```

Output:

```text
Drawing circle
Drawing square
```

`Circle` and `Square` satisfy the protocol structurally.

They do not need to explicitly inherit from `Drawable`.

Python's protocol checking is primarily a static typing mechanism; it is not automatically enforced as a runtime interface contract.

---

# 🌍 21. Polymorphism Across Programming Languages

Now let's compare the different language ecosystems.

## 21.1 C++

C++ supports several polymorphic mechanisms:

- Function overloading.
- Operator overloading.
- Templates.
- Virtual functions.
- Abstract classes.
- Concepts.
- Function objects.
- Generic programming.

Example:

```cpp
class Payment {
public:
    virtual void process() = 0;

    virtual ~Payment() = default;
};

class UpiPayment : public Payment {
public:
    void process() override {
        cout << "Processing UPI\n";
    }
};

class CardPayment : public Payment {
public:
    void process() override {
        cout << "Processing card\n";
    }
};
```

## 21.2 Java

Java supports:

- Method overloading.
- Method overriding.
- Interfaces.
- Abstract classes.
- Generics.
- Runtime dynamic dispatch.

Example:

```java
interface Payment {
    void process();
}

class UpiPayment implements Payment {

    public void process() {
        System.out.println("Processing UPI");
    }
}

class CardPayment implements Payment {

    public void process() {
        System.out.println("Processing card");
    }
}
```

## 21.3 Python

Python supports:

- Method overriding.
- Duck typing.
- Operator overloading through special methods.
- Generic typing.
- Protocols.
- Abstract Base Classes.
- Dynamic dispatch.

Example:

```python
class UpiPayment:

    def process(self):
        print("Processing UPI")


class CardPayment:

    def process(self):
        print("Processing card")


def pay(payment):
    payment.process()


pay(UpiPayment())
pay(CardPayment())
```

## 21.4 C#

C# supports:

- Method overloading.
- Method overriding.
- Virtual methods.
- Interfaces.
- Generics.
- Operator overloading.
- Delegates.

Example:

```csharp
interface IPayment
{
    void Process();
}

class UpiPayment : IPayment
{
    public void Process()
    {
        Console.WriteLine("Processing UPI");
    }
}
```

## 21.5 JavaScript

JavaScript supports:

- Dynamic method dispatch.
- Prototype-based behaviour.
- Method overriding.
- Duck typing.
- Operator coercion and built-in operator semantics.
- Higher-order functions.

Example:

```javascript
class UpiPayment {
    process() {
        console.log("Processing UPI");
    }
}

class CardPayment {
    process() {
        console.log("Processing card");
    }
}

function pay(payment) {
    payment.process();
}

pay(new UpiPayment());
pay(new CardPayment());
```

## 21.6 TypeScript

TypeScript supports:

- Method overloading declarations.
- Method overriding.
- Structural typing.
- Interfaces.
- Generics.
- Union types.

Example:

```typescript
interface Payment {
    process(): void;
}

class UpiPayment implements Payment {

    process(): void {
        console.log("Processing UPI");
    }
}

class CardPayment implements Payment {

    process(): void {
        console.log("Processing card");
    }
}

function pay(payment: Payment): void {
    payment.process();
}
```

## 21.7 Kotlin

Kotlin supports:

- Function overloading.
- Method overriding.
- Interfaces.
- Abstract classes.
- Generics.
- Extension functions.
- Operator overloading.

Example:

```kotlin
interface Payment {
    fun process()
}

class UpiPayment : Payment {

    override fun process() {
        println("Processing UPI")
    }
}

class CardPayment : Payment {

    override fun process() {
        println("Processing card")
    }
}
```

## 21.8 Swift

Swift supports:

- Protocol-oriented polymorphism.
- Class inheritance and overriding.
- Generics.
- Protocol extensions.
- Existential types.
- Operator overloading.

Example:

```swift
protocol Payment {
    func process()
}

struct UpiPayment: Payment {

    func process() {
        print("Processing UPI")
    }
}

struct CardPayment: Payment {

    func process() {
        print("Processing card")
    }
}
```

## 21.9 Go

Go supports:

- Interface-based polymorphism.
- Implicit interface satisfaction.
- Generic programming.
- Function values.
- Method sets.

Example:

```go
package main

import "fmt"

type Payment interface {
    Process()
}

type UpiPayment struct{}

func (u UpiPayment) Process() {
    fmt.Println("Processing UPI")
}

type CardPayment struct{}

func (c CardPayment) Process() {
    fmt.Println("Processing card")
}

func pay(p Payment) {
    p.Process()
}

func main() {
    pay(UpiPayment{})
    pay(CardPayment{})
}
```

## 21.10 Rust

Rust supports:

- Trait-based polymorphism.
- Generic programming.
- Static dispatch.
- Dynamic dispatch through trait objects.
- Operator overloading through traits.

Example:

```rust
trait Payment {
    fn process(&self);
}

struct UpiPayment;

struct CardPayment;

impl Payment for UpiPayment {
    fn process(&self) {
        println!("Processing UPI");
    }
}

impl Payment for CardPayment {
    fn process(&self) {
        println!("Processing card");
    }
}

fn pay(payment: &dyn Payment) {
    payment.process();
}

fn main() {
    let upi = UpiPayment;
    let card = CardPayment;

    pay(&upi);
    pay(&card);
}
```

---

# 📊 22. Complete Multi-Language Comparison

| Language | Compile-Time Mechanisms | Runtime / Dynamic Mechanisms |
|---|---|---|
| C++ | Overloading, templates, concepts | Virtual functions |
| Java | Overloading, generics | Method overriding, interface dispatch |
| Python | Static typing tools and generic annotations | Dynamic dispatch, duck typing |
| C# | Overloading, generics | Virtual methods, interfaces, delegates |
| JavaScript | No conventional compile-time overload resolution | Dynamic dispatch, prototype behaviour |
| TypeScript | Overload signatures, generics, static type checking | JavaScript runtime dispatch |
| Kotlin | Overloading, generics | Overriding and interface dispatch |
| Swift | Generics, overload resolution | Protocol and class dispatch mechanisms |
| Go | Generics | Interface dispatch |
| Rust | Generics and trait-bound resolution | Trait objects using dynamic dispatch |

### Important language-specific distinctions

**C++:** Templates generally enable compile-time polymorphism; virtual functions support runtime polymorphism.

**Java:** Generics use type erasure in ordinary Java runtime implementation, while overriding supports dynamic dispatch.

**Python:** Dynamic dispatch is central; static typing tools are optional.

**JavaScript:** Runtime object behaviour is central; TypeScript adds compile-time checking without changing the basic JavaScript runtime model.

**Go:** Interfaces are satisfied implicitly.

**Rust:** Generic trait-bound calls commonly use static dispatch; `dyn Trait` enables dynamic dispatch.

---

# 🔬 23. Internal Working — How Does Runtime Dispatch Work?

Now let's look behind the scenes.

You already know this:

```cpp
Animal* animal = &dog;

animal->sound();
```

But how does the program know to call `Dog::sound()`?

## 23.1 Virtual tables

In many common C++ implementations, runtime polymorphism is implemented using:

- Virtual tables, commonly called vtables.
- Virtual table pointers, commonly called vptrs.

These are common implementation techniques.

The C++ language standard does not require a particular vtable layout or even mandate that every implementation use this exact mechanism.

### Conceptual model

```text
                  DOG OBJECT
              ┌────────────────┐
              │ Object Data    │
              │                │
              │ vptr ----------+------+
              └────────────────┘      |
                                      ▼
                                DOG VTABLE
                              ┌──────────────┐
                              │ sound()      │
                              │ bark()       │
                              └──────┬───────┘
                                     |
                                     ▼
                                 Dog::sound()
```

For a `Cat` object, the relevant dispatch information leads to the appropriate `Cat` implementation.

### Important

The diagram illustrates a common implementation strategy.

It is not a guaranteed physical memory layout.

## 23.2 Conceptual execution process

When a virtual call is made through a base-class pointer or reference:

1. The expression identifies an object.
2. The runtime type of the object determines the relevant final overrider.
3. The program dispatches to the appropriate implementation.
4. The selected method executes.

This is dynamic dispatch.

## 23.3 Static vs dynamic dispatch cost

Dynamic dispatch may involve an indirect call and can affect optimisation opportunities.

However:

- The cost depends on compiler and runtime.
- Compilers may devirtualise calls when they can prove the target.
- Inlining may still occur after optimisation.
- Performance should be measured rather than guessed.

---

# 🧠 24. Static Polymorphism vs Dynamic Polymorphism in C++

Let's compare two implementations of the same idea.

## 24.1 Dynamic polymorphism

```cpp
#include <iostream>
using namespace std;

class Animal {
public:
    virtual void sound() const = 0;

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void sound() const override {
        cout << "Woof!\n";
    }
};

class Cat : public Animal {
public:
    void sound() const override {
        cout << "Meow!\n";
    }
};

void makeSound(const Animal& animal) {
    animal.sound();
}

int main() {

    Dog dog;
    Cat cat;

    makeSound(dog);
    makeSound(cat);

}
```

The same function accepts different derived objects through a common base abstraction.

## 24.2 Static polymorphism using templates

```cpp
#include <iostream>
using namespace std;

class Dog {
public:
    void sound() const {
        cout << "Woof!\n";
    }
};

class Cat {
public:
    void sound() const {
        cout << "Meow!\n";
    }
};

template <typename T>
void makeSound(const T& animal) {
    animal.sound();
}

int main() {

    Dog dog;
    Cat cat;

    makeSound(dog);
    makeSound(cat);

}
```

The template works with types that provide a suitable `sound()` operation.

The compiler instantiates the function for the relevant types.

### Comparison

| Dynamic Polymorphism | Static Polymorphism |
|---|---|
| Uses runtime dispatch | Uses compile-time type-based mechanisms |
| Commonly uses base references/pointers and virtual functions | Commonly uses templates and generic code |
| Can support runtime-selected derived objects through a common interface | Usually specialises code according to compile-time types |
| Supports heterogeneous collections through suitable common interfaces | Can achieve generic reuse without requiring inheritance |
| May have dispatch overhead | May increase generated code size |

---

# 🧩 25. Templates vs Virtual Functions

This is a particularly important C++ comparison.

| Feature | Templates | Virtual Functions |
|---|---|---|
| Polymorphism | Static | Dynamic |
| Type selection | Compile-time | Runtime dispatch |
| Inheritance required | No | Base-class relationship required for this mechanism |
| Code generation | Template instantiation | Virtual dispatch mechanism |
| Heterogeneous collection | Requires another abstraction strategy | Commonly supported through base pointers/references |
| Type checking | During template instantiation | Through declared base/interface type and runtime dispatch |
| Common use | Generic algorithms and containers | Runtime-substitutable objects |

### When should you use templates?

Use templates when:

- The algorithm should work with many types.
- The required operations are known at compile time.
- Generic code is appropriate.
- Runtime type selection is not necessary.

### When should you use virtual functions?

Use virtual functions when:

- The concrete implementation may vary at runtime.
- Objects share a meaningful polymorphic base abstraction.
- You need runtime substitution.
- A heterogeneous collection of derived objects is useful.

Neither technique is universally superior.

---

# 🏗️ 26. Professional Application — Extensible Payment Framework

Now let's design something closer to real software engineering.

## 26.1 Requirements

We need a payment framework that supports:

- UPI.
- Credit cards.
- Digital wallets.
- New payment providers in the future.

The main payment service should not need to know every provider's internal implementation.

### Architecture

```text
                  PAYMENT SERVICE
                         |
                         ▼
                   PAYMENT API
                         |
             +-----------+-----------+
             |           |           |
             ▼           ▼           ▼
            UPI         CARD        WALLET
             |           |           |
             ▼           ▼           ▼
          PROVIDER    PROVIDER     PROVIDER
```

## 26.2 C++ implementation

```cpp
#include <iostream>
#include <memory>
#include <vector>
using namespace std;

class Payment {
public:
    virtual void process(double amount) const = 0;

    virtual ~Payment() = default;
};

class UpiPayment : public Payment {
public:
    void process(double amount) const override {
        cout << "UPI payment: " << amount << endl;
    }
};

class CardPayment : public Payment {
public:
    void process(double amount) const override {
        cout << "Card payment: " << amount << endl;
    }
};

class WalletPayment : public Payment {
public:
    void process(double amount) const override {
        cout << "Wallet payment: " << amount << endl;
    }
};

class PaymentService {
public:
    void checkout(
        const Payment& payment,
        double amount
    ) const {
        payment.process(amount);
    }
};

int main() {

    UpiPayment upi;
    CardPayment card;
    WalletPayment wallet;

    PaymentService service;

    service.checkout(upi, 500);
    service.checkout(card, 1000);
    service.checkout(wallet, 250);

    return 0;
}
```

Output:

```text
UPI payment: 500
Card payment: 1000
Wallet payment: 250
```

### What is the advantage?

The `PaymentService` depends on the common `Payment` abstraction.

It does not need separate methods for every payment provider.

A new implementation can be introduced without changing the basic checkout operation, provided it satisfies the contract.

### Professional connection

This design supports:

- Open extension points.
- Loose coupling.
- Interface-based programming.
- Dependency inversion.
- Easier unit testing.

We will study these ideas further in Stage VII.

---

# 🧪 27. Practical Coding Laboratories

Complete these exercises in C++ first.

Then implement comparative versions in Python and Java.

## LAB 01 — Function overloading

Create a calculator with overloaded `add()` methods.

Requirements:

- Add two integers.
- Add three integers.
- Add two floating-point values.
- Explain overload resolution.

## LAB 02 — Operator overloading

Create a `Complex` class.

Requirements:

- Store real and imaginary values.
- Overload `+`.
- Add two complex numbers.
- Display the result.

## LAB 03 — Function overriding

Create:

- `Animal`.
- `Dog`.
- `Cat`.
- `Cow`.

Requirements:

- Implement a common virtual `sound()` method.
- Override it in derived classes.
- Demonstrate different behaviours.

## LAB 04 — Runtime polymorphism

Create a collection of animals using:

```cpp
vector<unique_ptr<Animal>>
```

Requirements:

- Store different derived objects.
- Iterate over the collection.
- Call `sound()`.
- Verify the correct runtime implementation executes.

## LAB 05 — Abstract classes

Create:

- `Shape`.
- `Circle`.
- `Rectangle`.
- `Triangle`.

Requirements:

- Define a pure virtual `area()` method.
- Implement it in each derived class.
- Calculate the areas through base-class references.

## LAB 06 — Function templates

Create a generic function that:

- Accepts two values.
- Returns the larger value.
- Works with supported comparable types.

## LAB 07 — Python duck typing

Create:

- Dog.
- Cat.
- Robot.

Requirements:

- Each provides `sound()`.
- One common function invokes the method.
- No common parent class is required.

## LAB 08 — Java interfaces

Create:

- Payment interface.
- UPI payment.
- Card payment.
- Wallet payment.

Requirements:

- Use interface references.
- Demonstrate runtime dispatch.
- Add a new payment implementation.

## LAB 09 — Go interfaces

Create a `Shape` interface.

Requirements:

- Circle implements `Area()`.
- Rectangle implements `Area()`.
- One function calculates area through the interface.

## LAB 10 — Rust trait polymorphism

Create:

- `Drawable` trait.
- `Circle`.
- `Rectangle`.

Requirements:

- Implement the trait.
- Demonstrate generic trait bounds.
- Demonstrate `&dyn Drawable`.

---

# 🧩 28. Problem-Solving and Engineering Analysis

Analyse these scenarios.

### Problem A — Payment application

Different payment providers implement a common payment operation.

Which mechanism is appropriate?

Runtime polymorphism through interfaces or abstract classes may be appropriate when the provider is selected at runtime.

### Problem B — Calculator

A calculator supports:

```text
add(int, int)
add(double, double)
add(int, int, int)
```

Which mechanism is appropriate?

Function overloading.

### Problem C — Generic storage

You need a container that can store different types.

Which mechanism is appropriate?

Templates or generics.

### Problem D — Python automation

Different objects provide the same `execute()` method.

Do they need a shared parent class?

Not necessarily.

Duck typing may be appropriate.

### Problem E — Game engine

Different game objects implement a common `update()` operation.

Would a common interface or trait help?

Yes, if the objects genuinely share the required behaviour.

### Problem F — C++ performance-critical algorithm

You need reusable generic code and want compile-time type checking.

Would templates be suitable?

Often yes.

But measure performance and consider compilation complexity and code size.

### Problem G — Plugin architecture

New implementations are loaded or selected at runtime.

Which polymorphic mechanism is useful?

A stable runtime interface, plugin ABI or other suitable extension contract may be appropriate.

---

# 📐 29. Mathematical and Logical Foundations

Let's understand the logic behind polymorphism.

## 29.1 Function as a mapping

A function maps inputs to outputs.

\[
f:X\rightarrow Y
\]

For example:

\[
f(x)=x^2
\]

Different functions can share a conceptual operation while implementing different rules.

## 29.2 Overloading

Suppose:

\[
add_{int}:\mathbb{Z}\times\mathbb{Z}\rightarrow\mathbb{Z}
\]

and:

\[
add_{double}:\mathbb{R}\times\mathbb{R}\rightarrow\mathbb{R}
\]

The name `add` represents multiple overloads.

The compiler selects a suitable overload based on the argument types and language rules.

## 29.3 Parametric polymorphism

A generic function can be represented as:

\[
f<T>:T\rightarrow T
\]

This is a simplified conceptual representation.

The function operates over a type parameter \(T\), subject to any constraints imposed by the language or implementation.

## 29.4 Dynamic dispatch

Suppose:

\[
Animal
\]

is a base abstraction, and:

\[
Dog,\ Cat,\ Cow
\]

are derived types.

Each provides a suitable `sound()` implementation.

Then:

\[
sound(Dog)=Bark
\]

\[
sound(Cat)=Meow
\]

\[
sound(Cow)=Moo
\]

The same abstract operation produces behaviour associated with the actual runtime type.

## 29.5 Behavioural contracts

Suppose an interface requires:

\[
I=\{process(), refund()\}
\]

A payment implementation must provide behaviour that satisfies the contract's expectations.

It is not enough to merely define methods with matching names.

The implementation must also respect the documented behavioural rules.

---

# 🧑‍💻 30. Internship-Style Assignment

## Assignment ID: `STAGE-IV-M22-A01`

### Title: Multi-Provider Payment Processing Framework

**Training Level:** L1 — Guided Developer Training.

### Scenario

An organisation needs a payment framework that supports multiple payment providers.

The application should work with a common payment abstraction.

### Functional requirements

1. Define a common payment contract.
2. Implement UPI payments.
3. Implement card payments.
4. Implement wallet payments.
5. Support a new payment provider without rewriting checkout logic.
6. Demonstrate compile-time polymorphism.
7. Demonstrate runtime polymorphism.
8. Implement generic reusable operations where appropriate.
9. Test different payment implementations.
10. Document the architecture.

### Non-functional requirements

- Clear interfaces.
- Correct behaviour.
- Extensibility.
- Maintainability.
- Input validation.
- Error handling.
- Testability.
- Documented design decisions.

### Required implementations

| Language | Priority |
|---|---|
| C++20/23 | Mandatory |
| Python | Mandatory |
| Java | Comparative implementation |
| TypeScript | Comparative implementation |
| Go | Comparative implementation |
| Rust | Advanced comparative implementation |

### Expected deliverables

```text
PROJECT_REQUIREMENTS.md
POLYMORPHISM_MODEL.md
PAYMENT_INTERFACE.md
STATIC_POLYMORPHISM.md
DYNAMIC_POLYMORPHISM.md
CPP_IMPLEMENTATION.md
PYTHON_IMPLEMENTATION.md
JAVA_IMPLEMENTATION.md
TYPESCRIPT_IMPLEMENTATION.md
GO_IMPLEMENTATION.md
RUST_IMPLEMENTATION.md
TEST_PLAN.md
PERFORMANCE_ANALYSIS.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are expected repository artefacts, not automatically generated files.

### Submission evidence

- Source code.
- Compilation results.
- Runtime output.
- Unit tests.
- Architecture diagram.
- Language comparison.
- Performance observations.
- Code review.

---

# 🚀 31. Engineering Challenge

## Challenge ID: `STAGE-IV-M22-C01`

### Build a Multi-Provider Service Framework

Develop a framework that supports:

```text
Payment
Notification
Storage
Authentication
Reporting
```

Each service category should support multiple implementations.

For example:

```text
NOTIFICATION
      |
      +---- EMAIL
      |
      +---- SMS
      |
      +---- PUSH
      |
      +---- IN-APP
```

### Your challenge

1. Define common contracts.
2. Implement multiple providers.
3. Use polymorphism appropriately.
4. Avoid giant conditional statements.
5. Separate provider-specific logic.
6. Write unit tests.
7. Add a new provider without modifying unrelated services.
8. Compare static and dynamic polymorphism.
9. Document trade-offs.
10. Submit a professional pull request.

### Advanced requirement

Build a plugin-style architecture where a new notification provider can be introduced through an extension mechanism.

Consider:

- Runtime registration.
- Stable interfaces.
- Configuration.
- Error handling.
- Version compatibility.
- Testing.

---

# 🔧 32. Professional Software Development Workflow

Follow this process.

### Step 1 — Understand requirements

Identify the behaviours that must be supported.

### Step 2 — Define abstractions

Create suitable contracts.

### Step 3 — Identify variation

Determine which behaviours need different implementations.

### Step 4 — Choose a polymorphic mechanism

Select:

- Overloading.
- Overriding.
- Templates.
- Generics.
- Interfaces.
- Traits.
- Duck typing.

### Step 5 — Implement

Create independent implementations.

### Step 6 — Test

Test every implementation through the expected contract.

### Step 7 — Review

Check for:

- Incorrect overrides.
- Invalid assumptions.
- Unnecessary inheritance.
- Excessive type checks.
- Inconsistent behaviour.
- Poor interface design.

### Step 8 — Optimise

Measure performance when required.

### Step 9 — Document

Explain the chosen dispatch model.

### Step 10 — Submit a pull request

Include tests and implementation evidence.

---

# 🧪 33. Testing and Quality Assurance

| Test ID | Test | Expected Result |
|---|---|---|
| T01 | Call overloaded integer function | Correct overload selected |
| T02 | Call overloaded floating-point function | Correct overload selected |
| T03 | Add complex numbers | Correct result |
| T04 | Override virtual method | Derived implementation executes |
| T05 | Call non-virtual method through base pointer | Static binding observed |
| T06 | Call virtual method through base pointer | Dynamic dispatch observed |
| T07 | Use abstract base class | Direct instantiation rejected |
| T08 | Delete derived object through virtual base destructor | Correct destruction |
| T09 | Use function template with integers | Correct result |
| T10 | Use function template with strings | Supported operation works |
| T11 | Call Python duck-typed object | Required method executes |
| T12 | Pass incompatible object | Error handled appropriately |
| T13 | Implement Java interface | Contract satisfied |
| T14 | Use Rust generic trait bound | Type constraint enforced |
| T15 | Add a new payment provider | Existing checkout logic remains usable |

### C++ compiler checks

```bash
g++ -std=c++20 -Wall -Wextra -Wpedantic main.cpp -o app
```

### Sanitizer checks

```bash
g++ -std=c++20 -g \
-fsanitize=address,undefined \
-fno-omit-frame-pointer \
main.cpp -o app
```

### Python tests

```bash
python -m pytest
```

### Java tests

```bash
javac Main.java
java Main
```

### Go tests

```bash
go test ./...
```

### Rust tests

```bash
cargo test
```

---

# 🏭 34. Industry Applications

| Domain | Polymorphism Application |
|---|---|
| Android development | Interface-based components and framework callbacks |
| Operating systems | Device and driver abstraction |
| Game development | Entity behaviour and rendering |
| Backend engineering | Payment and notification providers |
| AI systems | Model and inference interfaces |
| Machine learning | Generic algorithms and numerical operations |
| Web development | API adapters and interchangeable services |
| Networking | Transport implementations |
| Databases | Driver and storage abstraction |
| Cloud systems | Provider-independent service interfaces |
| Compilers | Type hierarchies and generic representations |
| Embedded systems | Hardware abstraction layers |

### Systems engineering perspective

Polymorphism is useful when a system must work with multiple interchangeable implementations.

For example, an operating system may interact with different device implementations through a common driver-facing interface.

However, low-level systems also require careful attention to:

- Memory layout.
- Dispatch overhead.
- ABI compatibility.
- Object lifetime.
- Binary compatibility.
- Code size.
- Hardware constraints.

Choose the mechanism based on real requirements.

---

# ⚠️ 35. Common Mistakes and Misconceptions

| Misconception | Correct Understanding |
|---|---|
| Polymorphism only means inheritance | Polymorphism includes overloading, generics, duck typing and other mechanisms |
| Overloading and overriding are identical | They are different mechanisms |
| Every function is virtual in C++ | C++ member functions are non-virtual unless declared virtual or inherited with virtual behaviour |
| A base pointer always calls a derived method | Dynamic dispatch requires an applicable virtual function |
| Templates are runtime polymorphism | C++ templates primarily support compile-time polymorphism |
| Python requires a common parent for polymorphism | Duck typing allows structural behaviour without shared inheritance |
| Interfaces and abstract classes are identical | Their language semantics differ |
| `override` creates a virtual function by itself | It verifies an intended override of a virtual function |
| `std::move` is polymorphism | It is a cast affecting value-category and overload selection |
| Dynamic dispatch is always slow | Actual cost depends on compiler, runtime and optimisation |
| Operator overloading can change precedence | Operator precedence and associativity cannot be redefined |
| Generic code works with every possible type | Required operations and constraints still apply |
| TypeScript interfaces exist at runtime | Ordinary interfaces are erased during compilation |

---

# 📝 36. Technical Assessment

## Part A — Conceptual Questions

1. Define polymorphism.
2. Explain compile-time polymorphism.
3. Explain runtime polymorphism.
4. Differentiate static and dynamic binding.
5. Define function overloading.
6. Explain operator overloading.
7. Define function overriding.
8. Differentiate overloading and overriding.
9. What is a virtual function?
10. What is a pure virtual function?
11. What is an abstract class?
12. Explain the `override` keyword.
13. Explain virtual destructors.
14. Define upcasting and downcasting.
15. Explain parametric polymorphism.
16. Explain ad-hoc polymorphism.
17. Define duck typing.
18. Explain protocol-based polymorphism.
19. Differentiate templates and virtual functions.
20. Explain dynamic dispatch.

## Part B — Programming Questions

1. Implement overloaded `add()` methods in C++.
2. Overload `+` for complex numbers.
3. Implement overriding using `Animal`, `Dog` and `Cat`.
4. Demonstrate static binding.
5. Demonstrate dynamic binding.
6. Implement an abstract `Shape` class.
7. Implement virtual destruction.
8. Implement a generic C++ function.
9. Implement Python duck typing.
10. Implement Java interface-based payment processing.
11. Implement Go interface polymorphism.
12. Implement Rust trait-based polymorphism.

## Part C — Engineering Questions

1. When should compile-time polymorphism be preferred?
2. When should runtime polymorphism be preferred?
3. How does polymorphism reduce coupling?
4. Why are virtual destructors important?
5. What are the trade-offs of templates?
6. What is the difference between static and dynamic dispatch?
7. How does duck typing support flexible design?
8. How can polymorphism support plugin architectures?
9. Why should interfaces represent meaningful contracts?
10. When is a simple conditional better than a polymorphic architecture?

---

# 💼 37. Professional Assessment

| Assessment ID | Professional Skill |
|---|---|
| P01 | Requirement analysis |
| P02 | Polymorphic contract design |
| P03 | Implementation selection |
| P04 | API extensibility |
| P05 | Multi-language implementation |
| P06 | Unit testing |
| P07 | Debugging |
| P08 | Performance analysis |
| P09 | GitHub collaboration |
| P10 | Architecture documentation |

### Suggested evaluation weights

| Component | Weight |
|---|---:|
| Polymorphism fundamentals | 10% |
| Compile-time polymorphism | 15% |
| Runtime polymorphism | 15% |
| Multi-language implementation | 15% |
| API and architecture design | 15% |
| Testing and quality | 10% |
| Performance and analysis | 10% |
| Documentation and delivery | 10% |
| **Total** | **100%** |

---

# 📈 38. Mastery and Progress Tracker

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Polymorphism fundamentals | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Function overloading | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Operator overloading | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Function overriding | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Static binding | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Dynamic binding | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Virtual functions | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Abstract classes | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Virtual destructors | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Templates and generics | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Parametric polymorphism | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Duck typing | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Protocol-based polymorphism | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multi-language comparison | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Extensible API design | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery levels

- **L0 — Not Started:** Concept not studied.
- **L1 — Concepts Understood:** Can explain polymorphism.
- **L2 — Implementation Completed:** Can implement guided examples.
- **L3 — Standard Problems Solved:** Can solve common polymorphism problems independently.
- **L4 — Unfamiliar Problems Solved:** Can choose suitable polymorphic mechanisms.
- **L5 — Advanced Mastery Demonstrated:** Can build and maintain extensible polymorphic systems.

---

# ✅ 39. Module Completion Criteria

Mark Module 22 as practically complete when you can:

- [ ] Define polymorphism.
- [ ] Differentiate compile-time and runtime polymorphism.
- [ ] Implement function overloading.
- [ ] Implement operator overloading.
- [ ] Explain overriding.
- [ ] Explain static and dynamic binding.
- [ ] Implement virtual functions in C++.
- [ ] Use `override` correctly.
- [ ] Understand pure virtual functions.
- [ ] Create abstract classes.
- [ ] Explain virtual destructors.
- [ ] Understand upcasting and downcasting.
- [ ] Implement templates.
- [ ] Explain parametric polymorphism.
- [ ] Explain ad-hoc polymorphism.
- [ ] Implement Python duck typing.
- [ ] Understand protocol-based polymorphism.
- [ ] Compare polymorphism across programming languages.
- [ ] Build the Multi-Provider Payment Framework.
- [ ] Write automated tests.
- [ ] Document dispatch and design decisions.
- [ ] Complete the internship-style assignment.

---

# 🔗 40. Knowledge Connections — What Comes Next?

We now understand that different objects can respond to the same operation with different implementations.

But how does the runtime choose the implementation?

How do virtual functions work internally?

How does method resolution work?

What is a vtable?

How does Python MRO differ from C++ virtual dispatch?

These are the questions for Module 23.

| Module | Topic | Connection |
|---|---|---|
| 19 | Inheritance and Class Hierarchies | Base and derived relationships |
| 20 | Multiple Inheritance, Interfaces and Mixins | Behavioural contracts |
| 21 | Composition, Aggregation and Association | Object relationships |
| 22 | Compile-Time and Runtime Polymorphism | Different implementations |
| 23 | Virtual Functions, Dynamic Dispatch and Method Resolution | Internal dispatch mechanisms |
| 24 | Abstraction, Abstract Classes and Interface-Based Design | Professional abstraction design |

### Learning progression

```text
MODULE 19
INHERITANCE
      |
      ▼
MODULE 20
INTERFACES AND MIXINS
      |
      ▼
MODULE 21
OBJECT RELATIONSHIPS
      |
      ▼
MODULE 22
POLYMORPHISM
      |
      ▼
MODULE 23
VIRTUAL FUNCTIONS
DYNAMIC DISPATCH
METHOD RESOLUTION
      |
      ▼
MODULE 24
ABSTRACTION AND INTERFACE DESIGN
      |
      ▼
STAGE IV COMPLETION
```

---

# 🎓 41. Final Mental Model

Let's summarise the entire module in one visual.

```text
                  POLYMORPHISM
                       |
             +---------+---------+
             |                   |
             ▼                   ▼
       COMPILE-TIME           RUNTIME
             |                   |
       +-----+-----+             |
       |     |     |             ▼
       ▼     ▼     ▼        DYNAMIC DISPATCH
    OVERLOAD OPERATOR       VIRTUAL METHODS
              TEMPLATES     INTERFACES
                            OVERRIDING
             |                   |
             +---------+---------+
                       |
                       ▼
              COMMON OPERATIONS
                       |
                       ▼
             DIFFERENT BEHAVIOURS
                       |
                       ▼
             EXTENSIBLE SOFTWARE
                       |
                       ▼
             PROFESSIONAL DESIGN
```

Remember these eight principles:

1. **Polymorphism means many forms of behaviour through common operations or abstractions.** 🧬
2. **Function overloading provides multiple implementations selected through compile-time overload resolution.** ⚙️
3. **Operator overloading gives suitable operators behaviour for user-defined types.** ➕
4. **Overriding allows derived implementations to specialise inherited virtual behaviour.** 🧩
5. **Virtual functions enable runtime dispatch in C++.** 🚀
6. **Templates and generics enable reusable type-parameterised code.** 🧠
7. **Duck typing and interfaces provide alternative ways to achieve polymorphic behaviour.** 🌍
8. **Good polymorphic design separates common contracts from implementation details.** 💡

> **The real power of polymorphism is that software can work with what an object promises to do, instead of depending unnecessarily on exactly how that object does it.** 🚀

---

# 📊 42. Module Status

| Component | Status |
|---|---|
| Module architecture | Defined |
| Polymorphism fundamentals | Documented |
| Compile-time polymorphism | Documented |
| Function overloading | Documented |
| Operator overloading | Documented |
| Runtime polymorphism | Documented |
| Function overriding | Documented |
| Virtual functions | Documented |
| Abstract classes | Documented |
| Templates and generics | Documented |
| Duck typing | Documented |
| Protocol-based polymorphism | Documented |
| Multi-language comparison | Documented |
| Visual explanations | Documented |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Engineering challenge | Defined |
| Assessment framework | Defined |
| Practical implementation | Pending |
| Assessment completion | Pending |
| Mastery evidence | Pending |

**Module 22 documentation: COMPLETE.** 📘

**Practical engineering mastery: PENDING.** 🛠️

**Next module: Module 23 — Virtual Functions, Dynamic Dispatch and Method Resolution.** 🚀
