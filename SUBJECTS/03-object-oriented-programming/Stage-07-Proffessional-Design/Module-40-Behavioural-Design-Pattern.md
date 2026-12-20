# Module 40 — Behavioural Design Patterns 🧠

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VII:** Professional Design 🏛️  
> **Module:** 40 of 48 📚  
> **Technical Track:** Object communication, algorithms, state transitions, event handling and behavioural composition. ⚙️  
> **Professional Track:** Workflow engineering, event-driven systems, extensible business logic, collaboration and maintainable software. 🤝  
> **Training Progression:** L2 → L3 🚀

---

# 0. Welcome to the Behavioural Engineering Laboratory! 🧪

Imagine that you are developing a university management platform. 🏫

Your application contains:

- Students.
- Teachers.
- Administrators.
- Payment services.
- Notification services.
- Examination services.
- Authentication systems.
- Database components.

All these objects already exist, and their structural relationships are designed.

But now a new problem appears. 🤔

**How should these objects communicate and coordinate their behaviour?**

Consider some situations.

### Situation 1 — A student submits an assignment 📩

After submission:

1. The system validates the assignment.
2. It stores the submission.
3. It notifies the teacher.
4. It updates the student's activity.
5. It records the event.

Should the student object directly control every subsystem?

Probably not.

### Situation 2 — A user clicks Undo ↩️

A text editor must remember previous operations so that it can reverse them.

How can an application store and restore previous states?

### Situation 3 — A payment request arrives 💳

The request must pass through several checks:

- Authentication.
- Validation.
- Fraud screening.
- Payment processing.

How can these steps be connected without creating one enormous method?

### Situation 4 — A notification service changes its delivery algorithm 🔔

Today, notifications use email.

Tomorrow, they may use SMS, push notifications or WhatsApp.

How can we change the algorithm without rewriting the application?

These are behavioural design problems.

---

# 1. What Are Behavioural Design Patterns? 🧠

Behavioural design patterns describe reusable ways of organising communication, responsibilities and algorithms among objects.

They focus on:

- How objects communicate.
- How responsibilities are distributed.
- How algorithms are selected.
- How state changes are managed.
- How events are propagated.
- How complex workflows are coordinated.
- How behaviour can be extended without excessive coupling.

### The central definition

**Behavioural design patterns are reusable design solutions that organise interactions and responsibilities among objects.**

Think of a software application as a football team. ⚽

Every player has a role, but the team succeeds only when players coordinate their actions.

Objects behave similarly.

```text
                 SOFTWARE SYSTEM
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
        OBJECT A      OBJECT B      OBJECT C
          |             |             |
          +-------------+-------------+
                        |
                        v
                COMMUNICATION
                        |
                        v
                 SYSTEM BEHAVIOUR
```

## 1.1 Three families of design patterns

| Pattern Family | Main Question | Example |
|---|---|---|
| Creational | How are objects created? | Factory |
| Structural | How are objects organised? | Adapter |
| Behavioural | How do objects interact? | Observer |

### Remember the difference

```text
CREATIONAL
     |
     v
Create objects.

STRUCTURAL
     |
     v
Connect objects.

BEHAVIOURAL
     |
     v
Coordinate objects.
```

## 1.2 The 11 classic GoF behavioural patterns

This module covers all eleven patterns from the classic Gang of Four catalogue.

| No. | Pattern | Primary Purpose |
|---|---|---|
| 1 | Chain of Responsibility | Pass requests through a sequence of handlers |
| 2 | Command | Encapsulate requests as objects |
| 3 | Interpreter | Represent and evaluate a language or grammar |
| 4 | Iterator | Traverse collections without exposing internal representation |
| 5 | Mediator | Centralise communication between interacting objects |
| 6 | Memento | Capture and restore an object's previous state |
| 7 | Observer | Notify dependent objects when something changes |
| 8 | State | Change behaviour according to the current state |
| 9 | Strategy | Select interchangeable algorithms |
| 10 | Template Method | Define an algorithm skeleton with customisable steps |
| 11 | Visitor | Add operations to object structures without modifying their element classes |

### The Behavioural Pattern Universe 🌌

```text
                  BEHAVIOURAL PATTERNS
                           |
       +-------------------+-------------------+
       |                   |                   |
       v                   v                   v
   REQUESTS             COMMUNICATION        BEHAVIOUR
       |                   |                   |
       v                   v                   v
   CHAIN                MEDIATOR             STRATEGY
   COMMAND              OBSERVER             STATE
                        ITERATOR             TEMPLATE
                        MEMENTO              VISITOR
                        INTERPRETER
```

This is a conceptual grouping to help with learning, not a formal GoF classification.

---

# PART I — CHAIN OF RESPONSIBILITY

# 2. Chain of Responsibility Pattern ⛓️

## 2.1 Everyday analogy — University approval process 🏫

Imagine you want permission to organise a university event.

Your request must pass through:

1. Class representative.
2. Faculty coordinator.
3. Head of department.
4. Dean.

Each person checks whether they can approve the request.

If they cannot approve it, they forward it to the next person.

```text
              STUDENT REQUEST
                     |
                     v
               CLASS REP
                     |
             Can approve?
                /     \
              YES      NO
               |        |
               v        v
            APPROVE   FACULTY
                         |
                   Can approve?
                      /     \
                    YES      NO
                     |        |
                     v        v
                  APPROVE   HOD
                              |
                        Can approve?
                           /     \
                         YES      NO
                          |        |
                          v        v
                       APPROVE   DEAN
```

This is the basic idea of Chain of Responsibility.

## 2.2 Definition

The Chain of Responsibility pattern passes a request along a chain of potential handlers until one or more handlers process it.

The sender does not need to know which handler will ultimately handle the request.

**Core idea: Send a request into a chain and let the handlers determine what happens next.**

## 2.3 Why is this pattern useful?

Suppose you have a request validation system.

Without a chain, you might write:

```python
def process_request(request):

    if not authenticated(request):
        return "Authentication failed"

    if not valid_input(request):
        return "Invalid input"

    if not permitted(request):
        return "Permission denied"

    if not within_limit(request):
        return "Rate limit exceeded"

    return "Request accepted"
```

This is perfectly reasonable for a small workflow.

However, as the system grows, validation responsibilities may become difficult to extend and test independently.

A chain allows each check to become a separate handler.

## 2.4 Architecture

```text
                 CLIENT
                    |
                    v
              HANDLER A
                    |
                    v
              HANDLER B
                    |
                    v
              HANDLER C
                    |
                    v
              HANDLER D
                    |
                    v
                RESULT
```

Each handler commonly has:

- A processing operation.
- A reference to the next handler.
- A decision about whether to process, reject or forward the request.

## 2.5 Python implementation — Request validation

```python
class Handler:

    def __init__(self):
        self.next_handler = None

    def set_next(self, handler):
        self.next_handler = handler
        return handler

    def handle(self, request):

        if self.next_handler:
            return self.next_handler.handle(request)

        return "Request completed"
```

Authentication handler:

```python
class AuthenticationHandler(Handler):

    def handle(self, request):

        if not request.get("authenticated"):
            return "Authentication failed"

        print("Authentication successful")

        return super().handle(request)
```

Permission handler:

```python
class PermissionHandler(Handler):

    def handle(self, request):

        if not request.get("authorized"):
            return "Permission denied"

        print("Permission verified")

        return super().handle(request)
```

Rate-limit handler:

```python
class RateLimitHandler(Handler):

    def handle(self, request):

        if request.get("requests", 0) > 100:
            return "Rate limit exceeded"

        print("Rate limit check passed")

        return super().handle(request)
```

Build the chain:

```python
authentication = AuthenticationHandler()

permission = PermissionHandler()

rate_limit = RateLimitHandler()

authentication.set_next(permission).set_next(rate_limit)

request = {
    "authenticated": True,
    "authorized": True,
    "requests": 20
}

print(authentication.handle(request))
```

Possible output:

```text
Authentication successful
Permission verified
Rate limit check passed
Request completed
```

## 2.6 Dry run 🔍

```text
REQUEST
   |
   v
AUTHENTICATION
   |
   | Passed
   v
PERMISSION
   |
   | Passed
   v
RATE LIMIT
   |
   | Passed
   v
REQUEST COMPLETED
```

If authentication fails, the chain stops.

## 2.7 Important design variations

There are two common approaches.

**First-match processing:** The first handler that can process the request handles it, and processing stops.

**Multiple-handler processing:** Several handlers process the same request before it reaches the end of the chain.

The pattern does not require only one handler to process a request.

## 2.8 Chain of Responsibility in C++20/23

```cpp
#include <iostream>
#include <memory>
#include <string>

struct Request {
    bool authenticated;
    bool authorized;
};

class Handler {
protected:
    std::unique_ptr<Handler> next;

public:
    virtual ~Handler() = default;

    void setNext(std::unique_ptr<Handler> handler) {
        next = std::move(handler);
    }

    virtual std::string handle(const Request& request) = 0;
};

class AuthenticationHandler : public Handler {
public:
    std::string handle(const Request& request) override {

        if (!request.authenticated) {
            return "Authentication failed";
        }

        if (next) {
            return next->handle(request);
        }

        return "Accepted";
    }
};

class PermissionHandler : public Handler {
public:
    std::string handle(const Request& request) override {

        if (!request.authorized) {
            return "Permission denied";
        }

        if (next) {
            return next->handle(request);
        }

        return "Accepted";
    }
};
```

The chain uses exclusive ownership of the next handler.

## 2.9 Real-world applications

- HTTP middleware.
- Logging pipelines.
- Authentication and authorisation checks.
- Request validation.
- Event processing.
- Customer support escalation.
- Exception handling.
- Approval workflows.

**Memory trick:** Chain of Responsibility = Pass the request until the right handler deals with it. ⛓️

---

# PART II — COMMAND PATTERN

# 3. Command Pattern 🎮

## 3.1 Everyday analogy — A television remote

Imagine a television remote.

You press:

- Power.
- Volume up.
- Volume down.
- Mute.
- Channel change.

The remote sends a command.

It does not need to know how the television internally changes its volume.

```text
             YOUR FINGER
                  |
                  v
             REMOTE BUTTON
                  |
                  v
                COMMAND
                  |
                  v
              TELEVISION
                  |
                  v
             ACTION EXECUTED
```

This separation is the heart of the Command pattern.

## 3.2 Definition

The Command pattern encapsulates a request as an object.

This allows requests to be stored, queued, logged, delayed, passed around or potentially undone.

**Core idea: Turn an operation into an object.**

## 3.3 Why encapsulate a request?

Consider a text editor.

