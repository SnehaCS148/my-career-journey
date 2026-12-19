# 😂 Chapter 09 — Methods, Parameters, Return Values & Recursion

### ☕ Java Programming Internship — Day 09

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Training Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Learn to write reusable, modular and organized Java programs.

---

# 🎬 1. Welcome to Your New Internship Task!

Imagine tum ek software company mein internship kar rahe ho.

Your senior developer gives you a task:

> "Build a calculator that can perform addition, subtraction, multiplication and division."

You open your laptop.

You write:

```java
public class Main {

    public static void main(String[] args) {

        int a = 10;
        int b = 20;

        System.out.println(a + b);

        int x = 50;
        int y = 30;

        System.out.println(x + y);

        int p = 100;
        int q = 200;

        System.out.println(p + q);

    }

}
```

Everything works.

But now your senior asks:

**Senior:** What if we need addition at 100 different places?

**You:** Sir, 100 baar code likh dunga! 😎

**Senior:** And if we need to change the addition logic?

**You:** Sir, 100 places par change karna padega. 😭

**Senior:** Exactly. That's why we use methods.

**You:** Matlab ek baar code likho aur baar-baar use karo?

**Senior:** Congratulations! You understood the concept. 😂

---

# 🎯 2. Learning Objectives

By the end of this chapter, you will understand:

1. What methods are.
2. Why methods are important.
3. Method declaration and definition.
4. Method calling.
5. Method parameters and arguments.
6. Return types and return values.
7. Void methods.
8. Types of methods.
9. Static and instance methods.
10. Method overloading.
11. Method signature.
12. Variable scope.
13. Pass-by-value in Java.
14. Recursion.
15. Base cases and recursive cases.
16. Stack behavior during recursion.
17. Common method-related errors.
18. Practical Calculator and Student Management projects.

---

# 🧸 3. What Is a Method?

Let's understand with a simple example.

Imagine your school has a worker whose job is to ring the school bell. 🔔

Whenever the school needs the bell:

- Someone calls the worker.
- The worker rings the bell.
- The task is completed.

Now imagine the worker is named `ringBell()`.

Instead of explaining how to ring the bell every time, you simply call:

```java
ringBell();
```

The worker performs the task.

Methods work similarly.

### Definition

A method is a named block of code that performs a particular task and can be executed whenever it is called.

Simple language:

**Code ka ek reusable block = Method.**

### Why Do We Need Methods?

Without methods:

```java
public class Main {

    public static void main(String[] args) {

        int a = 10;
        int b = 20;

        System.out.println(a + b);

        int x = 50;
        int y = 30;

        System.out.println(x + y);

    }

}
```

With methods:

```java
public class Main {

    static void add(int a, int b) {

        System.out.println(a + b);

    }

    public static void main(String[] args) {

        add(10, 20);

        add(50, 30);

    }

}
```

Output:

```text
30
80
```

Notice!

We wrote the addition logic only once.

But we used it multiple times.

That's code reusability. ✨

### Benefits of Methods

| Benefit | Explanation |
|---|---|
| Code Reusability | Use the same logic multiple times |
| Modularity | Divide large programs into smaller parts |
| Readability | Make code easier to understand |
| Maintainability | Update logic in one place |
| Testing | Test individual methods independently |
| Debugging | Locate errors more easily |

### Real-World Applications

Methods are used in:

- Android applications.
- Banking systems.
- E-commerce applications.
- Backend APIs.
- Operating-system utilities.
- Database applications.
- Game development.

---

# 🧩 4. Anatomy of a Java Method

Before writing methods, understand their structure.

### General Syntax

```java
accessModifier static returnType methodName(parameters) {

    // Method body

    return value;

}
```

Let's understand every component.

| Component | Meaning |
|---|---|
| Access Modifier | Controls accessibility |
| `static` | Makes the method belong to the class |
| Return Type | Specifies the type of returned value |
| Method Name | Name used to identify the method |
| Parameters | Inputs accepted by the method |
| Method Body | Instructions executed by the method |
| return | Sends a result back to the caller |

Not every method must contain `static` or an explicit `return` statement. For example, a `void` method does not return a value.

### Example

```java
public class Main {

    static int add(int a, int b) {

        int result = a + b;

        return result;

    }

    public static void main(String[] args) {

        int answer = add(10, 20);

        System.out.println(answer);

    }

}
```

Output:

```text
30
```

Let's break it down:

```java
static int add(int a, int b)
```

- `static` → Method belongs to the class.
- `int` → Method returns an integer.
- `add` → Method name.
- `int a, int b` → Parameters.

```java
return result;
```

Sends the calculated result back to the caller.

---

# 🏗️ 5. Method Declaration, Definition and Calling

These three terms are important.

Let's understand them separately.

## 5.1 Method Declaration

A method declaration introduces the method's name, return type and parameters.

In Java, a method declaration normally appears together with its body as a method definition.

Java does not use separate method prototypes in the same way C does.

## 5.2 Method Definition

The method definition contains the actual implementation.

Example:

```java
static void greet() {

    System.out.println("Hello Developer!");

}
```

Here, the method is defined with its implementation.

## 5.3 Method Calling

A method call requests the execution of a method.

Example:

```java
greet();
```

### Complete Program

```java
public class Main {

    static void greet() {

        System.out.println("Hello Developer!");

    }

    public static void main(String[] args) {

        greet();

    }

}
```

Output:

```text
Hello Developer!
```

### Execution Flow

```text
             START
               |
               ▼
          main() starts
               |
               ▼
          greet() called
               |
               ▼
          greet() executes
               |
               ▼
          Prints message
               |
               ▼
          greet() ends
               |
               ▼
          main() continues
               |
               ▼
              END
```

