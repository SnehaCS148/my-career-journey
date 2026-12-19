
# Chapter 14 — Constructors, `this`, `static` & Object Lifecycle

### ☕ Java Programming Internship — Day 14

**Role:** Junior Java Developer Intern  
**Department:** Software Engineering  
**Level:** Beginner → Intermediate → Engineering Practice  
**Mission:** Learn object initialization, constructor design, current-object references, class-level members and object lifecycle management.

---

# 🎯 1. Today's Learning Objectives

By the end of this chapter, you will understand:

1. What constructors are.
2. Why constructors are needed.
3. Constructor syntax and characteristics.
4. Default constructor.
5. No-argument constructor.
6. Parameterized constructor.
7. Constructor overloading.
8. Constructor chaining.
9. `this` keyword.
10. `this()` constructor invocation.
11. `this` vs `this()`.
12. Static variables.
13. Static methods.
14. Static blocks.
15. Static vs instance members.
16. Initialization order.
17. Object lifecycle.
18. Garbage collection.
19. `System.gc()` and its limitations.
20. `finalize()` and its deprecation.
21. Practical object initialization.
22. Industry-level object design.

---

# 🧸 2. First Understand Why Constructors Exist

Imagine you are creating a BankAccount object.

A bank account should have:

- Account holder name.
- Account number.
- Initial balance.

Without a constructor:

```java
class BankAccount {

    String accountHolder;

    long accountNumber;

    double balance;

}
```

Object creation:

```java
BankAccount account = new BankAccount();
```

Now you need to assign values separately:

```java
account.accountHolder = "Aman";

account.accountNumber = 123456789;

account.balance = 5000;
```

This works.

But imagine forgetting one assignment.

```java
account.accountHolder = "Aman";

account.accountNumber = 123456789;
```

What about the balance?

It remains `0.0`.

What if your application requires every account to have valid initial information?

We need a better solution.

Java provides constructors.

---

# 🏗️ 3. What Is a Constructor?

### Definition

A constructor is a special class member used to initialize a newly created object.

Simple language:

**Constructor object ke janam ke time uski initial settings set karta hai.** 😂

Imagine a newborn smartphone coming out of a factory.

Before it is ready for use, it needs:

- Model information.
- Initial configuration.
- Default settings.

Similarly, an object needs initialization.

### Important Characteristics

1. Constructor name must be exactly the same as its class name.
2. Constructors do not have a return type.
3. Constructors are invoked during object creation.
4. Constructors can accept parameters.
5. Constructors can be overloaded.
6. Constructors are not inherited.
7. Constructors cannot be declared `static`.
8. Constructors cannot be declared `final`.
9. Constructors cannot be declared `abstract`.
10. A constructor can use access modifiers such as `public`, `protected` and `private`.

### Syntax

```java
class ClassName {

    ClassName() {

        // Initialization code

    }

}
```

Notice:

```java
Student()
```

It has the same name as the class.

And there is no return type.

Not even `void`.

### Example

```java
class Student {

    Student() {

        System.out.println("Student object created!");

    }

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

    }

}
```

Output:

```text
Student object created!
```

When this statement executes:

```java
Student student1 = new Student();
```

Java creates the object and invokes its constructor.

---

# 🔍 4. Constructor vs Method

This is an important examination and interview topic.

Many beginners confuse constructors with methods.

Let's compare.

| Constructor | Method |
|---|---|
| Used to initialize objects | Used to perform operations |
| Name must match the class name | Can have any valid method name |
| Has no return type | Has a return type or `void` |
| Invoked during object creation or through constructor chaining | Called explicitly or through normal method invocation |
| Cannot be inherited | Methods can be inherited |
| Can be overloaded | Can be overloaded |

### Example

```java
class Student {

    String name;

    Student() {

        name = "Aman";

    }

    void display() {

        System.out.println(name);

    }

}
```

Here:

- `Student()` is a constructor.
- `display()` is a method.

### Important Trick Question

Is this a constructor?

```java
void Student() {

}
```

No! 😂

It is a method because it has a return type: `void`.

Even though its name matches the class name, it is not a constructor.

---

# 🧩 5. Types of Constructors in Java

For beginner-level learning, we commonly study these constructor categories:

1. Default constructor.
2. No-argument constructor.
3. Parameterized constructor.
4. Copy-style constructor (a programmer-defined pattern).

Let's understand them one by one.

---

# 🎁 6. Default Constructor

Imagine you create a class but do not write any constructor.

```java
class Student {

    String name;

    int age;

}
```

Now:

```java
Student student1 = new Student();
```

Will it work?

Yes!

Java automatically provides a constructor in this situation.

This is called the **default constructor**.

### Definition

A default constructor is a no-argument constructor implicitly provided by the Java compiler when a class declares no constructor.

### Example

```java
class Student {

    String name;

    int age;

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        System.out.println(student1.name);

        System.out.println(student1.age);

    }

}
```

Output:

```text
null
0
```

### Why?

The compiler supplies a constructor that invokes the superclass constructor.

Conceptually, the generated constructor behaves like:

```java
Student() {

    super();

}
```

The instance fields receive their default values during object initialization.

### Extremely Important Rule

If you declare any constructor yourself, Java does not automatically provide the default constructor.

Example:

```java
class Student {

    Student(String name) {

        System.out.println(name);

    }

}
```

Now:

```java
Student student1 = new Student();
```

Compilation error!

Why?

Because you declared a constructor with one parameter.

Java does not automatically add a no-argument default constructor.

---

