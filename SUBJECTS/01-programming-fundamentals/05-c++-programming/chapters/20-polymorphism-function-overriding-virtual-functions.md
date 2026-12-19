# ⚡ Chapter 20 — Polymorphism, Function Overriding & Virtual Functions

> One Interface, Multiple Behaviours — Understanding Dynamic Behaviour in C++ 💻

---

# 🎯 1. Welcome to the World of Polymorphism!

Yaar, ek simple situation se start karte hain. 😎

Suppose tum ek application bana rahe ho jo different types of animals ko represent karti hai.

- Dog barks. 🐶
- Cat meows. 🐱
- Cow moos. 🐮

Teeno animals hain, lekin jab hum unse sound produce karne ko kehte hain, toh output different hota hai.

Ab imagine karo:

```cpp
dog.sound();
cat.sound();
cow.sound();
```

Same operation — `sound()` — different objects par different behaviour.

Is idea ko OOP mein polymorphism kehte hain.

## Definition

**Polymorphism** is an object-oriented programming feature that allows one interface or operation to represent different behaviours depending on the context or the actual object involved.

Word breakdown:

- **Poly** = Many
- **Morphism** = Forms

Therefore:

**Polymorphism = Many Forms.**

### Visual Understanding

```text
                ANIMAL
                   |
               sound()
                   |
          ┌────────┼────────┐
          |        |        |
          ▼        ▼        ▼
         DOG      CAT      COW
          |        |        |
          ▼        ▼        ▼
         Bark     Meow     Moo
```

Same conceptual operation, different implementations.

## 🎓 Learning Outcomes

By the end of this chapter, you will be able to:

1. Explain polymorphism.
2. Differentiate compile-time and runtime polymorphism.
3. Implement function overloading.
4. Understand operator overloading.
5. Explain function overriding.
6. Understand virtual functions.
7. Explain dynamic binding.
8. Use base-class pointers and references.
9. Understand virtual destructors.
10. Implement pure virtual functions and abstract classes.
11. Build practical polymorphic applications.
12. Understand the engineering trade-offs of dynamic dispatch.

---

# 2. Why Do We Need Polymorphism?

Let's understand the actual engineering problem.

Imagine you are developing a payment processing system.

It supports:

- UPI payments.
- Credit Card payments.
- Net Banking payments.

Each payment method performs a different operation.

A beginner might write:

```cpp
if (paymentType == 1) {

    // Process UPI

}
else if (paymentType == 2) {

    // Process Card

}
else if (paymentType == 3) {

    // Process Net Banking

}
```

Initially, this looks manageable.

But imagine adding:

- Wallet.
- International Card.
- Cryptocurrency payment.
- EMI payment.
- Gift Card.

The conditional logic keeps growing.

Every new payment method may require changes to existing code.

This creates maintenance problems.

### What We Actually Want

We want a common operation:

```cpp
processPayment();
```

But each payment type should implement its own behaviour.

```text
            PAYMENT
               |
        processPayment()
               |
      ┌────────┼────────┐
      |        |        |
      ▼        ▼        ▼
     UPI      CARD   NET BANKING
      |        |        |
      ▼        ▼        ▼
   UPI API   Card API  Bank API
```

This is where polymorphism becomes useful.

### Industry Applications

Polymorphism appears in:

- Payment systems.
- GUI frameworks.
- Game engines.
- Graphics rendering.
- Device drivers.
- Database interfaces.
- Plugin architectures.
- Notification systems.
- Logging frameworks.

### Engineering Benefit

Polymorphism allows code to work with a common interface while different implementations provide specialised behaviour.

This can reduce type-specific conditional logic and improve extensibility.

---

# 3. Types of Polymorphism in C++

C++ commonly supports two broad forms:

1. Compile-Time Polymorphism.
2. Runtime Polymorphism.

### Diagram

```text
                 POLYMORPHISM
                       |
             ┌─────────┴─────────┐
             |                   |
             ▼                   ▼
       COMPILE-TIME           RUNTIME
             |                   |
      ┌──────┴──────┐             |
      |             |             |
      ▼             ▼             ▼
  FUNCTION       OPERATOR      VIRTUAL
  OVERLOADING    OVERLOADING   FUNCTIONS
```

Let's understand both.

---

# 4. Compile-Time Polymorphism

## Definition

Compile-time polymorphism is a form of polymorphism in which the compiler determines which function or operation to use during compilation.

It is also commonly called:

- Static polymorphism.
- Early binding.

### Common Mechanisms

1. Function overloading.
2. Operator overloading.
3. Templates (another form of compile-time polymorphism through compile-time instantiation).

We will focus on function and operator overloading here. Templates are covered separately in Chapter 24.