### Important Concept

When a method is called:

1. Control transfers to that method.
2. The method executes.
3. It may return a value.
4. Control returns to the calling location.

This is called method invocation.

---

# 📥 6. Parameters and Arguments

Now imagine your friend asks:

"Please calculate 10 + 20."

You need two numbers to perform addition.

These numbers are inputs.

Methods can accept inputs through parameters.

### Definition: Parameter

A parameter is a variable declared in a method's parameter list that receives a value when the method is called.

### Definition: Argument

An argument is the actual value or expression supplied during a method call.

### Example

```java
public class Main {

    static void add(int a, int b) {

        System.out.println(a + b);

    }

    public static void main(String[] args) {

        add(10, 20);

    }

}
```

Here:

```java
int a, int b
```

are parameters.

And:

```java
10, 20
```

are arguments.

### Visual Explanation

```text
          METHOD CALL

           add(10, 20)
                |
                |
                ▼
        ┌───────────────┐
        │   add(a, b)   │
        ├───────────────┤
        │ a = 10        │
        │ b = 20        │
        └───────────────┘
                |
                ▼
           a + b = 30
                |
                ▼
             OUTPUT
                30
```

### Example 2 — Personalized Greeting

```java
public class Main {

    static void greet(String name) {

        System.out.println("Hello " + name + "!");

    }

    public static void main(String[] args) {

        greet("Aman");

        greet("Rahul");

        greet("Sneha");

    }

}
```

Output:

```text
Hello Aman!
Hello Rahul!
Hello Sneha!
```

### Example 3 — Multiple Parameters

```java
public class Main {

    static void studentDetails(String name, int age, int marks) {

        System.out.println("Name: " + name);

        System.out.println("Age: " + age);

        System.out.println("Marks: " + marks);

    }

    public static void main(String[] args) {

        studentDetails("Aman", 20, 85);

    }

}
```

Output:

```text
Name: Aman
Age: 20
Marks: 85
```

### Important Rule

The number, order and compatible types of arguments must match the method's parameter list, unless features such as varargs are used.

Example:

```java
static void add(int a, int b)
```

Correct call:

```java
add(10, 20);
```

Incorrect call:

```java
add(10);
```

Why?

The method expects two arguments, but only one was supplied.

---

# 🎁 7. Return Type and Return Statement

Now imagine your calculator receives:

```text
10 + 20
```

It calculates:

```text
30
```

But instead of printing 30 directly, it sends the result back to the main program.

This is called returning a value.

### Definition: Return Type

The return type specifies the type of value a method sends back to its caller.

### Definition: Return Statement

The `return` statement terminates the current method and optionally sends a value back to the caller.

### Example

```java
public class Main {

    static int add(int a, int b) {

        int result = a + b;

        return result;

    }

    public static void main(String[] args) {

        int answer = add(10, 20);

        System.out.println("Result: " + answer);

    }

}
```

Output:

```text
Result: 30
```

### Understand the Execution

First:

```java
int answer = add(10, 20);
```

Java calls the method.

Inside the method:

```java
int result = a + b;
```

Calculates 30.

Then:

```java
return result;
```

Sends 30 back.

Finally:

```java
int answer = 30;
```

The returned value is stored in `answer`.

### More Examples

#### Method Returning int

```java
static int square(int number) {

    return number * number;

}
```

#### Method Returning double

```java
static double calculateArea(double radius) {

    return 3.14159 * radius * radius;

}
```

#### Method Returning String

```java
static String getName() {

    return "Java Developer";

}
```

#### Method Returning boolean

```java
static boolean isAdult(int age) {

    return age >= 18;

}
```

### Complete Program

```java
public class Main {

    static boolean isAdult(int age) {

        return age >= 18;

    }

    public static void main(String[] args) {

        boolean result = isAdult(20);

        System.out.println(result);

    }

}
```

Output:

```text
true
```

### Important Rule

If a method declares a return type other than `void`, every possible execution path must return a compatible value.

Incorrect:

```java
static int getNumber() {

    System.out.println("Hello");

}
```

Why?

The method promises to return an integer but does not return one.

Correct:

```java
static int getNumber() {

    return 10;

}
```

---

# 🚫 8. void Methods — Methods That Return Nothing

Imagine you ask a robot:

"Please switch on the light."

The robot switches on the light.

You don't need it to return a mathematical value.

This is the idea behind a `void` method.

### Definition

A void method performs an operation but does not return a value to its caller.

### Syntax

```java
static void methodName() {

    // Statements

}
```

### Example

```java
public class Main {

    static void greet() {

        System.out.println("Welcome to Java!");

    }

    public static void main(String[] args) {

        greet();

    }

}
```

Output:

```text
Welcome to Java!
```

### Difference Between void and Non-Void Methods

| void Method | Non-Void Method |
|---|---|
| Does not return a value | Returns a value |
| Uses `void` | Uses a data type |
| May perform an action | May calculate and return a result |
| Cannot be used as a value-producing expression | Can be used in assignments and expressions |

### Example Comparison

Void:

```java
static void add(int a, int b) {

    System.out.println(a + b);

}
```

Non-void:

```java
static int add(int a, int b) {

    return a + b;

}
```

Both perform addition, but they behave differently.

### Can void Methods Use return?

Yes!

A void method can use:

```java
return;
```

This exits the method early.

Example:

```java
static void checkAge(int age) {

    if (age < 0) {

        System.out.println("Invalid Age");

        return;

    }

    System.out.println("Age: " + age);

}
```

The `return;` statement exits the method without returning a value.

---

# 🧩 9. Types of Methods in Java

