# 🧩 Module 21 — Composition, Aggregation and Association

> **Stage IV — Inheritance and Polymorphism** 🚀  
> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering** 💻  
> **Module ID:** `STAGE-IV-M21`  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development  
> **Technical Track:** Object relationships, object ownership, composition, aggregation and association  
> **Professional Track:** Domain relationship modelling and software architecture

---

# 🌟 1. Module Introduction

Imagine you are developing a University Management System. 🎓

Your university contains:

- Departments.
- Teachers.
- Students.
- Courses.
- Classrooms.
- Libraries.
- Laboratories.

Now think about how these things are connected. 🤔

A university has departments.

A department has teachers.

A teacher teaches courses.

A student enrols in courses.

A classroom contains furniture.

But are all these relationships the same?

Absolutely not! 😭

Consider these questions:

1. If a department is deleted, should its teachers automatically disappear?
2. If a university is deleted, should its departments disappear?
3. If a student leaves a course, should the course itself be deleted?
4. If a teacher leaves a department, should the teacher object stop existing?
5. If a car is destroyed, what happens to its internally owned engine object?

These questions introduce three fundamental object-oriented relationships:

1. **Association** — objects are connected or interact.
2. **Aggregation** — objects participate in a whole-part relationship while the parts can exist independently.
3. **Composition** — a stronger whole-part relationship involving ownership and lifecycle dependency.

We will also study the broader concept of composition as an architectural technique for building software from collaborating components.

## 🧠 Our visual memory trick

Imagine a university.

```text
             UNIVERSITY
                  |
                  |
             DEPARTMENTS
                  |
                  |
               TEACHERS
                  |
                  |
                COURSES
                  |
                  |
               STUDENTS
```

The diagram represents a domain, but the actual relationships must be analysed individually.

Here is the important difference:

| Relationship | Everyday Analogy |
|---|---|
| Association | A teacher teaches a student |
| Aggregation | A department has teachers |
| Composition | A house owns its rooms as parts of its structure |

These are conceptual examples; the exact ownership rules depend on the system being designed.

## 🎯 Learning Objectives

By completing this module, you should be able to:

1. Explain object relationships.
2. Understand association.
3. Understand one-to-one association.
4. Understand one-to-many association.
5. Understand many-to-many association.
6. Understand multiplicity and cardinality.
7. Understand aggregation.
8. Understand composition.
9. Differentiate aggregation and composition.
10. Understand dependency relationships.
11. Differentiate inheritance and composition.
12. Understand object ownership.
13. Understand object lifecycle relationships.
14. Represent relationships using UML.
15. Implement relationships in C++.
16. Implement relationships in Python.
17. Compare relationship modelling across languages.
18. Design professional domain models.
19. Avoid incorrect ownership assumptions.
20. Build a relationship-driven software system.

---

# 📚 2. Prerequisites and Knowledge Connections

This module builds on earlier concepts.

| Previous Module | Connection |
|---|---|
| Module 01 — Introduction to OOP | Objects interact with other objects |
| Module 02 — Programming Paradigms | Software organisation |
| Module 03 — Objects, Identity, State and Behaviour | Object identity and references |
| Module 04 — Four Pillars of OOP | Encapsulation and inheritance |
| Module 05 — Object-Oriented Analysis | Domain modelling |
| Module 06 — Choosing Programming Paradigms | Selecting appropriate models |
| Module 07 — Classes and Objects | Object creation |
| Module 08 — Encapsulation | Controlled object access |
| Module 09 — Constructors | Object initialisation |
| Module 10 — Object Lifetime | Lifecycle management |
| Module 11 — Static and Instance Members | Object and class state |
| Module 12 — ADTs and Invariants | Valid object states |
| Modules 13–18 — Lifecycle and Memory | Ownership and resource management |
| Module 19 — Inheritance | IS-A relationships |
| Module 20 — Interfaces and Mixins | Collaboration through contracts |

### The important transition

Module 19 taught:

**A Student IS A Person.**

Module 20 taught:

**A Smartphone can implement Camera and Network capabilities.**

Module 21 teaches:

**A Student enrols in a Course, a Department has Teachers, and a University contains Departments.**

We are moving from class hierarchies to object relationships. 🧠

---

# 🏙️ 3. Real-World Problem — Building a University System

Suppose the university gives you this requirement:

> Develop software that manages universities, departments, students, teachers, courses and classrooms.

At first, you might create separate classes.

```text
University
Department
Student
Teacher
Course
Classroom
```

But creating classes is only half the work.

We must also determine how they interact.

### Example domain relationships

| Object A | Relationship | Object B |
|---|---|---|
| University | Contains | Department |
| Department | Has | Teachers |
| Teacher | Teaches | Course |
| Student | Enrols in | Course |
| Department | Uses | Classroom |
| Student | Belongs to | Department |

These relationships are the foundation of the system's domain model.

### What happens if we ignore relationships?

We might create objects that have no meaningful connection.

For example:

```text
STUDENT

Name: Aman
Roll Number: 101


COURSE

Name: Data Structures
Code: CS301
```

Both objects exist, but how does the system know that Aman is enrolled in Data Structures?

We need to represent the relationship.

```text
STUDENT                    COURSE
   |                          |
   |                          |
   +------ ENROLMENT ---------+
```

Now the application can represent the fact that a particular student is enrolled in a particular course.

💡 **Engineering insight:** A software system is not merely a collection of classes. It is a network of objects connected through meaningful relationships.

---

# 🧩 4. Understanding Object Relationships

## 4.1 What is an object relationship?

An object relationship describes how two or more objects are connected, associated, owned, used or dependent on one another.

Consider:

```cpp
class Student {
};

class Course {
};
```

These two classes are independent declarations.

But suppose a student enrols in a course.

We need a way to represent that connection.

```cpp
class Student {
public:
    void enrolInCourse(Course& course);
};
```

The student now interacts with a course object.

This is a relationship between objects.

## 4.2 Why do relationships matter?

They help us understand:

- Which objects communicate.
- Which objects own other objects.
- Which objects can exist independently.
- Which objects depend on other objects.
- Which objects should be created together.
- Which objects should be destroyed together.
- How data flows through a system.

### Relationship map

```text
       OBJECT A
          |
          |
      RELATIONSHIP
          |
          |
       OBJECT B
```

The relationship has its own meaning and rules.

---

# 🔗 5. Association

## 5.1 Definition

**Association** is a structural relationship between independent objects that indicates they are connected or interact with one another.

In simple words:

Two objects know about, communicate with or participate in a relationship with each other.

Neither object must necessarily own the other.

### Everyday example

A teacher teaches a student.

```text
       TEACHER
           |
           |
        TEACHES
           |
           |
        STUDENT
```

The teacher and student can exist independently.

If the teacher leaves the university, the student does not automatically disappear.

If the student graduates, the teacher object does not automatically disappear.

That is why this is a good conceptual example of association.

## 5.2 Association in C++