---

# 5. Function Overloading

## Definition

Function overloading means defining multiple functions with the same name but different parameter lists.

The compiler selects the appropriate overload based on the arguments supplied.

### Example

Imagine we want to add numbers.

Sometimes we need to add two integers.

Sometimes three integers.

Sometimes two floating-point values.

Instead of creating unrelated function names, we can overload `add()`.

### Program

```cpp
#include <iostream>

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

    std::cout << calc.add(10, 20) << '\n';

    std::cout << calc.add(10, 20, 30) << '\n';

    std::cout << calc.add(10.5, 20.5) << '\n';

    return 0;

}
```

### Output

```text
30
60
31
```

### Understanding

The compiler sees:

```cpp
calc.add(10, 20);
```

Both arguments are integers.

It selects:

```cpp
int add(int a, int b);
```

For:

```cpp
calc.add(10, 20, 30);
```

There are three integer arguments.

It selects the three-parameter overload.

For:

```cpp
calc.add(10.5, 20.5);
```

It selects the double overload.

### Important Rule

Functions cannot be overloaded only by changing their return type.

Incorrect:

```cpp
int calculate(int a);

double calculate(int a);
```

The parameter lists are identical.

The compiler cannot use the return type alone to distinguish these overloads.

### Valid Ways to Overload

- Different number of parameters.
- Different parameter types.
- Different parameter ordering.
- Appropriate differences involving reference and cv-qualified parameter types.

However, overload resolution can become ambiguous when implicit conversions create multiple equally viable candidates.

---

# 6. Function Overloading — Practical Problem

Let's build a small area calculator.

Different shapes require different inputs.

- Square: one side.
- Rectangle: length and breadth.
- Circle: radius.

We can overload the same function name.

### Program

```cpp
#include <iostream>

class AreaCalculator {

public:

    double area(double side) {

        return side * side;

    }

    double area(double length, double breadth) {

        return length * breadth;

    }

    double area(double radius, char shape) {

        constexpr double PI = 3.141592653589793;

        if (shape == 'C') {

            return PI * radius * radius;

        }

        return 0.0;

    }

};

int main() {

    AreaCalculator calculator;

    std::cout << "Square: "
              << calculator.area(5.0)
              << '\n';

    std::cout << "Rectangle: "
              << calculator.area(5.0, 10.0)
              << '\n';

    std::cout << "Circle: "
              << calculator.area(5.0, 'C')
              << '\n';

    return 0;

}
```

### Output

```text
Square: 25
Rectangle: 50
Circle: 78.5398
```

### Engineering Insight

Function overloading makes an API convenient when operations share a meaningful name but accept different parameter lists.

However, a real API should prioritise clarity.

For example, named functions such as `calculateCircleArea()` may be preferable if overloads become confusing.

---

# 7. Operator Overloading

Now let's explore another interesting feature.

What happens when we write:

```cpp
int result = 10 + 20;
```

The `+` operator adds two integers.

But what if we have two objects representing complex numbers?

Can we write:

```cpp
Complex result = c1 + c2;
```

Yes!

C++ allows certain operators to be overloaded for user-defined types.

## Definition

Operator overloading allows an existing C++ operator to be given a suitable meaning for user-defined types.

### Example — Complex Number Addition

A complex number has:

- Real part.
- Imaginary part.

Mathematically:

```text
(3 + 4i) + (2 + 5i)

= (3 + 2) + (4 + 5)i

= 5 + 9i
```

### Program

```cpp
#include <iostream>

class Complex {

private:

    int real;

    int imaginary;

public:

    Complex(int r, int i)
        : real(r),
          imaginary(i) {

    }

    Complex operator+(const Complex& other) const {

        return Complex(
            real + other.real,
            imaginary + other.imaginary
        );

    }

    void display() const {

        std::cout << real
                  << " + "
                  << imaginary
                  << "i\n";

    }

};

int main() {

    Complex c1(3, 4);

    Complex c2(2, 5);

    Complex result = c1 + c2;

    result.display();

    return 0;

}
```

### Output

```text
5 + 9i
```

### What Happened?

This expression:

```cpp
c1 + c2
```

is interpreted using the overloaded `operator+`.

For this member-function implementation, the operation is conceptually equivalent to:

```cpp
c1.operator+(c2);
```

### Important Operator Overloading Rules

You cannot:

- Create completely new operator symbols.
- Change an operator's precedence.
- Change an operator's associativity.
- Change the number of operands an operator takes.
- Overload every C++ operator.

Some operators, including `::`, `.`, `.*`, `?:` and `sizeof`, cannot be overloaded.

At least one operand of an overloaded operator must be a user-defined type or an enumeration type.