Methods can be classified in different ways.

For beginners, one useful classification is based on whether a method accepts parameters and returns a value.

## Type 1 — No Parameters, No Return Value

```java
static void greet() {

    System.out.println("Hello!");

}
```

Call:

```java
greet();
```

## Type 2 — Parameters, No Return Value

```java
static void greet(String name) {

    System.out.println("Hello " + name);

}
```

Call:

```java
greet("Aman");
```

## Type 3 — No Parameters, Return Value

```java
static int getNumber() {

    return 100;

}
```

Call:

```java
int number = getNumber();
```

## Type 4 — Parameters and Return Value

```java
static int add(int a, int b) {

    return a + b;

}
```

Call:

```java
int result = add(10, 20);
```

### Summary Table

| Type | Parameters | Return Value |
|---|---|---|
| Type 1 | No | No |
| Type 2 | Yes | No |
| Type 3 | No | Yes |
| Type 4 | Yes | Yes |

These four categories are commonly used for learning and examination purposes.

---

# ⚡ 10. static vs Instance Methods

Now let's learn an important Java concept.

You have already seen:

```java
public static void main(String[] args)
```

Why is `static` written there?

Let's understand.

## 10.1 Static Method

A static method belongs to the class itself rather than to a particular object.

You can call it using the class name without creating an object.

Example:

```java
public class Calculator {

    static int add(int a, int b) {

        return a + b;

    }

}
```

Calling it:

```java
public class Main {

    public static void main(String[] args) {

        int result = Calculator.add(10, 20);

        System.out.println(result);

    }

}
```

Output:

```text
30
```

No Calculator object is required.

## 10.2 Instance Method

An instance method belongs to an object.

You normally need to create an object before calling it.

Example:

```java
class Student {

    void study() {

        System.out.println("Student is studying.");

    }

}

public class Main {

    public static void main(String[] args) {

        Student s1 = new Student();

        s1.study();

    }

}
```

Output:

```text
Student is studying.
```

### Difference

| Static Method | Instance Method |
|---|---|
| Belongs to class | Belongs to object |
| Called using class name | Called using object reference |
| Does not require object creation | Normally requires an object |
| Cannot directly access instance members without an object reference | Can directly access instance members |
| Has no `this` reference | Has access to `this` |

### Important Engineering Concept

A static method cannot directly access an instance variable because the instance variable belongs to a particular object.

Example:

```java
class Student {

    int age = 20;

    static void display() {

        // System.out.println(age); // Compilation error

    }

}
```

Correct:

```java
class Student {

    int age = 20;

    static void display(Student student) {

        System.out.println(student.age);

    }

}
```

Or use an instance method.

---

# 🔁 11. Method Overloading — Same Name, Different Inputs

Imagine your calculator has an addition function.

Sometimes you want to add:

- Two integers.
- Three integers.
- Two decimal numbers.

Should you create completely different names?

Not necessarily.

Java supports method overloading.

### Definition

Method overloading is a feature in Java that allows multiple methods in the same class to have the same name but different parameter lists.

### Example 1 — Different Number of Parameters

```java
public class Main {

    static int add(int a, int b) {

        return a + b;

    }

    static int add(int a, int b, int c) {

        return a + b + c;

    }

    public static void main(String[] args) {

        System.out.println(add(10, 20));

        System.out.println(add(10, 20, 30));

    }

}
```

Output:

```text
30
60
```

Java selects the correct method based on the arguments.

### Example 2 — Different Parameter Types

```java
public class Main {

    static int add(int a, int b) {

        return a + b;

    }

    static double add(double a, double b) {

        return a + b;

    }

    public static void main(String[] args) {

        System.out.println(add(10, 20));

        System.out.println(add(10.5, 20.5));

    }

}
```

Output:

```text
30
31.0
```

### Example 3 — Different Parameter Order

```java
public class Main {

    static void display(int number, String name) {

        System.out.println(number + " " + name);

    }

    static void display(String name, int number) {

        System.out.println(name + " " + number);

    }

    public static void main(String[] args) {

        display(10, "Aman");

        display("Rahul", 20);

    }

}
```

Output:

```text
10 Aman
Rahul 20
```

### ⚠️ Important Rule

Changing only the return type does not create a valid overloaded method.

Incorrect:

```java
static int calculate(int a) {

    return a;

}

static double calculate(int a) {

    return a;

}
```

This causes a compilation error because the parameter lists are identical.

### Method Overloading Can Differ By

- Number of parameters.
- Parameter data types.
- Order of parameter types.

It cannot be achieved by changing only:

- Return type.
- Parameter names.
- Access modifier.
- Static modifier.

### Real-World Use

Overloading makes APIs easier to use.

For example, Java's `println()` method supports different data types.

You can write:

```java
System.out.println(100);

System.out.println("Hello");

System.out.println(10.5);

System.out.println(true);
```

The compiler selects an appropriate overloaded method.

---

# 🧠 12. Method Signature

This concept is frequently asked in Java interviews.

### Definition

A method signature consists of the method name and its parameter types, including their order.

Example:

```java
static int add(int a, int b)
```

Its method signature is conceptually:

```text
add(int, int)
```

The return type and access modifiers are not part of the method signature.

### Example

```java
static void display(int number) {

}

static void display(String name) {

}
```

Signatures:

```text
display(int)
display(String)
```

These are different signatures.

Therefore, overloading is possible.

---

# 🧰 13. Variable Scope — Where Can a Variable Be Used?

Imagine your school has different classrooms.

A student inside Classroom A cannot automatically access everything inside Classroom B.

Variables also have boundaries.

These boundaries are called scope.