When you type a character, the application performs an operation.

If every button directly modifies the editor, implementing Undo and Redo becomes complicated.

Instead, represent each operation as a command.

```text
USER ACTION
     |
     v
COMMAND OBJECT
     |
     v
EXECUTE()
     |
     v
EDITOR
```

A command can remember the information needed to perform or reverse an operation.

## 3.4 Command participants

| Participant | Responsibility |
|---|---|
| Command | Declares the execution operation |
| Concrete Command | Implements a particular request |
| Receiver | Performs the actual operation |
| Invoker | Triggers the command |
| Client | Creates and connects the objects |

### Architecture

```text
                 CLIENT
                    |
                    v
             CONCRETE COMMAND
                    |
                    v
                 RECEIVER
                    |
                    v
              ACTION PERFORMED

                 INVOKER
                    |
                    v
              COMMAND.EXECUTE()
```

## 3.5 Python implementation — Light control

Command interface:

```python
from abc import ABC, abstractmethod


class Command(ABC):

    @abstractmethod
    def execute(self):
        pass
```

Receiver:

```python
class Light:

    def turn_on(self):
        print("Light turned ON")

    def turn_off(self):
        print("Light turned OFF")
```

Concrete commands:

```python
class LightOnCommand(Command):

    def __init__(self, light):
        self.light = light

    def execute(self):
        self.light.turn_on()


class LightOffCommand(Command):

    def __init__(self, light):
        self.light = light

    def execute(self):
        self.light.turn_off()
```

Invoker:

```python
class Remote:

    def __init__(self):
        self.command = None

    def set_command(self, command):
        self.command = command

    def press_button(self):
        if self.command:
            self.command.execute()
```

Usage:

```python
light = Light()

remote = Remote()

remote.set_command(LightOnCommand(light))

remote.press_button()

remote.set_command(LightOffCommand(light))

remote.press_button()
```

Output:

```text
Light turned ON
Light turned OFF
```

## 3.6 How does Undo work? ↩️

Suppose the editor executes:

```text
Insert "A"
Insert "B"
Insert "C"
```

The text becomes:

```text
ABC
```

If every command stores enough information to reverse itself, the application can execute inverse operations.

```text
EXECUTE INSERT A
       |
       v
EXECUTE INSERT B
       |
       v
EXECUTE INSERT C
       |
       v
UNDO C
       |
       v
UNDO B
       |
       v
UNDO A
```

A command interface might include:

```python
class Command:

    def execute(self):
        pass

    def undo(self):
        pass
```

A real implementation must define how to handle failures, repeated execution, command state and irreversible operations.

## 3.7 Command in Java

```java
interface Command {
    void execute();
}

class Light {

    void turnOn() {
        System.out.println("Light ON");
    }

    void turnOff() {
        System.out.println("Light OFF");
    }
}

class LightOnCommand implements Command {

    private final Light light;

    LightOnCommand(Light light) {
        this.light = light;
    }

    public void execute() {
        light.turnOn();
    }
}

class Remote {

    private Command command;

    void setCommand(Command command) {
        this.command = command;
    }

    void pressButton() {
        if (command != null) {
            command.execute();
        }
    }
}
```

## 3.8 Command in C++20/23

```cpp
#include <iostream>
#include <memory>

class Command {
public:
    virtual void execute() = 0;
    virtual ~Command() = default;
};

class Light {
public:
    void turnOn() {
        std::cout << "Light ON\n";
    }
};

class LightOnCommand : public Command {
private:
    Light& light;

public:
    explicit LightOnCommand(Light& l) : light(l) {}

    void execute() override {
        light.turnOn();
    }
};

class Remote {
private:
    std::unique_ptr<Command> command;

public:
    void setCommand(std::unique_ptr<Command> cmd) {
        command = std::move(cmd);
    }

    void press() {
        if (command) {
            command->execute();
        }
    }
};
```

## 3.9 Command versus Strategy

These patterns can look similar because both can encapsulate behaviour.

But their intentions differ.

| Command | Strategy |
|---|---|
| Represents a request or operation | Represents an interchangeable algorithm |
| Often contains execution context | Usually focuses on algorithm selection |
| Can support undo, queueing and logging | Usually focuses on choosing how to perform a task |
| Often triggered by an invoker | Usually selected by a context |

**Memory trick:** Command = Turn an action into an object. 🎮

---

# PART III — INTERPRETER PATTERN

# 4. Interpreter Pattern 📖

## 4.1 Everyday analogy — Understanding a language

Imagine someone gives you this mathematical expression:

```text
5 + 3 * 2
```

You understand that:

1. Multiplication happens first.
2. Addition happens afterwards.

The expression has a grammar and rules.

A program can represent these rules and evaluate expressions.

That is the basic idea of the Interpreter pattern.

## 4.2 Definition

The Interpreter pattern defines a representation for a language's grammar and provides an interpreter to evaluate sentences in that language.

It is useful when a small language or expression grammar needs to be represented and interpreted.

**Core idea: Represent language rules as objects and evaluate expressions using those rules.**

## 4.3 What is a grammar?

A grammar defines how valid expressions are formed.

For a tiny arithmetic language:

```text
Expression = Number | Addition | Multiplication
```

More formally:

```text
Expression
    |
    +---- Number
    |
    +---- Expression + Expression
    |
    +---- Expression * Expression
```

This is a simplified grammar.

## 4.4 Expression tree visualisation 🌳

Consider:

```text
5 + 3 * 2
```

The expression tree is:

```text
             +
            / \
           5   *
              / \
             3   2
```

Evaluation:

```text
3 * 2 = 6

5 + 6 = 11
```

The tree naturally expresses operator precedence.

## 4.5 Interpreter participants

| Participant | Responsibility |
|---|---|
| Abstract Expression | Defines the evaluation contract |
| Terminal Expression | Represents basic symbols or values |
| Nonterminal Expression | Represents grammar rules using other expressions |
| Context | Stores information required during interpretation |
| Client | Builds the expression representation |

## 4.6 Python implementation — Simple arithmetic interpreter

```python
from abc import ABC, abstractmethod


class Expression(ABC):

    @abstractmethod
    def interpret(self):
        pass
```

Terminal expression:

```python
class Number(Expression):

    def __init__(self, value):
        self.value = value

    def interpret(self):
        return self.value
```

Addition:

```python
class Add(Expression):

    def __init__(self, left, right):
        self.left = left
        self.right = right

    def interpret(self):
        return (
            self.left.interpret()
            + self.right.interpret()
        )
```

Multiplication:

```python
class Multiply(Expression):

    def __init__(self, left, right):
        self.left = left
        self.right = right

    def interpret(self):
        return (
            self.left.interpret()
            * self.right.interpret()
        )
```

Usage:

```python
expression = Add(
    Number(5),
    Multiply(
        Number(3),
        Number(2)
    )
)

print(expression.interpret())
```

Output:

```text
11
```

## 4.7 Dry run

```text
ADD
 |
 +---- Number(5)
 |
 +---- MULTIPLY
          |
          +---- Number(3)
          |
          +---- Number(2)
```

Evaluation:

```text
MULTIPLY.interpret()
       |
       v
3 * 2 = 6
       |
       v
ADD.interpret()
       |
       v
5 + 6 = 11
```

## 4.8 Where is Interpreter used?

- Small expression languages.
- Configuration expressions.
- Rule engines.
- Query languages.
- Mathematical expressions.
- Simple command languages.
- Domain-specific languages.

## 4.9 Interpreter limitations ⚠️

If a grammar becomes very large, an object-per-expression implementation can become expensive and difficult to maintain.

For complex languages, dedicated parsers, parser generators, compiler frontends or other language-processing techniques may be more appropriate.

The Interpreter pattern is especially useful for relatively simple grammars.

**Memory trick:** Interpreter = Represent grammar rules and evaluate expressions. 📖

---

# PART IV — ITERATOR PATTERN

# 5. Iterator Pattern 🔁

## 5.1 Everyday analogy — Turning pages in a book 📚

Imagine reading a book.

You move:

- Page 1.
- Page 2.
- Page 3.
- Page 4.

You do not need to know how the publisher internally stores the book.

You only need a way to access the next page.

That is what an Iterator provides.

## 5.2 Definition

The Iterator pattern provides a way to access the elements of an aggregate object sequentially without exposing its underlying representation.

**Core idea: Traverse a collection through a standard interface without revealing how the collection stores its elements.**

## 5.3 Without Iterator

Suppose your collection uses an array:

```python
students = ["Aman", "Rahul", "Priya"]

for index in range(len(students)):
    print(students[index])
```

Now suppose the collection changes to a linked list.

The traversal code may need to change because the internal representation is different.

An iterator separates traversal from representation.

## 5.4 Architecture

```text
                 CLIENT
                    |
                    v
                  ITERATOR
                    |
          +---------+---------+
          |                   |
          v                   v
       has_next()           next()
          |                   |
          +---------+---------+
                    |
                    v
                COLLECTION
                    |
                    v
                ELEMENTS
```

## 5.5 Iterator participants

| Participant | Responsibility |
|---|---|
| Iterator | Defines traversal operations |
| Concrete Iterator | Implements traversal |
| Aggregate | Provides an iterator |
| Concrete Aggregate | Stores the collection |

Modern languages often provide built-in iterator protocols.

## 5.6 Python implementation

Python already supports iteration through the iterator protocol.

The essential methods are:

- `__iter__()`.
- `__next__()`.

Example:

```python
class StudentIterator:

    def __init__(self, students):
        self.students = students
        self.index = 0

    def __iter__(self):
        return self

    def __next__(self):

        if self.index >= len(self.students):
            raise StopIteration

        student = self.students[self.index]

        self.index += 1

        return student
```

Usage:

```python
students = [
    "Aman",
    "Rahul",
    "Priya"
]

iterator = StudentIterator(students)

for student in iterator:
    print(student)
```

Output:

```text
Aman
Rahul
Priya
```

## 5.7 How does iteration work internally? 🔍

```text
CREATE ITERATOR
      |
      v
__iter__()
      |
      v
REQUEST NEXT ELEMENT
      |
      v
__next__()
      |
      +---- Element available?
      |           |
      |          YES
      |           |
      |           v
      |       RETURN ELEMENT
      |           |
      |           v
      |       REPEAT
      |
      +---- NO
                  |
                  v
             StopIteration
```

## 5.8 Java Iterator

```java
import java.util.*;

class Main {

    public static void main(String[] args) {

        List<String> students = List.of(
            "Aman",
            "Rahul",
            "Priya"
        );

        Iterator<String> iterator = students.iterator();

        while (iterator.hasNext()) {
            System.out.println(iterator.next());
        }
    }
}
```