Operator overloading should preserve intuitive meaning.

---

# 8. Runtime Polymorphism

Now comes the main event! 🔥

## Definition

Runtime polymorphism is a form of polymorphism in which the function implementation is selected during program execution based on the dynamic type of the object.

In C++, runtime polymorphism is commonly implemented through:

- Inheritance.
- Virtual functions.
- Function overriding.
- Base-class pointers or references.

It is also called:

- Dynamic polymorphism.
- Late binding.

### Example Situation

Imagine a base class:

```cpp
class Animal {
};
```

Derived classes:

```cpp
class Dog : public Animal {
};

class Cat : public Animal {
};
```

Each animal provides its own sound implementation.

We want one common interface:

```cpp
Animal& animal;
```

The actual object may be a Dog or a Cat.

The correct overridden function should execute according to the actual object.

That's runtime polymorphism.

---

# 9. Function Overriding

## Definition

Function overriding occurs when a derived class provides its own implementation of an inherited virtual member function.

### Example

```cpp
#include <iostream>

class Animal {

public:

    virtual void sound() const {

        std::cout << "Animal makes a sound\n";

    }

    virtual ~Animal() = default;

};

class Dog : public Animal {

public:

    void sound() const override {

        std::cout << "Dog barks\n";

    }

};

class Cat : public Animal {

public:

    void sound() const override {

        std::cout << "Cat meows\n";

    }

};

int main() {

    Dog dog;

    Cat cat;

    dog.sound();

    cat.sound();

    return 0;

}
```

### Output

```text
Dog barks
Cat meows
```

### Understanding

The base class declares:

```cpp
virtual void sound() const;
```

The derived classes provide their own implementations.

```cpp
void sound() const override;
```

The `override` specifier tells the compiler that the function is intended to override a virtual base-class function.

If the declaration does not correctly match an overridable base function, the compiler reports an error.

### Why Use `override`?

It helps catch mistakes.

For example, suppose the base function is:

```cpp
virtual void sound() const;
```

But the derived class accidentally writes:

```cpp
void sound();
```

The missing `const` means this is not the same overriding signature.

Using `override` makes the mistake visible at compile time.

**Professional recommendation:** Use `override` for intended overrides.

---

# 10. Understanding the `virtual` Keyword

This is the most important keyword in today's chapter.

### Without `virtual`

Consider:

```cpp
#include <iostream>

class Animal {

public:

    void sound() const {

        std::cout << "Animal sound\n";

    }

};

class Dog : public Animal {

public:

    void sound() const {

        std::cout << "Dog barks\n";

    }

};

int main() {

    Dog dog;

    Animal* ptr = &dog;

    ptr->sound();

    return 0;

}
```

### Output

```text
Animal sound
```

Why?

Because `sound()` is non-virtual.

The call through `Animal*` is resolved using the static type of the pointer.

Here, the static type is:

```cpp
Animal*
```

Therefore, the base-class function is selected.

### Now Add `virtual`

```cpp
#include <iostream>

class Animal {

public:

    virtual void sound() const {

        std::cout << "Animal sound\n";

    }

    virtual ~Animal() = default;

};

class Dog : public Animal {

public:

    void sound() const override {

        std::cout << "Dog barks\n";

    }

};

int main() {

    Dog dog;

    Animal* ptr = &dog;

    ptr->sound();

    return 0;

}
```

### Output

```text
Dog barks
```

Now the base function is virtual.

The call is dynamically dispatched to the final overrider for the actual object.

The actual object is Dog.

Therefore, Dog's implementation executes.

### Core Difference

| Without Virtual | With Virtual |
|---|---|
| Ordinary non-virtual call | Virtual dispatch |
| Function selected using static type | Overriding function selected using dynamic type |
| No runtime polymorphic dispatch | Supports runtime polymorphism |

---

# 11. Static Type vs Dynamic Type

This is a very important concept for understanding runtime polymorphism.

### Static Type

The type known from the expression's declaration.

Example:

```cpp
Animal* ptr;
```

The static type is:

```text
Animal*
```

### Dynamic Type

The actual type of the object being referred to or pointed to.

Example:

```cpp
Dog dog;

Animal* ptr = &dog;
```

Here:

- Static type of `ptr`: `Animal*`.
- Dynamic type of the pointed-to object: `Dog`.

### Visualisation

```text
          POINTER
        Animal* ptr
              |
              |
              ▼
          DOG OBJECT
        Dynamic Type: Dog
```

When a virtual function is called through the pointer, the dynamic type determines the final overrider.

### Remember

The pointer's static type controls what members are accessible through the expression.

The object's dynamic type determines which virtual override is selected.