### Definition

Variable scope refers to the region of a program where a variable can be accessed.

Java has several kinds of variables.

## 13.1 Local Variables

Variables declared inside a method, constructor or block are local variables.

Example:

```java
public class Main {

    static void display() {

        int age = 20;

        System.out.println(age);

    }

    public static void main(String[] args) {

        display();

    }

}
```

Here, `age` is a local variable.

It cannot be directly accessed outside the method.

## 13.2 Instance Variables

Instance variables are declared inside a class but outside methods, constructors and blocks.

They belong to individual objects.

Example:

```java
class Student {

    int age = 20;

    void display() {

        System.out.println(age);

    }

}
```

Each Student object can have its own age.

## 13.3 Static Variables

Static variables belong to the class and are shared by its instances.

Example:

```java
class Student {

    static String college = "ABC University";

}
```

Access:

```java
System.out.println(Student.college);
```

### Comparison

| Variable | Declared Where? | Belongs To |
|---|---|---|
| Local | Inside method/block | That scope |
| Instance | Class, outside methods | Individual object |
| Static | Class with static modifier | Class |

### Important Rule

Local variables do not receive automatic default values.

They must be assigned before use.

Fields (instance and static variables) receive default values when not explicitly initialized.

---

# 📦 14. Method Calling and the Call Stack

Now we are entering an important engineering concept.

Imagine:

`main()` calls `methodA()`.

Then `methodA()` calls `methodB()`.

Java must remember where to return after each method finishes.

It uses a runtime structure called the call stack.

### Example

```java
public class Main {

    static void methodB() {

        System.out.println("Inside B");

    }

    static void methodA() {

        System.out.println("Inside A");

        methodB();

        System.out.println("Back to A");

    }

    public static void main(String[] args) {

        System.out.println("Inside Main");

        methodA();

        System.out.println("Back to Main");

    }

}
```

Output:

```text
Inside Main
Inside A
Inside B
Back to A
Back to Main
```

### Understand the Execution

1. `main()` starts.
2. `main()` calls `methodA()`.
3. `methodA()` starts.
4. `methodA()` calls `methodB()`.
5. `methodB()` starts.
6. `methodB()` completes.
7. Execution returns to `methodA()`.
8. `methodA()` completes.
9. Execution returns to `main()`.

### Call Stack Visualization

```text
       TOP
    ┌───────────┐
    │ methodB() │
    ├───────────┤
    │ methodA() │
    ├───────────┤
    │ main()    │
    └───────────┘
       BOTTOM
```

This is a conceptual snapshot while `methodB()` is executing.

When `methodB()` finishes, its stack frame is removed.

Then execution continues in `methodA()`.

### What Is a Stack Frame?

A stack frame is a runtime structure associated with a method invocation.

It stores information needed for that invocation, such as local variables, intermediate computations and return information.

Exact implementation details depend on the JVM.

### Why Is This Important?

Understanding the call stack helps when debugging:

- Recursive methods.
- Stack traces.
- Method execution errors.
- Stack overflow errors.

---

# 📤 15. Pass-by-Value in Java

This is one of the most misunderstood Java concepts.

Remember:

**Java is always pass-by-value.**

Even when objects are passed to methods, Java passes a copy of the reference value.

Let's understand.

## 15.1 Passing Primitive Values

```java
public class Main {

    static void change(int number) {

        number = 100;

    }

    public static void main(String[] args) {

        int value = 10;

        change(value);

        System.out.println(value);

    }

}
```

Output:

```text
10
```

Why?

Because the method receives a copy of the primitive value.

Changing the copied variable does not change the original variable.

## 15.2 Passing Object References

```java
class Student {

    int marks;

}

public class Main {

    static void update(Student s) {

        s.marks = 100;

    }

    public static void main(String[] args) {

        Student student = new Student();

        student.marks = 50;

        update(student);

        System.out.println(student.marks);

    }

}
```

Output:

```text
100
```

Why?

The method receives a copy of the reference value.

Both the original reference and copied reference initially refer to the same object.

The method modifies that shared object's field.

## 15.3 Reassigning the Copied Reference

```java
class Student {

    int marks;

}

public class Main {

    static void change(Student s) {

        s = new Student();

        s.marks = 100;

    }

    public static void main(String[] args) {

        Student student = new Student();

        student.marks = 50;

        change(student);

        System.out.println(student.marks);

    }

}
```

Output:

```text
50
```

Why?

Because reassigning the copied reference does not change the caller's original reference.

### Remember This!

- Java passes primitive values by value.
- Java passes object reference values by value.
- A method can modify the object through its copied reference.
- Reassigning the copied reference does not reassign the caller's reference.

---

# 🔁 16. Recursion — A Method Calling Itself!

Now comes one of the most interesting concepts.

Imagine you have 5 boxes.

Inside each box, there is another smaller box.

You keep opening boxes until you reach the last one.

Recursion works similarly.

A method calls itself to solve a smaller version of the same problem.

### Definition

Recursion is a programming technique in which a method calls itself directly or indirectly to solve a problem.

### Example — Countdown

```java
public class Main {

    static void countdown(int number) {

        if (number == 0) {

            System.out.println("Finished!");

            return;

        }

        System.out.println(number);

        countdown(number - 1);

    }

    public static void main(String[] args) {

        countdown(5);

    }

}
```

Output:

```text
5
4
3
2
1
Finished!
```

### How Does It Work?

First call:

```java
countdown(5);
```

Then:

```java
countdown(4);
```

Then:

```java
countdown(3);
```

Then:

```java
countdown(2);
```

Then:

```java
countdown(1);
```

Finally:

```java
countdown(0);
```