# 🧸 7. No-Argument Constructor

A no-argument constructor is a constructor that accepts no parameters.

Example:

```java
class Student {

    String name;

    int age;

    Student() {

        name = "Unknown";

        age = 18;

    }

}
```

Complete program:

```java
class Student {

    String name;

    int age;

    Student() {

        name = "Unknown";

        age = 18;

    }

    void display() {

        System.out.println("Name: " + name);

        System.out.println("Age: " + age);

    }

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        student1.display();

    }

}
```

Output:

```text
Name: Unknown
Age: 18
```

### Default vs No-Argument Constructor

These are not exactly the same.

| Default Constructor | No-Argument Constructor |
|---|---|
| Implicitly supplied by compiler | Can be explicitly written by programmer |
| Exists only when no constructor is declared | Can be declared even when other constructors exist |
| Has no parameters | Has no parameters |
| Provides default initialization behavior | Can contain custom initialization logic |

### Remember

Every default constructor is a no-argument constructor.

But every no-argument constructor is not a default constructor.

This is a favourite conceptual question! 🎯

---

# 🛠️ 8. Parameterized Constructor

Now imagine you want to create students with different names and ages.

Instead of creating an object and assigning every field separately, you can pass the values directly.

This is where parameterized constructors help.

### Definition

A parameterized constructor is a constructor that accepts parameters to initialize an object with supplied values.

### Example

```java
class Student {

    String name;

    int age;

    Student(String studentName, int studentAge) {

        name = studentName;

        age = studentAge;

    }

    void display() {

        System.out.println(name);

        System.out.println(age);

    }

}
```

Creating an object:

```java
Student student1 = new Student("Aman", 20);
```

Complete program:

```java
class Student {

    String name;

    int age;

    Student(String studentName, int studentAge) {

        name = studentName;

        age = studentAge;

    }

    void display() {

        System.out.println("Name: " + name);

        System.out.println("Age: " + age);

    }

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student("Aman", 20);

        Student student2 = new Student("Rahul", 21);

        student1.display();

        student2.display();

    }

}
```

Output:

```text
Name: Aman
Age: 20

Name: Rahul
Age: 21
```

### Visual Explanation

```text
new Student("Aman", 20)
           |
           ▼
      Constructor
           |
           ▼
    name = "Aman"
    age  = 20
           |
           ▼
      Student Object
```

Another object:

```text
new Student("Rahul", 21)
           |
           ▼
      Constructor
           |
           ▼
    name = "Rahul"
    age  = 21
           |
           ▼
      Student Object
```

### Benefits

- Direct object initialization.
- Less repeated code.
- Easier validation.
- More readable object creation.
- Helps establish valid object state.

---

# ⚖️ 9. Constructor Overloading

You already studied method overloading in Chapter 9.

Now the same idea applies to constructors.

### Definition

Constructor overloading means defining multiple constructors in the same class with different parameter lists.

Imagine a Student object can be created in different ways.

Sometimes you know only the name.

Sometimes you know the name and age.

Sometimes you know name, age and course.

Instead of creating separate classes, use constructor overloading.

### Example

```java
class Student {

    String name;

    int age;

    String course;

    Student() {

        name = "Unknown";

        age = 18;

        course = "Not Assigned";

    }

    Student(String studentName) {

        name = studentName;

        age = 18;

        course = "Not Assigned";

    }

    Student(String studentName, int studentAge) {

        name = studentName;

        age = studentAge;

        course = "Not Assigned";

    }

    Student(String studentName, int studentAge, String studentCourse) {

        name = studentName;

        age = studentAge;

        course = studentCourse;

    }

    void display() {

        System.out.println(name + " | " + age + " | " + course);

    }

}

public class Main {

    public static void main(String[] args) {

        Student s1 = new Student();

        Student s2 = new Student("Aman");

        Student s3 = new Student("Rahul", 21);

        Student s4 = new Student("Sneha", 19, "CSE");

        s1.display();

        s2.display();

        s3.display();

        s4.display();

    }

}
```

Output:

```text
Unknown | 18 | Not Assigned
Aman | 18 | Not Assigned
Rahul | 21 | Not Assigned
Sneha | 19 | CSE
```

### Why Is It Useful?

Different situations may require different object initialization options.

### Important Rule

Constructors must have different parameter lists.

You cannot overload constructors only by changing parameter names or return types.

---

# 🔗 10. Constructor Chaining

Now imagine you have multiple constructors.

Each constructor repeats the same initialization logic.

Example:

```java
class Student {

    String name;

    int age;

    String course;

    Student(String name, int age, String course) {

        this.name = name;

        this.age = age;

        this.course = course;

    }

    Student(String name, int age) {

        this.name = name;

        this.age = age;

        this.course = "CSE";

    }

}
```

Notice repeated code?

Java provides constructor chaining.

### Definition

Constructor chaining means invoking one constructor from another constructor to reuse initialization logic.

There are two important forms:

1. `this()` — invokes another constructor in the same class.
2. `super()` — invokes a constructor of the direct superclass.

We will focus on `this()` here.

### Example

```java
class Student {

    String name;

    int age;

    String course;

    Student(String name, int age, String course) {

        this.name = name;

        this.age = age;

        this.course = course;

    }

    Student(String name, int age) {

        this(name, age, "CSE");

    }

    Student(String name) {

        this(name, 18);

    }

    Student() {

        this("Unknown");

    }

    void display() {

        System.out.println(name + " | " + age + " | " + course);

    }

}

public class Main {

    public static void main(String[] args) {

        Student s1 = new Student();

        Student s2 = new Student("Aman");

        Student s3 = new Student("Rahul", 21);

        Student s4 = new Student("Sneha", 19, "IT");

        s1.display();

        s2.display();

        s3.display();

        s4.display();

    }

}
```