This distinction is fundamental to runtime polymorphism.

---

# 12. Base-Class Pointers and Runtime Polymorphism

Let's build a more complete example.

```cpp
#include <iostream>

class Animal {

public:

    virtual void sound() const {

        std::cout << "Generic animal sound\n";

    }

    virtual ~Animal() = default;

};

class Dog : public Animal {

public:

    void sound() const override {

        std::cout << "Dog barks\n";

    }

};

class Cat : public Animal {

public:

    void sound() const override {

        std::cout << "Cat meows\n";

    }

};

class Cow : public Animal {

public:

    void sound() const override {

        std::cout << "Cow moos\n";

    }

};

int main() {

    Dog dog;

    Cat cat;

    Cow cow;

    Animal* animals[] = {

        &dog,

        &cat,

        &cow

    };

    for (Animal* animal : animals) {

        animal->sound();

    }

    return 0;

}
```

### Output

```text
Dog barks
Cat meows
Cow moos
```

### What Makes This Powerful?

We created one array of base-class pointers:

```cpp
Animal* animals[]
```

But each pointer refers to a different derived object.

The same call:

```cpp
animal->sound();
```

produces different results.

No need to write separate conditional logic for every animal type.

### Engineering Perspective

This is useful when the exact implementation is selected according to the actual object.

Examples:

- Multiple payment providers.
- Multiple device implementations.
- Different file handlers.
- Different rendering components.
- Different notification channels.

---

# 13. Base-Class References and Runtime Polymorphism

Runtime polymorphism also works through base-class references.

### Example

```cpp
#include <iostream>

class Shape {

public:

    virtual void draw() const {

        std::cout << "Drawing a shape\n";

    }

    virtual ~Shape() = default;

};

class Circle : public Shape {

public:

    void draw() const override {

        std::cout << "Drawing a circle\n";

    }

};

void render(const Shape& shape) {

    shape.draw();

}

int main() {

    Circle circle;

    render(circle);

    return 0;

}
```

### Output

```text
Drawing a circle
```

### What Happened?

The function accepts:

```cpp
const Shape& shape
```

But we passed a Circle object.

The reference binds to the base-class subobject of Circle.

The virtual call dispatches to Circle's override.

### Why References Are Useful

- They do not require null checks.
- They avoid copying the object.
- They support runtime polymorphism.
- They express a required object rather than an optional pointer.

---

# 14. Understanding Dynamic Binding

## Definition

Dynamic binding is the process of selecting the appropriate overridden virtual function at runtime.

### Static Binding

For ordinary non-virtual functions, calls are generally resolved using compile-time information.

### Dynamic Binding

For virtual functions, calls through base-class pointers or references can be resolved using the actual object's dynamic type.

### Diagram

```text
              FUNCTION CALL
                    |
                    ▼
             BASE POINTER
                    |
                    ▼
             ACTUAL OBJECT
                    |
           ┌────────┼────────┐
           |        |        |
           ▼        ▼        ▼
          DOG      CAT      COW
           |        |        |
           ▼        ▼        ▼
          Bark     Meow     Moo
```

### Important Clarification

Dynamic binding does not mean that every function call in C++ is decided at runtime.

It specifically concerns virtual dispatch in this context.

---

# 15. What Happens Internally? — Vtable and Vptr

Now let's take a small step toward compiler and runtime internals. 🧠

You may have heard the terms:

- Vtable.
- Vptr.
- Virtual dispatch.

These are common implementation concepts used to explain virtual functions.

### Vtable — Virtual Table

A vtable is a compiler-generated structure commonly used by C++ implementations to support virtual dispatch.

Conceptually, it contains entries associated with virtual functions.

### Vptr — Virtual Pointer

A vptr is a commonly used implementation mechanism in which an object contains a hidden pointer associated with its virtual dispatch information.

### Conceptual Diagram

```text
             DOG OBJECT
        ┌──────────────────┐
        | Object Data      |
        |                  |
        | Hidden Vptr      | ───────┐
        └──────────────────┘        |
                                    |
                                    ▼
                              DOG VTABLE
                         ┌─────────────────┐
                         | sound()         |
                         | Other virtual   |
                         | functions       |
                         └─────────────────┘
```

A virtual call can conceptually use this information to locate the correct function implementation.

### Important Technical Note

The C++ language standard does not require implementations to use a vtable or vptr.

These are common implementation strategies, not mandatory language-level structures.

### Performance Consideration

Virtual dispatch may involve indirect function calls and implementation-specific object-layout overhead.

Modern compilers can sometimes devirtualize calls when they can prove the target.

Do not assume every virtual call has identical performance cost.

---

# 16. Virtual Destructors

This is a very important C++ resource-management concept.