## 5.9 C++ Iterator

C++ provides iterator abstractions in the standard library.

```cpp
#include <iostream>
#include <vector>

int main() {

    std::vector<std::string> students = {
        "Aman",
        "Rahul",
        "Priya"
    };

    for (
        auto it = students.begin();
        it != students.end();
        ++it
    ) {
        std::cout << *it << '\n';
    }
}
```

Range-based loops use the iterator infrastructure automatically for standard containers.

## 5.10 Iterator versus Generator

| Iterator | Generator |
|---|---|
| General traversal abstraction | A convenient way to produce values lazily |
| Can be implemented manually | Often implemented using `yield` in Python |
| May store traversal state | Suspends and resumes execution |
| Available in many languages | Language-specific generator facilities vary |

A generator is one way to implement an iterator, not a replacement for the entire Iterator pattern concept.

## 5.11 Real-world applications

- Collections.
- Database cursors.
- File reading.
- Streaming data.
- Tree traversal.
- Graph traversal.
- Pagination.
- Event streams.

**Memory trick:** Iterator = Give me the next item without exposing the collection's internal storage. 🔁

---

# PART V — MEDIATOR PATTERN

# 6. Mediator Pattern 🤝

## 6.1 Everyday analogy — Airport control tower ✈️

Imagine an airport with many aircraft.

If every aircraft communicated directly with every other aircraft, coordination would become extremely complicated.

Instead, the control tower coordinates communication.

```text
              AIR TRAFFIC CONTROL
                       |
          +------------+------------+
          |            |            |
          v            v            v
       AIRCRAFT A   AIRCRAFT B   AIRCRAFT C
          |            |            |
          +------------+------------+
                       |
                       v
                 COORDINATED FLOW
```

The aircraft do not need to manage every relationship directly.

They communicate through a mediator.

## 6.2 Definition

The Mediator pattern defines an object that encapsulates how a set of objects interact.

It reduces direct dependencies between communicating objects.

**Core idea: Instead of objects communicating directly with each other, they communicate through a central mediator.**

## 6.3 The many-to-many communication problem

Imagine five UI components:

- Search bar.
- Results panel.
- Filter panel.
- Loading indicator.
- Notification panel.

Without a mediator:

```text
SEARCH BAR <------> RESULTS
     |                 |
     |                 |
     v                 v
  FILTER <----------> LOADING
     |                 |
     +------NOTIFICATION
```

Every component may need references to multiple other components.

This increases coupling.

A mediator changes the structure:

```text
           SEARCH BAR
                |
                v
             MEDIATOR
            /   |   \
           /    |    \
          v     v     v
      RESULTS FILTER LOADING
                |
                v
          NOTIFICATION
```

## 6.4 Python implementation — Chat room

```python
class ChatRoom:

    def show_message(self, sender, message):

        print(
            f"{sender.name}: {message}"
        )
```

Colleague:

```python
class User:

    def __init__(self, name, mediator):
        self.name = name
        self.mediator = mediator

    def send(self, message):
        self.mediator.show_message(
            self,
            message
        )
```

Usage:

```python
room = ChatRoom()

aman = User("Aman", room)

rahul = User("Rahul", room)

aman.send("Hello everyone!")

rahul.send("Hello Aman!")
```

Output:

```text
Aman: Hello everyone!
Rahul: Hello Aman!
```

The users communicate through the chat room mediator.

## 6.5 Mediator participants

| Participant | Responsibility |
|---|---|
| Mediator | Defines communication operations |
| Concrete Mediator | Coordinates actual interactions |
| Colleague | Communicating component |
| Concrete Colleague | Participates through the mediator |

## 6.6 Mediator versus Observer

Both can involve indirect communication.

But their primary intentions differ.

| Mediator | Observer |
|---|---|
| Coordinates interactions among components | Notifies dependents about state changes |
| Centralises interaction logic | Establishes publisher-subscriber relationships |
| Controls communication flow | Distributes notifications |
| Often manages multiple participants | Usually has one subject and multiple observers |

A Mediator can internally use Observer-style events.

The patterns are not mutually exclusive.

## 6.7 Real-world applications

- Chat rooms.
- UI coordination.
- Workflow engines.
- Multiplayer game coordination.
- Air traffic control simulations.
- Event coordination.
- Complex forms.
- Microservice orchestration components.

## 6.8 The Mediator trap ⚠️

A mediator can become a God Object.

If it knows everything and handles every business rule, it becomes difficult to maintain.

Keep responsibilities focused and split large mediators into smaller coordinators when appropriate.

**Memory trick:** Mediator = Let one coordinator manage communication among many objects. 🤝

---

# PART VI — MEMENTO PATTERN

# 7. Memento Pattern ⏪

## 7.1 Everyday analogy — Save game progress 🎮

Imagine playing a game.

You reach level 20.

You save your progress.

Later, you make a mistake and want to return to the previous saved state.

A saved snapshot allows you to restore an earlier state.

This is the central idea of Memento.

## 7.2 Definition

The Memento pattern captures and externalises an object's internal state so that it can be restored later without violating encapsulation.

**Core idea: Save an object's state as a snapshot and restore it when needed.**

## 7.3 Architecture

The classic participants are:

| Participant | Responsibility |
|---|---|
| Originator | Owns the state and creates/restores snapshots |
| Memento | Stores the captured state |
| Caretaker | Stores and manages mementos without inspecting their internals |

### Visualisation

```text
             ORIGINATOR
                  |
                  | save()
                  v
                MEMENTO
                  |
                  v
               CARETAKER
                  |
                  | stores snapshot
                  v
               HISTORY

RESTORE:
               CARETAKER
                  |
                  v
                MEMENTO
                  |
                  v
             ORIGINATOR
                  |
                  v
             OLD STATE
```

## 7.4 Python implementation — Text editor

Memento:

```python
class Memento:

    def __init__(self, text):
        self._text = text

    def get_state(self):
        return self._text
```

Originator:

```python
class TextEditor:

    def __init__(self):
        self.text = ""

    def write(self, value):
        self.text += value

    def save(self):
        return Memento(self.text)

    def restore(self, memento):
        self.text = memento.get_state()

    def show(self):
        print(self.text)
```

Caretaker:

```python
class History:

    def __init__(self):
        self.snapshots = []

    def save(self, memento):
        self.snapshots.append(memento)

    def undo(self):
        if len(self.snapshots) > 1:
            self.snapshots.pop()

        if self.snapshots:
            return self.snapshots[-1]

        return None
```

Usage:

```python
editor = TextEditor()

history = History()

editor.write("Hello")

history.save(editor.save())

editor.write(" World")

history.save(editor.save())

editor.show()

previous = history.undo()

if previous:
    editor.restore(previous)

editor.show()
```

Output:

```text
Hello World
Hello
```

## 7.5 Why is Memento useful?

It supports:

- Undo.
- Redo.
- Save points.
- Game checkpoints.
- Workflow rollback.
- Configuration restoration.
- Document history.

## 7.6 Memento versus Command

| Memento | Command |
|---|---|
| Stores a previous state | Stores an operation/request |
| Restores snapshots | Executes or reverses commands |
| Useful for checkpoint-style undo | Useful for operation-based undo |
| Can require substantial snapshot storage | Can store only operation-specific information |

A text editor may combine both patterns.

## 7.7 Deep copy and state snapshots ⚠️

A snapshot must preserve the state needed for restoration.

A shallow copy may not be sufficient when an object contains mutable nested structures.

For example:

```python
state = {
    "student": "Aman",
    "marks": [80, 90, 85]
}
```

If a snapshot shares the same mutable list, later modifications may affect the supposed historical state.

Use an appropriate snapshot strategy:

- Immutable values.
- Defensive copying.
- Deep copying where appropriate.
- Explicit serialisation.
- Persistent data structures.

Do not blindly copy external resources such as open sockets or database connections.

**Memory trick:** Memento = Save a snapshot now, restore it later. ⏪

---

# PART VII — OBSERVER PATTERN

# 8. Observer Pattern 👀

## 8.1 Everyday analogy — YouTube subscriptions ▶️

Imagine subscribing to a YouTube channel.

Whenever the channel publishes a new video, subscribers receive a notification.

The channel does not need to know every subscriber's internal implementation.

It only needs to notify its registered subscribers.

```text
              YOUTUBE CHANNEL
                     |
                NEW VIDEO
                     |
          +----------+----------+
          |          |          |
          v          v          v
       USER A      USER B     USER C
          |          |          |
          v          v          v
      NOTIFIED    NOTIFIED   NOTIFIED
```

This is the Observer pattern.

## 8.2 Definition

The Observer pattern defines a one-to-many dependency between objects.

When the subject changes state, its registered observers are notified automatically.

**Core idea: One object publishes changes, and multiple dependent objects react.**

## 8.3 Why do we need Observer?

Suppose a student's examination result changes.

Several components may need updates:

- Student dashboard.
- Parent notification.
- Analytics.
- Academic records.
- Activity history.

Without Observer, the result service might directly depend on every component.

That creates coupling.

Observer separates the publisher from its subscribers.

## 8.4 Architecture

```text
                SUBJECT
                   |
             STATE CHANGES
                   |
          +--------+--------+
          |        |        |
          v        v        v
       OBSERVER A OBSERVER B OBSERVER C
          |        |        |
          v        v        v
        UPDATE   UPDATE   UPDATE
```

## 8.5 Participants

| Participant | Responsibility |
|---|---|
| Subject | Maintains observers and publishes changes |
| Observer | Defines notification behaviour |
| Concrete Subject | Stores the changing state |
| Concrete Observer | Reacts to updates |

## 8.6 Python implementation

Observer interface:

```python
from abc import ABC, abstractmethod


class Observer(ABC):

    @abstractmethod
    def update(self, message):
        pass
```

Concrete observers:

```python
class StudentDashboard(Observer):

    def update(self, message):
        print("Dashboard:", message)


class ParentNotification(Observer):

    def update(self, message):
        print("Parent notification:", message)
```

Subject:

```python
class ResultPublisher:

    def __init__(self):
        self.observers = []

    def subscribe(self, observer):
        if observer not in self.observers:
            self.observers.append(observer)

    def unsubscribe(self, observer):
        if observer in self.observers:
            self.observers.remove(observer)

    def publish(self, message):

        for observer in self.observers:
            observer.update(message)
```

Usage:

```python
publisher = ResultPublisher()

dashboard = StudentDashboard()

parent = ParentNotification()

publisher.subscribe(dashboard)

publisher.subscribe(parent)

publisher.publish("Your examination result is available.")
```