At zero, the base condition is reached.

The recursion stops.

---

# 🛑 17. Base Case and Recursive Case

Every properly designed recursive solution needs a termination condition.

Let's understand two important terms.

## 17.1 Base Case

The base case is the condition that stops recursion.

Example:

```java
if (number == 0) {

    return;

}
```

When `number` becomes zero, the method stops calling itself.

## 17.2 Recursive Case

The recursive case is the part where the method calls itself with a smaller or simpler problem.

Example:

```java
countdown(number - 1);
```

### Important Rule

Without a reachable base case, recursion may continue until the runtime cannot support additional recursive calls.

This can cause:

```text
StackOverflowError
```

### Incorrect Example

```java
static void repeat() {

    System.out.println("Hello");

    repeat();

}
```

There is no base case.

This method keeps calling itself.

Eventually, the thread's available stack space is exhausted.

### Correct Example

```java
static void repeat(int number) {

    if (number == 0) {

        return;

    }

    System.out.println("Hello");

    repeat(number - 1);

}
```

---

# 🧮 18. Recursion Example — Factorial

Let's calculate:

```text
5! = 5 × 4 × 3 × 2 × 1

5! = 120
```

Mathematically:

```text
n! = n × (n - 1)!
```

Base case:

```text
0! = 1
```

### Java Program

```java
public class Main {

    static long factorial(int n) {

        if (n == 0 || n == 1) {

            return 1;

        }

        return n * factorial(n - 1);

    }

    public static void main(String[] args) {

        int number = 5;

        System.out.println(factorial(number));

    }

}
```

Output:

```text
120
```

### Recursive Execution

```text
factorial(5)
    |
    ▼
5 * factorial(4)
        |
        ▼
    4 * factorial(3)
            |
            ▼
        3 * factorial(2)
                |
                ▼
            2 * factorial(1)
                    |
                    ▼
                    1
```

Now the calls return:

```text
factorial(1) = 1

factorial(2) = 2 × 1 = 2

factorial(3) = 3 × 2 = 6

factorial(4) = 4 × 6 = 24

factorial(5) = 5 × 24 = 120
```

### Important Validation

The mathematical factorial is defined for non-negative integers.

A production-quality implementation should reject negative input.

Also, `long` has a limited range. Factorials grow very quickly, so large inputs can overflow.

---

# 🧮 19. Recursion Example — Fibonacci Series

The Fibonacci sequence starts with:

```text
0, 1, 1, 2, 3, 5, 8, 13, 21...
```

Each next number is the sum of the previous two.

Mathematically:

```text
F(n) = F(n - 1) + F(n - 2)
```

Base cases:

```text
F(0) = 0

F(1) = 1
```

### Java Program

```java
public class Main {

    static int fibonacci(int n) {

        if (n == 0) {

            return 0;

        }

        if (n == 1) {

            return 1;

        }

        return fibonacci(n - 1) + fibonacci(n - 2);

    }

    public static void main(String[] args) {

        for (int i = 0; i < 10; i++) {

            System.out.print(fibonacci(i) + " ");

        }

    }

}
```

Output:

```text
0 1 1 2 3 5 8 13 21 34
```

### Important Engineering Warning

This simple recursive Fibonacci implementation repeats many calculations.

For larger values of `n`, it becomes inefficient.

Better approaches include:

- Iteration.
- Memoization.
- Dynamic programming.

We will study these techniques in greater detail when we reach problem-solving and DSA.

---

# 🆚 20. Iteration vs Recursion

Both can solve many repetitive problems.

But they work differently.

| Iteration | Recursion |
|---|---|
| Uses loops | Uses method calls |
| Repeats using loop conditions | Repeats through self-calls |
| Usually avoids recursive stack frames | Uses method invocation stack frames |
| Often more memory-efficient | Can consume additional stack space |
| Useful for straightforward repetition | Useful for naturally recursive problems |

### Example: Countdown Using Iteration

```java
static void countdown(int number) {

    for (int i = number; i >= 1; i--) {

        System.out.println(i);

    }

}
```

### Same Problem Using Recursion

```java
static void countdown(int number) {

    if (number == 0) {

        return;

    }

    System.out.println(number);

    countdown(number - 1);

}
```

### Which One Is Better?

It depends on the problem.

Recursion is often elegant for:

- Tree traversal.
- Divide-and-conquer algorithms.
- Recursive mathematical definitions.
- Backtracking.

Iteration is often preferable for:

- Simple counting.
- Large repetitive tasks.
- Situations where recursion depth could become large.

---

# ⚠️ 21. Common Method and Recursion Mistakes

Let's debug some beginner mistakes.

## Bug 01 — Forgetting to Call the Method

```java
static void greet() {

    System.out.println("Hello");

}
```

If you only define the method but never call it, its body will not execute.

Correct:

```java
greet();
```

## Bug 02 — Incorrect Return Type

Incorrect:

```java
static int add(int a, int b) {

    System.out.println(a + b);

}
```

Problem:

The method promises to return an integer but doesn't.

Correct:

```java
static int add(int a, int b) {

    return a + b;

}
```

## Bug 03 — Wrong Number of Arguments

```java
static int add(int a, int b) {

    return a + b;

}
```

Incorrect call:

```java
add(10);
```

Correct call:

```java
add(10, 20);
```

## Bug 04 — Static Context Error

Incorrect:

```java
class Student {

    void display() {

        System.out.println("Hello");

    }

    public static void main(String[] args) {

        display();

    }

}
```

Problem:

`display()` is an instance method.

The static `main()` method cannot call it directly without an object.

Correct:

