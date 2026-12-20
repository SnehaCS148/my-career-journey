# ⚙️ Module 23 — Virtual Functions, Dynamic Dispatch and Method Resolution

> **Stage IV — Inheritance and Polymorphism** 🚀  
> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering** 💻  
> **Module ID:** `STAGE-IV-M23`  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development  
> **Technical Track:** Virtual functions, dynamic dispatch, method resolution, vtables, vptrs, method lookup and runtime type systems.  
> **Professional Track:** Runtime behaviour analysis, polymorphic API debugging and dispatch architecture.

---

# 🌟 1. Module Introduction

Imagine you are developing an application that supports different types of notifications. 📱

Your application can send:

- Email notifications. 📧
- SMS notifications. 💬
- Push notifications. 🔔
- In-app notifications. 📲

You want to call one common operation:

```cpp
notification->send();
```

But here's the interesting part:

- An email notification sends an email.
- An SMS notification sends a text message.
- A push notification sends a mobile notification.
- An in-app notification displays a message inside the application.

**How does the program know which `send()` function it should execute?** 🤔

Does the compiler decide everything before execution?  
Does the object decide at runtime?  
Does the language maintain some kind of method lookup structure?

These questions introduce three important concepts:

1. **Virtual Functions:** Functions that support overriding and dynamic dispatch in C++.
2. **Dynamic Dispatch:** The process of selecting the appropriate method implementation at runtime.
3. **Method Resolution:** The rules a programming language uses to identify which method implementation should execute.

Let's investigate them. 🔬

## 🎯 1.1 Learning Objectives

By completing this module, you should be able to:

1. Explain virtual functions.
2. Understand why virtual functions exist.
3. Differentiate virtual and non-virtual functions.
4. Explain dynamic dispatch.
5. Understand static dispatch.
6. Understand the relationship between inheritance and method resolution.
7. Explain virtual tables and virtual table pointers.
8. Understand how C++ commonly implements virtual dispatch.
9. Understand method overriding and final overriders.
10. Understand virtual destructors.
11. Understand pure virtual functions and abstract classes.
12. Understand method hiding and name lookup in C++.
13. Understand overload resolution versus virtual dispatch.
14. Understand Java method dispatch.
15. Understand Python's Method Resolution Order (MRO).
16. Understand C3 linearisation.
17. Understand JavaScript prototype-chain lookup.
18. Understand C# virtual dispatch.
19. Understand TypeScript's relationship with JavaScript runtime dispatch.
20. Understand Kotlin, Swift, Go and Rust dispatch models.
21. Compare dispatch mechanisms across programming languages.
22. Debug incorrect method calls.
23. Analyse dispatch-related performance considerations.
24. Design maintainable polymorphic systems.

---

# 📚 2. Prerequisites and Knowledge Connections

This module builds directly on earlier modules.

| Previous Module | Connection |
|---|---|
| Module 19 | Inheritance and class hierarchies |
| Module 20 | Multiple inheritance, interfaces and mixins |
| Module 21 | Association, aggregation and composition |
| Module 22 | Compile-time and runtime polymorphism |
| Module 08 | Access control and encapsulation |
| Module 09 | Object construction |
| Module 10 | Destruction and object lifetime |
| Module 13 | Object memory layout |
| Module 17 | Move semantics and references |
| Module 18 | Smart pointers and memory safety |

### 🧠 Our learning progression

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
HOW DOES THE PROGRAM
SELECT THE METHOD?
     |
     ▼
VIRTUAL FUNCTIONS
DYNAMIC DISPATCH
METHOD RESOLUTION
```

Module 22 introduced the behaviour.  
Module 23 investigates the mechanism. 🔍

---

# 🧩 3. Understanding the Problem Before Learning the Solution

Let's build a simple notification system.

Suppose we have a parent class:

```cpp
class Notification {
public:
    void send() {
        cout << "Sending notification\n";
    }
};
```

And a derived class:

```cpp
class EmailNotification : public Notification {
public:
    void send() {
        cout << "Sending email\n";
    }
};
```

Now consider:

```cpp
EmailNotification email;

Notification* notification = &email;

notification->send();
```

What should happen?

You might expect:

```text
Sending email
```

But the actual output is:

```text
Sending notification
```

Why? 😵‍💫

Because `send()` is not virtual.

The call is resolved using the static type of the expression, which is `Notification*`.

The compiler does not automatically choose the derived implementation just because the pointer refers to a derived object.

### The solution

Declare the base-class function as virtual:

```cpp
virtual void send()
```

Now the program can select the appropriate overriding implementation through runtime dispatch.

### Visual comparison

```text
WITHOUT VIRTUAL
────────────────

Notification* ───────► EmailNotification object
      |
      ▼
Static type: Notification*
      |
      ▼
Notification::send()


WITH VIRTUAL
────────────

Notification* ───────► EmailNotification object
      |
      ▼
Runtime type: EmailNotification
      |
      ▼
EmailNotification::send()
```

This is the problem that virtual functions solve in C++. 🚀

---

# ⚙️ 4. What Is a Virtual Function?

## 4.1 Definition

A virtual function is a non-static member function declared using the `virtual` keyword in a C++ base class.

It allows derived classes to override the function and enables dynamic dispatch when the function is called through an appropriate base-class pointer or reference.

### Syntax

```cpp
class Base {
public:
    virtual void display() {
        cout << "Base display\n";
    }
};
```

A derived class can override it:

```cpp
class Derived : public Base {
public:
    void display() override {
        cout << "Derived display\n";
    }
};
```

### Understanding the keywords

| Keyword | Meaning |
|---|---|
| `virtual` | Declares a virtual member function |
| `override` | Confirms that a function overrides an inherited virtual function |
| `final` | Prevents further overriding of a virtual function or further derivation of a class |
| `= 0` | Declares a pure virtual function |

### Important observation

The `virtual` keyword is generally introduced in the base-class declaration.

Once a function is virtual, its overriding functions remain virtual in the derived hierarchy, even if the `virtual` keyword is not repeated.

However, using `override` is strongly recommended.

---

# 🧠 5. Static Type vs Dynamic Type

This distinction is the foundation of runtime dispatch.

## 5.1 What is static type?

The static type is the type known to the compiler from the expression's declaration and language rules.

Example:

```cpp
Animal* animal;
```

The static type of `animal` is:

```text
Animal*
```

## 5.2 What is dynamic type?

For a polymorphic class object, the dynamic type is its actual most-derived object type during execution.

Example:

```cpp
Dog dog;

Animal* animal = &dog;
```

Here:

| Property | Type |
|---|---|
| Static type of `animal` expression | `Animal*` |
| Dynamic type of pointed-to object | `Dog` |

### Visualisation

```text
         POINTER EXPRESSION
          Animal* animal
                 |
                 |
                 ▼
        +-------------------+
        |   DOG OBJECT      |
        |                   |
        |  Dynamic type:    |
        |      DOG          |
        +-------------------+
```

### Why does this matter?

For a virtual function call, the final overrider associated with the dynamic object type is selected.

For a non-virtual member function call, the function is selected using static lookup and binding rules.

**Remember:** Static type tells us what the expression is declared to be; dynamic type tells us what the actual polymorphic object is. 🧠

---

# 🔬 6. Understanding Dynamic Dispatch

## 6.1 Definition

Dynamic dispatch is the runtime process of selecting the appropriate overridden method implementation based on the actual runtime object and the language's dispatch rules.

### Everyday analogy

Imagine a universal remote control.

It has a button:

```text
POWER
```

You point it at:

- A television.
- A projector.
- A music system.

The same operation produces different results depending on the connected device.

```text
                 POWER()
                    |
          +---------+---------+
          |         |         |
          ▼         ▼         ▼
          TV     PROJECTOR  SPEAKER
          |         |         |
          ▼         ▼         ▼
        TV ON   PROJECTOR ON  PLAY
```

This is a useful mental model for dynamic dispatch.

## 6.2 C++ example

```cpp
#include <iostream>
using namespace std;

class Animal {
public:
    virtual void sound() const {
        cout << "Animal sound\n";
    }

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void sound() const override {
        cout << "Dog barks\n";
    }
};