Remember Chapter 17?

We studied destructors and RAII.

Now imagine:

A base-class pointer points to a derived-class object.

What happens when we delete the object through that pointer?

### Incorrect Design

```cpp
#include <iostream>

class Base {

public:

    ~Base() {

        std::cout << "Base Destructor\n";

    }

};

class Derived : public Base {

public:

    ~Derived() {

        std::cout << "Derived Destructor\n";

    }

};

int main() {

    Base* ptr = new Derived();

    delete ptr;

    return 0;

}
```

Deleting a derived object through a base pointer when the base destructor is non-virtual results in undefined behaviour.

Do not rely on a particular output.

### Correct Design

Make the base destructor virtual.

```cpp
#include <iostream>

class Base {

public:

    virtual ~Base() {

        std::cout << "Base Destructor\n";

    }

};

class Derived : public Base {

public:

    ~Derived() override {

        std::cout << "Derived Destructor\n";

    }

};

int main() {

    Base* ptr = new Derived();

    delete ptr;

    return 0;

}
```

### Output

```text
Derived Destructor
Base Destructor
```

### Why?

The virtual destructor ensures that destruction through a base pointer follows the actual object's destruction sequence.

The derived portion is destroyed first, followed by the base portion.

### Golden Rule

If a class is intended to be used as a polymorphic base class and objects may be deleted through base-class pointers, its destructor should be virtual.

A public virtual destructor is a common design choice.

Alternatively, a protected non-virtual destructor can prevent deletion through the base interface.

---

# 17. Pure Virtual Functions

Now let's go one level deeper.

Imagine a Shape class.

Can we define one universal implementation of:

```cpp
draw();
```

Not necessarily.

A Circle draws differently from a Rectangle.

A base class may define a common interface but require derived classes to provide the actual implementation.

This is where pure virtual functions are useful.

## Definition

A pure virtual function is a virtual member function declared using `= 0`.

### Syntax

```cpp
class Shape {

public:

    virtual void draw() = 0;

};
```

The declaration:

```cpp
virtual void draw() = 0;
```

makes `draw()` a pure virtual function.

---

# 18. Abstract Classes

A class with at least one pure virtual function is an abstract class.

An abstract class cannot be instantiated directly.

### Example

```cpp
#include <iostream>

class Shape {

public:

    virtual void draw() const = 0;

    virtual ~Shape() = default;

};

class Circle : public Shape {

public:

    void draw() const override {

        std::cout << "Drawing Circle\n";

    }

};

class Rectangle : public Shape {

public:

    void draw() const override {

        std::cout << "Drawing Rectangle\n";

    }

};

int main() {

    Circle circle;

    Rectangle rectangle;

    circle.draw();

    rectangle.draw();

    return 0;

}
```

### Output

```text
Drawing Circle
Drawing Rectangle
```

### Important

This is invalid:

```cpp
Shape shape;
```

Because Shape is abstract.

But this is valid:

```cpp
Shape* ptr;
```

An abstract class can be used as a base type for pointers and references.

### Why Abstract Classes?

They define common interfaces without requiring a universal implementation for every operation.

### Applications

- Payment interfaces.
- Graphics systems.
- Device frameworks.
- Database connectors.
- Plugin architectures.
- Notification systems.

---

# 19. Pure Virtual Functions vs Virtual Functions

| Virtual Function | Pure Virtual Function |
|---|---|
| Declared using `virtual` | Declared using `virtual ... = 0` |
| May provide an implementation | Makes the declaring class abstract |
| Derived classes may override it | Concrete derived classes must implement inherited pure virtual functions |
| Base class can remain concrete | Class becomes abstract |

### Example

Ordinary virtual function:

```cpp
virtual void display() {
    std::cout << "Base display";
}
```

Pure virtual function:

```cpp
virtual void display() = 0;
```

### Important Nuance

A pure virtual function can still have an out-of-class definition in C++.

However, the class remains abstract.

This is an advanced feature; for beginner-level design, focus on pure virtual functions as interface requirements.

---

# 20. Compile-Time vs Runtime Polymorphism

Let's compare everything together.

| Feature | Compile-Time Polymorphism | Runtime Polymorphism |
|---|---|---|
| Also called | Static polymorphism | Dynamic polymorphism |
| Binding | Early binding | Late/dynamic binding |
| Selection | Compilation | Runtime |
| Common mechanisms | Function overloading, operator overloading, templates | Virtual functions and overriding |
| Inheritance required | Not always | Usually used |
| Virtual keyword required | No | Yes, for virtual dispatch |
| Typical use | Same operation with different parameter lists/types | Common interface with different object behaviour |

### Remember

Function overloading and function overriding are not the same thing.