```cpp
#include <iostream>
#include <string>
using namespace std;

class Student;

class Teacher {
public:
    string name;

    Teacher(string n) : name(n) {}

    void teach(Student& student);
};

class Student {
public:
    string name;

    Student(string n) : name(n) {}
};

void Teacher::teach(Student& student) {
    cout << name << " teaches "
         << student.name << endl;
}

int main() {
    Teacher t("Rahul");
    Student s("Aman");

    t.teach(s);

    return 0;
}
```

### Output

```text
Rahul teaches Aman
```

### What happened?

1. A teacher object was created.
2. A student object was created.
3. The teacher received a reference to the student.
4. The teacher interacted with the student.
5. Both objects remained independently owned.

The reference used in the example is non-owning.

The program does not transfer ownership of the student to the teacher.

## 5.3 Association in Python

```python
class Student:

    def __init__(self, name):
        self.name = name


class Teacher:

    def __init__(self, name):
        self.name = name

    def teach(self, student):
        print(f"{self.name} teaches {student.name}")


teacher = Teacher("Rahul")
student = Student("Aman")

teacher.teach(student)
```

Output:

```text
Rahul teaches Aman
```

Python passes an object reference to the method.

The teacher uses the student object without automatically becoming its owner.

---

# 🔢 6. Types of Association

Association can describe different relationship cardinalities.

Cardinality tells us how many objects may participate in a relationship.

The most important patterns are:

1. One-to-one.
2. One-to-many.
3. Many-to-one.
4. Many-to-many.

## 6.1 One-to-One Association

One object is associated with one other object.

### Example

A person has one university identification card in a simplified system.

```text
PERSON  1 ───────── 1  ID CARD
```

Interpretation:

- One person is associated with one ID card.
- One ID card belongs to one person.

The exact cardinality depends on the business rules.

### C++ example

```cpp
#include <iostream>
#include <string>
using namespace std;

class IDCard {
public:
    string cardNumber;

    IDCard(string number) : cardNumber(number) {}
};

class Person {
public:
    string name;
    IDCard* card;

    Person(string n, IDCard* c)
        : name(n), card(c) {}

    void display() {
        cout << name << endl;
        cout << card->cardNumber << endl;
    }
};

int main() {
    IDCard card("UNI101");
    Person person("Aman", &card);

    person.display();

    return 0;
}
```

**Important:** This example uses a non-owning pointer. The `IDCard` object must remain alive while `Person` accesses it. Production code should make that lifetime contract explicit and avoid uncontrolled raw-pointer ownership.

## 6.2 One-to-Many Association

One object is associated with multiple other objects.

### Example

One teacher teaches multiple students.

```text
              TEACHER
                 |
        +--------+--------+
        |        |        |
        ▼        ▼        ▼
      STUDENT STUDENT  STUDENT
```

UML notation:

```text
TEACHER  1 ───────── 0..* STUDENT
```

`0..*` means zero or more.

### Python example

```python
class Student:

    def __init__(self, name):
        self.name = name


class Teacher:

    def __init__(self, name):
        self.name = name
        self.students = []

    def add_student(self, student):
        self.students.append(student)

    def display_students(self):
        for student in self.students:
            print(student.name)


teacher = Teacher("Rahul")

s1 = Student("Aman")
s2 = Student("Riya")
s3 = Student("Karan")

teacher.add_student(s1)
teacher.add_student(s2)
teacher.add_student(s3)

teacher.display_students()
```

Output:

```text
Aman
Riya
Karan
```

The teacher maintains references to several student objects.

This example represents association; the list itself does not automatically imply ownership.

## 6.3 Many-to-One Association

Multiple students may belong to one department.

```text
STUDENT  * ───────── 1  DEPARTMENT
```

For example:

```text
Aman   ──┐
Riya   ──┼── COMPUTER SCIENCE
Karan  ──┘
```

## 6.4 Many-to-Many Association

Multiple students can enrol in multiple courses.

A course can contain multiple students.

```text
       STUDENTS                 COURSES

       Aman  ────────────────   DSA
         |                       |
         |                       |
       Python                 OS
         |                       |
       Riya  ────────────────   DSA
```

A cleaner conceptual diagram:

```text
STUDENT  * ───────── *  COURSE
```

### Why is this interesting?

Suppose we need to store additional information about enrolment:

- Enrolment date.
- Grade.
- Attendance.
- Status.
- Semester.

Where should we store this information?

It does not naturally belong only to the student or only to the course.

The relationship itself has data.

This suggests introducing an intermediate entity.

---

# 🧠 7. Association Class and the Enrolment Entity

Consider:

```text
STUDENT  * ─────── *  COURSE
```

We need additional information about each student's enrolment.

We can model it like this:

```text
          STUDENT
              |
              |
              ▼
          ENROLMENT
              |
              |
              ▼
            COURSE
```

A more precise UML-style model:

```text
STUDENT  1 ───── 0..* ENROLMENT
COURSE   1 ───── 0..* ENROLMENT
```

Each enrolment connects one student to one course.

A student may have multiple enrolments.

A course may have multiple enrolments.

### C++ implementation

```cpp
#include <iostream>
#include <string>
using namespace std;

class Student {
public:
    string name;

    Student(string n) : name(n) {}
};

class Course {
public:
    string title;

    Course(string t) : title(t) {}
};

class Enrolment {
public:
    Student* student;
    Course* course;
    string semester;

    Enrolment(
        Student& s,
        Course& c,
        string sem
    ) : student(&s), course(&c), semester(sem) {}

    void display() {
        cout << student->name
             << " enrolled in "
             << course->title
             << " during "
             << semester << endl;
    }
};

int main() {
    Student s("Aman");
    Course c("Data Structures");

    Enrolment e(s, c, "Semester 3");

    e.display();

    return 0;
}
```

Output:

```text
Aman enrolled in Data Structures during Semester 3
```

### Why is this design useful?

The `Enrolment` object represents the relationship between two independent entities.

It can now maintain its own state.

This is useful in:

- University management.
- E-commerce orders.
- Booking systems.
- Banking transactions.
- Subscription management.
- Healthcare appointments.

💡 **Professional insight:** When a relationship has its own attributes, behaviour or lifecycle, consider modelling it as a separate domain entity.

---

# 🔢 8. Multiplicity and Cardinality

Now let's understand an important UML concept.

**Multiplicity** specifies how many instances of one class may participate in a relationship with instances of another class.

Common multiplicities:

| Notation | Meaning |
|---|---|
| `1` | Exactly one |
| `0..1` | Zero or one |
| `0..*` | Zero or more |
| `1..*` | One or more |
| `2..5` | At least two and at most five |
| `*` | Many, commonly used as shorthand for `0..*` |

### Example 1 — Person and ID Card

```text
PERSON  1 ───────── 1  ID CARD
```

### Example 2 — Department and Teachers

```text
DEPARTMENT  1 ───── 0..*  TEACHER
```

### Example 3 — Student and Course

```text
STUDENT  0..* ───── 0..*  COURSE
```

### Visual memory trick