Output:

```text
Dashboard: Your examination result is available.
Parent notification: Your examination result is available.
```

## 8.7 Event flow

```text
RESULT UPDATED
      |
      v
PUBLISHER
      |
      v
NOTIFY SUBSCRIBERS
      |
      +--------+--------+
      |        |        |
      v        v        v
   DASHBOARD PARENT   ANALYTICS
      |        |        |
      v        v        v
   REFRESH   ALERT    UPDATE
```

## 8.8 Observer in Java

Java provides the listener pattern through interfaces and event-related APIs.

A simple implementation:

```java
import java.util.ArrayList;
import java.util.List;

interface Observer {
    void update(String message);
}

class Dashboard implements Observer {

    public void update(String message) {
        System.out.println("Dashboard: " + message);
    }
}

class ResultPublisher {

    private final List<Observer> observers = new ArrayList<>();

    void subscribe(Observer observer) {
        observers.add(observer);
    }

    void unsubscribe(Observer observer) {
        observers.remove(observer);
    }

    void publish(String message) {

        for (Observer observer : List.copyOf(observers)) {
            observer.update(message);
        }
    }
}
```

## 8.9 Observer in JavaScript

JavaScript applications frequently use event-driven communication.

```javascript
class EventPublisher {

    constructor() {
        this.listeners = [];
    }

    subscribe(listener) {
        this.listeners.push(listener);
    }

    unsubscribe(listener) {
        this.listeners = this.listeners.filter(
            item => item !== listener
        );
    }

    publish(data) {
        for (const listener of this.listeners) {
            listener(data);
        }
    }
}

const publisher = new EventPublisher();

publisher.subscribe(message => {
    console.log("Dashboard:", message);
});

publisher.subscribe(message => {
    console.log("Notification:", message);
});

publisher.publish("New result available");
```

## 8.10 Observer versus Pub/Sub

These concepts are related but not identical.

| Observer | Publish-Subscribe |
|---|---|
| Often direct subject-observer relationship | Often uses an intermediary event broker |
| Subject knows its observers | Publisher may not know subscribers |
| Commonly in-process | Can be distributed |
| Direct notification is common | Broker or message bus is common |

A distributed Pub/Sub system is not automatically the classic GoF Observer pattern.

## 8.11 Important engineering considerations ⚠️

Consider:

- Observer registration and removal.
- Duplicate subscriptions.
- Memory leaks caused by retained listeners.
- Thread safety.
- Event ordering.
- Failed observers.
- Slow observers.
- Re-entrant notifications.

For asynchronous systems, a message queue or event broker may be more appropriate.

**Memory trick:** Observer = Subscribe once, receive updates automatically. 👀

---

# PART VIII — STATE PATTERN

# 9. State Pattern 🚦

## 9.1 Everyday analogy — Traffic lights

A traffic light has different states:

- Red.
- Yellow.
- Green.

Its behaviour depends on its current state.

For example:

```text
RED
 |
 | timer
 v
GREEN
 |
 | timer
 v
YELLOW
 |
 | timer
 v
RED
```

A traffic light cannot behave as though it is simultaneously red and green.

Its current state determines which actions are valid.

This is the central idea of the State pattern.

## 9.2 Definition

The State pattern allows an object to alter its behaviour when its internal state changes.

The object appears to change its class from the client's perspective.

**Core idea: Represent each state as an object and delegate state-dependent behaviour to the current state.**

## 9.3 Without State

Consider an order management system.

Possible states:

- Created.
- Paid.
- Shipped.
- Delivered.
- Cancelled.

You might write:

```python
if status == "created":
    ...

elif status == "paid":
    ...

elif status == "shipped":
    ...

elif status == "delivered":
    ...

elif status == "cancelled":
    ...
```

As states and operations increase, conditional logic can become difficult to manage.

State objects can isolate state-specific behaviour.

## 9.4 Architecture

```text
                 CONTEXT
                    |
                    v
              CURRENT STATE
                    |
          +---------+---------+
          |         |         |
          v         v         v
        STATE A   STATE B   STATE C
          |         |         |
          v         v         v
       BEHAVIOUR  BEHAVIOUR  BEHAVIOUR
```

## 9.5 Python implementation — Order system

State interface:

```python
from abc import ABC, abstractmethod


class OrderState(ABC):

    @abstractmethod
    def pay(self, order):
        pass

    @abstractmethod
    def ship(self, order):
        pass
```

Concrete states:

```python
class CreatedState(OrderState):

    def pay(self, order):

        print("Payment successful")

        order.state = PaidState()

    def ship(self, order):

        print("Cannot ship an unpaid order")


class PaidState(OrderState):

    def pay(self, order):

        print("Order is already paid")

    def ship(self, order):

        print("Order shipped")

        order.state = ShippedState()


class ShippedState(OrderState):

    def pay(self, order):

        print("Order is already paid")

    def ship(self, order):

        print("Order is already shipped")
```

Context:

```python
class Order:

    def __init__(self):
        self.state = CreatedState()

    def pay(self):
        self.state.pay(self)

    def ship(self):
        self.state.ship(self)
```

Usage:

```python
order = Order()

order.ship()

order.pay()

order.ship()

order.ship()
```

Output:

```text
Cannot ship an unpaid order
Payment successful
Order shipped
Order is already shipped
```

## 9.6 State transition diagram

```text
             CREATED
                |
              pay()
                |
                v
               PAID
                |
              ship()
                |
                v
             SHIPPED
```

## 9.7 State versus Strategy

This is an extremely important comparison.

Both patterns use interchangeable behaviour objects.

However, their intentions differ.

| State | Strategy |
|---|---|
| Models an object's current condition | Models an interchangeable algorithm |
| Behaviour depends on internal state | Behaviour is selected by configuration or decision |
| State transitions are central | Algorithm selection is central |
| States may transition to other states | Strategies are usually independent alternatives |
| Often controlled by a context | Usually supplied or selected by the client/context |

### Example

Payment method selection:

```text
UPI / CARD / NET BANKING
```

This is usually a Strategy problem.

Order lifecycle:

```text
CREATED → PAID → SHIPPED → DELIVERED
```

This is usually a State problem.

## 9.8 Real-world applications

- Order lifecycle.
- Authentication sessions.
- Network connections.
- Document workflows.
- Game character states.
- Payment lifecycle.
- Device operating modes.
- Protocol state machines.

**Memory trick:** State = The current condition determines the object's behaviour. 🚦

---

# PART IX — STRATEGY PATTERN

# 10. Strategy Pattern 🧭

## 10.1 Everyday analogy — Choosing a route

Imagine travelling from your home to college.

You can choose:

- Fastest route.
- Shortest route.
- Cheapest route.
- Route with the least traffic.

The destination is the same.

Only the algorithm for selecting the route changes.

```text
                 TRAVEL REQUEST
                        |
                        v
                 ROUTE STRATEGY
                        |
           +------------+------------+
           |            |            |
           v            v            v
        FASTEST      SHORTEST      CHEAPEST
           |            |            |
           +------------+------------+
                        |
                        v
                  SELECTED ROUTE
```

That is Strategy.

## 10.2 Definition

The Strategy pattern defines a family of algorithms, encapsulates each one and makes them interchangeable.

It allows an algorithm to vary independently from the clients that use it.

**Core idea: Put different algorithms behind a common interface and select the one needed.**

## 10.3 Why is Strategy useful?

Consider a payment application.

It supports:

- UPI.
- Credit card.
- Debit card.
- Net banking.

A large conditional statement may work initially.

But as payment methods increase, the payment logic becomes harder to maintain.

Strategy gives every payment method its own implementation.

## 10.4 Architecture

```text
                 CONTEXT
                    |
                    v
              STRATEGY API
                    |
          +---------+---------+
          |         |         |
          v         v         v
        UPI       CARD     NET BANKING
      STRATEGY  STRATEGY   STRATEGY
          |         |         |
          +---------+---------+
                    |
                    v
             EXECUTE ALGORITHM
```

## 10.5 Python implementation — Sorting strategies

Strategy interface:

```python
from abc import ABC, abstractmethod


class SortStrategy(ABC):

    @abstractmethod
    def sort(self, data):
        pass
```

Concrete strategies:

```python
class AscendingSort(SortStrategy):

    def sort(self, data):
        return sorted(data)


class DescendingSort(SortStrategy):

    def sort(self, data):
        return sorted(data, reverse=True)
```

Context:

```python
class DataProcessor:

    def __init__(self, strategy):
        self.strategy = strategy

    def set_strategy(self, strategy):
        self.strategy = strategy

    def process(self, data):
        return self.strategy.sort(data)
```

Usage:

```python
data = [5, 2, 9, 1, 7]

processor = DataProcessor(AscendingSort())

print(processor.process(data))

processor.set_strategy(DescendingSort())

print(processor.process(data))
```

Output:

```text
[1, 2, 5, 7, 9]
[9, 7, 5, 2, 1]
```

## 10.6 What happened?

```text
DATA
 |
 v
DATA PROCESSOR
 |
 v
CURRENT STRATEGY
 |
 +---- ASCENDING
 |
 +---- DESCENDING
 |
 v
RESULT
```

The processor does not need to know the internal sorting algorithm.

## 10.7 Strategy in C++20/23

```cpp
#include <algorithm>
#include <iostream>
#include <memory>
#include <vector>

class SortStrategy {
public:
    virtual void sort(std::vector<int>& data) = 0;
    virtual ~SortStrategy() = default;
};

class AscendingSort : public SortStrategy {
public:
    void sort(std::vector<int>& data) override {
        std::sort(data.begin(), data.end());
    }
};

class DescendingSort : public SortStrategy {
public:
    void sort(std::vector<int>& data) override {
        std::sort(
            data.begin(),
            data.end(),
            std::greater<>()
        );
    }
};

class DataProcessor {
private:
    std::unique_ptr<SortStrategy> strategy;

public:
    explicit DataProcessor(
        std::unique_ptr<SortStrategy> s
    ) : strategy(std::move(s)) {}

    void process(std::vector<int>& data) {
        strategy->sort(data);
    }
};
```

## 10.8 Strategy in Java

```java
import java.util.*;

interface SortStrategy {
    List<Integer> sort(List<Integer> data);
}

class AscendingSort implements SortStrategy {

    public List<Integer> sort(List<Integer> data) {

        List<Integer> result = new ArrayList<>(data);

        Collections.sort(result);

        return result;
    }
}

class DescendingSort implements SortStrategy {

    public List<Integer> sort(List<Integer> data) {

        List<Integer> result = new ArrayList<>(data);

        result.sort(Collections.reverseOrder());

        return result;
    }
}
```