Output:

```text
Unknown | 18 | CSE
Aman | 18 | CSE
Rahul | 21 | CSE
Sneha | 19 | IT
```

### Understand the Flow

For:

```java
Student s1 = new Student();
```

Execution:

```text
Student()
    |
    ▼
this("Unknown")
    |
    ▼
Student(String name)
    |
    ▼
this(name, 18)
    |
    ▼
Student(String name, int age)
    |
    ▼
this(name, age, "CSE")
    |
    ▼
Student(String name, int age, String course)
    |
    ▼
Object initialized
```

### Important Rules of this()

1. `this()` invokes another constructor of the same class.
2. It must be the first statement in the constructor body.
3. It cannot be used to call a constructor from an ordinary method.
4. Constructor chaining must not form a recursive cycle.

### Incorrect Example

```java
Student() {

    System.out.println("Hello");

    this("Aman");

}
```

Compilation error!

Why?

Because `this()` must appear first in the constructor body.

### Correct Example

```java
Student() {

    this("Aman");

    System.out.println("Hello");

}
```

---

# 🪞 11. The this Keyword — Deep Understanding

In Chapter 13, you learned the basic meaning of `this`.

Now let's understand it properly.

### Definition

The `this` keyword refers to the current object in an instance context.

Simple language:

**Jis object ke through method ya constructor execute ho raha hai, us object ko refer karne ke liye this use hota hai.**

### Use 01 — Differentiate Instance Fields and Parameters

Consider:

```java
class Student {

    String name;

    Student(String name) {

        this.name = name;

    }

}
```

Here:

- `this.name` refers to the instance field.
- `name` refers to the constructor parameter.

Without `this`, the parameter would hide the field name.

### Use 02 — Call Another Constructor

```java
class Student {

    String name;

    Student() {

        this("Unknown");

    }

    Student(String name) {

        this.name = name;

    }

}
```

### Use 03 — Call an Instance Method

```java
class Student {

    void display() {

        System.out.println("Student details");

    }

    void show() {

        this.display();

    }

}
```

Here:

```java
this.display();
```

Calls the instance method on the current object.

You can often omit `this` when there is no ambiguity.

### Use 04 — Pass Current Object as an Argument

```java
class Student {

    void display() {

        System.out.println("Displaying student");

    }

    void sendToPrinter() {

        Printer.print(this);

    }

}

class Printer {

    static void print(Student student) {

        student.display();

    }

}
```

Here, the current Student object is passed to the `print()` method.

### Use 05 — Return Current Object

```java
class Student {

    String name;

    Student setName(String name) {

        this.name = name;

        return this;

    }

}
```

This supports method chaining.

Example:

```java
Student student = new Student()
        .setName("Aman");
```

### Important Restriction

You cannot use `this` directly inside a static method.

Example:

```java
class Student {

    static void display() {

        System.out.println(this);

    }

}
```

Compilation error!

Why?

A static method belongs to the class and is not associated with one particular current object.

---

# ⚖️ 12. Difference Between this and this()

These two look similar but have different meanings.

| `this` | `this()` |
|---|---|
| Refers to current object | Invokes another constructor |
| Used to access current object's members | Used for constructor chaining |
| Can appear in instance methods and constructors | Used only in constructor invocation |
| Example: `this.name` | Example: `this("Aman")` |

### Example

```java
class Student {

    String name;

    Student() {

        this("Unknown");

    }

    Student(String name) {

        this.name = name;

    }

}
```

Here:

- `this("Unknown")` invokes another constructor.
- `this.name` accesses the current object's field.

Remember this difference! 🎯

---

# 🌐 13. What Is the static Keyword?

Now imagine a college has 500 students.

Every student has:

- Name.
- Age.
- Roll number.

But all students belong to the same college.

Should every student object maintain a separate copy of the college name?

Not necessarily.

Java provides the `static` keyword.

### Definition

The `static` keyword declares a class-level member rather than an instance-level member.

Simple language:

**Instance member har object ka hota hai. Static member class se associated hota hai.**

### Example

```java
class Student {

    String name;

    static String college = "ABC University";

}
```

Here:

- `name` is an instance field.
- `college` is a static field.

### Creating Objects

```java
Student s1 = new Student();

Student s2 = new Student();

Student s3 = new Student();
```

All three objects can access:

```java
Student.college
```

### Visual Explanation

```text
             STUDENT CLASS

       ┌────────────────────┐
       │ STATIC             │
       │ college            │
       │ ABC University     │
       └────────────────────┘

                  |
        ┌─────────┼─────────┐
        |         |         |
        ▼         ▼         ▼

      s1        s2        s3

   name=Aman  name=Rahul  name=Sneha

   age=20     age=21      age=19
```

The static field is associated with the class.

Each object has its own instance fields.

---

# 🧮 14. Static Variables

### Definition

A static variable is a class-level variable shared by the instances of its class.

Example:

```java
class Student {

    String name;

    static String college = "ABC University";

}

public class Main {

    public static void main(String[] args) {

        Student s1 = new Student();

        Student s2 = new Student();

        s1.name = "Aman";

        s2.name = "Rahul";

        System.out.println(s1.name);

        System.out.println(s2.name);

        System.out.println(Student.college);

    }

}
```