```text
1       = ONE
0..1    = OPTIONAL
0..*    = ANY NUMBER, INCLUDING ZERO
1..*    = AT LEAST ONE
2..5    = BETWEEN TWO AND FIVE
```

### Important distinction

Cardinality and multiplicity are closely related modelling terms.

In UML, multiplicity is the formal notation used at association ends to express permitted counts.

Do not assume that every association automatically has a one-to-one relationship.

---

# 🧺 9. Aggregation

Now let's understand the second major relationship.

## 9.1 Definition

**Aggregation** is a specialised form of association representing a whole-part relationship in which the part can exist independently of the whole.

In simpler language:

A whole contains or groups parts, but the parts do not necessarily depend on the whole for their existence.

### Everyday example

A department has teachers.

```text
       DEPARTMENT
            ◇
            |
            |
         TEACHER
```

The hollow diamond represents aggregation in UML.

Imagine the department is reorganised or deleted.

The teacher can still exist as a person and may be assigned to another department.

Therefore, the teacher's lifetime is not necessarily controlled by the department.

### Important

Aggregation is a domain modelling relationship.

It does not automatically require a particular programming-language memory mechanism.

## 9.2 C++ example

```cpp
#include <iostream>
#include <vector>
#include <string>
using namespace std;

class Teacher {
public:
    string name;

    Teacher(string n) : name(n) {}
};

class Department {
private:
    vector<Teacher*> teachers;

public:
    void addTeacher(Teacher& teacher) {
        teachers.push_back(&teacher);
    }

    void displayTeachers() {
        for (Teacher* teacher : teachers) {
            cout << teacher->name << endl;
        }
    }
};

int main() {
    Teacher t1("Rahul");
    Teacher t2("Neha");

    Department department;

    department.addTeacher(t1);
    department.addTeacher(t2);

    department.displayTeachers();

    return 0;
}
```

### What is happening?

- Teacher objects are created independently.
- Department stores non-owning pointers to teachers.
- Department does not create or destroy the teacher objects.
- The teacher objects remain independently owned.

### Important lifetime condition

The teachers must remain alive while the department uses those pointers.

A production design must enforce or document this lifetime requirement.

A raw pointer does not automatically guarantee that the referenced object still exists.

## 9.3 Python example

```python
class Teacher:

    def __init__(self, name):
        self.name = name


class Department:

    def __init__(self, name):
        self.name = name
        self.teachers = []

    def add_teacher(self, teacher):
        self.teachers.append(teacher)


teacher1 = Teacher("Rahul")
teacher2 = Teacher("Neha")

department = Department("CSE")

department.add_teacher(teacher1)
department.add_teacher(teacher2)

for teacher in department.teachers:
    print(teacher.name)
```

Python variables and collections hold references to objects.

The department's list contains references to the teacher objects.

This example illustrates the intended domain relationship, but Python's garbage collector manages object reachability rather than enforcing UML aggregation semantics.

## 9.4 Aggregation example from other domains

| Whole | Part |
|---|---|
| Department | Teacher |
| Team | Player |
| Library | Book |
| University | Student |
| Project | Employee |
| Playlist | Song |

These are possible aggregation models, provided the business rules permit independent existence of the parts.

For example, a library catalogue record and a physical book copy may need separate modelling.

---

# 🏠 10. Composition

Now comes the third and strongest whole-part relationship.

## 10.1 Definition

**Composition** is a strong form of whole-part association in which the whole conceptually owns its parts and controls their lifecycle.

In simpler language:

The part is modelled as belonging to the whole, and its lifecycle is dependent on that whole according to the system's ownership rules.

### Everyday example

A house contains rooms.

```text
          HOUSE
            ◆
            |
            |
           ROOM
```

The filled diamond represents composition in UML.

In a simplified building model, rooms are treated as structural parts of a particular house.

If the house is removed from the system, its room objects are generally removed with it.

### Visualisation

```text
             HOUSE
        ┌───────────────┐
        │               │
        │   ROOM 1      │
        │               │
        │   ROOM 2      │
        │               │
        │   ROOM 3      │
        │               │
        └───────────────┘

       WHOLE OWNS ITS PARTS
```

### Important clarification

Composition does not mean that a part must be physically impossible to exist independently in every real-world interpretation.

It describes a strong ownership and lifecycle relationship in the model.

The domain's lifecycle rules determine whether composition is appropriate.

## 10.2 C++ implementation

A common way to model composition in C++ is by storing component objects directly inside the owning object.

```cpp
#include <iostream>
#include <string>
using namespace std;

class Engine {
public:
    Engine() {
        cout << "Engine created\n";
    }

    ~Engine() {
        cout << "Engine destroyed\n";
    }

    void start() {
        cout << "Engine started\n";
    }
};

class Car {
private:
    Engine engine;

public:
    Car() {
        cout << "Car created\n";
    }

    ~Car() {
        cout << "Car destroyed\n";
    }

    void startCar() {
        engine.start();
    }
};

int main() {
    Car car;

    car.startCar();

    return 0;
}
```

### Output

```text
Engine created
Car created
Engine started
Car destroyed
Engine destroyed
```

### Why does this happen?

The `Engine` object is a data member of `Car`.

Its lifetime is tied to the containing `Car` object's lifetime.

Construction:

```text
ENGINE CREATED
      |
      ▼
CAR CONSTRUCTOR
      |
      ▼
CAR READY
```

Destruction:

```text
CAR DESTRUCTOR
      |
      ▼
ENGINE DESTROYED
```

The member subobject is destroyed automatically after the destructor body finishes.

### Important C++ rule

For ordinary non-static data members:

- Members are constructed in declaration order.
- Members are destroyed in reverse declaration order.

This connects directly to Modules 09 and 10.

## 10.3 Composition using `std::unique_ptr`

Composition can also be represented using exclusive dynamic ownership.

```cpp
#include <iostream>
#include <memory>
using namespace std;

class Engine {
public:
    void start() {
        cout << "Engine started\n";
    }
};

class Car {
private:
    unique_ptr<Engine> engine;

public:
    Car()
        : engine(make_unique<Engine>()) {}

    void startCar() {
        engine->start();
    }
};

int main() {
    Car car;

    car.startCar();

    return 0;
}
```

The `Car` object exclusively owns the engine through `unique_ptr`.

When the `Car` is destroyed, its `unique_ptr` member releases the engine.

This is a useful implementation of composition when dynamic allocation is required.

However, ownership should always be justified by the design.

## 10.4 Python example

```python
class Engine:

    def start(self):
        print("Engine started")


class Car:

    def __init__(self):
        self.engine = Engine()

    def start_car(self):
        self.engine.start()


car = Car()

car.start_car()
```

Here, the car creates and retains a reference to its engine component.

Python does not enforce exclusive ownership merely because one object creates another.

If another reference to the engine exists, that engine may remain reachable after the car is destroyed.

Therefore, this is an architectural composition example, not a language-enforced equivalent of C++ `unique_ptr`.

---