```java
class Student {

    void display() {

        System.out.println("Hello");

    }

    public static void main(String[] args) {

        Student s = new Student();

        s.display();

    }

}
```

## Bug 05 — Missing Base Case

Incorrect:

```java
static void test(int n) {

    test(n - 1);

}
```

Problem:

The method never stops calling itself.

Correct:

```java
static void test(int n) {

    if (n == 0) {

        return;

    }

    test(n - 1);

}
```

## Bug 06 — Incorrect Recursive Progress

Incorrect:

```java
static void test(int n) {

    if (n == 0) {

        return;

    }

    test(n);

}
```

Problem:

The argument never changes.

The recursive call does not approach the base case.

Correct:

```java
test(n - 1);
```

## Bug 07 — Integer Overflow

```java
static int factorial(int n) {

    if (n == 0 || n == 1) {

        return 1;

    }

    return n * factorial(n - 1);

}
```

Even if the code is logically correct, the `int` type cannot store arbitrarily large factorial values.

Use a wider type when appropriate, validate the input, or use `BigInteger` for large exact integer results.

---

# 🧪 22. Practical Internship Lab — Java Calculator

Your senior developer gives you another task.

### Project Requirement

Build a calculator using separate methods.

The application should:

1. Accept two numbers.
2. Accept an operation.
3. Perform addition.
4. Perform subtraction.
5. Perform multiplication.
6. Perform division.
7. Handle division by zero.
8. Display the result.

### Step 1 — Create Main.java

### Step 2 — Write the Code

```java
import java.util.Scanner;

public class Main {

    static double add(double a, double b) {

        return a + b;

    }

    static double subtract(double a, double b) {

        return a - b;

    }

    static double multiply(double a, double b) {

        return a * b;

    }

    static double divide(double a, double b) {

        if (b == 0) {

            System.out.println("Error: Division by zero!");

            return Double.NaN;

        }

        return a / b;

    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter first number: ");

        double a = sc.nextDouble();

        System.out.print("Enter second number: ");

        double b = sc.nextDouble();

        System.out.println("1. Addition");

        System.out.println("2. Subtraction");

        System.out.println("3. Multiplication");

        System.out.println("4. Division");

        System.out.print("Choose operation: ");

        int choice = sc.nextInt();

        switch (choice) {

            case 1:

                System.out.println("Result: " + add(a, b));

                break;

            case 2:

                System.out.println("Result: " + subtract(a, b));

                break;

            case 3:

                System.out.println("Result: " + multiply(a, b));

                break;

            case 4:

                System.out.println("Result: " + divide(a, b));

                break;

            default:

                System.out.println("Invalid Operation");

        }

        sc.close();

    }

}
```

### Step 3 — Sample Execution

```text
Enter first number: 20

Enter second number: 10

1. Addition
2. Subtraction
3. Multiplication
4. Division

Choose operation: 1

Result: 30.0
```

### Step 4 — Why Is This Better?

We created separate methods:

```java
add()
subtract()
multiply()
divide()
```

Each method performs one specific task.

This is modular programming.

### Step 5 — Testing

| Input A | Input B | Operation | Expected Result |
|---:|---:|---|---|
| 10 | 20 | Addition | 30 |
| 50 | 20 | Subtraction | 30 |
| 5 | 4 | Multiplication | 20 |
| 20 | 5 | Division | 4 |
| 10 | 0 | Division | Error |
| 10 | 20 | Invalid operation | Error message |

Note: This calculator uses `Double.NaN` as a simple error marker. A more advanced design would return a structured result or handle the error separately instead of using a numeric sentinel.

---

# 🏢 23. Industry Reality Check — Hypothetical Production Incident

## Scenario: E-Commerce Application Calculates Discounts Incorrectly

Imagine your company develops an e-commerce application.

The application calculates discounts for customers.

Requirements:

- Regular customers receive 5% discount.
- Premium customers receive 10% discount.
- VIP customers receive 20% discount.

A developer writes all discount logic directly inside the checkout method.

```java
double price = 1000;

String customerType = "VIP";

if (customerType.equals("VIP")) {

    price = price - (price * 0.20);

} else if (customerType.equals("PREMIUM")) {

    price = price - (price * 0.10);

} else {

    price = price - (price * 0.05);

}

System.out.println(price);
```

The code works.

But later, the company changes its discount policy.

Now several parts of the application need updating.

### Step 1 — Identify the Design Problem

The discount logic is tightly coupled to the checkout implementation.

The same business rule may be duplicated in different places.

### Step 2 — Improve the Design With a Method

```java
public class Main {

    static double calculateDiscount(double price, String customerType) {

        if (customerType.equals("VIP")) {

            return price * 0.20;

        } else if (customerType.equals("PREMIUM")) {

            return price * 0.10;

        } else if (customerType.equals("REGULAR")) {

            return price * 0.05;

        }

        return 0;

    }

    public static void main(String[] args) {

        double price = 1000;

        double discount = calculateDiscount(price, "VIP");

        double finalPrice = price - discount;

        System.out.println("Discount: " + discount);

        System.out.println("Final Price: " + finalPrice);

    }

}
```

Output:

```text
Discount: 200.0
Final Price: 800.0
```

### Step 3 — Why Is This Better?

- Discount logic is reusable.
- The checkout code becomes cleaner.
- Testing becomes easier.
- Policy changes can be made in one place.

### Step 4 — Testing

| Customer Type | Original Price | Discount | Final Price |
|---|---:|---:|---:|
| VIP | 1000 | 200 | 800 |
| PREMIUM | 1000 | 100 | 900 |
| REGULAR | 1000 | 50 | 950 |
| Unknown | 1000 | 0 | 1000 |