Output:

```text
Aman
Rahul
ABC University
```

### Important

Access static fields through the class name:

```java
Student.college
```

This makes your intention clear.

### Practical Use Cases

Static fields are useful for:

- Shared configuration.
- Constants.
- Class-wide counters.
- Shared metadata.
- Utility values.

However, mutable static state should be used carefully because it can introduce shared-state and concurrency problems.

---

# 🔢 15. Static Counter — Count Created Objects

Imagine your company wants to count how many Student objects have been created.

A normal instance variable cannot maintain a single shared count.

Use a static variable.

### Program

```java
class Student {

    String name;

    static int count = 0;

    Student(String name) {

        this.name = name;

        count++;

    }

}

public class Main {

    public static void main(String[] args) {

        Student s1 = new Student("Aman");

        Student s2 = new Student("Rahul");

        Student s3 = new Student("Sneha");

        System.out.println("Total Students: " + Student.count);

    }

}
```

Output:

```text
Total Students: 3
```

### Dry Run

Initially:

```text
count = 0
```

Create first object:

```text
count = 1
```

Create second object:

```text
count = 2
```

Create third object:

```text
count = 3
```

Final output:

```text
3
```

### Important Engineering Note

This simple counter is not automatically thread-safe.

If multiple threads create Student objects simultaneously, a plain `count++` can lose updates.

For concurrent counting, use appropriate synchronization or atomic types such as `AtomicInteger`.

---

# 🛠️ 16. Static Methods

### Definition

A static method is a method associated with the class rather than an individual object.

Example:

```java
class Calculator {

    static int add(int a, int b) {

        return a + b;

    }

}
```

Calling it:

```java
int result = Calculator.add(10, 20);
```

Output:

```text
30
```

Notice:

We did not create a Calculator object.

Why?

Because `add()` is static.

### Complete Program

```java
class Calculator {

    static int add(int a, int b) {

        return a + b;

    }

    static int multiply(int a, int b) {

        return a * b;

    }

}

public class Main {

    public static void main(String[] args) {

        System.out.println(Calculator.add(10, 20));

        System.out.println(Calculator.multiply(5, 4));

    }

}
```

Output:

```text
30
20
```

### Why Is main() Static?

You have already written:

```java
public static void main(String[] args)
```

The traditional Java application launcher can invoke this entry-point method without first creating an object of your Main class.

That's why the traditional main method is static.

---

# ⚠️ 17. Important Rules of Static Methods

### Rule 01 — Static Methods Can Directly Access Static Members

Correct:

```java
class Student {

    static String college = "ABC";

    static void displayCollege() {

        System.out.println(college);

    }

}
```

### Rule 02 — Static Methods Cannot Directly Access Instance Members

Incorrect:

```java
class Student {

    String name;

    static void display() {

        System.out.println(name);

    }

}
```

Compilation error!

Why?

Because a static method does not automatically have a current Student object.

### Correct Approach

```java
class Student {

    String name;

    static void display(Student student) {

        System.out.println(student.name);

    }

}
```

Calling:

```java
Student s1 = new Student();

s1.name = "Aman";

Student.display(s1);
```

### Rule 03 — Static Methods Cannot Use this

Incorrect:

```java
static void show() {

    System.out.println(this);

}
```

Compilation error!

### Rule 04 — Static Methods Can Be Overloaded

```java
class Calculator {

    static int add(int a, int b) {

        return a + b;

    }

    static double add(double a, double b) {

        return a + b;

    }

}
```

---

# 🧱 18. Static Blocks

Now comes another interesting concept.

Imagine your application needs to initialize some class-level information before the class is actively used.

Java provides static initialization blocks.

### Definition

A static block is a block of code used to initialize static state when the class is initialized.

### Syntax

```java
class Student {

    static {

        // Static initialization code

    }

}
```

### Example

```java
class Student {

    static String college;

    static {

        college = "ABC University";

        System.out.println("Static block executed");

    }

}

public class Main {

    public static void main(String[] args) {

        System.out.println(Student.college);

    }

}
```

Output:

```text
Static block executed
ABC University
```

### Why Did It Execute First?

The class is initialized before the relevant active use of its static field.

The static block executes during class initialization.

### Multiple Static Blocks

You can declare multiple static blocks.

```java
class Demo {

    static {

        System.out.println("Static Block 1");

    }

    static {

        System.out.println("Static Block 2");

    }

}
```

For a class, static field initializers and static blocks execute in textual order during class initialization.

### Important

Static blocks are not constructors.

They initialize class-level state.

They execute as part of class initialization, not every time an object is created.

---

# ⚖️ 19. Static vs Instance Members

This is a very important comparison.

| Static Members | Instance Members |
|---|---|
| Associated with the class | Associated with individual objects |
| One class-level member | Each object has its own instance state |
| Can be accessed using class name | Accessed through an object reference |
| Static methods cannot directly use `this` | Instance methods can use `this` |
| Static methods cannot directly access instance fields | Instance methods can access instance and static members |
| Useful for shared behavior and state | Useful for object-specific behavior and state |

### Example

```java
class Employee {

    String name;

    double salary;

    static String company = "Tech Solutions";

    void display() {

        System.out.println(name);

        System.out.println(salary);

        System.out.println(company);

    }

    static void displayCompany() {

        System.out.println(company);

    }

}
```

---

# ⏳ 20. Initialization Order in Java

Now let's understand what happens when an object is created.

This is important for interviews and debugging.

Consider:

```java
class Student {

    int age = 20;

    Student() {

        System.out.println("Constructor executed");

    }

}
```

When an object is created, Java follows a defined initialization process.

For a normal class instance, the simplified sequence is:

1. Memory for the object is allocated.
2. All instance fields receive default values.
3. The superclass initialization process executes.
4. The current class's instance field initializers and instance initializer blocks execute in textual order.
5. The constructor body executes.

This is a simplified view of the full superclass and constructor-chaining rules.

### Example

```java
class Student {

    int age = 20;

    {

        System.out.println("Instance block executed");

    }

    Student() {

        System.out.println("Constructor executed");

    }

}

public class Main {

    public static void main(String[] args) {

        Student s1 = new Student();

    }

}
```

Output:

```text
Instance block executed
Constructor executed
```

### Important

Instance initializer blocks execute as part of instance initialization before the constructor body.

They are not constructors.

---

# 🔬 21. Static and Instance Initialization Order

Let's combine everything.

```java
class Demo {

    static int a = 10;

    int b = 20;

    static {

        System.out.println("Static block");

    }

    {

        System.out.println("Instance block");

    }

    Demo() {

        System.out.println("Constructor");

    }

}

public class Main {

    public static void main(String[] args) {

        Demo d1 = new Demo();

        Demo d2 = new Demo();

    }

}
```

Output:

```text
Static block
Instance block
Constructor
Instance block
Constructor
```

### Why?

Static initialization happens once per class initialization.

Instance initialization happens for each newly created object.

### Visual Explanation

```text
CLASS INITIALIZATION

       |
       ▼

 Static field initializers

       |
       ▼

    Static blocks

       |
       ▼

 Class initialization complete


OBJECT CREATION

       |
       ▼

 Instance fields receive defaults

       |
       ▼

 Superclass initialization

       |
       ▼

 Instance field initializers

       |
       ▼

 Instance initializer blocks

       |
       ▼

 Constructor body
```

---

# 🧬 22. What Is Object Lifecycle?

Now imagine an object is born, works and eventually becomes eligible for cleanup.

This is called its lifecycle.

### Definition

Object lifecycle refers to the stages an object passes through from creation and initialization to becoming eligible for garbage collection and eventual memory reclamation.

Simple language:

Object ka janam → kaam → unreachable hona → memory cleanup. 😂

### Main Stages

1. Object creation.
2. Object initialization.
3. Object usage.
4. Object becoming unreachable.
5. Garbage collection eligibility.
6. Memory reclamation by the garbage collector.

### Stage 01 — Object Creation

```java
Student student1 = new Student();
```

A new object is created.

### Stage 02 — Initialization

Constructor and initialization logic execute.

```java
Student(String name) {

    this.name = name;

}
```

### Stage 03 — Object Usage

```java
student1.display();
```

The object performs operations.

### Stage 04 — Object Becomes Unreachable

```java
student1 = null;
```

If no other reachable reference points to the object, it may become eligible for garbage collection.

### Stage 05 — Garbage Collection

The JVM may reclaim memory occupied by eligible objects.

Important:

Garbage collection is not guaranteed to happen immediately.

---

# 🗑️ 23. What Is Garbage Collection?

### Definition

Garbage Collection (GC) is an automatic memory-management process through which the JVM identifies and reclaims memory occupied by objects that are no longer reachable.

Simple language:

JVM ka cleaning system! 🧹

Imagine your room is full of unused toys.

You no longer need some toys.

Someone comes and cleans the room.

Garbage collection performs a similar role for eligible objects.

### Example

```java
class Student {

    String name;

}

public class Main {

    public static void main(String[] args) {

        Student student1 = new Student();

        student1.name = "Aman";

        student1 = null;

    }

}
```

After:

```java
student1 = null;
```

The object may become unreachable if no other reachable reference points to it.

It becomes eligible for garbage collection.

### Important

Eligible does not mean immediately deleted.

The JVM controls when garbage collection happens.

---

# 🔍 24. How Does the JVM Identify Garbage?

Modern garbage collectors commonly use reachability analysis.

The JVM begins with a set of references called GC roots.

Examples of roots include:

- References in active thread stacks.
- References held by certain JVM structures.
- References from active threads and other runtime roots.

Objects reachable from these roots are considered live.

Objects that cannot be reached from the roots are eligible for reclamation.

### Visual Explanation

```text
             GC ROOT

                |
                ▼
            Object A
                |
                ▼
            Object B


          Object C

          Object D
```

Object A and B are reachable.

Object C and D are not reachable from the roots in this simplified example.

Therefore, C and D may be reclaimed.

### Important Technical Note

Garbage collection is not simply "delete objects whose reference count becomes zero."

Java's common garbage collectors use reachability analysis and can handle cyclic references.

Example:

```java
class Node {

    Node next;

}
```

Two objects may refer to each other.

If neither is reachable from GC roots, they can still be collected.

---

# ⚠️ 25. Can We Force Garbage Collection?

You may have seen:

```java
System.gc();
```

What does it do?

It requests that the JVM perform garbage collection.

Example:

```java
public class Main {

    public static void main(String[] args) {

        System.gc();

        System.out.println("Program running");

    }

}
```

Does this guarantee garbage collection?

No!

The JVM may ignore the request.

### Remember

`System.gc()` is a request or suggestion, not a guarantee.

Do not build application correctness around it.

---

# 🚫 26. What Is finalize()?

Older Java programs sometimes used a method called `finalize()`.

Example:

```java
protected void finalize() throws Throwable {

    System.out.println("Object cleanup");

}
```