# ⚖️ 11. Aggregation vs Composition

This is one of the most important examination and engineering comparisons.

| Property | Aggregation | Composition |
|---|---|---|
| Relationship | Weak whole-part | Strong whole-part |
| UML symbol | Hollow diamond | Filled diamond |
| Ownership | Parts are independently owned or managed | Whole owns or controls parts |
| Lifecycle | Part can outlive whole | Part lifecycle is tied to whole in the model |
| Independence | Part can exist independently | Part is modelled as dependent on whole |
| Example | Department and Teacher | Car and its owned Engine component |
| Typical C++ representation | Non-owning reference or pointer | Value member or owning smart pointer |
| Lifecycle coupling | Lower | Higher |

### Visual comparison

```text
AGGREGATION
───────────

       DEPARTMENT
            ◇
            |
            |
         TEACHER

Teacher can exist independently.


COMPOSITION
───────────

           CAR
            ◆
            |
            |
          ENGINE

Car owns its Engine component.
```

### Memory trick

- **Aggregation:** Has a part, but does not necessarily own its lifetime. 🧺
- **Composition:** Owns a part and controls its lifecycle. 🏠

---

# 🔍 12. Association vs Aggregation vs Composition

Let's compare all three.

| Property | Association | Aggregation | Composition |
|---|---|---|---|
| General relationship | Connection | Whole-part | Strong whole-part |
| Ownership implication | None required | Weak or independent ownership | Strong ownership |
| Independent existence | Usually possible | Yes | Not independent within the model's lifecycle rules |
| UML representation | Solid line | Hollow diamond | Filled diamond |
| Example | Teacher teaches Student | Department has Teacher | Car owns Engine component |
| Lifecycle dependency | Not required | Not required | Central to the relationship |

### One important UML principle

Aggregation and composition are both specialised forms of association.

```text
              ASSOCIATION
                   |
          +--------+--------+
          |                 |
          ▼                 ▼
     AGGREGATION        COMPOSITION
      ◇                     ◆
```

Association is the broad relationship category.

Aggregation and composition add whole-part meaning and different ownership semantics.

---

# 🧠 13. The Most Important Question: Who Owns the Object?

This is where the topic connects to real software engineering.

Consider:

```cpp
Teacher teacher("Rahul");
Department department;
```

Now the department stores a pointer to the teacher.

```cpp
department.addTeacher(teacher);
```

Who owns the teacher?

The answer depends on the design.

In this example, the local scope owns the teacher object.

The department merely refers to it.

### Ownership model

```text
MAIN SCOPE
    |
    +-------- owns --------> TEACHER
    |
    +-------- owns --------> DEPARTMENT
                                |
                                |
                            references
                                |
                                ▼
                             TEACHER
```

The department is not the teacher's owner.

### Composition ownership model

```text
MAIN SCOPE
    |
    +-------- owns --------> CAR
                                |
                                |
                             owns
                                |
                                ▼
                              ENGINE
```

The `Car` object owns its engine component.

### Why ownership matters

Incorrect ownership can cause:

- Memory leaks.
- Dangling references.
- Double deletion.
- Use-after-free.
- Invalid object states.
- Unexpected lifecycle behaviour.

These are particularly important in C++ systems programming.

---

# 🔗 14. Dependency Relationship

Association, aggregation and composition are not the only relationships in UML.

Another important concept is dependency.

## 14.1 Definition

A **dependency** represents a relationship in which one element uses or relies on another element.

A change in the supplier element may affect the dependent element.

### Example

A `ReportGenerator` uses a `Printer`.

```text
REPORT GENERATOR
       |
       | uses
       ▼
     PRINTER
```

The report generator may receive a printer object as a method parameter.

### C++ example

```cpp
#include <iostream>
using namespace std;

class Printer {
public:
    void print() {
        cout << "Printing report\n";
    }
};

class ReportGenerator {
public:
    void generate(Printer& printer) {
        printer.print();
    }
};

int main() {
    Printer printer;
    ReportGenerator report;

    report.generate(printer);

    return 0;
}
```

The report generator temporarily uses the printer.

It does not necessarily store or own it.

### UML notation

Dependency is commonly shown as a dashed arrow.

```text
REPORT GENERATOR - - - - > PRINTER
```

### Association vs dependency

| Association | Dependency |
|---|---|
| Structural relationship | Usage relationship |
| Often represented by a persistent link | Often temporary or operation-level use |
| May be stored as a member/reference | May exist through parameters, local variables or method calls |
| Usually a solid line in UML | Usually a dashed arrow in UML |

The distinction depends on the model's purpose and level of detail.

---

# 🏗️ 15. Composition vs Inheritance

This comparison is extremely important.

## 15.1 Inheritance

```text
DOG IS AN ANIMAL
```

A dog is a specialised type of animal.

```cpp
class Animal {
public:
    void eat() {}
};

class Dog : public Animal {
};
```

## 15.2 Composition

```text
CAR HAS AN ENGINE
```

A car contains an engine.

```cpp
class Engine {
public:
    void start() {}
};

class Car {
private:
    Engine engine;
};
```

### Visual comparison

```text
INHERITANCE

       ANIMAL
          ▲
          |
          |
         DOG

       IS-A


COMPOSITION

          CAR
           ◆
           |
           |
         ENGINE

         HAS-A
```

### Comparison

| Feature | Inheritance | Composition |
|---|---|---|
| Relationship | IS-A | HAS-A |
| Main objective | Specialisation and substitutability | Constructing objects from components |
| Reuse | Inherited behaviour | Delegated component behaviour |
| Coupling | Often stronger | Often more flexible |
| Ownership | Does not automatically imply separate ownership | Can express component ownership |
| Example | Dog → Animal | Car → Engine |

### Professional recommendation

Use inheritance for meaningful subtype relationships.

Use composition when an object is built from other objects.

Avoid using inheritance merely to reuse a few methods.

---

# 🌍 16. Relationship Modelling Across Programming Languages

The concepts are language-independent at the modelling level, but their implementations differ.

## 16.1 C++

C++ provides:

- Object members.
- References.
- Pointers.
- `std::unique_ptr`.
- `std::shared_ptr`.
- `std::weak_ptr`.
- Containers.
- RAII.

Example:

```cpp
class Engine {};

class Car {
private:
    Engine engine;
};
```

This represents direct member composition.

For non-owning associations, references or pointers can be used with explicit lifetime rules.

For exclusive ownership, `std::unique_ptr` is often suitable.

For shared ownership, `std::shared_ptr` may be appropriate, while `std::weak_ptr` can represent non-owning observation.

## 16.2 Java

Java uses object references.

```java
class Engine {
    void start() {
        System.out.println("Engine started");
    }
}

class Car {

    private final Engine engine = new Engine();

    void startCar() {
        engine.start();
    }
}
```

Java garbage collection manages object memory based on reachability.

However, object references alone do not enforce UML composition ownership.

A reference can be shared by several objects.

## 16.3 Python

Python uses object references.