Overloading is primarily about different parameter lists.

Overriding is about redefining an inherited virtual function in a derived class.

---

# 21. Practical Project — Payment Processing System

Ab ek actual engineering-style project build karte hain. 🚀

### Problem Statement

Develop a payment processing system that supports:

- UPI.
- Credit Card.
- Net Banking.

Each payment type should implement:

```cpp
processPayment();
```

The system should call the correct implementation using a common base-class interface.

### Design

```text
                 PAYMENT
                    |
             processPayment()
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
         UPI       CARD    NET BANKING
          |         |         |
          ▼         ▼         ▼
       UPI API   Card API   Bank API
```

### Implementation

```cpp
#include <iostream>

class Payment {

public:

    virtual void processPayment(double amount) const = 0;

    virtual ~Payment() = default;

};

class UpiPayment : public Payment {

public:

    void processPayment(double amount) const override {

        std::cout << "Processing UPI payment: "
                  << amount << '\n';

    }

};

class CardPayment : public Payment {

public:

    void processPayment(double amount) const override {

        std::cout << "Processing card payment: "
                  << amount << '\n';

    }

};

class NetBankingPayment : public Payment {

public:

    void processPayment(double amount) const override {

        std::cout << "Processing net banking payment: "
                  << amount << '\n';

    }

};

void checkout(
    const Payment& payment,
    double amount
) {

    payment.processPayment(amount);

}

int main() {

    UpiPayment upi;

    CardPayment card;

    NetBankingPayment netBanking;

    checkout(upi, 500);

    checkout(card, 1500);

    checkout(netBanking, 2500);

    return 0;

}
```

### Output

```text
Processing UPI payment: 500
Processing card payment: 1500
Processing net banking payment: 2500
```

### What Did We Achieve?

The checkout function accepts one common interface:

```cpp
const Payment& payment
```

It does not need to know whether the object is UpiPayment, CardPayment or NetBankingPayment.

The correct implementation executes through virtual dispatch.

### Why Is This Useful?

Imagine adding another payment method.

You can introduce a new derived implementation without changing the basic checkout function.

This can support the Open-Closed Principle:

Software components should generally be open for extension but closed for modification.

It does not mean that no existing code ever needs changes. It means a well-designed extension point can reduce the need to modify stable client code.

### Production-Level Improvements

A real payment system would also require:

- Secure payment-provider integration.
- Authentication.
- Input validation.
- Transaction IDs.
- Idempotency.
- Error handling.
- Logging.
- Timeouts.
- Retry policies.
- Fraud detection.
- Transaction-state management.

This chapter's code demonstrates polymorphic design only. It is not a real payment implementation.

---

# 22. Industry Reality Check — Adding New Payment Providers

Let's simulate a hypothetical engineering situation. 🏢

### Scenario

A payment platform initially supports UPI and Card payments.

Its code contains multiple conditions:

```cpp
if (type == UPI) {
    // UPI processing
}
else if (type == CARD) {
    // Card processing
}
```

Now the company wants to introduce Net Banking and Wallet support.

### Problem

Every new payment type requires additional conditionals.

Existing checkout code becomes increasingly complex.

### Root-Cause Analysis

The client code is tightly coupled to individual payment implementations.

There is no sufficiently general payment interface.

### Solution Design

Introduce an abstract Payment base class.

Each payment provider implements the same virtual function.

The checkout component depends on the abstraction instead of concrete payment types.

### Testing Strategy

1. Test each payment implementation independently.
2. Test checkout with each derived payment object.
3. Test invalid amounts.
4. Test failed transactions.
5. Test provider timeouts.
6. Test repeated requests and idempotency.
7. Test error propagation.

### Trade-Offs

Runtime polymorphism improves extensibility but introduces an abstraction and virtual-dispatch mechanism.

For a tiny fixed system, a simpler design may be more appropriate.

The correct architecture depends on actual requirements.

### Engineering Lesson

**Depend on stable interfaces when implementations are expected to vary.**

This principle is useful far beyond C++.

---

# 23. Common Beginner Mistakes

Let's eliminate these. 😂

### Mistake 1 — Confusing Overloading and Overriding

Overloading:

Same function name, different parameter lists.

Overriding:

Derived class provides an implementation of an inherited virtual function.

### Mistake 2 — Forgetting `virtual`

Without a virtual base function, ordinary calls through base pointers do not provide runtime overriding behaviour.

### Mistake 3 — Forgetting `override`

Use `override` to make the compiler verify the intended override.

### Mistake 4 — Assuming Pointer Type Determines Virtual Behaviour

The pointer's static type determines accessible members, but the dynamic type determines the final overrider for a virtual call.