It was associated with finalization before an object was reclaimed.

However, this approach has serious problems:

- Execution timing is unpredictable.
- It may never run before JVM termination.
- It can cause performance problems.
- It complicates garbage collection.
- It can introduce resource-management bugs.

### Modern Java Recommendation

The `finalize()` method was deprecated for removal in Java 9 and is deprecated for removal in modern Java releases.

Do not use it for resource management.

For resources such as files, sockets and database connections, use:

- `try-with-resources`.
- `AutoCloseable`.
- Explicit `close()` methods.

### Example

```java
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

public class Main {

    public static void main(String[] args) {

        try (
            BufferedReader reader =
                new BufferedReader(new FileReader("notes.txt"))
        ) {

            System.out.println(reader.readLine());

        } catch (IOException e) {

            System.out.println(e.getMessage());

        }

    }

}
```

The resource is automatically closed when execution leaves the try-with-resources statement.

This is proper resource management.

---

# 🧪 27. Practical Internship Lab — Bank Account System

Now comes your major practical task.

Your senior developer wants you to create a basic banking model.

### Requirements

Every account should have:

- Account holder name.
- Account number.
- Balance.

The system should also maintain:

- Bank name.
- Total number of accounts.

Methods:

- Deposit money.
- Withdraw money.
- Display account details.
- Display bank information.

### Complete Program

```java
class BankAccount {

    String accountHolder;

    long accountNumber;

    double balance;

    static String bankName = "Open Banking Ltd";

    static int totalAccounts = 0;

    BankAccount(String accountHolder, long accountNumber, double balance) {

        if (accountHolder == null || accountHolder.isBlank()) {

            throw new IllegalArgumentException(
                "Account holder name is required"
            );

        }

        if (accountNumber <= 0) {

            throw new IllegalArgumentException(
                "Invalid account number"
            );

        }

        if (balance < 0) {

            throw new IllegalArgumentException(
                "Initial balance cannot be negative"
            );

        }

        this.accountHolder = accountHolder;

        this.accountNumber = accountNumber;

        this.balance = balance;

        totalAccounts++;

    }

    void deposit(double amount) {

        if (amount <= 0) {

            System.out.println("Invalid deposit amount");

            return;

        }

        balance += amount;

        System.out.println("Deposit successful");

    }

    void withdraw(double amount) {

        if (amount <= 0) {

            System.out.println("Invalid withdrawal amount");

            return;

        }

        if (amount > balance) {

            System.out.println("Insufficient balance");

            return;

        }

        balance -= amount;

        System.out.println("Withdrawal successful");

    }

    void displayAccountDetails() {

        System.out.println("\nAccount Details");

        System.out.println("----------------");

        System.out.println("Bank: " + bankName);

        System.out.println("Holder: " + accountHolder);

        System.out.println("Account Number: " + accountNumber);

        System.out.println("Balance: " + balance);

    }

    static void displayBankInfo() {

        System.out.println("Bank: " + bankName);

        System.out.println("Total Accounts: " + totalAccounts);

    }

}

public class Main {

    public static void main(String[] args) {

        BankAccount account1 =
            new BankAccount("Aman", 1001, 5000);

        BankAccount account2 =
            new BankAccount("Rahul", 1002, 8000);

        account1.deposit(2000);

        account2.withdraw(1000);

        account1.displayAccountDetails();

        account2.displayAccountDetails();

        BankAccount.displayBankInfo();

    }

}
```

### Output

```text
Deposit successful
Withdrawal successful

Account Details
----------------
Bank: Open Banking Ltd
Holder: Aman
Account Number: 1001
Balance: 7000.0

Account Details
----------------
Bank: Open Banking Ltd
Holder: Rahul
Account Number: 1002
Balance: 7000.0

Bank: Open Banking Ltd
Total Accounts: 2
```

### Concepts Used

| Concept | Implementation |
|---|---|
| Class | `BankAccount` |
| Object | `account1`, `account2` |
| Constructor | `BankAccount(...)` |
| Parameterized Constructor | Name, account number and balance |
| `this` | Initializes current object |
| Static Variable | `bankName` |
| Static Counter | `totalAccounts` |
| Instance Method | `deposit()` |
| Instance Method | `withdraw()` |
| Static Method | `displayBankInfo()` |

### Production Engineering Warning

This is an educational model, not production banking software.

Real financial systems require:

- Monetary calculations using appropriate decimal arithmetic such as `BigDecimal`.
- Database transactions.
- Atomic balance updates.
- Authentication and authorization.
- Audit logging.
- Concurrency control.
- Fraud detection.
- Regulatory compliance.

Never use a simple `double` balance model for real financial transactions.

---

# 🏢 28. Industry Reality Check — Hypothetical Production Incident

## Scenario: Banking Application Creates Invalid Accounts

Imagine your company develops a banking application.

A developer creates an account like this:

```java
BankAccount account = new BankAccount();
```

Then manually assigns values:

```java
account.accountHolder = "Aman";

account.balance = -5000;
```

The system now contains an invalid account.

### Step 01 — Identify the Problem

Objects can be created without required information.

### Step 02 — Root Cause

The class does not enforce valid initialization.

### Step 03 — Solution

Use a parameterized constructor.

```java
BankAccount(
    String accountHolder,
    long accountNumber,
    double balance
) {

    if (balance < 0) {

        throw new IllegalArgumentException(
            "Balance cannot be negative"
        );

    }

    this.accountHolder = accountHolder;

    this.accountNumber = accountNumber;

    this.balance = balance;

}
```