## 10.9 Strategy in JavaScript

JavaScript can use functions directly as strategies.

```javascript
const ascending = data =>
    [...data].sort((a, b) => a - b);

const descending = data =>
    [...data].sort((a, b) => b - a);

class DataProcessor {

    constructor(strategy) {
        this.strategy = strategy;
    }

    process(data) {
        return this.strategy(data);
    }
}

const processor = new DataProcessor(ascending);

console.log(processor.process([5, 2, 9, 1]));

processor.strategy = descending;

console.log(processor.process([5, 2, 9, 1]));
```

## 10.10 Strategy versus State versus Command

| Pattern | Main Intention |
|---|---|
| Strategy | Choose an algorithm |
| State | Change behaviour according to current state |
| Command | Represent a request as an object |

These patterns may share implementation mechanisms, but their design intentions differ.

## 10.11 Real-world applications

- Payment algorithms.
- Compression algorithms.
- Sorting.
- Authentication methods.
- Route selection.
- Pricing calculations.
- Recommendation algorithms.
- Search ranking.
- Data transformation.

**Memory trick:** Strategy = Same goal, different interchangeable algorithms. 🧭

---

# PART X — TEMPLATE METHOD PATTERN

# 11. Template Method Pattern 📋

## 11.1 Everyday analogy — Preparing an examination result

Imagine every examination result follows the same general process:

1. Load student data.
2. Calculate marks.
3. Determine grade.
4. Generate report.

But different examinations may use different grading rules.

The overall process remains the same.

Some individual steps change.

That is Template Method.

## 11.2 Definition

The Template Method pattern defines the skeleton of an algorithm in a base class while allowing subclasses to redefine certain steps without changing the overall algorithm structure.

**Core idea: Fix the workflow, customise selected steps.**

## 11.3 Architecture

```text
                 BASE CLASS
                      |
                      v
               TEMPLATE METHOD
                      |
         +------------+------------+
         |            |            |
         v            v            v
       STEP 1       STEP 2       STEP 3
         |            |            |
         |            v            |
         |       CUSTOMISABLE       |
         |            |            |
         +------------+------------+
                      |
                      v
                 FINAL RESULT
```

## 11.4 Python implementation

Base class:

```python
from abc import ABC, abstractmethod


class Examination:

    def generate_result(self):

        self.load_marks()

        total = self.calculate_total()

        grade = self.calculate_grade(total)

        self.generate_report(total, grade)

    def load_marks(self):
        print("Loading examination marks")

    @abstractmethod
    def calculate_total(self):
        pass

    @abstractmethod
    def calculate_grade(self, total):
        pass

    def generate_report(self, total, grade):

        print("Total:", total)

        print("Grade:", grade)
```

Concrete implementation:

```python
class UniversityExamination(Examination):

    def calculate_total(self):
        return 85

    def calculate_grade(self, total):

        if total >= 75:
            return "A"

        if total >= 60:
            return "B"

        return "C"
```

Usage:

```python
exam = UniversityExamination()

exam.generate_result()
```

Output:

```text
Loading examination marks
Total: 85
Grade: A
```

## 11.5 Important concept — Hook methods

A hook is an optional method that subclasses may override.

Example:

```python
class ReportGenerator:

    def generate(self):

        self.load_data()

        if self.should_include_summary():
            self.generate_summary()

        self.export()

    def load_data(self):
        print("Loading data")

    def should_include_summary(self):
        return True

    def generate_summary(self):
        print("Generating summary")

    def export(self):
        print("Exporting report")
```

The hook provides a customisation point without requiring every subclass to implement it.

## 11.6 Template Method versus Strategy

| Template Method | Strategy |
|---|---|
| Usually relies on inheritance | Usually relies on composition |
| Base class defines algorithm skeleton | Strategy object provides an algorithm |
| Subclasses customise selected steps | Algorithms are interchangeable |
| Workflow structure remains fixed | Context delegates the algorithm |

## 11.7 Real-world applications

- Data import pipelines.
- Report generation.
- Document processing.
- Test frameworks.
- ETL pipelines.
- Authentication workflows.
- Build processes.
- Standardised business procedures.

## 11.8 Important design warning ⚠️

Template Method can create rigid inheritance hierarchies.

If algorithms need frequent runtime switching, Strategy may be more appropriate.

**Memory trick:** Template Method = Same recipe, customisable ingredients. 📋

---

# PART XI — VISITOR PATTERN

# 12. Visitor Pattern 🚶

## 12.1 Everyday analogy — Different inspectors visiting a university

Imagine a university campus containing:

- Students.
- Teachers.
- Departments.
- Laboratories.
- Libraries.

Different inspectors may visit the same campus.

For example:

- Financial auditor.
- Security inspector.
- Academic evaluator.

Each inspector performs different operations on the same elements.

You do not necessarily want to add every inspection method to every existing class.

Visitor separates the operation from the element structure.

## 12.2 Definition

The Visitor pattern represents an operation to be performed on elements of an object structure.

It allows new operations to be added without changing the element classes, provided the visitor interface and element acceptance mechanism remain compatible.

**Core idea: Separate operations from the objects on which those operations operate.**

## 12.3 Architecture

The classic participants are:

| Participant | Responsibility |
|---|---|
| Visitor | Declares operations for element types |
| Concrete Visitor | Implements those operations |
| Element | Declares an accept operation |
| Concrete Element | Calls the appropriate visitor method |
| Object Structure | Stores or traverses elements |

### Visualisation

```text
                  VISITOR
                     |
           +---------+---------+
           |                   |
           v                   v
      Student Visit       Teacher Visit
           |                   |
           v                   v
        STUDENT              TEACHER
           |                   |
           +---------+---------+
                     |
                     v
                ACCEPT VISITOR
```

## 12.4 Double dispatch — The important idea

Visitor often uses a technique called double dispatch.

Ordinary method dispatch selects behaviour based on the receiver object.

Visitor uses two stages:

1. The element accepts a visitor.
2. The element calls the visitor method corresponding to its concrete type.

This lets the visitor perform type-specific operations.

## 12.5 Python implementation

Visitor:

```python
class Visitor:

    def visit_student(self, student):
        raise NotImplementedError

    def visit_teacher(self, teacher):
        raise NotImplementedError
```

Elements:

```python
class Student:

    def __init__(self, name, marks):
        self.name = name
        self.marks = marks

    def accept(self, visitor):
        visitor.visit_student(self)


class Teacher:

    def __init__(self, name, department):
        self.name = name
        self.department = department

    def accept(self, visitor):
        visitor.visit_teacher(self)
```

Concrete visitor:

```python
class ReportVisitor(Visitor):

    def visit_student(self, student):

        print(
            "Student:",
            student.name,
            "Marks:",
            student.marks
        )

    def visit_teacher(self, teacher):

        print(
            "Teacher:",
            teacher.name,
            "Department:",
            teacher.department
        )
```

Usage:

```python
elements = [
    Student("Aman", 90),
    Teacher("Rahul", "CSE")
]

visitor = ReportVisitor()

for element in elements:
    element.accept(visitor)
```

Output:

```text
Student: Aman Marks: 90
Teacher: Rahul Department: CSE
```

## 12.6 Why is Visitor useful?

Imagine you already have 20 element classes.

You want to add:

- Export to JSON.
- Export to XML.
- Generate reports.
- Calculate statistics.
- Perform validation.

Visitor can add these operations without placing every operation inside every element class.

## 12.7 The trade-off ⚖️

Visitor makes adding new operations easier.

But adding a new element type can require changing every visitor interface and its concrete implementations.

| Change | Visitor |
|---|---|
| Add a new operation | Usually easier |
| Add a new element type | Often more expensive |
| Stable element hierarchy | Good fit |
| Frequently changing element types | May be a poor fit |

## 12.8 Visitor in C++20/23

```cpp
#include <iostream>
#include <string>
#include <vector>

class Student;
class Teacher;

class Visitor {
public:
    virtual void visit(Student&) = 0;
    virtual void visit(Teacher&) = 0;
    virtual ~Visitor() = default;
};

class Element {
public:
    virtual void accept(Visitor&) = 0;
    virtual ~Element() = default;
};

class Student : public Element {
public:
    std::string name;

    explicit Student(std::string n)
        : name(std::move(n)) {}

    void accept(Visitor& visitor) override {
        visitor.visit(*this);
    }
};

class Teacher : public Element {
public:
    std::string department;

    explicit Teacher(std::string d)
        : department(std::move(d)) {}

    void accept(Visitor& visitor) override {
        visitor.visit(*this);
    }
};

class ReportVisitor : public Visitor {
public:
    void visit(Student& student) override {
        std::cout << "Student: " << student.name << '\n';
    }

    void visit(Teacher& teacher) override {
        std::cout << "Department: "
                  << teacher.department << '\n';
    }
};
```

## 12.9 Real-world applications

- Compiler abstract syntax trees.
- Static analysis.
- Code generation.
- Document processing.
- Reporting.
- Serialization.
- Complex object-tree operations.

**Memory trick:** Visitor = Add new operations to an existing object structure. 🚶

---

# PART XII — ALL ELEVEN PATTERNS COMPARED

# 13. The Behavioural Pattern Control Room 🎛️

Now let's compare all eleven patterns together.

| Pattern | Problem | Solution |
|---|---|---|
| Chain of Responsibility | Which handler should process a request? | Pass request through handlers |
| Command | How can an action become a reusable object? | Encapsulate request |
| Interpreter | How can a small grammar be evaluated? | Represent grammar and evaluate |
| Iterator | How can a collection be traversed uniformly? | Provide traversal abstraction |
| Mediator | How can many objects communicate with less coupling? | Centralise interaction |
| Memento | How can previous state be restored? | Capture snapshots |
| Observer | How can dependents learn about changes? | Publish notifications |
| State | How can behaviour depend on current state? | Delegate to state objects |
| Strategy | How can algorithms be interchangeable? | Encapsulate algorithms |
| Template Method | How can workflow steps be customised? | Fix algorithm skeleton |
| Visitor | How can new operations be added to an object structure? | Separate operations into visitors |

## 13.1 Eleven memory sentences

```text
CHAIN OF RESPONSIBILITY
"Pass the request along."

COMMAND
"Turn an action into an object."

INTERPRETER
"Represent and evaluate grammar."

ITERATOR
"Give me the next element."

MEDIATOR
"Let me coordinate communication."

MEMENTO
"Save and restore state."

OBSERVER
"Notify everyone who subscribed."

STATE
"Behaviour depends on current state."

STRATEGY
"Choose the algorithm."

TEMPLATE METHOD
"Keep the workflow, customise the steps."

VISITOR
"Add operations to existing elements."
```