### Step 5 — Professional Improvements

A production implementation should consider:

- Null customer types.
- Invalid or negative prices.
- Currency precision.
- Discount policy configuration.
- Customer authorization.
- Unit tests.
- Auditability.

For financial calculations, use an appropriate decimal representation such as `BigDecimal` rather than relying on binary floating-point `double`.

### 💼 Career Connection

Methods are essential in:

- Backend service development.
- Android application architecture.
- REST API implementation.
- Business logic.
- Database services.
- Payment systems.
- Open-source software.

Good method design makes software easier to test, maintain and extend.

---

# 🧪 24. Practical Internship Lab — Student Management System

Now let's create a small application using multiple methods.

### Project Requirement

Create a student information system that:

1. Stores a student's name.
2. Stores marks.
3. Calculates percentage.
4. Determines pass or fail.
5. Assigns a grade.
6. Displays the report.

### Implementation

```java
public class Main {

    static double calculatePercentage(int marks, int totalMarks) {

        return (marks * 100.0) / totalMarks;

    }

    static boolean isPass(int marks) {

        return marks >= 40;

    }

    static String calculateGrade(double percentage) {

        if (percentage >= 90) {

            return "A";

        } else if (percentage >= 80) {

            return "B";

        } else if (percentage >= 70) {

            return "C";

        } else if (percentage >= 60) {

            return "D";

        } else if (percentage >= 40) {

            return "E";

        } else {

            return "Fail";

        }

    }

    static void displayReport(String name, int marks) {

        double percentage = calculatePercentage(marks, 100);

        System.out.println("\n===== STUDENT REPORT =====");

        System.out.println("Name: " + name);

        System.out.println("Marks: " + marks);

        System.out.println("Percentage: " + percentage + "%");

        System.out.println("Status: " + (isPass(marks) ? "PASS" : "FAIL"));

        System.out.println("Grade: " + calculateGrade(percentage));

    }

    public static void main(String[] args) {

        displayReport("Aman", 85);

    }

}
```

Output:

```text
===== STUDENT REPORT =====

Name: Aman
Marks: 85
Percentage: 85.0%
Status: PASS
Grade: B
```

### Understand the Architecture

```text
              main()
                |
                ▼
          displayReport()
                |
        ┌───────┼────────┐
        |       |        |
        ▼       ▼        ▼
 calculate  isPass()  calculate
 Percentage            Grade
        |       |        |
        └───────┼────────┘
                |
                ▼
          Display Report
```

### Why Is This Design Better?

Each method has one clear responsibility.

This is closely related to the Single Responsibility Principle.

The principle encourages designing components around focused responsibilities.

It is a useful design guideline, not a requirement that every method must contain exactly one statement or perform only one tiny operation.

---

# 🧰 25. Testing and Debugging Methods

Professional developers test methods independently.

Suppose we have:

```java
static int square(int number) {

    return number * number;

}
```

We can test it with different values.

| Input | Expected Output |
|---:|---:|
| 0 | 0 |
| 1 | 1 |
| 2 | 4 |
| 5 | 25 |
| -3 | 9 |
| 10 | 100 |

### What Is Unit Testing?

Unit testing means testing a small unit of code, such as an individual method, independently.

For example, the `square()` method can be tested without running the entire application.

### Simple Manual Testing

```java
public class Main {

    static int square(int number) {

        return number * number;

    }

    public static void main(String[] args) {

        System.out.println(square(5) == 25);

        System.out.println(square(0) == 0);

        System.out.println(square(-3) == 9);

    }

}
```

Output:

```text
true
true
true
```

### Debugging Tips

When a method produces an incorrect result:

1. Check the method arguments.
2. Check parameter values.
3. Check the calculation.
4. Check the return statement.
5. Check the calling code.
6. Test boundary values.
7. Inspect the call stack if execution is unexpected.

---

# ⚖️ 26. Method Design — Professional Best Practices

### Rule 01 — Use Meaningful Names

Bad:

```java
static int x(int a, int b) {

    return a + b;

}
```

Better:

```java
static int calculateTotal(int firstNumber, int secondNumber) {

    return firstNumber + secondNumber;

}
```

### Rule 02 — Keep Methods Focused

A method should have a clear purpose.

Avoid mixing unrelated responsibilities in one huge method.

### Rule 03 — Avoid Unnecessary Duplication

If the same logic appears repeatedly, consider extracting it into a reusable method.

### Rule 04 — Validate Inputs

Never blindly trust method arguments.

For example:

```java
static double divide(double a, double b) {

    if (b == 0) {

        throw new IllegalArgumentException("Divisor cannot be zero.");

    }

    return a / b;

}
```

### Rule 05 — Document Complex Methods

Use JavaDoc for public APIs and methods that need explanation.

Example:

```java
/**
 * Calculates the sum of two integers.
 *
 * @param a first number
 * @param b second number
 * @return sum of the two numbers
 */
static int add(int a, int b) {

    return a + b;

}
```

### Rule 06 — Avoid Excessive Parameters

A method with too many parameters can become difficult to understand and use.

When a group of related values belongs together, consider creating a class or record to represent them.

---

# 🎓 27. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define method in Java.
2. What is a method call?
3. What is a parameter?
4. What is an argument?
5. Define return type.
6. What is a void method?
7. Define method overloading.
8. What is method signature?
9. What is recursion?
10. What is a base case?
11. Differentiate between static and instance methods.
12. What is variable scope?
13. What is a stack frame?
14. What is pass-by-value?

## Important 5-Mark Questions