### Step 04 — Testing

Test:

| Input | Expected Behavior |
|---|---|
| Valid name, positive account number, zero balance | Accept |
| Empty name | Reject |
| Negative account number | Reject |
| Negative balance | Reject |
| Null name | Reject |

### Step 05 — Engineering Lesson

Constructors are an important place to establish valid initial object state.

A well-designed object should not be allowed to enter an invalid state unnecessarily.

### Career Connection

Constructor design and object initialization are important in:

- Android application development.
- Backend systems.
- Financial software.
- Database applications.
- Enterprise Java development.
- API design.

---

# ⚠️ 29. Common Beginner Mistakes

Let's debug some common errors.

## Mistake 01 — Giving a Constructor a Return Type

Incorrect:

```java
class Student {

    void Student() {

        System.out.println("Hello");

    }

}
```

This is a method, not a constructor.

Correct:

```java
class Student {

    Student() {

        System.out.println("Hello");

    }

}
```

## Mistake 02 — Assuming Default Constructor Always Exists

Incorrect assumption:

"Java always creates a no-argument constructor."

No!

The compiler supplies a default constructor only when no constructor is declared.

## Mistake 03 — Using this() Anywhere

Incorrect:

```java
Student() {

    System.out.println("Hello");

    this("Aman");

}
```

Correct:

```java
Student() {

    this("Aman");

    System.out.println("Hello");

}
```

## Mistake 04 — Using this Inside Static Methods

Incorrect:

```java
static void display() {

    System.out.println(this);

}
```

Static methods do not have a current object.

## Mistake 05 — Accessing Instance Fields Directly From Static Methods

Incorrect:

```java
class Student {

    String name;

    static void display() {

        System.out.println(name);

    }

}
```

Pass an object reference or use an instance method instead.

## Mistake 06 — Assuming System.gc() Guarantees Collection

Incorrect assumption:

```java
System.gc();
```

"The object will definitely be deleted now."

No!

It only requests garbage collection.

## Mistake 07 — Using finalize() for Cleanup

Avoid finalization.

Use explicit resource management and try-with-resources.

---

# 🧰 30. Professional Coding Practices

### Rule 01 — Initialize Required Fields in Constructors

Bad:

```java
BankAccount account = new BankAccount();

account.accountHolder = "Aman";

account.balance = 5000;
```

Better:

```java
BankAccount account =
    new BankAccount("Aman", 1001, 5000);
```

### Rule 02 — Validate Constructor Parameters

Do not accept invalid data blindly.

### Rule 03 — Use Constructor Chaining

Avoid repeated initialization logic.

### Rule 04 — Use this for Clear Field Assignment

```java
this.name = name;
```

### Rule 05 — Keep Static State Minimal

Shared mutable state can create concurrency and testing problems.

### Rule 06 — Access Static Members Through Class Names

```java
Student.college;
```

### Rule 07 — Do Not Depend on Garbage Collection Timing

GC is automatic but not deterministic.

### Rule 08 — Use Proper Resource Management

Use try-with-resources for resources that implement `AutoCloseable`.

---

# 🎓 31. AKTU Semester Examination Preparation

## Important 2-Mark Questions

1. Define constructor.
2. What is a default constructor?
3. What is a no-argument constructor?
4. Define parameterized constructor.
5. What is constructor overloading?
6. What is constructor chaining?
7. What is the `this` keyword?
8. Differentiate between `this` and `this()`.
9. Define static variable.
10. Define static method.
11. What is a static block?
12. What is garbage collection?
13. What is object lifecycle?
14. What does `System.gc()` do?
15. Why is `finalize()` discouraged?

## Important 5-Mark Questions

1. Explain constructors with an example.
2. Differentiate between default and no-argument constructors.
3. Explain parameterized constructors.
4. Explain constructor overloading.
5. Explain constructor chaining using `this()`.
6. Explain the uses of the `this` keyword.
7. Differentiate between `this` and `this()`.
8. Explain static variables and static methods.
9. Explain static blocks.
10. Explain object initialization order.
11. Explain garbage collection.
12. Explain the object lifecycle.

## Important 10-Mark Questions

1. Explain constructors in Java and their types with suitable examples.
2. Explain constructor overloading and constructor chaining.
3. Explain the `this` keyword and its applications.
4. Differentiate between default, no-argument and parameterized constructors.
5. Explain static variables, methods and blocks with examples.
6. Differentiate between static and instance members.
7. Explain object initialization order in Java.
8. Explain object lifecycle and garbage collection.
9. Write a Java program demonstrating constructor overloading.
10. Write a Java program demonstrating static members and object counting.
11. Explain the role of constructors in object initialization.

### AKTU Answer-Writing Strategy

For a 10-mark constructor question:

1. Definition.
2. Characteristics.
3. Types.
4. Syntax.
5. Java program.
6. Output.
7. Advantages.
8. Applications.

For garbage collection:

1. Definition.
2. Object reachability.
3. Eligibility for collection.
4. GC roots.
5. `System.gc()`.
6. Limitations.
7. Practical importance.

---

# 🧪 32. Internship Assignments

Your senior developer has assigned three tasks.

Do not simply copy the solutions.

Design the class first.

## 🟢 Assignment 01 — Beginner

### Task: Student Initialization System

Create a Student class.

Fields:

- Name.
- Age.
- Course.
- Roll number.

Constructors:

1. No-argument constructor.
2. Constructor accepting name.
3. Constructor accepting name and age.
4. Constructor accepting all fields.