## 13.2 Decision tree 🌳

```text
                  BEHAVIOURAL PROBLEM
                           |
         +-----------------+-----------------+
         |                 |                 |
         v                 v                 v
     REQUEST             OBJECT            ALGORITHM
     HANDLING          COMMUNICATION        OR STATE
         |                 |                 |
         v                 v                 v
      COMMAND           OBSERVER           STRATEGY
      CHAIN              MEDIATOR           STATE
                         ITERATOR           TEMPLATE
                         MEMENTO
                         VISITOR
                         INTERPRETER
```

This is a learning aid, not a complete selection algorithm.

Choose a pattern based on the actual design problem.

---

# PART XIII — IMPORTANT PATTERN COMPARISONS

# 14. Similar Patterns That Students Commonly Confuse ⚖️

## 14.1 State versus Strategy

| State | Strategy |
|---|---|
| Models an object's condition | Models an algorithm |
| State transitions matter | Algorithm selection matters |
| Behaviour changes with state | Behaviour changes with chosen strategy |
| Example: Order lifecycle | Example: Payment method |

## 14.2 Observer versus Mediator

| Observer | Mediator |
|---|---|
| Publishes state changes | Coordinates interactions |
| Publisher notifies observers | Colleagues communicate through mediator |
| One-to-many notification is common | Many-to-many coordination is common |
| Example: Result notifications | Example: Chat room coordination |

## 14.3 Command versus Strategy

| Command | Strategy |
|---|---|
| Encapsulates an operation request | Encapsulates an algorithm |
| Can support undo and queueing | Supports algorithm replacement |
| Example: Undoable edit | Example: Sorting method |

## 14.4 Command versus Memento

| Command | Memento |
|---|---|
| Stores an action | Stores a state snapshot |
| Can execute or reverse operations | Restores previous state |
| Operation-oriented | State-oriented |

## 14.5 Chain of Responsibility versus Decorator

| Chain of Responsibility | Decorator |
|---|---|
| Passes requests through handlers | Wraps an object to add responsibilities |
| Handler may stop or forward | Decorators usually delegate through wrappers |
| Processing responsibility is distributed | Additional behaviour is composed |
| Example: Request validation | Example: Logging wrapper |

## 14.6 Template Method versus Strategy

| Template Method | Strategy |
|---|---|
| Inheritance-based variation | Composition-based variation |
| Fixed workflow skeleton | Interchangeable algorithm |
| Subclasses override steps | Strategy object provides behaviour |

## 14.7 Visitor versus Interpreter

| Visitor | Interpreter |
|---|---|
| Adds operations to an object structure | Evaluates expressions in a grammar |
| Uses visitor dispatch | Uses expression evaluation |
| Common with AST processing | Common with small language evaluation |

---

# PART XIV — BEHAVIOURAL PATTERNS AND SOLID

# 15. Connection with SOLID Principles 🧱

Behavioural patterns can support SOLID principles when applied carefully.

| Pattern | Related Principles | Possible Benefit |
|---|---|---|
| Chain of Responsibility | SRP, OCP | Separate handlers and extend processing |
| Command | SRP, OCP | Encapsulate operations |
| Interpreter | SRP | Separate grammar rules from evaluation |
| Iterator | SRP, DIP | Separate traversal from collection storage |
| Mediator | SRP | Centralise coordination |
| Memento | SRP, encapsulation | Separate snapshot management |
| Observer | OCP, DIP | Reduce publisher-subscriber coupling |
| State | SRP, OCP | Separate state-specific behaviour |
| Strategy | OCP, DIP | Replace algorithms through abstractions |
| Template Method | OCP, LSP | Customise steps while preserving workflow |
| Visitor | OCP in terms of adding operations | Add operations without modifying element classes |

These relationships are not automatic guarantees.

A Mediator can violate SRP if it becomes too large.

A Strategy implementation can still violate DIP if it depends on unstable concrete classes.

A Visitor can make element-type evolution difficult.

Design quality depends on how the pattern is applied.

---

# PART XV — MULTI-LANGUAGE ENGINEERING

# 16. Behavioural Patterns Across Languages 🌍

Different languages express the same design intent through different mechanisms.

| Language | Common Mechanisms |
|---|---|
| C++ | Abstract classes, virtual functions, templates, lambdas, smart pointers |
| Java | Interfaces, abstract classes, functional interfaces, generics |
| Python | Duck typing, ABC, generators, callbacks, first-class functions |
| C# | Interfaces, delegates, events, generics, async workflows |
| JavaScript | Functions, closures, callbacks, Promises, events |
| TypeScript | Interfaces, types, callbacks, generics |
| Kotlin | Interfaces, lambdas, higher-order functions, coroutines |
| Swift | Protocols, closures, enums, associated values |
| Go | Interfaces, function values, channels, goroutines |
| Rust | Traits, enums, closures, iterators, ownership |

## 16.1 An important lesson

Not every behavioural pattern requires a large class hierarchy.

For example:

- Strategy can be represented by a function.
- Observer can be implemented through callbacks.
- Command can be represented by a callable object.
- Iterator may already be a language feature.
- State may use an enum and a transition function.
- Mediator may be an event coordinator.

The GoF patterns describe design intent, not mandatory syntax.

## 16.2 Python-specific concepts

Python offers:

- Generators.
- Iterators.
- First-class functions.
- Decorators.
- Context managers.
- Abstract base classes.
- Protocols.
- Async generators.

These language features can implement behavioural designs naturally.

## 16.3 Java-specific concepts

Java offers:

- Interfaces.
- Functional interfaces.
- Lambdas.
- Streams.
- Iterator.
- Event listeners.
- Generics.
- Executors.

## 16.4 C++-specific concepts

C++ offers:

- Virtual dispatch.
- Templates.
- Callable objects.
- Lambdas.
- Iterators.
- `std::function`.
- Smart pointers.
- Move semantics.

## 16.5 JavaScript and TypeScript concepts

Modern JavaScript and TypeScript offer:

- Functions as values.
- Closures.
- Event listeners.
- Promises.
- Async/await.
- Iterables.
- Generators.
- Structural interfaces.

TypeScript types and interfaces are generally erased during compilation, so they do not provide runtime validation by themselves.

## 16.6 Go-specific concepts

Go commonly uses:

- Interfaces.
- Function values.
- Channels.
- Goroutines.
- Context cancellation.
- Iterators in supported Go versions.

Go does not require conventional class inheritance to implement these designs.

## 16.7 Rust-specific concepts

Rust commonly uses:

- Traits.
- Enums.
- Pattern matching.
- Closures.
- Iterators.
- Ownership.
- Borrowing.
- Channels.
- Trait objects.

Rust's ownership model affects how handlers, observers, commands and state objects store references.

---

# PART XVI — PRACTICAL ENGINEERING CONSIDERATIONS

# 17. Performance, Memory, Concurrency and Security ⚙️

Behavioural patterns affect more than code organisation.

They can influence runtime behaviour and operational complexity.

## 17.1 Performance

| Pattern | Possible Performance Consideration |
|---|---|
| Chain | Multiple sequential handler calls |
| Command | Command object allocation or queue overhead |
| Interpreter | Evaluation overhead for expression trees |
| Iterator | Traversal and allocation costs |
| Mediator | Central coordination overhead |
| Memento | Snapshot creation and storage |
| Observer | Notification fan-out |
| State | State dispatch and object management |
| Strategy | Indirect algorithm dispatch |
| Template Method | Virtual calls or subclass dispatch |
| Visitor | Dispatch and traversal overhead |

Do not assume a pattern is slow or fast without measurement.

## 17.2 Memory management

Consider:

- Do commands retain large objects?
- Do observers remain registered indefinitely?
- Do mementos duplicate large states?
- Can a chain retain obsolete handlers?
- Can a mediator retain unused components?
- Do visitor objects retain references to entire object structures?
- Can state objects share mutable data safely?

## 17.3 Concurrency

Important questions:

- Can two threads execute the same command?
- Can an observer be removed while notification is running?
- Is a mediator thread-safe?
- Can two state transitions happen simultaneously?
- Are snapshots captured atomically?
- Can an iterator observe concurrent modification?
- Is a strategy implementation safe for concurrent use?

Patterns do not automatically guarantee thread safety.

## 17.4 Security

Behavioural architecture can support security through:

- Authentication handlers.
- Authorisation handlers.
- Audit commands.
- Event monitoring.
- Controlled state transitions.
- Permission-aware mediators.
- Secure workflow orchestration.

Security decisions must be enforced at appropriate trust boundaries.

A client-side UI event or an in-memory state check is not sufficient authorisation for a protected server-side operation.

---

# PART XVII — PRACTICAL CODING LABORATORY

# 18. Laboratory Exercises 🧪

Complete these exercises progressively.

## Lab 01 — Request Validation Chain

**Pattern:** Chain of Responsibility.

Build a request pipeline containing:

- Authentication.
- Input validation.
- Authorisation.
- Rate limiting.
- Request processing.

Deliverable:

`LAB-40-01-REQUEST-CHAIN/`

## Lab 02 — Undoable Text Editor

**Pattern:** Command.

Requirements:

- Insert text.
- Delete text.
- Undo.
- Redo.
- Maintain command history.

Deliverable:

`LAB-40-02-UNDOABLE-EDITOR/`

## Lab 03 — Arithmetic Expression Interpreter

**Pattern:** Interpreter.

Requirements:

- Numbers.
- Addition.
- Subtraction.
- Multiplication.
- Expression tree.
- Evaluation.

Deliverable:

`LAB-40-03-EXPRESSION-INTERPRETER/`

## Lab 04 — Custom Collection Iterator

**Pattern:** Iterator.

Requirements:

- Custom collection.
- Iterator implementation.
- Forward traversal.
- Empty collection handling.
- End-of-iteration behaviour.

Deliverable:

`LAB-40-04-CUSTOM-ITERATOR/`

## Lab 05 — Chat Room Mediator

**Pattern:** Mediator.

Requirements:

- Multiple users.
- Central chat room.
- Message coordination.
- User joining/leaving.
- Private message support.

Deliverable:

`LAB-40-05-CHAT-MEDIATOR/`

## Lab 06 — Snapshot-Based Text Editor

**Pattern:** Memento.

Requirements:

- Save snapshots.
- Restore snapshots.
- Undo.
- History management.
- Correct handling of mutable state.

Deliverable:

`LAB-40-06-TEXT-MEMENTO/`

## Lab 07 — University Result Notifications

**Pattern:** Observer.

Requirements:

- Result publisher.
- Dashboard subscriber.
- Parent notification subscriber.
- Analytics subscriber.
- Subscribe/unsubscribe.
- Notification tests.

Deliverable:

`LAB-40-07-RESULT-OBSERVER/`

## Lab 08 — Order State Machine

**Pattern:** State.

Requirements:

- Created.
- Paid.
- Shipped.
- Delivered.
- Cancelled.

Define valid transitions and reject invalid operations.

Deliverable:

`LAB-40-08-ORDER-STATE/`

## Lab 09 — Payment Strategy System

**Pattern:** Strategy.

Requirements:

- UPI strategy.
- Card strategy.
- Net banking strategy.
- Runtime strategy selection.
- Payment validation.

Deliverable:

`LAB-40-09-PAYMENT-STRATEGY/`

## Lab 10 — Report Generation Framework

**Pattern:** Template Method.

Requirements:

- Common report generation workflow.
- PDF report variant.
- CSV report variant.
- Customisable processing steps.
- Consistent validation.

Deliverable:

`LAB-40-10-REPORT-TEMPLATE/`

## Lab 11 — University Inspection Visitor

**Pattern:** Visitor.

Requirements:

- Student element.
- Teacher element.
- Department element.
- Financial report visitor.
- Academic report visitor.
- Security inspection visitor.

Deliverable:

`LAB-40-11-UNIVERSITY-VISITOR/`

## Lab 12 — Multi-Language Behavioural Comparison

Implement at least four patterns in:

- C++.
- Java.
- Python.
- TypeScript.

Compare:

- Interface design.
- Dispatch.
- Ownership.
- Error handling.
- Memory.
- Testing.

Deliverable:

`LAB-40-12-MULTI-LANGUAGE-COMPARISON.md`

---

# PART XVIII — INTERNSHIP ASSIGNMENT

# 19. Assignment — University Workflow and Event Management System 🏫

**Assignment ID:** `STAGE-VII-M40-A01`  
**Difficulty:** Intermediate → Advanced  
**Training Progression:** L2 → L3

## 19.1 Problem statement

Build a university workflow platform that coordinates academic and administrative operations.

The application must support:

- Student assignment submissions.
- Examination result notifications.
- Payment requests.
- Order-like academic workflows.
- Document history.
- Approval processes.
- Reporting.
- Multiple algorithms for evaluation and processing.

## 19.2 Pattern mapping

| Requirement | Pattern |
|---|---|
| Multi-step approval | Chain of Responsibility |
| Undoable administrative actions | Command |
| Simple rule expression evaluation | Interpreter |
| Traversing student records | Iterator |
| Coordinating UI/workflow components | Mediator |
| Restoring document or configuration state | Memento |
| Result notifications | Observer |
| Academic workflow lifecycle | State |
| Multiple grading algorithms | Strategy |
| Standardised report workflow | Template Method |
| Multiple report operations on domain elements | Visitor |

## 19.3 Suggested repository structure

```text
STAGE-VII-M40-A01/
│
├── README.md
│
├── docs/
│   ├── PROJECT_REQUIREMENTS.md
│   ├── BEHAVIOURAL_ANALYSIS.md
│   ├── REQUEST_CHAIN_DESIGN.md
│   ├── COMMAND_ARCHITECTURE.md
│   ├── EXPRESSION_LANGUAGE.md
│   ├── ITERATOR_DESIGN.md
│   ├── MEDIATOR_ARCHITECTURE.md
│   ├── SNAPSHOT_STRATEGY.md
│   ├── EVENT_NOTIFICATION_DESIGN.md
│   ├── WORKFLOW_STATE_MODEL.md
│   ├── ALGORITHM_STRATEGIES.md
│   ├── REPORT_WORKFLOW.md
│   ├── VISITOR_DESIGN.md
│   ├── UML_DIAGRAMS.md
│   ├── TEST_PLAN.md
│   ├── SECURITY_DESIGN.md
│   ├── DESIGN_DECISIONS.md
│   └── PROJECT_REVIEW.md
│
├── src/
│
├── tests/
│
└── examples/
```

## 19.4 Professional deliverables

- Requirements specification.
- Behavioural design diagrams.
- Source code.
- Unit tests.
- Integration tests.
- Error-handling documentation.
- State transition documentation.
- Event-flow documentation.
- Git history.
- Pull request.
- Code review report.

---

# PART XIX — ADVANCED ENGINEERING CHALLENGE

# 20. Challenge — DHritii Intelligent Workflow and Agent Coordination Framework 🤖

**Challenge ID:** `STAGE-VII-M40-C01`  
**Difficulty:** Advanced

Design a behavioural architecture for an AI companion platform.

The system may include:

- AI agents.
- Tool execution.
- Memory services.
- Notification systems.
- Authentication.
- Voice interactions.
- Background tasks.
- User workflows.
- Plugin integrations.

## 20.1 Suggested architectural mapping

| Requirement | Candidate Pattern |
|---|---|
| Sequential tool validation and approval | Chain of Responsibility |
| Encapsulated tool execution | Command |
| Simple user-defined rules | Interpreter |
| Traversal of tool/plugin collections | Iterator |
| Coordination among agents and services | Mediator |
| Conversation checkpoints | Memento |
| Event-driven notifications | Observer |
| Agent lifecycle and execution modes | State |
| Model/provider selection | Strategy |
| Standard agent execution pipeline | Template Method |
| Operations over heterogeneous plugin objects | Visitor |

These are design candidates, not mandatory choices.

The implementation must justify whether each pattern is actually needed.

## 20.2 Example architecture

```text
                  USER REQUEST
                       |
                       v
                REQUEST CHAIN
                       |
                       v
                COMMAND SYSTEM
                       |
                       v
                 AGENT MEDIATOR
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
    AI AGENT        MEMORY AGENT    TOOL AGENT
       |               |               |
       +---------------+---------------+
                       |
                       v
                 STRATEGY SELECTION
                       |
          +------------+------------+
          |            |            |
          v            v            v
       MODEL A       MODEL B       MODEL C
                       |
                       v
                STATE MANAGEMENT
                       |
                       v
                 EVENT OBSERVER
                       |
                       v
                USER NOTIFICATION
```

## 20.3 Engineering questions

### Chain of Responsibility

How should a user request pass through validation, authentication, policy checks and execution approval?

### Command

How can every tool invocation become a traceable, testable execution request?

### Interpreter

Can users define a small, safe rule language for automations?

### Iterator

How can the system traverse plugins, tools and memory records without exposing internal storage?

### Mediator

How can agents coordinate without depending directly on every other agent?

### Memento

How can an agent restore a previous conversation or workflow checkpoint?

### Observer

How can the application react to background task completion and other events?

### State

How should an agent move between idle, planning, executing, waiting, completed and failed states?

### Strategy

How can the system select different AI models or retrieval algorithms?

### Template Method

How can every agent execution follow a common lifecycle while customising specific steps?

### Visitor

How can new operations be applied to a stable collection of plugin or tool types?

## 20.4 Production considerations

Document:

- Request validation.
- Authorisation.
- Idempotency.
- Execution timeouts.
- Cancellation.
- Retries.
- Failure recovery.
- Event ordering.
- Snapshot retention.
- Resource ownership.
- Concurrent execution.
- Observability.
- Data privacy.
- Audit trails.

## 20.5 Expected deliverables

```text
STAGE-VII-M40-C01/
│
├── README.md
│
├── docs/
│   ├── REQUIREMENTS.md
│   ├── BEHAVIOURAL_ARCHITECTURE.md
│   ├── REQUEST_PIPELINE.md
│   ├── COMMAND_EXECUTION.md
│   ├── AGENT_COORDINATION.md
│   ├── WORKFLOW_STATE_MACHINE.md
│   ├── EVENT_MODEL.md
│   ├── STRATEGY_SELECTION.md
│   ├── SNAPSHOT_AND_RECOVERY.md
│   ├── TOOL_ITERATION.md
│   ├── INTERPRETER_DESIGN.md
│   ├── TEMPLATE_WORKFLOW.md
│   ├── VISITOR_OPERATIONS.md
│   ├── SECURITY_AND_FAILURES.md
│   ├── TEST_STRATEGY.md
│   └── ARCHITECTURE_REVIEW.md
│
├── src/
│
├── tests/
│
└── examples/
```

## 20.6 Success criteria

- All selected patterns have justified responsibilities.
- Components have clear interaction contracts.
- State transitions are validated.
- Commands are traceable.
- Notifications do not create uncontrolled dependencies.
- Workflow failures are handled.
- Snapshot restoration is reliable.
- Algorithms can be replaced.
- Tests cover normal and failure paths.
- The architecture remains maintainable as capabilities grow.

---

# PART XX — PROFESSIONAL ENGINEERING WORKFLOW

# 21. How to Work Like a Software Engineering Intern 👨‍💻

Behavioural patterns should be implemented through a disciplined engineering workflow.

### Step 1 — Understand the requirement

Determine what the system must do.

### Step 2 — Identify the interaction problem

Ask:

- Is this a request-routing problem?
- Is this an algorithm-selection problem?
- Is this an event-notification problem?
- Is this a state-management problem?
- Is this a coordination problem?

### Step 3 — Select the simplest suitable design

Do not force a GoF pattern into every feature.

### Step 4 — Define contracts

Specify interfaces, inputs, outputs, state transitions and failure behaviour.

### Step 5 — Model interactions

Use UML sequence diagrams, activity diagrams and state machines where useful.

### Step 6 — Implement

Build one responsibility at a time.

### Step 7 — Test

Cover:

- Expected behaviour.
- Invalid requests.
- Boundary conditions.
- Failure paths.
- State transitions.
- Concurrency where relevant.

### Step 8 — Review

Check coupling, cohesion, ownership, error handling and readability.

### Step 9 — Document

Record design decisions and trade-offs.

### Step 10 — Deliver

Use Git branches, commits, pull requests and code reviews.

### Professional workflow visualisation

```text
          REQUIREMENTS
               |
               v
        INTERACTION ANALYSIS
               |
               v
          PATTERN SELECTION
               |
               v
          DESIGN CONTRACTS
               |
               v
          UML MODELLING
               |
               v
          IMPLEMENTATION
               |
               v
              TESTING
               |
               v
         CODE REVIEW
               |
               v
          DOCUMENTATION
               |
               v
             DELIVERY
```

---

# PART XXI — INTERVIEW PREPARATION

# 22. Behavioural Design Pattern Interview Questions 🎤

### Q1. What are behavioural design patterns?

They are reusable approaches to organising communication and responsibilities among objects.

### Q2. Name all eleven classic GoF behavioural patterns.