```python
class Engine:
    pass


class Car:

    def __init__(self):
        self.engine = Engine()
```

The car retains a reference to the engine.

Python's garbage collector manages memory, but the application must still model ownership and external resource cleanup correctly.

## 16.4 C#

C# uses references for reference types and value semantics for value types.

```csharp
class Engine
{
    public void Start()
    {
        Console.WriteLine("Engine started");
    }
}

class Car
{
    private readonly Engine engine = new Engine();

    public void StartCar()
    {
        engine.Start();
    }
}
```

C# also provides `IDisposable` and deterministic disposal patterns for resource management.

## 16.5 JavaScript

JavaScript uses object references.

```javascript
class Engine {
    start() {
        console.log("Engine started");
    }
}

class Car {
    constructor() {
        this.engine = new Engine();
    }

    startCar() {
        this.engine.start();
    }
}
```

The `Car` stores a reference to its engine object.

JavaScript garbage collection does not enforce exclusive ownership.

## 16.6 TypeScript

TypeScript adds static type checking over JavaScript.

```typescript
class Engine {
    start(): void {
        console.log("Engine started");
    }
}

class Car {
    private engine: Engine;

    constructor() {
        this.engine = new Engine();
    }

    startCar(): void {
        this.engine.start();
    }
}
```

The `private` modifier controls TypeScript-level access, while JavaScript runtime behaviour depends on the emitted representation and supported private-field syntax.

## 16.7 Kotlin

Kotlin supports object references, properties and delegation.

```kotlin
class Engine {
    fun start() {
        println("Engine started")
    }
}

class Car {
    private val engine = Engine()

    fun startCar() {
        engine.start()
    }
}
```

Kotlin can also delegate interfaces to component objects using `by`.

## 16.8 Swift

Swift supports:

- Value types.
- Reference types.
- Struct composition.
- Class references.
- Strong and weak references.
- Automatic Reference Counting for class instances.

Example:

```swift
class Engine {
    func start() {
        print("Engine started")
    }
}

class Car {
    private let engine = Engine()

    func startCar() {
        engine.start()
    }
}
```

Swift's ARC and reference-cycle considerations are important when designing relationships between class instances.

## 16.9 Go

Go supports composition through struct embedding and fields.

```go
package main

import "fmt"

type Engine struct{}

func (e Engine) Start() {
    fmt.Println("Engine started")
}

type Car struct {
    engine Engine
}

func main() {
    car := Car{}

    car.engine.Start()
}
```

Embedding can promote fields and methods, but it is not conventional class inheritance.

## 16.10 Rust

Rust supports ownership, borrowing, structs and composition.

```rust
struct Engine;

impl Engine {
    fn start(&self) {
        println!("Engine started");
    }
}

struct Car {
    engine: Engine,
}

impl Car {
    fn start_car(&self) {
        self.engine.start();
    }
}

fn main() {
    let car = Car {
        engine: Engine,
    };

    car.start_car();
}
```

The `Car` owns its `Engine` field.

When `Car` is dropped, its owned field is dropped as part of the normal ownership lifecycle.

### Language comparison

| Language | Object Relationship Mechanisms | Memory/Lifecycle Model |
|---|---|---|
| C++ | Members, references, pointers, smart pointers | RAII and explicit ownership types |
| Java | Object references and fields | Garbage collection |
| Python | Object references and attributes | Automatic memory management |
| C# | Fields, properties and references | Garbage collection and disposal patterns |
| JavaScript | Object properties and references | Garbage collection |
| TypeScript | Typed fields and references | JavaScript runtime memory model |
| Kotlin | Properties, references and delegation | JVM or platform-specific runtime |
| Swift | Structs, classes and references | Value semantics and ARC |
| Go | Struct fields, embedding and pointers | Garbage collection |
| Rust | Struct fields, ownership and borrowing | Ownership and deterministic drop |

**Important:** A language's memory-management mechanism does not automatically determine whether a relationship is association, aggregation or composition.

Those are modelling decisions.

---

# 🧠 17. UML Class Diagrams and Relationship Notation

UML stands for **Unified Modeling Language**.

It provides standard visual notation for representing software structure and behaviour.

For this module, we focus on class relationships.

## 17.1 Association

```text
+-----------+           +-----------+
|  Teacher  |-----------|  Student  |
+-----------+           +-----------+
```

A solid line represents association.

## 17.2 Aggregation

```text
+-------------+       +-----------+
| Department  |◇------|  Teacher  |
+-------------+       +-----------+
```

The hollow diamond is placed at the whole side.

## 17.3 Composition

```text
+---------+           +--------+
|  House  |◆----------|  Room  |
+---------+           +--------+
```

The filled diamond is placed at the whole side.

## 17.4 Dependency

```text
+------------------+       +----------+
| ReportGenerator  | - - > | Printer  |
+------------------+       +----------+
```

The dashed arrow indicates dependency.

### UML symbol memory card

| Symbol | Relationship |
|---|---|
| `────────` | Association |
| `◇──────` | Aggregation |
| `◆──────` | Composition |
| `- - - >` | Dependency |
| `──────▷` | Generalisation / Inheritance |

### Important UML details

Association ends can also include:

- Role names.
- Multiplicity.
- Navigability.
- Constraints.

Example:

```text
+-----------+  1      0..*  +-----------+
| Department|------------- |  Teacher  |
+-----------+               +-----------+
```

This says one department may be associated with zero or more teachers, while each teacher participates in the relationship with one department under this particular model.

The multiplicities must reflect the actual business requirements.

---

# 🔬 18. Internal Architecture — Object Relationship Graphs

Let's look at a larger system.

```text
                  UNIVERSITY
                      |
                 composition
                      |
                      ▼
                 DEPARTMENT
                      |
                 aggregation
                      |
                      ▼
                   TEACHER
                      |
                  association
                      |
                      ▼
                  ENROLMENT
                   /      \
                  /        \
                 ▼          ▼
              STUDENT     COURSE
```

This is a conceptual relationship map.

A real system may contain additional objects, relationships and lifecycle rules.

### What is an object graph?

An object graph is a network of objects connected through references or relationships.

For example:

```text
STUDENT OBJECT
     |
     | reference
     ▼
ENROLMENT OBJECT
     |
     | reference
     ▼
COURSE OBJECT
```

The graph describes how objects are connected in memory or in the application model.

### Why does this matter?

Object graphs help engineers understand:

- Reachability.
- Ownership.
- References.
- Dependency.
- Lifecycle.
- Memory management.
- Circular references.

This is especially important in C++, Rust and systems-level software.

---

# ⚠️ 19. Common Relationship Design Mistakes

## Mistake 1 — Treating every relationship as composition

Example:

```text
DEPARTMENT owns TEACHER
```

This may be incorrect if teachers can exist independently and transfer between departments.

Use aggregation or association where appropriate.

## Mistake 2 — Treating every relationship as association

Sometimes ownership genuinely matters.

If an object owns its internal components, ignoring that relationship can make lifecycle management unclear.