### Mistake 5 — Using Non-Virtual Base Destructors in Polymorphic Ownership

Deleting a derived object through a base pointer with a non-virtual base destructor is undefined behaviour.

### Mistake 6 — Instantiating Abstract Classes

A class with at least one pure virtual function cannot be instantiated directly.

### Mistake 7 — Thinking Vtables Are Required by the C++ Standard

Vtables are a common implementation technique, not a mandated language structure.

### Mistake 8 — Using Polymorphism Without a Real Need

Not every class hierarchy requires virtual functions.

Abstraction should solve a real design problem.

---

# 24. Practical Laboratory — Train Your Problem-Solving Mind

Time to code! 🔥

## 🟢 Level 1 — Beginner

**Lab 01 — Function Overloading**

Create overloaded functions to calculate areas.

**Lab 02 — Operator Overloading**

Create a Complex class and overload `+`.

**Lab 03 — Animal Sounds**

Create Animal, Dog and Cat classes.

**Lab 04 — Function Overriding**

Override a virtual function in multiple derived classes.

**Lab 05 — Static vs Dynamic Binding**

Compare calls through base-class pointers with and without virtual functions.

## 🟡 Level 2 — Intermediate

**Lab 06 — Shape System**

Create Shape, Circle, Rectangle and Triangle.

**Lab 07 — Abstract Class**

Make Shape abstract using a pure virtual function.

**Lab 08 — Virtual Destructor**

Demonstrate correct destruction through a base-class pointer.

**Lab 09 — Reference Polymorphism**

Pass different derived objects to a function accepting a base-class reference.

**Lab 10 — Dynamic Dispatch**

Create an array of base-class pointers and call overridden methods.

## 🔴 Level 3 — Applied Engineering

**Lab 11 — Payment System**

Implement UPI, Card and Net Banking payments.

**Lab 12 — Notification System**

Implement Email, SMS and PushNotification.

**Lab 13 — File Processor**

Implement different file-processing strategies through a common interface.

**Lab 14 — Device Framework**

Implement different device types using a polymorphic base class.

**Lab 15 — Architecture Challenge**

Design a plugin system in which new implementations can be introduced without changing the client interface.

---

# 25. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define polymorphism.
2. Explain compile-time polymorphism.
3. Explain runtime polymorphism.
4. Define function overloading.
5. Define operator overloading.
6. Define function overriding.
7. What is a virtual function?
8. What is dynamic binding?
9. Differentiate static and dynamic binding.
10. What is a pure virtual function?
11. Define abstract class.
12. What is a virtual destructor?
13. What is the difference between overloading and overriding?
14. Explain the role of the `override` specifier.
15. What are vtable and vptr?

## Important Long Questions

1. Explain polymorphism and its types with examples.
2. Explain function overloading with a C++ program.
3. Explain operator overloading with an example.
4. Explain function overriding.
5. Explain virtual functions and runtime polymorphism.
6. Differentiate compile-time and runtime polymorphism.
7. Explain dynamic binding with a suitable program.
8. Explain the role of base-class pointers in runtime polymorphism.
9. Explain virtual destructors.
10. Explain pure virtual functions and abstract classes.

## Important Programming Questions

- Implement function overloading.
- Overload the `+` operator.
- Demonstrate function overriding.
- Implement runtime polymorphism using virtual functions.
- Create an abstract Shape class.
- Demonstrate virtual destructor behaviour.
- Implement a payment system using runtime polymorphism.

### AKTU Answer-Writing Strategy

For a virtual-function question:

1. Definition.
2. Syntax.
3. Base-class example.
4. Derived-class override.
5. Base pointer/reference.
6. Output.
7. Explanation of dynamic binding.

For a polymorphism question, draw a diagram comparing compile-time and runtime polymorphism.

---

# 26. GATE-Oriented Conceptual Questions 🧠

**Q1. What is polymorphism?**

One interface or operation representing multiple behaviours.

**Q2. What is compile-time polymorphism?**

Function or operation selection determined during compilation.

**Q3. What is runtime polymorphism?**

Virtual function dispatch based on the actual object's dynamic type.

**Q4. Can functions be overloaded only by return type?**

No.

**Q5. What is overriding?**

Providing a derived-class implementation of an inherited virtual function.

**Q6. Does every overridden function need the keyword `override`?**

The keyword is not mandatory, but it is strongly recommended.

**Q7. Can a static member function be virtual?**

No. Static member functions do not have an object instance for virtual dispatch.

**Q8. Can constructors be virtual?**

No.

**Q9. Can destructors be virtual?**

Yes.

**Q10. What is an abstract class?**

A class with at least one pure virtual function.

**Q11. Can an abstract class pointer be declared?**