Chain of Responsibility, Command, Interpreter, Iterator, Mediator, Memento, Observer, State, Strategy, Template Method and Visitor.

### Q3. What is Chain of Responsibility?

It passes a request through a sequence of handlers until the request is processed or rejected.

### Q4. What is Command?

It encapsulates a request as an object.

### Q5. What is Interpreter?

It represents and evaluates a language grammar.

### Q6. What is Iterator?

It provides sequential traversal without exposing the collection's internal representation.

### Q7. What is Mediator?

It centralises communication among interacting objects.

### Q8. What is Memento?

It captures and restores an object's previous state.

### Q9. What is Observer?

It establishes a one-to-many dependency so observers receive notifications when a subject changes.

### Q10. What is State?

It allows an object's behaviour to change according to its internal state.

### Q11. What is Strategy?

It encapsulates interchangeable algorithms behind a common contract.

### Q12. What is Template Method?

It defines an algorithm skeleton while allowing subclasses to customise selected steps.

### Q13. What is Visitor?

It separates operations from the object structures on which they operate.

### Q14. What is the difference between State and Strategy?

State represents changing internal conditions; Strategy represents interchangeable algorithms.

### Q15. What is the difference between Observer and Mediator?

Observer distributes notifications; Mediator coordinates interactions.

### Q16. What is the difference between Command and Strategy?

Command represents an operation request; Strategy represents an algorithm.

### Q17. How does Memento support Undo?

It stores previous states that can be restored.

### Q18. What is double dispatch?

It is a technique in which method selection depends on two types or dispatch stages, commonly used in Visitor.

### Q19. What is a hook method?

It is an optional customisation point in a Template Method workflow.

### Q20. What is the biggest advantage of Strategy?

It allows algorithms to change independently from the client using them.

### Q21. What is a disadvantage of Visitor?

Adding a new element type can require modifying all visitor implementations.

### Q22. Does Observer require a message broker?

No. The classic pattern can be implemented through direct in-process references.

### Q23. Does Command automatically support Undo?

No. Undo requires additional information and an explicit reversal or restoration mechanism.

### Q24. Does State require inheritance?

No. State can also be represented using functions, enums, data structures or other language-specific mechanisms.

### Q25. Should every problem use a design pattern?

No. Patterns are reusable design tools, not mandatory decorations.

---

# PART XXII — KNOWLEDGE CHECK

# 23. Test Your Understanding 🧠

## Section A — Fundamentals

1. Define behavioural design patterns.
2. How are they different from structural patterns?
3. What is object interaction?
4. Why is responsibility distribution important?

## Section B — Request and Algorithm Patterns

5. Explain Chain of Responsibility.
6. What is a handler?
7. Explain Command.
8. What is an invoker?
9. Explain Interpreter.
10. What is a grammar?
11. Explain Strategy.
12. Why is Strategy different from State?

## Section C — Traversal and Communication

13. Explain Iterator.
14. What is an iterator protocol?
15. Explain Mediator.
16. How does Mediator reduce coupling?
17. Explain Observer.
18. What is a publisher-subscriber relationship?

## Section D — State and Workflow

19. Explain Memento.
20. What is a snapshot?
21. Explain State.
22. What is a state transition?
23. Explain Template Method.
24. What is a hook method?

## Section E — Advanced Design

25. Explain Visitor.
26. What is double dispatch?
27. How does Visitor support adding operations?
28. What is the trade-off when adding new element types?
29. How can Command and Memento work together?
30. How can Mediator and Observer work together?

## Section F — Professional Engineering

31. How should a request pipeline handle failures?
32. How can an event system avoid memory leaks?
33. How should snapshots handle nested mutable data?
34. How can state transitions be tested?
35. Why should asynchronous operations support cancellation?
36. How should design patterns be justified in a code review?

---

# PART XXIII — MASTERY TRACKER

# 24. Module 40 Progress Dashboard 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Chain of Responsibility | Not started | Understood | Implemented | Built request pipeline | Designed extensible handlers | Mastered |
| Command | Not started | Understood | Implemented | Built undoable actions | Designed command execution framework | Mastered |
| Interpreter | Not started | Understood | Implemented | Evaluated expressions | Designed small DSL | Mastered |
| Iterator | Not started | Understood | Implemented | Built custom traversal | Designed reusable iteration APIs | Mastered |
| Mediator | Not started | Understood | Implemented | Coordinated components | Designed modular coordination | Mastered |
| Memento | Not started | Understood | Implemented | Restored snapshots | Designed reliable history | Mastered |
| Observer | Not started | Understood | Implemented | Built event notifications | Designed scalable event flows | Mastered |
| State | Not started | Understood | Implemented | Built lifecycle model | Designed complex state machines | Mastered |
| Strategy | Not started | Understood | Implemented | Switched algorithms | Designed extensible algorithm frameworks | Mastered |
| Template Method | Not started | Understood | Implemented | Customised workflows | Designed reusable processing pipelines | Mastered |
| Visitor | Not started | Understood | Implemented | Added new operations | Designed extensible object operations | Mastered |
| Multi-language Engineering | Not started | Compared | Implemented | Cross-language integration | Evaluated runtime trade-offs | Mastered |
| Professional Engineering | Not started | Observed | Documented | Reviewed | Owned subsystem delivery | Mastered |

## 24.1 Evidence requirements

Maintain:

- Source code.
- Automated tests.
- UML diagrams.
- Sequence diagrams.
- State diagrams.
- Event-flow documentation.
- Design decisions.
- Performance observations.
- Error-handling documentation.
- Git commits.
- Pull requests.
- Code review reports.

---

# PART XXIV — MODULE COMPLETION CRITERIA

# 25. Technical Completion Checklist 🏆

- [ ] Explain all eleven behavioural patterns.
- [ ] Implement Chain of Responsibility.
- [ ] Implement Command.
- [ ] Build an expression Interpreter.
- [ ] Implement an Iterator.
- [ ] Build a Mediator.
- [ ] Implement Memento.
- [ ] Build an Observer system.
- [ ] Implement a State machine.
- [ ] Implement multiple Strategies.
- [ ] Build a Template Method workflow.
- [ ] Implement Visitor.
- [ ] Compare similar patterns.
- [ ] Understand dispatch and object interaction.
- [ ] Compare implementations across languages.
- [ ] Test failure conditions.
- [ ] Consider concurrency and memory safety.

# 26. Professional Completion Checklist 🤝

- [ ] Analyse real interaction problems.
- [ ] Select patterns based on requirements.
- [ ] Explain alternative designs.
- [ ] Define clear interfaces and contracts.
- [ ] Document state transitions.
- [ ] Design failure-handling workflows.
- [ ] Write automated tests.
- [ ] Review code quality.
- [ ] Document trade-offs.
- [ ] Complete the internship assignment.
- [ ] Complete the advanced engineering challenge.
- [ ] Submit reviewable GitHub work.

---

# PART XXV — LEARNING RESOURCES

# 27. Recommended References 📚

### Design Patterns

- Refactoring Guru — https://refactoring.guru/design-patterns
- SourceMaking — https://sourcemaking.com/design_patterns
- *Design Patterns: Elements of Reusable Object-Oriented Software* — Gamma, Helm, Johnson and Vlissides.

### C++

- C++ Reference — https://en.cppreference.com/
- C++ Core Guidelines — https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines

### Java

- Java Documentation — https://docs.oracle.com/en/java/

### Python

- Python Documentation — https://docs.python.org/3/
- Python Iterator Types — https://docs.python.org/3/library/stdtypes.html#iterator-types

### C#

- Microsoft C# Documentation — https://learn.microsoft.com/en-us/dotnet/csharp/

### JavaScript and TypeScript

- MDN JavaScript Guide — https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide
- TypeScript Documentation — https://www.typescriptlang.org/docs/

### Go

- Effective Go — https://go.dev/doc/effective_go

### Rust

- The Rust Programming Language — https://doc.rust-lang.org/book/

---

# PART XXVI — FINAL MENTAL MODEL

# 28. The Eleven Behavioural Superpowers 🧠⚡

Imagine you are building a software organisation.

Every object has a responsibility, but the organisation needs rules for coordination.

Here are the eleven superpowers:

| Pattern | Superpower |
|---|---|
| Chain of Responsibility | Distribute request handling |
| Command | Encapsulate actions |
| Interpreter | Evaluate language expressions |
| Iterator | Traverse collections |
| Mediator | Coordinate communication |
| Memento | Restore previous states |
| Observer | Broadcast state changes |
| State | Change behaviour with state |
| Strategy | Replace algorithms |
| Template Method | Reuse a fixed workflow |
| Visitor | Add operations to object structures |

### The eleven golden rules 🏆

⛓️ **Chain of Responsibility:** Pass the request through handlers.

🎮 **Command:** Turn an action into an object.

📖 **Interpreter:** Represent and evaluate grammar.

🔁 **Iterator:** Traverse without exposing internal storage.

🤝 **Mediator:** Coordinate communication through a central object.

⏪ **Memento:** Save and restore state.

👀 **Observer:** Notify registered dependents about changes.

🚦 **State:** Let the current state determine behaviour.

🧭 **Strategy:** Select interchangeable algorithms.

📋 **Template Method:** Keep the workflow and customise selected steps.

🚶 **Visitor:** Add operations to an existing object structure.

---

# 29. Module Status and Next Module 🚀

| Item | Status |
|---|---|
| Conceptual curriculum | Documented |
| Chain of Responsibility | Covered |
| Command | Covered |
| Interpreter | Covered |
| Iterator | Covered |
| Mediator | Covered |
| Memento | Covered |
| Observer | Covered |
| State | Covered |
| Strategy | Covered |
| Template Method | Covered |
| Visitor | Covered |
| Multi-language comparison | Covered |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced engineering challenge | Defined |
| Testing framework | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

## Next Module — Module 41: Dependency Injection, Inversion of Control and Modular Design 💉

We will investigate:

1. Dependency problems and tight coupling.
2. Dependency Inversion Principle.
3. Inversion of Control.
4. Dependency Injection.
5. Constructor injection.
6. Setter injection.
7. Method injection.
8. Dependency injection containers.
9. Service lifetimes and scopes.
10. Composition roots.
11. Modular application architecture.
12. Dependency graphs.
13. Cross-language dependency management.
14. Testing with injected dependencies.
15. Enterprise-grade dependency architecture.

We will connect these concepts to SOLID, interfaces, structural patterns and professional application architecture. 🏗️

**Final takeaway:** Behavioural patterns teach us how to make software objects cooperate intelligently, rather than forcing every object to know everything about everyone else. 🧠✨