1. Explain method declaration and calling with an example.
2. Explain parameters and arguments.
3. Explain return statement with an example.
4. Differentiate between void and non-void methods.
5. Explain static and instance methods.
6. Explain method overloading with examples.
7. Explain variable scope.
8. Explain recursion with an example.
9. Explain pass-by-value in Java.
10. Differentiate between iteration and recursion.

## Important 10-Mark Questions

1. Explain methods in Java with syntax and suitable examples.
2. Explain method overloading with suitable programs.
3. Explain parameter passing and return values.
4. Explain recursion with a factorial program.
5. Explain static and instance methods.
6. Explain the concept of call stack during method execution.
7. Differentiate between recursion and iteration.
8. Write a Java program using methods to perform calculator operations.
9. Explain different types of methods based on parameters and return values.

### AKTU Answer-Writing Strategy

For a 10-mark method question, structure your answer:

1. Introduction.
2. Definition.
3. Syntax.
4. Explanation of components.
5. Java program.
6. Dry run.
7. Output.
8. Applications.
9. Advantages.

For recursion, always explain the base case and recursive case.

For method overloading, show at least two overloaded methods and explain how Java selects the appropriate one.

---

# 🧩 28. Internship Assignments

Your senior developer has assigned three tasks.

Do not immediately copy solutions. First understand the requirements.

## 🟢 Assignment 01 — Beginner

### Task: Mathematical Utility Library

Create a Java program containing separate methods for:

1. Addition.
2. Subtraction.
3. Multiplication.
4. Division.
5. Square.
6. Cube.
7. Even or odd checking.
8. Positive or negative checking.

Requirements:

- Use parameters.
- Use appropriate return types.
- Use meaningful method names.
- Handle division by zero.

Skills tested:

- Method creation.
- Parameters.
- Return values.
- Conditional statements.

## 🟡 Assignment 02 — Intermediate

### Task: Employee Salary Calculator

Create a program that calculates an employee's salary.

Requirements:

1. Accept employee name.
2. Accept basic salary.
3. Calculate HRA.
4. Calculate DA.
5. Calculate gross salary.
6. Calculate deductions.
7. Calculate net salary.
8. Display the salary report.

Create separate methods for each calculation.

Use method overloading for at least one suitable operation.

Skills tested:

- Modular programming.
- Method overloading.
- Return values.
- Arithmetic.
- Input validation.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Recursive Mathematics Toolkit

Build a Java program containing recursive methods for:

1. Factorial.
2. Fibonacci number.
3. Sum of natural numbers.
4. Power calculation.
5. Greatest common divisor (GCD).

Requirements:

- Define proper base cases.
- Ensure recursive calls approach their base cases.
- Validate invalid inputs.
- Analyze time and space complexity.
- Compare recursive and iterative solutions for at least two problems.

Skills tested:

- Recursion.
- Mathematical reasoning.
- Call stack.
- Algorithm design.
- Complexity analysis.

---

# 🧠 29. Final Knowledge Check

Answer these without looking at the chapter.

1. What is a method?
2. Why do we use methods?
3. What is the difference between method declaration and method calling?
4. What is a parameter?
5. What is an argument?
6. What is a return type?
7. Differentiate between void and non-void methods.
8. What are the four common parameter/return-value combinations?
9. Differentiate between static and instance methods.
10. What is method overloading?
11. Can methods be overloaded by changing only the return type?
12. What is a method signature?
13. What is variable scope?
14. Explain pass-by-value in Java.
15. What is a call stack?
16. What is recursion?
17. What is a base case?
18. What is a recursive case?
19. What causes StackOverflowError?
20. Differentiate between iteration and recursion.

---

# 🏁 30. Internship Day 09 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Methods | Create reusable code blocks |
| Method declaration | Define methods correctly |
| Method calling | Invoke methods |
| Parameters | Accept inputs |
| Arguments | Pass values |
| Return types | Return appropriate values |
| Void methods | Implement action-oriented methods |
| Static methods | Call class-level methods |
| Instance methods | Work with object methods |
| Overloading | Create methods with different parameter lists |
| Scope | Understand variable accessibility |
| Pass-by-value | Understand argument passing |
| Call stack | Understand method execution |
| Recursion | Implement self-calling methods |
| Base case | Stop recursive execution |
| Testing | Verify method behavior |
| Debugging | Diagnose method-related errors |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned how to divide a program into reusable pieces.

You now understand:

- Methods.
- Parameters and arguments.
- Return values.
- Void methods.
- Static and instance methods.
- Method overloading.
- Method signatures.
- Variable scope.
- Pass-by-value.
- Call stack.
- Recursion.
- Base cases.
- Recursive execution.
- Practical modular application design.

### 🏅 Remember This!

A beginner writes a large program in one place.

A programmer divides the program into methods.

An engineer designs methods that are reusable, testable, understandable and maintainable.

**Good software is not just about writing code. It is about organizing code so that other developers can understand, test and improve it.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 10 — Arrays, Multidimensional Arrays & Array Processing

Imagine your teacher asks you to store marks of 100 students.

Will you create:

```java
int marks1 = 80;

int marks2 = 90;

int marks3 = 75;
```

And continue for 100 students? 😭

No!

Java gives us something much better: **Arrays!** 📦

In the next chapter, we will learn:

- What are arrays?
- Why arrays are needed.
- Array declaration and initialization.
- Accessing array elements.
- Array indexing.
- Array traversal.
- Searching in arrays.
- Finding minimum and maximum.
- One-dimensional arrays.
- Two-dimensional arrays.
- Multidimensional arrays.
- Jagged arrays.
- Array processing.
- Practical Student Marks Analyzer.

And we will connect these concepts with real data-processing tasks.

**See you in Internship Day 10!** ☕💻