## Mistake 3 — Confusing IS-A and HAS-A

```text
DOG IS AN ANIMAL
```

Inheritance.

```text
CAR HAS AN ENGINE
```

Composition.

## Mistake 4 — Returning references to destroyed objects

```cpp
Teacher& getTeacher() {
    Teacher teacher("Rahul");
    return teacher;
}
```

This is invalid because the local `teacher` object is destroyed when the function returns.

The returned reference dangles.

## Mistake 5 — Using raw pointers without ownership rules

```cpp
class Department {
    Teacher* teacher;
};
```

A raw pointer does not tell us who owns the teacher or how long it remains alive.

Document and enforce the lifetime contract.

## Mistake 6 — Creating unnecessary bidirectional references

Suppose:

```text
Student → Course
Course → Student
```

Both objects may store references to each other.

This can be useful, but it creates consistency and lifecycle challenges.

Use bidirectional relationships only when the requirements justify them.

## Mistake 7 — Assuming garbage collection means no lifecycle problems

Garbage collection manages memory reclamation.

It does not automatically close files, release locks, end network sessions or enforce domain ownership.

---

# 🧪 20. Practical Coding Laboratory

Complete these exercises in C++20 and Python first.

Then implement selected examples in Java and TypeScript.

## LAB 01 — Simple association

Create:

- Teacher.
- Student.

Requirements:

- Teacher receives a Student reference.
- Teacher displays student information.
- Both objects have independent lifetimes.

## LAB 02 — One-to-many association

Create:

- Teacher.
- Student collection.

Requirements:

- One teacher can interact with multiple students.
- Display all associated students.
- Explain whether the teacher owns the students.

## LAB 03 — Many-to-many relationship

Create:

- Student.
- Course.
- Enrolment.

Requirements:

- Students can enrol in multiple courses.
- Courses can contain multiple students.
- Enrolment stores semester and grade.

## LAB 04 — Aggregation

Create:

- Department.
- Teacher.

Requirements:

- Create teachers independently.
- Add teachers to a department.
- Demonstrate that the teachers remain independently owned.
- Document lifetime requirements.

## LAB 05 — Composition

Create:

- Car.
- Engine.

Requirements:

- Car owns its engine.
- Engine is created as part of the car's construction.
- Demonstrate construction and destruction order in C++.
- Compare value-member ownership with `unique_ptr` ownership.

## LAB 06 — Dependency

Create:

- ReportGenerator.
- Printer.

Requirements:

- ReportGenerator receives a printer reference.
- Generate a report.
- Print the report.
- Explain why the relationship does not necessarily imply ownership.

## LAB 07 — UML modelling

Design a class diagram for:

- University.
- Department.
- Teacher.
- Student.
- Course.
- Enrolment.
- Classroom.

Requirements:

- Identify relationships.
- Specify multiplicities.
- Mark aggregation and composition where justified.
- Add role names.
- Document lifecycle assumptions.

## LAB 08 — Ownership analysis

Given a graph of objects, identify:

- Which objects own others.
- Which objects merely reference others.
- Which objects can outlive their collaborators.
- Which references may become invalid.
- Whether cycles can occur.

---

# 🧩 21. Problem-Solving and Engineering Analysis

Analyse the following scenarios.

### Problem A — University and Department

A university contains departments.

If the university is deleted from the system, should its department records also be deleted?

Suggested reasoning:

This depends on the domain and data-retention policy.

Composition may be suitable if department records exist exclusively as parts of that university in the model.

If departments are independently managed entities, another relationship may be more appropriate.

### Problem B — Department and Teacher

A teacher can transfer between departments.

Should the teacher object be destroyed when the original department is removed?

No.

A department-to-teacher aggregation or association may be more appropriate, depending on the model.

### Problem C — Student and Course

Students enrol in courses.

Should a student object own the course object?

No.

The two are independent domain entities.

An association, often represented using an `Enrolment` entity, is appropriate.

### Problem D — Car and Engine

A car contains an engine component.

If the car is destroyed, should its engine object be destroyed in the application model?

If the engine is exclusively owned by the car, composition is appropriate.

If engines are independently managed inventory objects, the relationship may instead be association.

### Problem E — Report and Printer

A report generator uses a printer to produce output.

Does the report generator need to own the printer?

Not necessarily.

Dependency is a suitable model.

### Problem F — Shared Database Connection

Several services use one database connection manager.

Should each service independently own and destroy it?

Probably not.

A shared ownership or dependency-injection design may be more suitable.

---

# 📐 22. Mathematical and Logical Foundations

Object relationships can be described using sets, mappings and graph models.

## 22.1 Association as a relation

Suppose:

\[
S = \{S_1,S_2,S_3\}
\]

represents students, and:

\[
C = \{C_1,C_2,C_3\}
\]

represents courses.

An enrolment relationship can be represented as:

\[
E \subseteq S \times C
\]

For example:

\[
E = \{(S_1,C_1),(S_1,C_2),(S_2,C_1)\}
\]

This means:

- Student 1 is enrolled in Course 1.
- Student 1 is enrolled in Course 2.
- Student 2 is enrolled in Course 1.

This is a mathematical representation of a many-to-many relationship.

## 22.2 Cardinality

Let:

\[
R(A,B)
\]

represent a relationship between objects of types A and B.

Multiplicity specifies how many B instances may be associated with one A instance, and vice versa.

For example:

\[
Department \rightarrow 0..* \ Teacher
\]

means one department can be associated with zero or more teachers.

## 22.3 Ownership graph

An object graph can be represented as:

\[
G=(V,E)
\]

Where:

- \(V\) is the set of objects.
- \(E\) is the set of relationships or references.

Example:

```text
V = {Car, Engine, Wheel}

E = {
    Car → Engine,
    Car → Wheel
}
```

An ownership graph is a more specialised model that identifies which relationships represent ownership.

Not every reference is an ownership edge.

## 22.4 Lifecycle dependency

For a strong composition relationship, the part's lifecycle is constrained by the whole's lifecycle in the model.

Conceptually:

\[
Lifetime(Part) \subseteq Lifetime(Whole)
\]

This is a simplified modelling condition, not a universal programming-language rule.

It expresses the idea that the part does not outlive the whole within that composition model.

---

# 🧑‍💻 23. Internship-Style Assignment

## Assignment ID: `STAGE-IV-M21-A01`

### Title: University Relationship and Ownership Modelling System

**Training level:** L1 — Guided Developer Training.

### Scenario

A university wants a software system representing its academic structure.

The system contains:

- University.
- Department.
- Teacher.
- Student.
- Course.
- Enrolment.
- Classroom.

Your responsibility is to model their relationships correctly.

### Functional requirements

1. Create the required domain classes.
2. Represent university-department relationships.
3. Represent department-teacher relationships.
4. Represent student-course relationships.
5. Create an Enrolment entity.
6. Represent teacher-course relationships.
7. Model classroom relationships.
8. Define multiplicities.
9. Identify ownership.
10. Document object lifecycles.
11. Implement appropriate associations.
12. Implement aggregation where justified.
13. Implement composition where justified.
14. Avoid unnecessary inheritance.
15. Test relationship behaviour.