class Cat : public Animal {
public:
    void sound() const override {
        cout << "Cat meows\n";
    }
};

int main() {

    Dog dog;
    Cat cat;

    Animal* animal = &dog;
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

### Step-by-step execution

**Step 1:** Create a `Dog` object.

```cpp
Dog dog;
```

**Step 2:** Store its address in an `Animal` pointer.

```cpp
Animal* animal = &dog;
```

**Step 3:** Call the virtual method.

```cpp
animal->sound();
```

**Step 4:** The runtime dispatch mechanism selects the final overrider for the `Dog` object.

```cpp
Dog::sound()
```

**Step 5:** Later, the pointer refers to a `Cat` object.

```cpp
animal = &cat;
```

**Step 6:** The same expression selects a different implementation.

```cpp
Cat::sound()
```

### Key takeaway

The pointer expression remains the same.

The actual object changes.

The executed implementation changes accordingly. 🚀

---

# ⚖️ 7. Static Dispatch vs Dynamic Dispatch

Let's compare two methods of selecting function implementations.

## 7.1 Static dispatch

Static dispatch selects the function using compile-time information and the applicable language rules.

Example:

```cpp
#include <iostream>
using namespace std;

class Animal {
public:
    void sound() const {
        cout << "Animal sound\n";
    }
};

class Dog : public Animal {
public:
    void sound() const {
        cout << "Dog barks\n";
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

Because `sound()` is non-virtual.

The call uses the static type of the pointer expression.

## 7.2 Dynamic dispatch

Now change the base declaration:

```cpp
virtual void sound() const
```

The same call can now execute:

```text
Dog barks
```

### Comparison

| Property | Static Dispatch | Dynamic Dispatch |
|---|---|---|
| Selection | Compile-time rules | Runtime dispatch |
| C++ example | Non-virtual member function | Virtual member function |
| Depends on actual derived object | Not for ordinary non-virtual binding | Yes, for applicable virtual calls |
| Typical implementation | Direct call after resolution | Often indirect dispatch |
| Runtime flexibility | More limited | Supports runtime-selected implementations |

### Important distinction

Static dispatch does not mean that the program executes before runtime.

It means that the target function is determined through compile-time rules rather than runtime virtual dispatch.

---

# 🧬 8. How Does C++ Implement Virtual Dispatch Internally?

Now let's open the engine room. 🛠️

You already know that C++ virtual functions support dynamic dispatch.

But how does the compiler-generated program commonly achieve it?

Many C++ implementations use:

1. Virtual tables — vtables.
2. Virtual table pointers — vptrs.
3. Indirect function calls.

These are implementation techniques, not mandatory object-layout rules imposed by the C++ language standard.

## 8.1 What is a vtable?

A virtual table is a compiler-generated structure commonly used to store information about virtual function implementations for a class.

Think of it as a method-selection directory.

### Everyday analogy

Imagine a contact directory.

You search for:

```text
DOG
```

The directory tells you which implementation to call.

A simplified conceptual table might look like:

| Virtual Function Slot | Dog Implementation |
|---|---|
| `sound()` | `Dog::sound()` |
| `move()` | `Dog::move()` |

A `Cat` implementation may have corresponding entries pointing to its own final overriders.

## 8.2 What is a vptr?

A vptr is a commonly used implementation-level pointer stored in or associated with a polymorphic object.

It helps the runtime locate the relevant virtual dispatch information.

### Conceptual diagram

```text
                DOG OBJECT
          ┌─────────────────────┐
          │                     │
          │ Object Data         │
          │                     │
          │ vptr ───────────────┼─────────┐
          │                     │         │
          └─────────────────────┘         |
                                           ▼
                                      DOG VTABLE
                                  ┌─────────────────┐
                                  │ sound()         │
                                  │   Dog::sound()  │
                                  │                 │
                                  │ move()          │
                                  │   Dog::move()   │
                                  └────────┬────────┘
                                           |
                                           ▼
                                    FUNCTION CALL
```

## 8.3 Runtime call process

Consider:

```cpp
Animal* animal = &dog;

animal->sound();
```

A simplified conceptual process is:

1. The expression identifies the object.
2. The runtime dispatch mechanism obtains the relevant virtual-function information.
3. The appropriate final overrider is selected.
4. The selected function executes.

### Important technical note

The C++ standard specifies observable virtual-call behaviour, not a required vtable or vptr layout.

Different compilers and platforms may implement virtual dispatch differently.

Do not assume:

- Every object has exactly one vptr.
- Every vtable has the same layout.
- The vptr is always stored at a particular memory offset.
- Virtual functions always have identical runtime overhead.

---

# 🧠 9. What Happens When a Derived Class Overrides a Virtual Function?

Let's investigate inheritance more deeply.

```cpp
class Animal {
public:
    virtual void sound() const {
        cout << "Animal sound\n";
    }
};

class Dog : public Animal {
public:
    void sound() const override {
        cout << "Dog barks\n";
    }
};
```

The derived class supplies an overriding implementation.

Conceptually:

```text
                 ANIMAL
                    |
              sound()
                    |
                    ▼
                  DOG
                    |
              sound() override
                    |
                    ▼
               DOG BARKS
```

When a virtual call is made on a `Dog` object through the appropriate base interface, the derived override is selected.

## 9.1 What if the derived class does not override?

```cpp
class Animal {
public:
    virtual void sound() const {
        cout << "Animal sound\n";
    }
};

class Dog : public Animal {
};
```

Now:

```cpp
Dog dog;
Animal& animal = dog;

animal.sound();
```

Output:

```text
Animal sound
```

The inherited base implementation is used because there is no derived override.

## 9.2 What if multiple levels of inheritance exist?

```cpp
class Animal {
public:
    virtual void sound() const {
        cout << "Animal sound\n";
    }

    virtual ~Animal() = default;
};

class Mammal : public Animal {
public:
    void sound() const override {
        cout << "Mammal sound\n";
    }
};

class Dog : public Mammal {
public:
    void sound() const override {
        cout << "Dog barks\n";
    }
};
```

Now:

```cpp
Dog dog;

Animal& animal = dog;

animal.sound();
```

Output:

```text
Dog barks
```

The final overrider is the most-derived applicable override for the actual object.

### Visualisation

```text
               ANIMAL
                  |
            sound() virtual
                  |
                  ▼
               MAMMAL
                  |
            sound() override
                  |
                  ▼
                 DOG
                  |
            sound() override
                  |
                  ▼
             FINAL OVERRIDER
              Dog::sound()
```

---

# 🧩 10. What Is a Final Overrider?

A final overrider is the virtual function implementation that is selected for a particular virtual function in the most-derived object.

Consider:

```cpp
class Animal {
public:
    virtual void sound() {
        cout << "Animal\n";
    }

    virtual ~Animal() = default;
};

class Dog : public Animal {
public:
    void sound() override {
        cout << "Dog\n";
    }
};

class Puppy : public Dog {
public:
    void sound() override {
        cout << "Puppy\n";
    }
};
```

For a `Puppy` object:

```cpp
Puppy puppy;

Animal& animal = puppy;

animal.sound();
```

Output:

```text
Puppy
```

The final overrider is:

```cpp
Puppy::sound()
```

### Important

The final overrider is not necessarily the method directly declared in the base class.

It is determined by the inheritance hierarchy and overriding rules.

---

# ⚠️ 11. The `override` Keyword — Why Professionals Use It

Consider:

```cpp
class Animal {
public:
    virtual void sound() const {
        cout << "Animal sound\n";
    }
};

class Dog : public Animal {
public:
    void sound() {
        cout << "Dog barks\n";
    }
};
```

Did `Dog::sound()` override the base function?

No.

Look carefully:

Base function:

```cpp
void sound() const
```

Derived function:

```cpp
void sound()
```

Their member-function signatures differ because the base function is `const`.

The derived function hides the base name in relevant lookup contexts but does not override that virtual function.

Now use:

```cpp
void sound() override
```

The compiler reports an error because the intended override does not exist.

### Correct implementation

```cpp
class Dog : public Animal {
public:
    void sound() const override {
        cout << "Dog barks\n";
    }
};
```

### Professional rule

Always use `override` for intended C++ virtual overrides.

It prevents silent mistakes and improves code-review quality.

---

# 🔒 12. The `final` Specifier

C++ provides `final` to restrict further overriding.

## 12.1 Final virtual function

```cpp
class Animal {
public:
    virtual void sound() final {
        cout << "Animal sound\n";
    }
};
```

A derived class cannot override `sound()`.

## 12.2 Final class

```cpp
class Dog final {
};
```

Another class cannot derive from `Dog`.

### Why use final?

- Protect an implementation from further overriding.
- Express intentional extension restrictions.
- Document design decisions.
- Potentially enable compiler optimisation when the target becomes easier to determine.

Optimisation is not guaranteed.

---

# 🧠 13. Pure Virtual Functions and Abstract Classes

A pure virtual function declares a required operation without providing the normal overriding implementation required to make a derived class concrete.

### Syntax

```cpp
virtual void execute() = 0;
```

Example:

```cpp
class Device {
public:
    virtual void start() = 0;

    virtual ~Device() = default;
};

class Laptop : public Device {
public:
    void start() override {
        cout << "Laptop started\n";
    }
};

class Smartphone : public Device {
public:
    void start() override {
        cout << "Smartphone started\n";
    }
};
```

The `Device` class is abstract.

It cannot be instantiated directly.

```cpp
Device device; // Error
```

But we can create derived objects:

```cpp
Laptop laptop;
Smartphone phone;
```

### Why is this useful?

An abstract class establishes a common contract.

Different concrete classes implement that contract differently.

```text
                 DEVICE
              ABSTRACT CLASS
                    |
             +------+------+
             |             |
             ▼             ▼
           LAPTOP       SMARTPHONE
             |             |
             ▼             ▼
          start()        start()
             |             |
             ▼             ▼
       LAPTOP STARTED  PHONE STARTED
```

### Advanced note

A pure virtual function may still have an out-of-class definition in C++.

The class remains abstract because the function is still declared pure.

---

# 🧨 14. Virtual Destructors and Destruction Dispatch

This topic connects directly to Module 10 and Module 18.

Suppose:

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

This is not safe.

Deleting an object through a base-class pointer when the base destructor is non-virtual and the dynamic object is derived results in undefined behaviour.

## 14.1 Correct solution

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

Now:

```cpp
Animal* animal = new Dog();

delete animal;
```

The derived destructor and then the base destructor execute.

### Conceptual destruction order

```text
CREATE DOG
    |
    ▼
DOG OBJECT
    |
    ▼
delete through Animal*
    |
    ▼
Dog::~Dog()
    |
    ▼
Animal::~Animal()
    |
    ▼
OBJECT DESTROYED
```

### Professional rule

A polymorphic base class intended for deletion through base pointers should generally have a public virtual destructor.

If deletion through the base interface is not allowed, another design is to restrict that operation, such as using a protected non-virtual destructor.

### Smart pointer connection

This also matters when using:

```cpp
std::unique_ptr<Animal>
```

If the default deleter deletes a derived object through the base pointer, the base destructor must be virtual.

---

# 🔍 15. C++ Method Lookup, Name Hiding and Overload Resolution

Now we enter a topic that often confuses even intermediate programmers.

Suppose:

```cpp
class Base {
public:
    void display() {
        cout << "Base display\n";
    }

    void display(int value) {
        cout << "Base display integer\n";
    }
};

class Derived : public Base {
public:
    void display(double value) {
        cout << "Derived display double\n";
    }
};
```

Now:

```cpp
Derived object;

object.display(10.5);
```

This calls:

```cpp
Derived::display(double)
```

But what about:

```cpp
object.display();
```

You might expect the inherited `Base::display()` to execute.

Instead, name lookup finds `Derived::display` and the derived declaration hides the base-class overload set for this unqualified member lookup.

The call fails because the visible derived overload requires an argument.

## 15.1 How do we bring base overloads back?

Use:

```cpp
using Base::display;
```

Correct implementation:

```cpp
class Derived : public Base {
public:
    using Base::display;

    void display(double value) {
        cout << "Derived display double\n";
    }
};
```

Now the inherited overloads participate in the applicable overload resolution.

### Important distinction

**Name hiding is not the same as overriding.**

| Name Hiding | Overriding |
|---|---|
| A derived declaration hides a base name in relevant lookup contexts | A derived method overrides a virtual base function |
| Does not require a virtual function | Requires an inherited virtual function |
| Can happen with different parameter lists | Must satisfy the virtual override rules |
| Does not itself enable dynamic dispatch | Participates in dynamic dispatch |

---

# 🧠 16. Overload Resolution Happens Before Virtual Dispatch

This is one of the most important advanced C++ concepts.

Consider:

```cpp
class Base {
public:
    virtual void display(int) {
        cout << "Base int\n";
    }

    virtual void display(double) {
        cout << "Base double\n";
    }

    virtual ~Base() = default;
};

class Derived : public Base {
public:
    void display(int) override {
        cout << "Derived int\n";
    }
};
```

Now:

```cpp
Derived object;

Base& reference = object;

reference.display(10);
reference.display(10.5);
```

Output:

```text
Derived int
Base double
```

Why?

Two stages are involved.

### Stage 1 — Overload resolution

The compiler determines which overload matches the arguments.

For:

```cpp
reference.display(10);
```

It selects:

```cpp
Base::display(int)
```

as the statically resolved virtual function declaration.

### Stage 2 — Virtual dispatch

Because the selected function is virtual, the runtime selects its final overrider.

The `Derived` implementation executes.

For:

```cpp
reference.display(10.5);
```

The selected overload is:

```cpp
Base::display(double)
```

There is no derived override for this overload.

Therefore, the base implementation executes.

### Visualisation

```text
                METHOD CALL
                     |
                     ▼
              OVERLOAD RESOLUTION
                     |
                     ▼
             SELECT FUNCTION SIGNATURE
                     |
                     ▼
              IS IT VIRTUAL?
                     |
              +------+------+
              |             |
             NO            YES
              |             |
              ▼             ▼
         STATIC CALL    DYNAMIC DISPATCH
                            |
                            ▼
                     FINAL OVERRIDER
```

### Remember

**Overload resolution chooses the function signature.**

**Virtual dispatch chooses the final implementation.**

These are different operations.

---

# 💎 17. Multiple Inheritance and Virtual Dispatch

C++ supports multiple class inheritance.

Consider the diamond hierarchy:

```text
                Device
               /      \
              /        \
          Camera       Phone
              \        /
               \      /
              Smartphone
```

Now imagine both intermediate classes override the same virtual function.

```cpp
class Device {
public:
    virtual void start() {
        cout << "Device started\n";
    }

    virtual ~Device() = default;
};

class Camera : public Device {
public:
    void start() override {
        cout << "Camera started\n";
    }
};

class Phone : public Device {
public:
    void start() override {
        cout << "Phone started\n";
    }
};
```

A derived class:

```cpp
class Smartphone : public Camera, public Phone {
};
```

The class has two `Device` base subobjects and conflicting inherited final overriders for the relevant virtual function.

The hierarchy requires an explicit resolution.

One approach is:

```cpp
class Smartphone : public Camera, public Phone {
public:
    void start() override {
        cout << "Smartphone started\n";
    }
};
```

Now `Smartphone::start()` provides the final overrider for both `Device` subobjects.

### What about virtual inheritance?

Virtual inheritance addresses the shared-base-subobject problem in a diamond hierarchy.

It does not automatically resolve conflicting final overriders.

These are separate issues.

### Visualisation

```text
                 DEVICE
                /      \
               /        \
          CAMERA        PHONE
               \        /
                \      /
              SMARTPHONE
                   |
                   ▼
           SMARTPHONE::start()
```

### Important

Virtual inheritance and virtual functions are not the same concept.

| Virtual Inheritance | Virtual Function |
|---|---|
| Controls shared base-subobject inheritance | Enables dynamic dispatch |
| Addresses duplicate base subobjects in diamond structures | Supports overridden behaviour |
| Uses `virtual` in base-class inheritance declaration | Uses `virtual` in member-function declaration |

---

# 🐍 18. Python Method Resolution Order (MRO)

Now let's switch to Python.

Python supports multiple inheritance.

But suppose multiple parent classes define the same method.

Which method should Python execute?

This is where **Method Resolution Order (MRO)** becomes important.

## 18.1 What is MRO?

Method Resolution Order is the order Python follows when searching for a method or attribute through a class hierarchy.

Python uses the C3 linearisation algorithm to calculate the MRO for new-style classes.

### Example

```python
class Animal:

    def sound(self):
        print("Animal sound")


class Dog(Animal):

    def sound(self):
        print("Dog barks")


dog = Dog()

dog.sound()
```

Output:

```text
Dog barks
```

Python finds the method in `Dog` before searching its parent `Animal`.

### Visualisation

```text
       DOG
        |
        ▼
     ANIMAL
        |
        ▼
      OBJECT
```

The lookup order is:

```text
Dog → Animal → object
```

## 18.2 Inspecting MRO

Python gives us:

```python
print(Dog.mro())
```

Output:

```text
[<class '__main__.Dog'>,
 <class '__main__.Animal'>,
 <class 'object'>]
```

You can also use:

```python
print(Dog.__mro__)
```

---

# 🧬 19. Python Multiple Inheritance and C3 Linearisation

Let's make the problem more interesting.

```python
class A:
    def show(self):
        print("A")


class B(A):
    pass


class C(A):
    pass


class D(B, C):
    pass
```

Visual hierarchy:

```text
            A
           / \
          /   \
         B     C
          \   /
           \ /
            D
```

What is the MRO of `D`?

Run:

```python
print(D.mro())
```

The order is:

```text
D → B → C → A → object
```

Therefore:

```python
D().show()
```

prints:

```text
A
```

because neither `D`, `B` nor `C` defines `show()`.

Python eventually finds the method in `A`.

## 19.1 What is C3 linearisation?

C3 linearisation is the algorithm Python uses to calculate a consistent method resolution order for multiple inheritance.

It aims to preserve:

1. The child-before-parent rule.
2. The declared ordering of parent classes.
3. Consistency with the parent classes' own MROs.

The resulting MRO must respect the inheritance hierarchy.

### A simplified mathematical model

For a class:

```python
class D(B, C):
    pass
```

Its MRO is calculated using the parent order and the MROs of `B` and `C`.

Conceptually:

\[
L(D)= [D] + merge(L(B),L(C),[B,C])
\]

Where:

- \(L(D)\) is the linearisation of `D`.
- `merge` combines parent linearisation sequences while preserving valid precedence constraints.

For our diamond:

\[
L(D)=[D,B,C,A,object]
\]

This is a simplified representation of C3's merge process.

## 19.2 Why does MRO matter?

Without a consistent method resolution order, multiple inheritance could produce confusing or inconsistent method selection.

MRO gives Python a deterministic lookup sequence.

---

# 🔄 20. Python's `super()` Is More Interesting Than You Think

Many beginners believe:

```python
super()
```

always means:

> Call my direct parent.

That is not generally correct in multiple inheritance.

In Python, `super()` refers to the next class in the method resolution order relative to the current class.

### Example

```python
class A:

    def show(self):
        print("A")


class B(A):

    def show(self):
        print("B")
        super().show()


class C(A):

    def show(self):
        print("C")
        super().show()


class D(B, C):
    pass


obj = D()

obj.show()
```

Output:

```text
B
C
A
```

Why?

Because:

```text
D → B → C → A → object
```

When `B.show()` calls `super().show()`, Python continues to `C.show()`.

It does not simply jump directly to `A.show()`.

### Visualisation

```text
             D
             |
             ▼
             B
             |
          super()
             |
             ▼
             C
             |
          super()
             |
             ▼
             A
             |
          super()
             |
             ▼
           object
```

### Cooperative multiple inheritance

For multiple inheritance to work correctly with `super()`:

- Methods should follow a compatible calling convention.
- Each participating class should cooperate with the next class.
- Constructors should pass appropriate arguments.
- The method chain should reach the appropriate endpoint.

### Professional lesson

`super()` is an MRO-aware mechanism, not simply a parent-class shortcut.

---

# ☕ 21. Java Method Dispatch

Java provides runtime polymorphism through overridden instance methods.

Consider:

```java
class Animal {

    void sound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {

    @Override
    void sound() {
        System.out.println("Dog barks");
    }
}

public class Main {

    public static void main(String[] args) {

        Animal animal = new Dog();

        animal.sound();
    }
}
```

Output:

```text
Dog barks
```

The reference has static type `Animal`.

The actual object is `Dog`.

The overridden instance method executes.

## 21.1 Java method dispatch rules

Java distinguishes several kinds of members.

| Member | General Behaviour |
|---|---|
| Overridden instance method | Runtime dispatch |
| Static method | Method hiding, not runtime overriding |
| Private method | Not inherited for overriding purposes |
| Constructor | Not inherited or overridden |
| Field | Field access resolved using compile-time type |

### Important example — Static method hiding

```java
class Parent {

    static void show() {
        System.out.println("Parent");
    }
}

class Child extends Parent {

    static void show() {
        System.out.println("Child");
    }
}

public class Main {

    public static void main(String[] args) {

        Parent obj = new Child();

        obj.show();
    }
}
```

Output:

```text
Parent
```

Why?

Static methods are associated with classes rather than dynamically dispatched through the actual object in the same way as overridden instance methods.

The reference's compile-time type determines the selected static method.

### Important distinction

Java method overriding is not identical to Java static method hiding.

---

# 🟦 22. C# Virtual Method Dispatch

C# supports virtual methods and overriding.

Example:

```csharp
using System;

class Animal
{
    public virtual void Sound()
    {
        Console.WriteLine("Animal sound");
    }
}

class Dog : Animal
{
    public override void Sound()
    {
        Console.WriteLine("Dog barks");
    }
}

class Program
{
    static void Main()
    {
        Animal animal = new Dog();

        animal.Sound();
    }
}
```

Output:

```text
Dog barks
```

## 22.1 C# `virtual` and `override`

- `virtual` permits overriding.
- `override` supplies a derived implementation.
- `sealed override` prevents further overriding of that method.

### Example

```csharp
class Animal
{
    public virtual void Sound()
    {
        Console.WriteLine("Animal sound");
    }
}

class Dog : Animal
{
    public sealed override void Sound()
    {
        Console.WriteLine("Dog barks");
    }
}
```

A further derived class cannot override this sealed method.

### C# `new` keyword

C# also supports member hiding.

```csharp
class Parent
{
    public void Show()
    {
        Console.WriteLine("Parent");
    }
}

class Child : Parent
{
    public new void Show()
    {
        Console.WriteLine("Child");
    }
}
```

The `new` keyword explicitly indicates member hiding.

It is not equivalent to `override`.

---

# 🌐 23. JavaScript Prototype-Chain Method Lookup

JavaScript uses a prototype-based object model.

This is different from the conventional class model of C++ or Java.

JavaScript classes provide syntax over the language's prototype-based mechanisms.

## 23.1 Prototype lookup

Consider:

```javascript
const animal = {
    sound() {
        console.log("Animal sound");
    }
};

const dog = Object.create(animal);

dog.sound = function () {
    console.log("Dog barks");
};

dog.sound();
```

Output:

```text
Dog barks
```

The object has its own `sound()` method, so it is selected before the prototype method.

## 23.2 What if the object does not have the method?

```javascript
const animal = {
    sound() {
        console.log("Animal sound");
    }
};

const dog = Object.create(animal);

dog.sound();
```

Output:

```text
Animal sound
```

JavaScript searches:

1. The object itself.
2. Its prototype.
3. The prototype's prototype.
4. Further prototypes.
5. Until the property is found or the chain ends.

### Visualisation

```text
             DOG OBJECT
                 |
          Has sound()?
                 |
                NO
                 |
                 ▼
          ANIMAL PROTOTYPE
                 |
          Has sound()?
                 |
                YES
                 |
                 ▼
          EXECUTE sound()
```

This is prototype-chain property lookup.

### Important

JavaScript's prototype-chain lookup is not the same implementation model as C++ vtable dispatch.

Both can support polymorphic behaviour, but their language semantics differ.

---

# 🔷 24. TypeScript and Runtime Dispatch

TypeScript adds static typing and interfaces to JavaScript.

However, TypeScript's ordinary type annotations and interfaces are erased during compilation.

Consider:

```typescript
interface Animal {
    sound(): void;
}

class Dog implements Animal {

    sound(): void {
        console.log("Dog barks");
    }
}

class Cat implements Animal {

    sound(): void {
        console.log("Cat meows");
    }
}

function makeSound(animal: Animal): void {
    animal.sound();
}

makeSound(new Dog());
makeSound(new Cat());
```

The TypeScript compiler checks that the objects satisfy the declared type.

The actual method execution follows JavaScript's runtime object and method lookup behaviour.

### Important distinction

TypeScript interface checking occurs at compile time.

It does not create a runtime interface dispatch table simply because an interface was declared.

---

# 🟣 25. Kotlin Method Dispatch

Kotlin classes and methods are final by default unless declared `open` or abstract.

Example:

```kotlin
open class Animal {

    open fun sound() {
        println("Animal sound")
    }
}

class Dog : Animal() {

    override fun sound() {
        println("Dog barks")
    }
}

fun main() {

    val animal: Animal = Dog()

    animal.sound()
}
```

Output:

```text
Dog barks
```

### Important keywords

| Keyword | Meaning |
|---|---|
| `open` | Allows inheritance or overriding |
| `override` | Overrides an inherited member |
| `final` | Prevents further overriding |
| `abstract` | Declares an abstract member or class |

### Why are Kotlin members final by default?

This encourages deliberate inheritance design.

A class must explicitly permit extension.

---

# 🍎 26. Swift Dynamic Dispatch and Protocols

Swift supports several dispatch mechanisms.

These include:

- Static dispatch in appropriate contexts.
- Class method overriding.
- Protocol witness-table-based dispatch in relevant protocol existential contexts.
- Dynamic dispatch through Objective-C interoperability where applicable.
- Generic specialisation.

Example:

```swift
class Animal {

    func sound() {
        print("Animal sound")
    }
}

class Dog: Animal {

    override func sound() {
        print("Dog barks")
    }
}

let animal: Animal = Dog()

animal.sound()
```

Output:

```text
Dog barks
```

### Protocol example

```swift
protocol Drawable {
    func draw()
}

struct Circle: Drawable {

    func draw() {
        print("Drawing circle")
    }
}

struct Rectangle: Drawable {

    func draw() {
        print("Drawing rectangle")
    }
}

func render(_ shape: any Drawable) {
    shape.draw()
}
```

Swift protocol dispatch has more nuance than simply saying all protocol methods use one universal runtime table.

The actual mechanism depends on the declaration, generic constraints, existential usage and method implementation.

---

# 🟢 27. Go Interface Dispatch

Go does not use conventional class inheritance.

It uses interfaces and composition.

Example:

```go
package main

import "fmt"

type Animal interface {
    Sound()
}

type Dog struct{}

func (d Dog) Sound() {
    fmt.Println("Dog barks")
}

type Cat struct{}

func (c Cat) Sound() {
    fmt.Println("Cat meows")
}

func makeSound(a Animal) {
    a.Sound()
}

func main() {

    makeSound(Dog{})
    makeSound(Cat{})
}
```

Output:

```text
Dog barks
Cat meows
```

### What happens?

The interface value can hold a concrete value that satisfies the interface.

The method call is dispatched to the concrete implementation.

### Conceptual model

```text
              ANIMAL INTERFACE
                      |
             +--------+--------+
             |                 |
             ▼                 ▼
            DOG               CAT
             |                 |
             ▼                 ▼
          Sound()            Sound()
```

### Important

Go's interface implementation is implicit.

A type satisfies an interface by implementing the required method set.

The Go language specification defines the behaviour; do not assume a particular runtime memory layout or interface representation as a universal language guarantee.

---

# 🦀 28. Rust Trait Dispatch

Rust uses traits to define shared behaviour.

It supports:

- Static dispatch through generics.
- Dynamic dispatch through trait objects.

## 28.1 Static dispatch

```rust
trait Animal {
    fn sound(&self);
}

struct Dog;

struct Cat;

impl Animal for Dog {
    fn sound(&self) {
        println!("Dog barks");
    }
}

impl Animal for Cat {
    fn sound(&self) {
        println!("Cat meows");
    }
}

fn make_sound<T: Animal>(animal: &T) {
    animal.sound();
}

fn main() {

    let dog = Dog;
    let cat = Cat;

    make_sound(&dog);
    make_sound(&cat);
}
```

The generic function is compiled for the relevant concrete types in the usual monomorphisation model.

## 28.2 Dynamic dispatch

```rust
fn make_sound(animal: &dyn Animal) {
    animal.sound();
}
```

The `dyn Animal` trait object enables dynamic dispatch.

### Conceptual visualisation

```text
              dyn Animal
                   |
          +--------+--------+
          |                 |
          ▼                 ▼
         DOG               CAT
          |                 |
          ▼                 ▼
       sound()            sound()
```

Rust trait objects commonly use a data pointer and vtable metadata to support dynamic dispatch.

The exact representation and ABI details should not be treated as a universal stable layout guarantee.

### Important distinction

| Rust Mechanism | Dispatch |
|---|---|
| Generic trait bounds | Usually static |
| `dyn Trait` | Dynamic |

---

# 📊 29. Complete Multi-Language Dispatch Comparison

| Language | Common Dispatch Model | Important Mechanism |
|---|---|---|
| C++ | Static and dynamic | Virtual functions, templates |
| Java | Runtime instance-method dispatch | Overriding, interfaces |
| Python | Dynamic method lookup | MRO, attribute lookup |
| C# | Static and runtime | Virtual methods, interfaces |
| JavaScript | Dynamic property lookup | Prototype chain |
| TypeScript | JavaScript runtime model | Prototype lookup and static type checking |
| Kotlin | Runtime dispatch for open/overridden members | `open`, `override` |
| Swift | Multiple dispatch mechanisms | Class dispatch, protocol dispatch |
| Go | Interface dispatch | Implicit interfaces |
| Rust | Static and dynamic | Generics, trait objects |

### Important conclusion

There is no single universal implementation of polymorphism.

Different languages provide different rules, runtime mechanisms and type systems.

Understanding the language model is more important than memorising one implementation diagram.

---

# 🔍 30. Runtime Type Information in C++

C++ provides Runtime Type Information (RTTI) mechanisms.

Two important features are:

- `dynamic_cast`.
- `typeid`.

## 30.1 `dynamic_cast`

`dynamic_cast` can safely check certain conversions within polymorphic class hierarchies.

Example:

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

    if (dog) {
        dog->bark();
    }

    delete animal;
}
```

Output:

```text
Woof!
```

For a failed pointer cast, `dynamic_cast` returns `nullptr`.

For a failed reference cast, it throws `std::bad_cast`.

## 30.2 `typeid`

`typeid` can obtain type information.

Example:

```cpp
#include <iostream>
#include <typeinfo>
using namespace std;

class Animal {
public:
    virtual ~Animal() = default;
};

class Dog : public Animal {
};

int main() {

    Dog dog;

    Animal& animal = dog;

    cout << typeid(animal).name() << endl;
}
```

Because `Animal` is polymorphic, `typeid` applied to the object expression can identify the dynamic type.

The displayed type name is implementation-dependent and may be mangled.

### Important distinction

RTTI is related to runtime type information.

It is not the same thing as virtual dispatch.

---

# ⚡ 31. Performance Considerations

Dynamic dispatch is powerful, but software engineers should understand its costs.

## 31.1 Possible costs

- Indirect function calls.
- Reduced inlining opportunities in some cases.
- Additional object metadata in common implementations.
- Potential memory-layout considerations.
- More complicated optimisation in some call paths.

## 31.2 Possible benefits

- Runtime flexibility.
- Extensible architecture.
- Reduced dependency on concrete implementations.
- Interchangeable components.
- Easier testing through abstractions.

## 31.3 Devirtualisation

Modern compilers can sometimes determine the exact target of a virtual call.

They may replace an indirect virtual call with a direct call.

This is called devirtualisation.

Example:

```cpp
Dog dog;
dog.sound();
```

If the compiler can prove the exact object type and the call target, it may optimise the call without requiring a general runtime dispatch operation.

### Performance rule

Do not avoid virtual functions simply because someone says they are slow.

Measure the actual workload.

Choose architecture based on maintainability, correctness and measured performance.

---

# 🧪 32. Practical Coding Laboratories

Complete the following exercises.

## LAB 01 — Virtual vs Non-Virtual Functions

Create:

- `Animal`.
- `Dog`.
- `Cat`.

Implement one virtual and one non-virtual function.

Demonstrate their different dispatch behaviour through a base pointer.

## LAB 02 — Three-Level Inheritance

Create:

```text
Animal → Mammal → Dog
```

Override `sound()` at every level.

Identify the final overrider.

## LAB 03 — Vtable Investigation

Write a small C++ program with two derived classes.

Use compiler-generated assembly or debugger inspection to investigate how your compiler implements virtual calls.

Do not assume that every compiler uses the same layout.

## LAB 04 — Overload Resolution and Virtual Dispatch

Create two overloaded virtual functions.

Override only one overload.

Demonstrate which implementation executes for each argument type.

## LAB 05 — Name Hiding

Create a base class with multiple `display()` overloads.

Create a derived class with one `display()` overload.

Observe name hiding.

Then use:

```cpp
using Base::display;
```

## LAB 06 — Virtual Destructor

Create a resource-owning derived class.

Delete it through a base pointer.

Verify the correct destructor chain using a virtual destructor.

## LAB 07 — Multiple Inheritance

Create:

```text
Device
 /   \
A     B
 \   /
   C
```

Demonstrate duplicate base subobjects and conflicting virtual overrides.

Resolve the final overrider.

## LAB 08 — Python MRO

Create:

```python
class A:
    pass

class B(A):
    pass

class C(A):
    pass

class D(B, C):
    pass
```

Print:

```python
D.mro()
```

Explain every entry.

## LAB 09 — Python Cooperative `super()`

Implement a cooperative multiple-inheritance method chain.

Predict the output before executing it.

## LAB 10 — Java Method Dispatch

Demonstrate:

- Instance method overriding.
- Static method hiding.
- Field hiding.
- Constructor behaviour.

## LAB 11 — JavaScript Prototype Lookup

Create a prototype chain.

Place a method at different levels.

Observe which method is selected.

## LAB 12 — Rust Dispatch

Implement the same trait-based operation using:

- Generic trait bounds.
- `&dyn Trait`.

Compare the two designs.

---

# 🧠 33. Problem-Solving and Engineering Analysis

Analyse these situations.

### Problem A — Notification system

A notification pointer refers to an `EmailNotification` object.

The base class has a virtual `send()` function.

Which implementation executes?

**Answer:** The final overrider for the actual object, `EmailNotification::send()`.

### Problem B — Non-virtual function

A base-class pointer refers to a derived object.

The called function is non-virtual.

Which implementation is selected?

**Answer:** The applicable function is resolved using static lookup and binding rules.

### Problem C — Python multiple inheritance

A class inherits from `B` and `C`.

Both inherit from `A`.

Which order does Python follow?

**Answer:** The class's calculated C3 MRO.

### Problem D — C++ method hiding

A derived class declares a function with the same name as an overloaded base-class function set.

What happens?

**Answer:** The derived declaration can hide the base overload set during ordinary member name lookup.

### Problem E — Java static methods

A base reference points to a derived object.

The invoked method is static.

Does runtime overriding occur?

**Answer:** No. Static methods are hidden, not dynamically overridden.

### Problem F — Rust generic function

A generic function accepts `T: Animal`.

What dispatch model is commonly used?

**Answer:** Static dispatch through monomorphisation.

### Problem G — Rust trait object

A function accepts `&dyn Animal`.

What dispatch model is used?

**Answer:** Dynamic dispatch.

---

# 🧑‍💻 34. Internship-Style Assignment

## Assignment ID: `STAGE-IV-M23-A01`

### Title: Multi-Language Runtime Dispatch Investigation Framework

**Training Level:** L1 — Guided Developer Training.

## Scenario

A software organisation has developed a modular notification system.

The system supports several notification providers.

The engineering team wants to understand how each language selects the correct method implementation.

Your task is to build and investigate the dispatch behaviour.

## Functional requirements

1. Create a common notification abstraction.
2. Implement Email, SMS and Push notification classes.
3. Demonstrate method overriding.
4. Demonstrate dynamic dispatch.
5. Demonstrate static dispatch where relevant.
6. Investigate C++ virtual functions.
7. Inspect Python MRO.
8. Compare Java method dispatch.
9. Investigate JavaScript prototype lookup.
10. Compare Go interface dispatch.
11. Compare Rust static and dynamic dispatch.
12. Document language-specific behaviour.

## Non-functional requirements

- Correct implementation.
- Reproducible experiments.
- Clear runtime observations.
- Documented language differences.
- Testable components.
- Maintainable code.
- Accurate technical explanations.

## Required languages

| Language | Priority |
|---|---|
| C++20/23 | Mandatory |
| Python | Mandatory |
| Java | Mandatory |
| JavaScript | Comparative |
| TypeScript | Comparative |
| Go | Comparative |
| Rust | Advanced comparative |

## Expected deliverables

```text
PROJECT_REQUIREMENTS.md
DISPATCH_MODEL.md
CPP_VIRTUAL_FUNCTIONS.md
CPP_VTABLE_INVESTIGATION.md
CPP_METHOD_LOOKUP.md
PYTHON_MRO_ANALYSIS.md
JAVA_METHOD_DISPATCH.md
JAVASCRIPT_PROTOTYPE_LOOKUP.md
TYPESCRIPT_RUNTIME_ANALYSIS.md
GO_INTERFACE_DISPATCH.md
RUST_TRAIT_DISPATCH.md
TEST_PLAN.md
PERFORMANCE_OBSERVATIONS.md
LANGUAGE_COMPARISON.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are expected project artefacts, not automatically generated files.

## Submission evidence

- Source code.
- Compiler/runtime versions.
- Compilation and execution logs.
- MRO output.
- Debugger or assembly observations.
- Test results.
- Architecture diagrams.
- Language comparison.
- Code-review report.

---

# 🚀 35. Engineering Challenge

## Challenge ID: `STAGE-IV-M23-C01`

### Build a Runtime-Extensible Notification Framework

Create a system with:

```text
Notification
     |
     +---- EmailNotification
     |
     +---- SMSNotification
     |
     +---- PushNotification
     |
     +---- InAppNotification
```

### Technical requirements

1. Define a stable notification contract.
2. Implement different providers.
3. Demonstrate dynamic dispatch.
4. Store implementations in a polymorphic collection where appropriate.
5. Manage object lifetime safely.
6. Test all implementations through the common abstraction.
7. Add a new provider without rewriting the notification service.
8. Document the dispatch mechanism.

### Advanced requirement

Implement a plugin-style extension mechanism.

Investigate:

- Runtime registration.
- Dynamic library loading.
- ABI compatibility.
- Interface versioning.
- Object lifetime across module boundaries.
- Error handling.
- Security boundaries.

**Important:** A C++ virtual class interface alone does not automatically provide a stable cross-compiler plugin ABI.

Production plugin systems need deliberate ABI and binary-compatibility design.

---

# 🔧 36. Professional Engineering Workflow

Follow this process for every dispatch investigation.

| Step | Engineering Activity | Expected Output |
|---|---|---|
| 01 | Analyse requirements | Requirements document |
| 02 | Identify polymorphic contracts | Interface specification |
| 03 | Design class relationships | UML diagram |
| 04 | Select dispatch mechanism | Architecture decision |
| 05 | Implement methods | Source code |
| 06 | Compile and execute | Execution logs |
| 07 | Inspect runtime behaviour | Dispatch analysis |
| 08 | Write automated tests | Test suite |
| 09 | Debug incorrect behaviour | Debugging report |
| 10 | Review implementation | Code review |
| 11 | Document trade-offs | Technical documentation |
| 12 | Submit pull request | Reviewable contribution |

### Git workflow

```bash
git switch -c feature/stage-iv-module-23-dispatch
```

After implementation:

```bash
git status

git add .

git commit -m "feat(oop): implement dispatch investigation"
```

Push your branch:

```bash
git push -u origin feature/stage-iv-module-23-dispatch
```

Create a pull request with:

- Problem description.
- Implementation summary.
- Tests.
- Dispatch observations.
- Architecture decisions.

---

# 🧪 37. Testing and Quality Assurance

| Test ID | Test | Expected Result |
|---|---|---|
| T01 | Call non-virtual method through base pointer | Static binding |
| T02 | Call virtual method through base pointer | Dynamic dispatch |
| T03 | Override method in derived class | Derived implementation selected |
| T04 | Do not override inherited virtual method | Inherited implementation selected |
| T05 | Override at multiple inheritance levels | Correct final overrider |
| T06 | Use `override` with mismatched signature | Compilation failure |
| T07 | Use `final` method | Further override rejected |
| T08 | Delete derived object through virtual base destructor | Correct destruction |
| T09 | Hide base overload set | Expected lookup behaviour |
| T10 | Restore base overloads using `using` | Base overloads participate |
| T11 | Python MRO inspection | Correct linearisation |
| T12 | Python cooperative `super()` | Expected MRO sequence |
| T13 | Java static method hiding | Compile-time class-based selection |
| T14 | JavaScript prototype lookup | Correct property found |
| T15 | Rust generic trait call | Static dispatch |
| T16 | Rust trait-object call | Dynamic dispatch |
| T17 | Add notification provider | Existing service remains usable |

## C++ compiler checks

```bash
g++ -std=c++20 -Wall -Wextra -Wpedantic main.cpp -o app
```

## Sanitizer checks

```bash
g++ -std=c++20 -g \
-fsanitize=address,undefined \
-fno-omit-frame-pointer \
main.cpp -o app
```

## Python checks

```bash
python -m pytest
```

## Java checks

```bash
javac Main.java
java Main
```

## Go checks

```bash
go test ./...
```

## Rust checks

```bash
cargo test
```

---

# 🏭 38. Industry Applications

| Industry | Dispatch Application |
|---|---|
| Operating systems | Driver and subsystem interfaces |
| Android development | Framework callbacks and interface implementations |
| Game engines | Entity behaviour and virtual component interfaces |
| Backend systems | Payment and notification providers |
| AI platforms | Model execution abstractions |
| Database systems | Driver and storage implementations |
| Networking | Transport protocol implementations |
| Compilers | Runtime type systems and method lookup |
| Plugin systems | Runtime extension mechanisms |
| Embedded systems | Hardware abstraction |
| Cloud platforms | Provider-independent interfaces |
| Developer tools | Plugin and extension APIs |

### Systems engineering connection

Virtual dispatch is especially relevant when designing reusable components that must work with different implementations.

However, systems engineering requires attention to:

- Object layout.
- Binary compatibility.
- Memory ownership.
- Runtime overhead.
- Calling conventions.
- ABI stability.
- Cross-module destruction.
- Thread safety.

A working virtual function is only one part of a production-ready extension architecture.

---

# ⚠️ 39. Common Mistakes and Misconceptions

| Misconception | Correct Understanding |
|---|---|
| Every C++ member function is virtual | Member functions are non-virtual unless declared virtual or inheriting virtual behaviour through overriding |
| A base pointer always calls the derived method | Dynamic dispatch requires an applicable virtual function |
| Static type and dynamic type are identical | They can differ |
| Vtables are required by the C++ standard | They are a common implementation technique |
| Every C++ object has a vptr | This is not a universal language guarantee |
| Virtual inheritance and virtual functions are identical | They solve different problems |
| `override` creates virtual behaviour | It verifies an intended override |
| Name hiding means overriding | They are different mechanisms |
| Overload resolution and virtual dispatch are identical | Overload resolution selects a signature; virtual dispatch selects the final overrider |
| Java static methods are overridden | They are hidden |
| Python `super()` always calls the direct parent | It follows the MRO |
| TypeScript interfaces create runtime dispatch tables | Ordinary TypeScript interfaces are erased |
| Go uses conventional class inheritance | Go uses composition and interfaces |
| Rust generics always use dynamic dispatch | Generic trait-bound calls commonly use static dispatch |
| Virtual calls are always slow | Optimisation and devirtualisation can change the cost |
| Virtual destructors are unnecessary | They are generally required for polymorphic deletion through a base pointer |

---

# 📐 40. Mathematical and Logical Foundations

Let's model method resolution in a simplified way.

## 40.1 Class hierarchy

Consider:

\[
Animal \rightarrow Mammal \rightarrow Dog
\]

Each class may provide an implementation of:

\[
sound()
\]

## 40.2 Method lookup

A language defines rules for searching and selecting a method.

We can represent a simplified lookup process as:

\[
Lookup(C,m)
\]

Where:

- \(C\) is a class or object context.
- \(m\) is a method name.

The result is the applicable method declaration according to the language's lookup rules.

## 40.3 Dynamic dispatch

For a virtual method:

\[
Dispatch(O,m)
\]

Where:

- \(O\) is the actual runtime object.
- \(m\) is the selected virtual method.

The result is the final overrider associated with that object.

## 40.4 Overload resolution

For a call:

\[
f(a,b)
\]

The compiler considers the available overloads and selects a best viable candidate under the language's overload-resolution rules.

Only after the applicable virtual function is identified does runtime virtual dispatch select its final overrider.

### Combined model

```text
CALL EXPRESSION
      |
      ▼
NAME LOOKUP
      |
      ▼
OVERLOAD RESOLUTION
      |
      ▼
SELECT FUNCTION DECLARATION
      |
      ▼
VIRTUAL FUNCTION?
      |
  +---+---+
  |       |
 NO      YES
  |       |
  ▼       ▼
STATIC   RUNTIME
CALL     DISPATCH
          |
          ▼
     FINAL OVERRIDER
```

This is a simplified teaching model.

Actual language rules include additional details such as access control, conversions, qualification, templates and overload ranking.

---

# 📝 41. Technical Assessment

## Part A — Conceptual Questions

1. Define a virtual function.
2. What is dynamic dispatch?
3. Differentiate static and dynamic dispatch.
4. Explain static type and dynamic type.
5. What is a vtable?
6. What is a vptr?
7. Are vtables mandatory in C++?
8. What is a final overrider?
9. What is method hiding?
10. Differentiate method hiding and overriding.
11. What is overload resolution?
12. Explain the `override` specifier.
13. Explain the `final` specifier.
14. What is a pure virtual function?
15. Why are virtual destructors important?
16. Explain Python MRO.
17. What is C3 linearisation?
18. How does Python `super()` work?
19. Differentiate Java static method hiding and instance-method overriding.
20. Explain JavaScript prototype-chain lookup.
21. Explain Go interface dispatch.
22. Differentiate Rust static and dynamic dispatch.
23. What is devirtualisation?
24. Explain the performance trade-offs of dynamic dispatch.

## Part B — Programming Questions

1. Implement a virtual `sound()` method.
2. Demonstrate non-virtual method binding.
3. Create a three-level inheritance hierarchy.
4. Identify the final overrider.
5. Demonstrate `override`.
6. Demonstrate `final`.
7. Implement a pure virtual interface.
8. Demonstrate virtual destruction.
9. Demonstrate name hiding.
10. Restore base overloads using `using`.
11. Inspect Python MRO.
12. Implement cooperative `super()`.
13. Demonstrate Java method overriding.
14. Demonstrate Java static method hiding.
15. Demonstrate JavaScript prototype lookup.
16. Implement Go interface dispatch.
17. Compare Rust generic and trait-object dispatch.

## Part C — Engineering Questions

1. When should dynamic dispatch be used?
2. Why should virtual destructors be considered in polymorphic base classes?
3. How can method hiding introduce bugs?
4. How does Python MRO resolve multiple inheritance?
5. Why is `super()` not simply a direct-parent call?
6. How can devirtualisation improve performance?
7. What are the risks of exposing C++ virtual interfaces across binary boundaries?
8. How should a plugin architecture manage object lifetime?
9. Why should runtime dispatch be tested through common contracts?
10. When is static dispatch preferable?

---

# 💼 42. Professional Assessment

| Assessment ID | Professional Skill |
|---|---|
| P01 | Runtime behaviour analysis |
| P02 | Polymorphic API design |
| P03 | Method-resolution debugging |
| P04 | Multi-language comparison |
| P05 | Memory-safe polymorphic design |
| P06 | Automated testing |
| P07 | Compiler and debugger investigation |
| P08 | Performance analysis |
| P09 | Code review |
| P10 | Technical documentation |

### Suggested evaluation weights

| Component | Weight |
|---|---:|
| Virtual function fundamentals | 10% |
| Dynamic dispatch and method resolution | 15% |
| C++ internal implementation analysis | 15% |
| Multi-language dispatch comparison | 15% |
| Practical implementation | 15% |
| Testing and debugging | 10% |
| Architecture and performance analysis | 10% |
| Documentation and delivery | 10% |
| **Total** | **100%** |

---

# 📈 43. Mastery and Progress Tracker

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Virtual functions | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Static dispatch | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Dynamic dispatch | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Static and dynamic types | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Vtables and vptrs | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Final overriders | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Name hiding and lookup | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Overload resolution | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Virtual destructors | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| RTTI and `dynamic_cast` | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Python MRO | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| C3 linearisation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Java dispatch | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| JavaScript prototype lookup | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Go interface dispatch | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Rust trait dispatch | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Runtime debugging | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery levels

- **L0 — Not Started:** Concepts not studied.
- **L1 — Concepts Understood:** Can explain dispatch mechanisms.
- **L2 — Implementation Completed:** Can implement guided examples.
- **L3 — Standard Problems Solved:** Can solve ordinary dispatch problems independently.
- **L4 — Unfamiliar Problems Solved:** Can investigate unfamiliar method-resolution behaviour.
- **L5 — Advanced Mastery Demonstrated:** Can design and debug production-oriented polymorphic systems.

---

# ✅ 44. Module Completion Criteria

Mark Module 23 as practically complete when you can:

- [ ] Explain virtual functions.
- [ ] Differentiate static and dynamic dispatch.
- [ ] Explain static and dynamic types.
- [ ] Implement virtual functions in C++.
- [ ] Explain vtables and vptrs as common implementation techniques.
- [ ] Identify final overriders.
- [ ] Use `override` and `final` correctly.
- [ ] Implement pure virtual functions.
- [ ] Explain virtual destructors.
- [ ] Understand name hiding.
- [ ] Differentiate hiding and overriding.
- [ ] Explain overload resolution versus virtual dispatch.
- [ ] Understand multiple inheritance dispatch conflicts.
- [ ] Inspect Python MRO.
- [ ] Explain C3 linearisation.
- [ ] Understand cooperative `super()`.
- [ ] Explain Java instance-method dispatch.
- [ ] Differentiate Java method hiding and overriding.
- [ ] Understand JavaScript prototype lookup.
- [ ] Explain Go interface dispatch.
- [ ] Compare Rust static and dynamic dispatch.
- [ ] Investigate compiler output or debugger behaviour.
- [ ] Complete the internship assignment.
- [ ] Submit implementation and testing evidence.

---

# 🔗 45. Knowledge Connections — Module 24 Preview

We now understand how a language selects method implementations.

But a bigger software-design question remains:

**How should we design the common contract that different implementations must follow?**

Should we use an abstract class?

Should we use an interface?

Should we expose implementation details?

How do we design APIs that remain stable when implementations change?

These are the central questions of Module 24.

## Module 24 — Abstraction, Abstract Classes and Interface-Based Design

We will explore:

- Abstraction.
- Abstract classes.
- Interfaces.
- Behavioural contracts.
- Programming to interfaces.
- Implementation hiding.
- Dependency inversion.
- Interface segregation.
- Stable API design.
- Multi-language abstraction models.

### Stage IV progression

```text
MODULE 19
INHERITANCE
     |
     ▼
MODULE 20
MULTIPLE INHERITANCE,
INTERFACES AND MIXINS
     |
     ▼
MODULE 21
COMPOSITION, AGGREGATION
AND ASSOCIATION
     |
     ▼
MODULE 22
COMPILE-TIME AND
RUNTIME POLYMORPHISM
     |
     ▼
MODULE 23
VIRTUAL FUNCTIONS,
DYNAMIC DISPATCH AND
METHOD RESOLUTION
     |
     ▼
MODULE 24
ABSTRACTION, ABSTRACT CLASSES
AND INTERFACE-BASED DESIGN
     |
     ▼
STAGE IV COMPLETION
```

---

# 🎓 46. Final Mental Model

Let's compress the entire module into one picture.

```text
                    METHOD CALL
                         |
                         ▼
                   METHOD LOOKUP
                         |
                         ▼
                  OVERLOAD RESOLUTION
                         |
                         ▼
                 SELECT METHOD DECLARATION
                         |
                +--------+--------+
                |                 |
                ▼                 ▼
          NON-VIRTUAL           VIRTUAL
                |                 |
                ▼                 ▼
          STATIC BINDING    DYNAMIC DISPATCH
                                  |
                    +-------------+-------------+
                    |             |             |
                    ▼             ▼             ▼
                 VTABLE          MRO        PROTOTYPE
                (C++ model)    (Python)     (JavaScript)
                    |             |             |
                    +-------------+-------------+
                                  |
                                  ▼
                       METHOD IMPLEMENTATION
                                  |
                                  ▼
                         PROGRAM BEHAVIOUR
```

Remember these ten principles:

1. **Virtual functions enable runtime dispatch in C++.** ⚙️
2. **Static type and dynamic type can be different.** 🧠
3. **Dynamic dispatch selects the appropriate overriding implementation.** 🚀
4. **Vtables and vptrs are common implementation techniques, not mandatory C++ language structures.** 🔬
5. **A final overrider is the implementation selected for a virtual function in the most-derived object.** 🎯
6. **Name hiding is different from method overriding.** ⚠️
7. **Overload resolution selects a function signature before virtual dispatch selects its final overrider.** 🧩
8. **Python uses MRO and C3 linearisation to resolve multiple-inheritance lookup.** 🐍
9. **Different languages implement dispatch through different mechanisms.** 🌍
10. **Understanding runtime behaviour is essential for debugging and production software design.** 🛠️

> **Polymorphism tells us that different objects can behave differently through a common operation; method resolution explains how the programming language finds the implementation that actually runs.** 🚀

---

# 📊 47. Module Status

| Component | Status |
|---|---|
| Module architecture | Defined |
| Virtual functions | Documented |
| Static and dynamic dispatch | Documented |
| Static and dynamic types | Documented |
| Vtables and vptrs | Documented |
| Final overriders | Documented |
| `override` and `final` | Documented |
| Pure virtual functions | Documented |
| Virtual destructors | Documented |
| C++ name lookup and hiding | Documented |
| Overload resolution | Documented |
| Multiple inheritance dispatch | Documented |
| Python MRO | Documented |
| C3 linearisation | Documented |
| Java method dispatch | Documented |
| C# method dispatch | Documented |
| JavaScript prototype lookup | Documented |
| TypeScript runtime model | Documented |
| Kotlin dispatch | Documented |
| Swift dispatch | Documented |
| Go interface dispatch | Documented |
| Rust trait dispatch | Documented |
| RTTI and `dynamic_cast` | Documented |
| Performance considerations | Documented |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Engineering challenge | Defined |
| Assessment framework | Defined |
| Practical implementation | Pending |
| Assessment completion | Pending |
| Mastery evidence | Pending |

**Module 23 documentation: COMPLETE.** 📘

**Practical engineering mastery: PENDING.** 🛠️

**Next module: Module 24 — Abstraction, Abstract Classes and Interface-Based Design.** 🚀