Yes.

**Q12. What happens when a derived object is deleted through a base pointer with a non-virtual destructor?**

The behaviour is undefined.

**Q13. What is dynamic binding?**

Selecting the final overrider at runtime for a virtual call.

**Q14. Are vtables mandatory according to the C++ standard?**

No.

**Q15. Can a virtual function be called using a base-class reference?**

Yes.

---

# 27. Interview Questions 💼

**Q1. Explain polymorphism using a real-world example.**

A payment interface can support UPI, Card and Net Banking implementations through one common operation.

**Q2. What is the difference between overloading and overriding?**

Overloading uses different parameter lists; overriding replaces an inherited virtual function implementation.

**Q3. Why do we use virtual functions?**

To enable runtime dispatch through base-class pointers and references.

**Q4. What is the difference between static and dynamic binding?**

Static binding resolves ordinary calls using compile-time information; dynamic binding selects a virtual function implementation at runtime.

**Q5. Why should a polymorphic base class often have a virtual destructor?**

So that deletion through a base pointer correctly destroys the derived object.

**Q6. Can we create an object of an abstract class?**

No.

**Q7. Can an abstract class contain constructors?**

Yes. Its constructor initialises the base-class subobject of derived objects.

**Q8. Can an abstract class contain ordinary member functions?**

Yes.

**Q9. What is a pure virtual function?**

A virtual function declared using `= 0`.

**Q10. What is devirtualization?**

A compiler optimisation that replaces a virtual call with a direct call when the target can be determined.

---

# 🏆 28. Chapter Completion Checklist

Before moving to Chapter 21, verify that you can:

- [ ] Define polymorphism.
- [ ] Explain compile-time polymorphism.
- [ ] Explain runtime polymorphism.
- [ ] Implement function overloading.
- [ ] Explain why return type alone cannot distinguish overloads.
- [ ] Implement operator overloading.
- [ ] Explain operator overloading restrictions.
- [ ] Implement function overriding.
- [ ] Explain the `virtual` keyword.
- [ ] Use `override`.
- [ ] Differentiate static and dynamic types.
- [ ] Use base-class pointers.
- [ ] Use base-class references.
- [ ] Explain dynamic binding.
- [ ] Understand the conceptual role of vtables and vptrs.
- [ ] Implement virtual destructors.
- [ ] Define pure virtual functions.
- [ ] Create abstract classes.
- [ ] Differentiate virtual and pure virtual functions.
- [ ] Build a polymorphic payment system.
- [ ] Identify when runtime polymorphism is useful.

---

# ❤️ 29. Final Takeaway — One Interface, Multiple Behaviours

Yaar, today's chapter is a major milestone in your OOP journey. 🔥

Let's summarise the mental model:

```text
                 POLYMORPHISM
                       |
             ┌─────────┴─────────┐
             |                   |
             ▼                   ▼
       COMPILE-TIME           RUNTIME
             |                   |
       OVERLOADING          VIRTUAL FUNCTIONS
             |                   |
             ▼                   ▼
       EARLY BINDING        DYNAMIC BINDING
             |                   |
             ▼                   ▼
       FUNCTION CALL       OBJECT BEHAVIOUR
          SELECTION           SELECTION
```

### Seven Golden Rules

1. Polymorphism means many forms.
2. Function overloading is based on different parameter lists.
3. Function overriding involves inherited virtual functions.
4. Virtual functions enable runtime polymorphism.
5. Base pointers and references can support dynamic dispatch.
6. Polymorphic base classes commonly need virtual destructors when deleted through base pointers.
7. Abstract classes define interfaces that concrete derived classes implement.

### ❤️ One Last Engineering Thought

Earlier, you were thinking:

"How do I call the correct function?"

Now you should start thinking:

"Can I design one stable interface that allows different implementations to provide their own behaviour?"

That shift in thinking is extremely valuable.

It is the difference between simply writing functions and designing extensible software systems.

Keep building, keep experimenting, and most importantly, keep asking WHY. 🧠🚀

---

# 🚀 NEXT CHAPTER

# Chapter 21 — Abstraction, Abstract Classes & Interfaces

Next, we will explore another fundamental OOP pillar.

We already know how to hide internal implementation using access control.

Now we will understand how to expose only the essential operations while keeping implementation details behind an abstraction.

Topics:

- What is abstraction?
- Abstraction vs encapsulation.
- Implementation hiding.
- Abstract classes.
- Pure virtual functions.
- Interface-style design in C++.
- Dependency on abstractions.
- Practical device and payment interfaces.
- Industry Reality Check.

**Next milestone: Designing Systems Around What Objects Do, Not How They Do It!** 😎🔥