### Non-functional requirements

- Clear domain model.
- Consistent relationship semantics.
- Explicit ownership rules.
- Safe object lifetimes.
- Maintainable implementation.
- Testable components.
- Complete documentation.

### Required implementations

| Language | Priority |
|---|---|
| C++20/23 | Mandatory |
| Python | Mandatory |
| Java | Comparative implementation |
| TypeScript | Comparative implementation |
| Rust | Advanced ownership comparison |

### Expected deliverables

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
RELATIONSHIP_MODEL.md
ASSOCIATION_ANALYSIS.md
AGGREGATION_ANALYSIS.md
COMPOSITION_ANALYSIS.md
OWNERSHIP_MODEL.md
LIFECYCLE_DESIGN.md
UML_CLASS_DIAGRAM.md
CPP_IMPLEMENTATION.md
PYTHON_IMPLEMENTATION.md
LANGUAGE_COMPARISON.md
TEST_PLAN.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are expected repository artefacts, not automatically generated files.

### Submission evidence

- UML diagrams.
- Source code.
- Relationship tests.
- Ownership explanation.
- Lifecycle analysis.
- Language comparison.
- Design decisions.
- Code review.

---

# 🚀 24. Engineering Challenge

## Challenge ID: `STAGE-IV-M21-C01`

### Build a University Relationship Management Engine

Create a system capable of managing:

- Multiple departments.
- Multiple teachers.
- Multiple students.
- Multiple courses.
- Multiple enrolments.
- Multiple classrooms.

### Your challenge

1. Design a domain model.
2. Define association cardinalities.
3. Introduce relationship entities where needed.
4. Identify aggregate boundaries.
5. Identify composition ownership.
6. Design safe object lifecycles.
7. Avoid circular ownership.
8. Implement the system in C++ and Python.
9. Compare Java and Rust approaches.
10. Write tests for object creation, removal and relationship changes.

### Advanced challenge

Implement a department-transfer operation.

A teacher should be moved from one department to another without destroying the teacher object.

The operation should:

- Remove the old relationship.
- Create the new relationship.
- Preserve teacher identity.
- Maintain consistency.
- Handle invalid departments.
- Be tested.

This is a useful way to understand the difference between object ownership and object association.

---

# 🔧 25. Professional Software Development Workflow

Follow this workflow.

### Step 1 — Understand requirements

Identify entities and their responsibilities.

### Step 2 — Identify relationships

Determine whether each relationship is:

- Association.
- Aggregation.
- Composition.
- Dependency.
- Inheritance.

### Step 3 — Define multiplicity

Determine how many objects can participate.

### Step 4 — Define ownership

Identify who creates, owns and destroys each object.

### Step 5 — Design UML

Draw the class diagram.

### Step 6 — Implement

Use language-appropriate references, pointers, fields and containers.

### Step 7 — Test

Test lifecycle and relationship behaviour.

### Step 8 — Review

Check for:

- Incorrect ownership.
- Dangling references.
- Circular dependencies.
- Unnecessary bidirectional relationships.
- Incorrect multiplicity.
- Unnecessary inheritance.

### Step 9 — Document

Explain the design decisions.

### Step 10 — Submit a pull request

Include tests, diagrams and implementation evidence.

---

# 🧪 26. Testing and Quality Assurance

| Test ID | Test | Expected Result |
|---|---|---|
| T01 | Create independent Student | Successful creation |
| T02 | Associate Teacher and Student | Relationship established |
| T03 | Associate one Teacher with multiple Students | All relationships represented |
| T04 | Create many-to-many enrolments | Correct student-course mapping |
| T05 | Remove an enrolment | Student and course remain |
| T06 | Add Teacher to Department | Association or aggregation established |
| T07 | Destroy Department | Teacher survives if independently owned |
| T08 | Destroy Car | Exclusively owned Engine is destroyed |
| T09 | Replace a component | New component behaves correctly |
| T10 | Use a destroyed object's reference | Invalid access prevented by design |
| T11 | Transfer Teacher | Identity remains unchanged |
| T12 | Validate multiplicity | Invalid relationship rejected |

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

### Rust tests

```bash
cargo test
```

---

# 🏭 27. Industry Applications

| Domain | Relationship Modelling |
|---|---|
| Banking | Customer-account and transaction relationships |
| E-commerce | Order-product and cart-item relationships |
| Education | Student-course-enrolment relationships |
| Healthcare | Patient-appointment relationships |
| Android | Activity-component and service dependencies |
| Operating systems | Process-resource relationships |
| Game development | Entity-component relationships |
| Networking | Client-connection relationships |
| Cloud systems | Service-resource dependencies |
| Enterprise software | Department-employee relationships |

### Systems engineering perspective

Object relationships become particularly important in systems software.

Engineers must reason about:

- Memory ownership.
- Lifetimes.
- Resource handles.
- Shared state.
- Thread safety.
- Circular references.
- Resource cleanup.

For example, a network connection may be referenced by multiple application components.

The design must define who owns the connection and who is responsible for closing it.

A garbage collector alone does not solve that responsibility.

---

# 🧠 28. Advanced Engineering Concepts

## 28.1 Bidirectional relationships

Sometimes both objects maintain references to one another.

```text
STUDENT  <────────>  COURSE
```

This may simplify navigation.

However, both sides must remain consistent when relationships are added or removed.

## 28.2 Circular references

Suppose:

```text
OBJECT A → OBJECT B
OBJECT B → OBJECT A
```

This creates a reference cycle.

In C++, shared ownership cycles involving `std::shared_ptr` can prevent objects from being destroyed.

A suitable `std::weak_ptr` can break the ownership cycle.

In Python, cyclic garbage collection can reclaim unreachable cycles, although external resources still require explicit cleanup.

## 28.3 Aggregate roots

In Domain-Driven Design, an aggregate is a group of domain objects treated as a consistency boundary, with an aggregate root controlling access to the aggregate.

This is related to composition but is not identical to UML composition.

Example:

```text
             ORDER
          AGGREGATE ROOT
                 |
          +------+------+
          |             |
          ▼             ▼
       ORDER ITEM    SHIPPING INFO
```

The `Order` aggregate root controls changes to the order's internal model.

The exact boundary depends on business invariants and transaction requirements.

## 28.4 Object identity vs object ownership

These are different concepts.

**Identity:** Which object is this?

**Ownership:** Which component controls its lifecycle?

Two objects may reference the same object without both owning it.

## 28.5 Object lifecycle vs database lifecycle

Deleting an in-memory object does not necessarily mean deleting its database record.

Likewise, deleting a database record does not automatically determine the lifetime of every in-memory object referring to it.

Domain rules, persistence rules and memory-management rules must be designed separately.

---

# 📝 29. Technical Assessment

## Part A — Conceptual Questions