Requirements:

- Use constructor overloading.
- Use `this`.
- Use constructor chaining.
- Display student details.

Skills tested:

- Constructors.
- Parameters.
- `this`.
- Constructor overloading.

## 🟡 Assignment 02 — Intermediate

### Task: Employee Management System

Create an Employee class.

Fields:

- Employee ID.
- Name.
- Department.
- Salary.

Static members:

- Company name.
- Employee counter.

Constructors:

- No-argument constructor.
- Parameterized constructor.

Methods:

- Display employee information.
- Calculate annual salary.
- Display company information.

Requirements:

- Validate salary.
- Use `this`.
- Use static variables.
- Use static methods.
- Create at least five Employee objects.

Skills tested:

- Object initialization.
- Constructor design.
- Static members.
- Class-level state.

## 🔴 Assignment 03 — Engineering Challenge

### Task: Bank Account Management System

Create a BankAccount class.

Fields:

- Account holder.
- Account number.
- Balance.
- Account type.

Static members:

- Bank name.
- Total account count.

Constructors:

- No-argument constructor.
- Parameterized constructor.
- Constructor chaining.

Methods:

- Deposit.
- Withdraw.
- Display details.
- Display total accounts.

Requirements:

- Validate input.
- Prevent negative balances.
- Use `this`.
- Use static fields.
- Test multiple objects.
- Test invalid data.
- Demonstrate independent object state.
- Explain when objects become eligible for garbage collection.

Engineering challenge:

Explain why a static collection containing references to BankAccount objects can prevent those objects from becoming garbage-collection eligible.

Skills tested:

- Object initialization.
- Constructor design.
- Static state.
- Object lifecycle.
- Memory management.
- Testing.

---

# 🧠 33. Final Knowledge Check

Answer without looking at the notes.

1. What is a constructor?
2. Why do we need constructors?
3. What is the difference between a constructor and a method?
4. What is a default constructor?
5. What is a no-argument constructor?
6. What is a parameterized constructor?
7. When does the compiler supply a default constructor?
8. What is constructor overloading?
9. What is constructor chaining?
10. What does `this()` do?
11. Why must `this()` be the first constructor invocation statement?
12. What is the `this` keyword?
13. What is the difference between `this` and `this()`?
14. Why can't static methods directly access instance fields?
15. What is a static variable?
16. What is a static method?
17. What is a static block?
18. How many times does a class's static initialization normally occur per class initialization?
19. What is object initialization order?
20. What is object lifecycle?
21. What is garbage collection?
22. What are GC roots?
23. What does it mean for an object to be unreachable?
24. Does `System.gc()` guarantee garbage collection?
25. Why should `finalize()` not be used for resource management?

---

# 🏁 34. Internship Day 14 — Completion Checklist

| Skill | Expected Ability |
|---|---|
| Constructor | Understand object initialization |
| Default Constructor | Understand compiler-provided constructor |
| No-Argument Constructor | Write explicit no-argument constructor |
| Parameterized Constructor | Initialize objects with input |
| Constructor Overloading | Define multiple constructors |
| Constructor Chaining | Use `this()` |
| this Keyword | Refer to current object |
| Static Variables | Understand class-level state |
| Static Methods | Create class-level operations |
| Static Blocks | Initialize static state |
| Initialization Order | Understand object creation sequence |
| Object Lifecycle | Understand object stages |
| Garbage Collection | Understand reachability |
| System.gc() | Understand its limitations |
| Resource Management | Use try-with-resources |
| Validation | Prevent invalid object state |

---

# 🎉 Congratulations, Junior Java Developer!

Today you learned how Java objects are initialized and managed.

You now understand:

- Constructors.
- Default constructors.
- No-argument constructors.
- Parameterized constructors.
- Constructor overloading.
- Constructor chaining.
- `this`.
- `this()`.
- Static variables.
- Static methods.
- Static blocks.
- Initialization order.
- Object lifecycle.
- Garbage collection.
- Reachability.
- Resource management.

### 🏅 Remember These Five Things

**1. Constructor**

```java
Student(String name) {

    this.name = name;

}
```

Initializes an object.

**2. Constructor Chaining**

```java
Student() {

    this("Unknown");

}
```

Calls another constructor in the same class.

**3. Current Object**

```java
this.name = name;
```

Refers to the current object's field.

**4. Static Variable**

```java
static String college = "ABC University";
```

Represents class-level state.

**5. Garbage Collection**

```java
System.gc();
```

Requests garbage collection but does not guarantee immediate cleanup.

### 🧠 The Engineering Mindset

A beginner creates objects.

A programmer initializes objects.

An engineer ensures objects begin in valid states, have clear responsibilities and do not depend on unreliable resource-cleanup behavior.

**That is the mindset we are building.** 🚀

---

# 🚀 NEXT INTERNSHIP DAY

## Chapter 15 — Encapsulation, Access Modifiers & Packages

Imagine someone can directly execute:

```java
account.balance = -1000000;
```

Your banking application is finished! 💀😂

The problem?

Anyone with access to the field can modify it without following your business rules.

We need data protection.

In Chapter 15, we will learn:

- Encapsulation.
- Data hiding.
- `private`.
- `public`.
- `protected`.
- Default access.
- Getters and setters.
- Validation through setters.
- Packages.
- Import statements.
- Package organization.
- Access-control rules.
- Practical secure BankAccount design.

**Next day, we will teach our objects how to protect their secrets!** 🔐💻