1. Define association.
2. Explain one-to-one association.
3. Explain one-to-many association.
4. Explain many-to-many association.
5. What is an association class?
6. Define multiplicity.
7. Define aggregation.
8. Define composition.
9. Differentiate aggregation and composition.
10. Explain dependency.
11. Differentiate association and dependency.
12. Explain ownership.
13. Differentiate inheritance and composition.
14. Explain object graphs.
15. What is an aggregate root?

## Part B — Programming Questions

1. Implement association in C++.
2. Implement one-to-many association in Python.
3. Model many-to-many student-course enrolment.
4. Implement aggregation using non-owning references.
5. Implement composition using a value member.
6. Implement composition using `std::unique_ptr`.
7. Demonstrate constructor and destructor order.
8. Implement dependency through method parameters.
9. Draw a UML diagram.
10. Implement a department-transfer operation.

## Part C — Engineering Questions

1. When should aggregation be used?
2. When should composition be used?
3. Can a composition part exist independently in the real world?
4. Why is ownership different from reference?
5. How can dangling references occur?
6. Why can bidirectional relationships be difficult to maintain?
7. How do circular references affect memory management?
8. Why is an association entity useful in many-to-many relationships?

---

# 💼 30. Professional Assessment

| Assessment ID | Professional Skill |
|---|---|
| P01 | Requirement analysis |
| P02 | Domain entity identification |
| P03 | Relationship classification |
| P04 | Multiplicity modelling |
| P05 | Ownership analysis |
| P06 | UML design |
| P07 | Implementation quality |
| P08 | Lifecycle testing |
| P09 | GitHub collaboration |
| P10 | Architecture documentation |

### Suggested evaluation weights

| Component | Weight |
|---|---:|
| Association concepts | 10% |
| Aggregation and composition | 15% |
| Multiplicity and cardinality | 10% |
| Ownership and lifecycle | 15% |
| Multi-language implementation | 15% |
| UML and domain modelling | 15% |
| Testing and quality | 10% |
| Documentation and delivery | 10% |
| **Total** | **100%** |

---

# 📈 31. Mastery and Progress Tracker

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Object relationships | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Association | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| One-to-one relationships | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| One-to-many relationships | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Many-to-many relationships | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multiplicity | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Association classes | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Aggregation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Composition | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Dependency | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Ownership modelling | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| UML class diagrams | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Lifecycle management | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Professional domain modelling | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery levels

- **L0 — Not Started:** Concept not studied.
- **L1 — Concepts Understood:** Can explain the relationship.
- **L2 — Implementation Completed:** Can implement a guided example.
- **L3 — Standard Problems Solved:** Can model ordinary object relationships independently.
- **L4 — Unfamiliar Problems Solved:** Can identify ownership, lifecycle and multiplicity correctly.
- **L5 — Advanced Mastery Demonstrated:** Can design, implement, test and review professional domain models.

---

# ✅ 32. Module Completion Criteria

Mark Module 21 as practically complete when you can:

- [ ] Explain object relationships.
- [ ] Identify association.
- [ ] Model one-to-one relationships.
- [ ] Model one-to-many relationships.
- [ ] Model many-to-many relationships.
- [ ] Understand association classes.
- [ ] Explain multiplicity.
- [ ] Identify aggregation.
- [ ] Identify composition.
- [ ] Differentiate aggregation and composition.
- [ ] Understand dependency.
- [ ] Distinguish ownership from reference.
- [ ] Distinguish inheritance from composition.
- [ ] Draw UML relationship diagrams.
- [ ] Implement relationships in C++.
- [ ] Implement relationships in Python.
- [ ] Compare Java, TypeScript and Rust implementations.
- [ ] Explain object graphs and circular references.
- [ ] Design the University Relationship Management System.
- [ ] Write lifecycle tests.
- [ ] Document ownership decisions.
- [ ] Complete the internship-style assignment.

---

# 🔗 33. Knowledge Connections — What Comes Next?

We have now learned:

- How classes inherit from one another.
- How classes combine capabilities.
- How objects associate with one another.
- How objects own or contain other objects.
- How object lifecycles are related.

Now comes the next major concept.

**Polymorphism.**

Imagine one payment operation that can work with:

- UPI.
- Credit cards.
- Debit cards.
- Digital wallets.

The application can invoke one common operation while different implementations perform different actions.

That is where Module 22 begins.

| Module | Topic | Connection |
|---|---|---|
| 19 | Inheritance and Class Hierarchies | Type relationships |
| 20 | Multiple Inheritance, Interfaces and Mixins | Capability relationships |
| 21 | Composition, Aggregation and Association | Object relationships |
| 22 | Compile-Time and Runtime Polymorphism | Different behaviours through common operations |
| 23 | Virtual Functions, Dynamic Dispatch and Method Resolution | Runtime method selection |
| 24 | Abstraction, Abstract Classes and Interface-Based Design | Stable contracts |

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
DYNAMIC DISPATCH
     |
     ▼
MODULE 24
ABSTRACTION AND INTERFACES
     |
     ▼
STAGE IV COMPLETION
```

---

# 🎓 34. Final Mental Model

Remember the entire module through this visual.

```text
              OBJECT RELATIONSHIPS
                       |
          +------------+------------+
          |            |            |
          ▼            ▼            ▼
      ASSOCIATION  AGGREGATION  COMPOSITION
          |            |            |
          ▼            ▼            ▼
       Objects       Whole-part    Strong ownership
       interact      relationship  and lifecycle
          |            |            |
          +------------+------------+
                       |
                       ▼
                  DEPENDENCY
                       |
                       ▼
                OBJECT GRAPH
                       |
                       ▼
              OWNERSHIP MODEL
                       |
                       ▼
              SOFTWARE ARCHITECTURE
```

Remember these six principles:

1. **Association connects independent objects.** 🔗
2. **Aggregation models a whole-part relationship with independent parts.** 🧺
3. **Composition models strong ownership and lifecycle dependency.** 🏠
4. **Multiplicity describes how many objects participate in a relationship.** 🔢
5. **Ownership and reference are not the same thing.** 🧠
6. **Good architecture requires explicit relationship and lifecycle decisions.** 🚀

> **A professional software engineer does not merely ask which classes are needed; they also ask how those objects relate, who owns them and how long they should live.** 💡

---

# 📊 35. Module Status

| Component | Status |
|---|---|
| Module architecture | Defined |
| Association | Documented |
| Aggregation | Documented |
| Composition | Documented |
| Multiplicity | Documented |
| Dependency | Documented |
| Ownership and lifecycle | Documented |
| UML relationships | Documented |
| Multi-language comparison | Documented |
| Visual explanations | Documented |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Engineering challenge | Defined |
| Assessment framework | Defined |
| Practical implementation | Pending |
| Assessment completion | Pending |
| Mastery evidence | Pending |

**Module 21 documentation: COMPLETE.** 📘

**Practical engineering mastery: PENDING.** 🛠️

**Next module: Module 22 — Compile-Time and Runtime Polymorphism.** 🚀
