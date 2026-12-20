# Module 33 — UML Sequence, Activity and State Diagrams 🎬

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VI:** Design and Architecture 🏛️  
> **Module:** 33 of 48 📚  
> **Technical Track:** UML Behavioural and Interaction Modelling ⚙️  
> **Professional Track:** Workflow Documentation and Behavioural Design 🤝  
> **Training Level:** L2 → L3 🚀

---

# 1. Welcome to Behavioural UML! 🧠

Imagine we have already designed a University Management System.

We know its classes:

- Student.
- Faculty.
- Course.
- Enrolment.
- Examination.
- NotificationService.

We have created class diagrams showing their attributes, operations and relationships.

But something is still missing. 🤔

We know what objects exist, but do we know exactly what happens when a student enrols in a course?

Consider this scenario:

1. A student selects a course.
2. The application sends an enrolment request.
3. The system checks student eligibility.
4. The system checks course availability.
5. The system creates an enrolment.
6. The system sends a confirmation notification.

Which object communicates first?

Which object validates the request?

What happens if the course is full?

What happens if the notification service fails?

How does the enrolment change from Pending to Active?

A class diagram alone cannot explain all these execution details.

We need to model software behaviour. 🎯

## 1.1 What is behavioural modelling?

Behavioural modelling describes how a software system behaves over time.

It helps us understand:

- How actors interact with a system.
- How objects exchange messages.
- How workflows progress.
- How decisions are made.
- How objects change states.
- What happens when conditions succeed or fail.

### 🏗️ The difference between structure and behaviour

Think about a school.

A structural diagram tells us:

- Which classrooms exist.
- Which teachers work there.
- Which students belong to which classes.

A behavioural diagram tells us:

- What happens when a teacher takes attendance.
- How a student submits an assignment.
- How examination results are processed.
- What happens when a student fails an examination.

```text
             🏫 SCHOOL SYSTEM
                    |
          +---------+---------+
          |                   |
          v                   v
      STRUCTURE            BEHAVIOUR
          |                   |
          v                   v
      WHO EXISTS?         WHAT HAPPENS?
          |                   |
          v                   v
      CLASS DIAGRAM       SEQUENCE DIAGRAM
      OBJECT DIAGRAM      ACTIVITY DIAGRAM
                          STATE DIAGRAM
```

**Module 32 described the software's structural blueprint; Module 33 describes its behaviour and execution.** 🚀

---

# 2. The Three Diagrams We Will Master 🎯

This module focuses on three important UML behavioural and interaction diagrams.

| Diagram | Main Purpose | Main Question |
|---|---|---|
| Sequence Diagram | Model interactions over time | Who communicates with whom, and in what order? |
| Activity Diagram | Model workflows and processes | What steps happen, and which paths can be followed? |
| State Machine Diagram | Model state changes | How does an object change its state in response to events? |

Let's understand them using one familiar example: student course enrolment.

### Sequence Diagram

Shows communication between Student, Application, EnrolmentService and CourseRepository.

### Activity Diagram

Shows the workflow from selecting a course to receiving an enrolment result.

### State Machine Diagram

Shows how an individual Enrolment moves through Pending, Active, Withdrawn or Completed states.

These diagrams describe related behaviour from different perspectives.

---

# 3. UML Sequence Diagrams — Conversations Between Objects 💬

Let's begin with the most visual of the three.

Imagine sending a WhatsApp message.

What happens?

1. You write a message.
2. Your application sends a request.
3. A server processes the request.
4. The server stores or forwards the message.
5. The recipient receives it.
6. The application displays an updated status.

You see one simple action: sending a message.

Behind the scenes, multiple objects communicate.

A sequence diagram makes these interactions visible.

## 3.1 What is a sequence diagram?

A UML Sequence Diagram is an interaction diagram that represents how participants exchange messages in a particular order over time.

It focuses on:

- Participants.
- Lifelines.
- Messages.
- Message ordering.
- Activations.
- Control flow within an interaction.
- Alternative and repeated interactions.

### 🧠 Mental model: A CCTV recording of software

Imagine that every object in your application has its own vertical lane.

The diagram records the messages travelling between these lanes.

```text
       Student       Application      EnrolmentService
          |                |                  |
          |                |                  |
          |--- Select ---->|                  |
          |                |                  |
          |                |--- Validate --->|
          |                |                  |
          |                |<---- Result -----|
          |<-- Response ---|                  |
          |                |                  |
          v                v                  v
```

The diagram answers:

**Who sends a message, who receives it, and when does it happen?**

---

# 4. Components of a Sequence Diagram 🧩

Let's understand each component separately.

## 4.1 Actor

An actor represents an external role that interacts with the system.

Examples:

- Student.
- Administrator.
- Faculty member.
- External payment provider.

A stick figure is commonly used to represent an actor.

```text
    o
   /|\
   / \
 Student
```

An actor is not necessarily a human.

An external software system can also participate in an interaction.

## 4.2 Participant

A participant is an element taking part in an interaction.

Participants may be:

- Objects.
- Components.
- Actors.
- Services.
- External systems.

Example:

```text
Student
RegistrationPage
EnrolmentService
CourseRepository
NotificationService
```

## 4.3 Lifeline

A lifeline represents a participant's existence in the interaction over time.

It is drawn as a vertical dashed line beneath the participant's heading.

```text
+------------------+
| EnrolmentService |
+------------------+
         :
         :
         :
         :
         :
```

The lifeline does not mean the object is continuously executing.

It represents the participant's presence in the interaction.

## 4.4 Messages

Messages represent communication between participants.

A message is generally drawn as a horizontal arrow.

Example:

```text
Student ---------> RegistrationPage
       selectCourse()
```

A message may represent:

- A method call.
- A signal.
- A request.
- A response.
- An asynchronous communication.

## 4.5 Activation bar

An activation, also called an execution specification, shows a period during which a participant is executing an interaction or operation.

```text
       Service
          |
       +-----+
       |     |
       |     |
       |     |
       +-----+
          |
```

The narrow rectangle indicates the execution interval.

## 4.6 Return message

A return message communicates a result or response.

Example:

```text
Application --------> Service
          validate()

Application <-------- Service
          valid
```

A return message is commonly represented with a dashed arrow.

In UML, a return message is not always required to be drawn if the interaction is sufficiently clear.

## 4.7 Self-message

An object can send a message to itself.

Example:

```text
       EnrolmentService
              |
              |----+
              |    |
              | validateRules()
              |    |
              |<---+
              |
```

This represents an internal operation or self-invocation.

---

# 5. Understanding Time in Sequence Diagrams ⏱️

This is extremely important.

In a sequence diagram, participants are arranged horizontally.

Time progresses vertically from top to bottom.

```text
          TIME
           |
           v

    Message 1
           |
           v
    Message 2
           |
           v
    Message 3
           |
           v
    Message 4
```

The diagram communicates ordering, not necessarily exact execution duration.

### Example

```text
Student       Application       Service
   |               |               |
   |-- Select ---->|               |
   |               |-- Validate -->|
   |               |<-- Result ----|
   |<-- Response --|               |
   |               |               |
```

Interpretation:

1. Student selects a course.
2. Application sends a validation request.
3. Service returns the result.
4. Application responds to the student.

### Important rule

Do not interpret horizontal distance as execution time.

The vertical ordering of messages is the main temporal information.

---

# 6. Message Types in Sequence Diagrams ✉️

UML distinguishes different kinds of messages.

Let's understand the important ones.

## 6.1 Synchronous message

A synchronous message represents a call where the sender waits for the operation to complete before proceeding with that interaction.

Example:

```text
Application --------> Service
          validate()
```

The sender waits for the response in the interaction.

Think of a normal function call.

```cpp
bool valid = service.validate(student, course);
```

The function call returns a result before the next statement executes.

## 6.2 Asynchronous message

An asynchronous message represents a communication where the sender does not wait for the receiver to finish the requested behaviour.

Example:

```text
Application -------->> NotificationService
             sendNotification()
```

The application sends the request and can continue its own work.

This is common in:

- Message queues.
- Event-driven systems.
- Background processing.
- Notification delivery.
- Distributed systems.

## 6.3 Return message

A return message communicates a result from a called participant.

Example:

```text
Application --------> Repository
          findCourse()

Application <-------- Repository
          course
```

## 6.4 Create message

A create message indicates that a participant creates another participant.

Example:

```text
EnrolmentService --------> Enrolment
                   <<create>>
```

## 6.5 Delete message

A delete message indicates that a participant is destroyed or removed from the interaction model.

The target lifeline terminates with an X.

Example:

```text
Repository
    |
    |
    X
```

Use deletion only when the model genuinely describes the participant's destruction or termination.

## 6.6 Message notation summary

| Message Type | Typical Notation | Meaning |
|---|---|---|
| Synchronous | Solid line, filled arrowhead | Call and wait |
| Asynchronous | Solid line, open arrowhead | Send without waiting |
| Return | Dashed line | Return result |
| Create | Message targeting participant creation | Create instance |
| Delete | Lifeline terminates with X | Destroy instance |

Exact arrow styles can vary slightly with UML notation conventions and rendering tools.

---

# 7. Your First Complete Sequence Diagram 🎬

Let's model student course enrolment.

### Scenario

A student selects a course.

The application:

1. Receives the request.
2. Calls EnrolmentService.
3. Checks student eligibility.
4. Checks course availability.
5. Creates the enrolment.
6. Sends confirmation.

### Visual diagram

```text
Student    Application   EnrolmentService   Repository
   |            |               |                |
   |-- Select ->|               |                |
   |            |-- Enrol ----->|                |
   |            |               |-- Check ------>|
   |            |               |<-- Valid ------|
   |            |               |-- Save ------->|
   |            |               |<-- Saved ------|
   |            |<-- Success ---|                |
   |<-- Confirm-|               |                |
```

### Step-by-step explanation

**Step 1:** Student selects a course.

**Step 2:** Application sends an enrolment request.

**Step 3:** EnrolmentService checks eligibility through the repository or relevant domain services.

**Step 4:** The system confirms that enrolment is permitted.

**Step 5:** The system saves the enrolment.

**Step 6:** The application displays confirmation.

This is a simplified happy-path interaction.

A real system must also model failure conditions.

---

# 8. Combined Fragments — Branching and Repetition in Sequence Diagrams 🔀

Real software does not always follow one straight path.

Sometimes a condition succeeds.

Sometimes it fails.

Sometimes an operation repeats.

UML uses combined fragments to represent these interaction structures.

The most important operators are:

- `alt`
- `opt`
- `loop`
- `par`
- `break`
- `critical`
- `ref`

## 8.1 ALT — Alternative behaviour

`alt` represents alternative interaction paths.

Example:

- If the student is eligible, continue enrolment.
- Otherwise, reject the request.

```text
          +-----------------------------+
          |          alt                |
          |                             |
          | [Eligible]                  |
          |     Save Enrolment          |
          |     Return Success          |
          |-----------------------------|
          | [Not Eligible]              |
          |     Reject Request          |
          |     Return Error            |
          +-----------------------------+
```

The guards in square brackets determine which operand executes.

The operands are alternatives, not operations that both run.

## 8.2 OPT — Optional behaviour

`opt` represents behaviour that may happen if a condition holds.

Example:

If the student requests a confirmation email, send one.

```text
       +-----------------------------+
       | opt                         |
       | [Email requested]           |
       |                             |
       | Send confirmation email     |
       +-----------------------------+
```

## 8.3 LOOP — Repeated behaviour

`loop` represents repeated interactions.

Example:

Send a notification to multiple recipients.

```text
       +-----------------------------+
       | loop [for each recipient]   |
       |                             |
       | Send notification           |
       +-----------------------------+
```

## 8.4 PAR — Parallel interactions

`par` represents interaction operands that may execute concurrently.

Example:

After successful enrolment:

- Update an analytics event.
- Send a notification.

These operations may be performed concurrently if the architecture and consistency requirements allow it.

```text
       +-----------------------------+
       | par                         |
       |                             |
       | Update analytics            |
       |-----------------------------|
       | Send notification           |
       +-----------------------------+
```

Parallel interaction does not guarantee that two operations physically execute at the exact same instant.

It models concurrent behaviour.

## 8.5 BREAK — Interrupting interaction

`break` represents an interaction that interrupts the remaining enclosing interaction when its guard condition holds.

Example:

If authentication fails, stop the protected operation.

## 8.6 REF — Interaction reference

`ref` references another interaction.

This helps keep large sequence diagrams manageable.

For example, a login sequence can be modelled separately and referenced from other interactions.

### Combined fragment cheat sheet

| Operator | Meaning |
|---|---|
| `alt` | Alternative paths |
| `opt` | Optional interaction |
| `loop` | Repetition |
| `par` | Concurrent interaction |
| `break` | Interrupting interaction |
| `critical` | Critical region |
| `ref` | Reference another interaction |

---

# 9. Sequence Diagram with Failure Handling 🚨

Let's improve our enrolment scenario.

What happens if the course is full?

What happens if the student is ineligible?

What happens if saving fails?

A professional interaction design should consider these possibilities.

### Scenario

```text
Student     Application     EnrolmentService    Repository
   |             |                 |                |
   |-- Select -->|                 |                |
   |             |-- Enrol ------->|                |
   |             |                 |-- Check ------>|
   |             |                 |<-- Result -----|
   |             |                 |                |
   |             |       +------------------+       |
   |             |       | alt              |       |
   |             |       |                  |       |
   |             |       | [Eligible]       |       |
   |             |       |-- Save --------->|       |
   |             |       |<-- Saved --------|       |
   |             |       |------------------|       |
   |             |       | [Ineligible]     |       |
   |             |       | Return Error     |       |
   |             |       +------------------+       |
   |             |<-- Result --------|              |
   |<-- Response-|                 |                |
```

The actual diagram should include a guard for each alternative and show where the interaction continues or terminates.

### Why model failures?

Because software engineering is not only about successful execution.

We must also understand:

- Invalid input.
- Permission failures.
- Network errors.
- Database errors.
- Timeouts.
- External provider failures.
- Duplicate requests.

---

# 10. Activity Diagrams — The Workflow Map 🗺️

Now imagine you are explaining the entire course-enrolment process to a university administrator.

Would you explain which method calls which repository?

Probably not.

You would explain the process:

1. Start.
2. Student selects course.
3. System checks eligibility.
4. System checks availability.
5. If valid, register.
6. Otherwise, show a rejection.
7. Finish.

This is exactly what an activity diagram is designed to communicate.

## 10.1 What is an activity diagram?

A UML Activity Diagram represents the flow of activities and control within a process.

It is useful for modelling:

- Business workflows.
- Application processes.
- Algorithms.
- Decision-making.
- Parallel activities.
- System procedures.

### Mental model

Think of an activity diagram as a GPS route.

It tells you:

- Where to start.
- Which path to follow.
- Where decisions occur.
- Which paths are possible.
- Where the process ends.

---

# 11. Basic Components of Activity Diagrams 🧩

## 11.1 Initial node

The initial node represents the starting point of an activity.

It is drawn as a filled black circle.

```text
    ●
```

## 11.2 Action node

An action represents an executable step.

It is generally drawn as a rounded rectangle.

```text
+------------------------+
| Select Course          |
+------------------------+
```

## 11.3 Control flow

A control flow connects actions and indicates the order in which they execute.

```text
Select Course
      |
      v
Submit Request
      |
      v
Validate Request
```

## 11.4 Decision node

A decision node selects one outgoing path based on a condition.

It is drawn as a diamond.

```text
          ◇
         / \
        /   \
     Yes     No
```

## 11.5 Merge node

A merge node brings alternative paths back together.

It is also drawn as a diamond.

A merge combines alternative control flows; it does not synchronise concurrent execution.

## 11.6 Final node

A final node represents the completion of an activity.

A common notation is a filled circle surrounded by an outer circle.

```text
       ◎
```

UML also defines a flow final node, which terminates an individual flow rather than necessarily ending the entire activity.

## 11.7 Fork node

A fork node splits one incoming flow into concurrent outgoing flows.

## 11.8 Join node

A join node synchronises concurrent incoming flows before proceeding.

### Fork and join visualisation

```text
                |
                |
           +---------+
           |  FORK   |
           +---------+
             /     \
            /       \
           v         v
     Send Email   Update Log
           |         |
           v         v
            \       /
             \     /
           +---------+
           |  JOIN   |
           +---------+
                |
                v
           Continue
```

---

# 12. Build Your First Activity Diagram 🚀

Let's model student registration.

### Process

1. Start.
2. Student submits registration details.
3. System validates the details.
4. Decision: Are the details valid?
5. If yes, create the student record.
6. If no, display an error.
7. End.

### Diagram

```text
             ●
             |
             v
    Enter Registration Details
             |
             v
       Validate Details
             |
             v
             ◇
          /     \
       Valid    Invalid
         |         |
         v         v
    Create Record  Show Error
         |         |
         +----+----+
              |
              v
              ◎
```

This diagram shows the process, not the internal method calls.

---

# 13. Decision Guards — Making Branches Meaningful 🔀

A decision node should have conditions on its outgoing edges.

These conditions are called guards.

Example:

```text
          ◇
         / \
        /   \
[valid]     [invalid]
   |           |
   v           v
 Save        Reject
```

A guard is a Boolean condition.

For example:

```text
[student.isEligible == true]
```

or:

```text
[course.availableSeats > 0]
```

A good model should ensure that the guards cover the intended possibilities.

If guards overlap, multiple paths may appear valid.

If guards leave gaps, some situations may have no defined path.

## 13.1 Decision versus merge

Both use diamond notation, but their meanings differ.

| Decision | Merge |
|---|---|
| One incoming flow, multiple outgoing alternatives | Multiple alternative incoming flows, one outgoing flow |
| Selects a path | Combines alternative paths |
| Uses guards | Usually does not evaluate a condition |

### Memory trick

**Decision = Choose a road.**

**Merge = Rejoin roads.** 🛣️

---

# 14. Swimlanes — Who Performs Each Activity? 🏊

Suppose a university registration workflow involves:

- Student.
- Application.
- Administrator.

A normal activity diagram shows the steps.

A swimlane activity diagram additionally shows which participant or organisational responsibility performs each step.

Example:

```text
+------------------+-------------------+------------------+
| Student          | Application       | Administrator    |
+------------------+-------------------+------------------+
| Submit request   |                   |                  |
|        --------->| Validate details  |                  |
|                  |                   |                  |
|                  | Check eligibility |                  |
|                  |                   |                  |
|                  |------ Request ---->| Review request   |
|                  |                   |                  |
|                  |<----- Approval ---|                  |
| Receive result   | Update record     |                  |
+------------------+-------------------+------------------+
```

Swimlanes help separate responsibilities.

They are particularly useful for business process modelling.

---

# 15. Object Flow and Data Flow in Activity Diagrams 📦

Activities may produce and consume data or objects.

Example:

```text
Registration Details
         |
         v
Validate Details
         |
         v
Student Record
         |
         v
Save Record
```

UML can represent object nodes and object flows.

An object flow indicates the movement of data or objects between activities.

This is different from a control flow, which represents the ordering of execution.

### Comparison

| Control Flow | Object Flow |
|---|---|
| Controls execution order | Carries objects or data |
| Shows what happens next | Shows what information moves |
| Usually drawn as an arrow | Also drawn as an arrow, with object nodes where appropriate |

A process can have both control and object flows.

---

# 16. Activity Diagram with Parallel Behaviour ⚡

Suppose a student successfully registers.

The system now needs to:

- Save the student record.
- Send a welcome email.
- Update the analytics system.

Some of these operations can run concurrently if the design permits it.

### Activity model

```text
                ●
                |
                v
        Registration Approved
                |
                v
              FORK
             / | \
            /  |  \
           v   v   v
        Save  Send  Update
        Data  Email Analytics
           \   |   /
            \  |  /
              JOIN
                |
                v
               ◎
```

This demonstrates concurrent activities.

A fork creates concurrent flows.

A join synchronises the flows.

### Important engineering nuance

A UML fork does not guarantee that a particular programming language will use separate operating-system threads.

The implementation may use:

- Threads.
- Tasks.
- Coroutines.
- Async I/O.
- Message queues.
- Distributed workers.

The diagram describes concurrency in the model, not a specific runtime implementation.

---

# 17. State Machine Diagrams — The Life Story of an Object 🎭

Now we reach the third major diagram.

Imagine an enrolment record.

When it is first created, it may be Pending.

After approval, it becomes Active.

Later, it may become Completed or Withdrawn.

It cannot simply jump between arbitrary states.

Its behaviour depends on its current state and incoming events.

This is where state machine diagrams become useful.

## 17.1 What is a state machine diagram?

A UML State Machine Diagram models the states of a classifier or object and the transitions between those states in response to events and conditions.

It describes:

- States.
- Events.
- Transitions.
- Guards.
- Actions.
- Entry behaviours.
- Exit behaviours.
- Initial and final pseudostates.

### Mental model: Character progression in a game 🎮

Imagine a game character.

```text
        IDLE
         |
      Move event
         |
         v
       WALKING
         |
      Jump event
         |
         v
       JUMPING
         |
       Land event
         |
         v
        IDLE
```

The character behaves differently depending on its current state.

An enrolment record works similarly.

---

# 18. Understanding States 🧩

A state represents a condition or situation during the life of an object in which it satisfies certain conditions, performs activities or waits for events.

Example:

```text
+----------------+
| Active         |
+----------------+
```

An Enrolment might have the following states:

- Pending.
- Active.
- Withdrawn.
- Completed.
- Rejected.

### State visualisation

```text
       ENROLMENT OBJECT
              |
      +-------+-------+
      |       |       |
      v       v       v
   Pending  Active  Rejected
              |
          +---+---+
          |       |
          v       v
      Withdrawn Completed
```

This is an overview, not yet a formal state machine.

---

# 19. Understanding Transitions ➡️

A transition represents movement from one state to another.

A transition can be triggered by an event.

Example:

```text
Pending -------- approve() --------> Active
```

This means that an approval event causes the object to move from Pending to Active, assuming any required guard conditions are satisfied.

## 19.1 Transition notation

A transition label can include:

```text
trigger [guard] / effect
```

Let's understand the three parts.

### Trigger

The event that initiates the transition.

Example:

```text
approve()
```

### Guard

A Boolean condition that must be true.

Example:

```text
[eligibilityConfirmed]
```

### Effect

An action performed as part of the transition.

Example:

```text
/sendConfirmation()
```

### Complete example

```text
Pending
   |
   | approve() [eligible] / sendConfirmation()
   v
Active
```

Interpretation:

When `approve()` occurs, if the student is eligible, the enrolment becomes Active and a confirmation action is performed.

---

# 20. Your First Complete State Machine Diagram 🎓

Let's model the lifecycle of an enrolment.

### States

- Pending.
- Active.
- Withdrawn.
- Completed.
- Rejected.

### Transitions

- Submit enrolment.
- Approve enrolment.
- Reject enrolment.
- Withdraw enrolment.
- Complete course.

### Diagram

```text
              ●
              |
              v
           Pending
          /       \
         /         \
     Approve      Reject
       /             \
      v               v
    Active          Rejected
    /    \
   /      \
Withdraw  Complete
  /          \
 v            v
Withdrawn   Completed
```

This diagram communicates the permitted lifecycle paths.

### Important distinction

A state machine describes the lifecycle of an individual object or classifier instance.

An activity diagram describes a workflow or process.

A sequence diagram describes interactions between participants.

These three are related, but they answer different questions.

---

# 21. Guard Conditions and Invalid Transitions 🚧

Suppose an enrolment is Completed.

Can it become Active again through an ordinary approval operation?

Probably not.

A state machine helps us define which transitions are permitted.

Example:

```text
Completed
    |
    | approve()
    |
    X
```

The transition is not defined in this simplified model.

That means the event does not have a valid transition from this state.

This is useful because it helps prevent invalid state changes.

### Example: Bank account

A bank account might have states:

- Active.
- Frozen.
- Closed.

Possible rules:

- Deposits may be allowed while Active.
- Withdrawals may be prohibited while Frozen.
- Transactions may be prohibited after Closed.
- Reopening may require a separate authorised process.

The exact rules depend on the business domain.

---

# 22. Entry, Exit and Do Activities 🎬

A UML state can contain internal behaviours.

Three important concepts are:

- Entry behaviour.
- Exit behaviour.
- Do activity.

## 22.1 Entry behaviour

An entry behaviour executes when an object enters a state.

Example:

```text
+---------------------------+
| Active                    |
|---------------------------|
| entry / activateAccess()  |
+---------------------------+
```

## 22.2 Exit behaviour

An exit behaviour executes when an object leaves a state.

Example:

```text
+---------------------------+
| Active                    |
|---------------------------|
| exit / revokeTemporaryAccess() |
+---------------------------+
```

## 22.3 Do activity

A do activity represents ongoing behaviour while an object remains in a state.

Example:

```text
+---------------------------+
| Processing                |
|---------------------------|
| do / processPayment()     |
+---------------------------+
```

### Quick comparison

| Behaviour | When It Executes |
|---|---|
| Entry | When entering a state |
| Exit | When leaving a state |
| Do | While the state remains active |

---

# 23. Initial, Final and Choice Pseudostates 🎯

State machines use special pseudostates.

## 23.1 Initial pseudostate

Represents the initial starting point.

Notation:

```text
●
```

## 23.2 Final state

Represents completion of the state machine's lifecycle.

Notation:

```text
◎
```

A final state differs from an ordinary named state.

## 23.3 Choice pseudostate

A choice pseudostate dynamically selects a transition based on guards.

Example:

```text
             |
             v
             ◇
           /   \
     [valid] [invalid]
        |        |
        v        v
      Active   Rejected
```

A choice is useful when the selected path depends on a condition evaluated at that point.

---

# 24. Composite States and Nested States 🪆

Sometimes a system contains complex states.

For example, a payment may be in the state:

`Processing`

But Processing itself may contain:

- Validating.
- Authorising.
- Capturing.

This can be represented using a composite state.

```text
+-----------------------------------+
| Payment Processing               |
|                                   |
|   ●                               |
|    |                              |
|    v                              |
|  Validating                       |
|    |                              |
|    v                              |
|  Authorising                      |
|    |                              |
|    v                              |
|  Capturing                        |
|                                   |
+-----------------------------------+
```

Composite states allow a state machine to be organised hierarchically.

They reduce complexity by grouping related states.

---

# 25. History Pseudostates and Advanced State Behaviour 🧠

UML supports history pseudostates.

They allow a composite state to remember a previous active substate when re-entered.

Two commonly discussed history types are:

- Shallow history (`H`).
- Deep history (`H*`).

### Shallow history

Remembers the previously active direct substate.

### Deep history

Remembers the previously active nested state configuration.

These are useful in complex workflows where returning to a composite state should restore previous progress.

Example:

A user temporarily leaves a multi-step setup workflow.

When they return, the application may restore their previous step rather than starting from the beginning.

---

# 26. The Most Important Comparison: Sequence vs Activity vs State 🔥

Students frequently confuse these diagrams.

Let's permanently fix that.

Consider a payment system.

### Sequence Diagram

Shows communication:

```text
Customer
   |
   v
PaymentPage
   |
   v
PaymentService
   |
   v
BankGateway
```

Question:

**Who communicates with whom, and in what order?**

### Activity Diagram

Shows the workflow:

```text
Start
  |
Enter Payment Details
  |
Validate
  |
Check Result
 /       \
Success  Failure
  |        |
Finish   Show Error
```

Question:

**What steps happen in the process?**

### State Machine Diagram

Shows the lifecycle:

```text
Created
   |
   v
Pending
   |
   v
Processing
  /      \
 v        v
Paid    Failed
```

Question:

**What state is the payment in, and how can it change?**

### Comparison table

| Feature | Sequence | Activity | State Machine |
|---|---|---|---|
| Main focus | Interactions | Workflow | Object lifecycle |
| Main elements | Lifelines and messages | Actions and flows | States and transitions |
| Time | Message ordering | Process progression | State evolution |
| Decisions | Combined fragments | Decision nodes | Guards on transitions |
| Parallelism | `par` fragment | Fork and join | Orthogonal regions |
| Typical use | API communication | Business process | Payment or order lifecycle |

### Memory trick

**Sequence = Conversation.**

**Activity = Journey.**

**State = Life story.** 🎬

---

# 27. Complete Real-World Case Study — University Course Enrolment 🏫

Let's combine all three diagrams using one scenario.

## 27.1 Business scenario

A student wants to enrol in a course.

The system must:

1. Authenticate the student.
2. Receive the enrolment request.
3. Validate eligibility.
4. Check course availability.
5. Create an enrolment.
6. Update the registration status.
7. Notify the student.

## 27.2 Sequence Diagram

Participants:

- Student.
- RegistrationUI.
- EnrolmentService.
- StudentRepository.
- CourseRepository.
- EnrolmentRepository.
- NotificationService.

Interaction:

```text
Student   UI   Service   StudentRepo   CourseRepo   EnrolRepo
   |       |      |          |             |           |
   |------>|      |          |             |           |
   |       |----->|          |             |           |
   |       |      |--------->|             |           |
   |       |      |<---------|             |           |
   |       |      |----------------------->|           |
   |       |      |<-----------------------|           |
   |       |      |----------------------------------->|
   |       |      |<-----------------------------------|
   |       |<-----|          |             |           |
   |<------|      |          |             |           |
```

This is a high-level interaction sketch.

A formal diagram should add message names, conditions and failure branches.

## 27.3 Activity Diagram

```text
              ●
              |
              v
      Student Selects Course
              |
              v
      Submit Enrolment Request
              |
              v
       Validate Eligibility
              |
              v
              ◇
           /     \
        Valid    Invalid
          |         |
          v         v
     Check Seats  Show Error
          |
          v
          ◇
       /     \
   Available  Full
      |        |
      v        v
  Create     Reject
 Enrolment   Request
      |
      v
 Update Status
      |
      v
 Send Confirmation
      |
      v
      ◎
```

This describes the workflow.

## 27.4 State Machine Diagram

```text
              ●
              |
              v
           Pending
              |
       approve() [valid]
              |
              v
            Active
           /      \
          /        \
    withdraw()   complete()
        |            |
        v            v
    Withdrawn     Completed
```

This describes the lifecycle of one enrolment.

---

# 28. PlantUML — Creating Sequence Diagrams 🛠️

PlantUML supports sequence diagrams using text syntax.

Documentation:

https://plantuml.com/sequence-diagram

## 28.1 Basic sequence diagram

```plantuml
@startuml

actor Student
participant Application
participant EnrolmentService

Student -> Application: selectCourse()
Application -> EnrolmentService: enrol()
EnrolmentService --> Application: success
Application --> Student: confirmation

@enduml
```

## 28.2 Activation bars

```plantuml
@startuml

actor Student
participant Application
participant EnrolmentService

Student -> Application: selectCourse()

activate Application

Application -> EnrolmentService: enrol()

activate EnrolmentService
EnrolmentService --> Application: result
deactivate EnrolmentService

Application --> Student: confirmation

deactivate Application

@enduml
```

## 28.3 Alternative behaviour

```plantuml
@startuml

actor Student
participant Application
participant EnrolmentService

Student -> Application: enrol()

Application -> EnrolmentService: validate()

alt Eligible
    EnrolmentService --> Application: success
    Application --> Student: confirmation
else Not eligible
    EnrolmentService --> Application: rejected
    Application --> Student: error message
end

@enduml
```

## 28.4 Optional behaviour

```plantuml
@startuml

participant EnrolmentService
participant NotificationService

EnrolmentService -> EnrolmentService: createEnrolment()

opt Email confirmation requested
    EnrolmentService ->> NotificationService: sendEmail()
end

@enduml
```

## 28.5 Loop

```plantuml
@startuml

participant NotificationService
participant User

loop For each recipient
    NotificationService -> User: sendNotification()
end

@enduml
```

## 28.6 Parallel interactions

```plantuml
@startuml

participant EnrolmentService
participant AnalyticsService
participant NotificationService

par Update analytics
    EnrolmentService ->> AnalyticsService: recordEnrolment()
else Send notification
    EnrolmentService ->> NotificationService: notifyStudent()
end

@enduml
```

---

# 29. PlantUML — Creating Activity Diagrams 🗺️

Documentation:

https://plantuml.com/activity-diagram-beta

## 29.1 Basic activity diagram

```plantuml
@startuml

start

:Select Course;
:Submit Enrolment Request;
:Validate Student;

if (Student Eligible?) then (Yes)
    :Check Course Availability;
    if (Seats Available?) then (Yes)
        :Create Enrolment;
        :Send Confirmation;
    else (No)
        :Show Course Full Message;
    endif
else (No)
    :Show Eligibility Error;
endif

stop

@enduml
```

## 29.2 Fork and join

```plantuml
@startuml

start

:Enrolment Approved;

fork
    :Save Academic Record;
fork again
    :Send Confirmation Email;
fork again
    :Update Analytics;
end fork

:Complete Registration;

stop

@enduml
```

## 29.3 Swimlanes

```plantuml
@startuml

|Student|
start
:Select Course;
:Submit Request;

|Application|
:Validate Request;

|Administrator|
:Review Special Approval;

|Application|
:Update Enrolment;
:Send Confirmation;

|Student|
:View Result;

stop

@enduml
```

PlantUML's activity syntax has different versions and features; check the installed renderer's documentation if syntax differs.

---

# 30. PlantUML — Creating State Machine Diagrams 🎭

Documentation:

https://plantuml.com/state-diagram

## 30.1 Basic state machine

```plantuml
@startuml

[*] --> Pending

Pending --> Active : approve
Pending --> Rejected : reject

Active --> Withdrawn : withdraw
Active --> Completed : complete

Withdrawn --> [*]
Rejected --> [*]
Completed --> [*]

@enduml
```

## 30.2 Guards

```plantuml
@startuml

[*] --> Pending

Pending --> Active : approve [eligible]
Pending --> Rejected : approve [not eligible]

@enduml
```

## 30.3 Entry and exit behaviour

```plantuml
@startuml

[*] --> Active

state Active {
    entry / activateAccess()
    exit / revokeTemporaryAccess()
}

Active --> Suspended : suspend

@enduml
```

## 30.4 Composite state

```plantuml
@startuml

[*] --> Processing

state Processing {
    [*] --> Validating
    Validating --> Authorising
    Authorising --> Capturing
    Capturing --> [*]
}

Processing --> Completed : success
Processing --> Failed : error

@enduml
```

---

# 31. Translating Behavioural Models into Programming Logic 🌐

UML describes behaviour independently of a particular programming language.

But eventually, we implement that behaviour.

Let's examine how the same enrolment workflow can be represented in different languages.

## 31.1 C++

```cpp
#include <string>

enum class EnrolmentStatus {
    Pending,
    Active,
    Rejected,
    Withdrawn,
    Completed
};

class Enrolment {
private:
    EnrolmentStatus status = EnrolmentStatus::Pending;

public:
    bool approve(bool eligible) {
        if (status != EnrolmentStatus::Pending || !eligible) {
            return false;
        }

        status = EnrolmentStatus::Active;
        return true;
    }

    bool withdraw() {
        if (status != EnrolmentStatus::Active) {
            return false;
        }

        status = EnrolmentStatus::Withdrawn;
        return true;
    }

    EnrolmentStatus getStatus() const {
        return status;
    }
};
```

## 31.2 Java

```java
enum EnrolmentStatus {
    PENDING,
    ACTIVE,
    REJECTED,
    WITHDRAWN,
    COMPLETED
}

class Enrolment {
    private EnrolmentStatus status = EnrolmentStatus.PENDING;

    public boolean approve(boolean eligible) {
        if (status != EnrolmentStatus.PENDING || !eligible) {
            return false;
        }

        status = EnrolmentStatus.ACTIVE;
        return true;
    }

    public boolean withdraw() {
        if (status != EnrolmentStatus.ACTIVE) {
            return false;
        }

        status = EnrolmentStatus.WITHDRAWN;
        return true;
    }
}
```

## 31.3 Python

```python
from enum import Enum, auto

class EnrolmentStatus(Enum):
    PENDING = auto()
    ACTIVE = auto()
    REJECTED = auto()
    WITHDRAWN = auto()
    COMPLETED = auto()


class Enrolment:
    def __init__(self):
        self.status = EnrolmentStatus.PENDING

    def approve(self, eligible: bool) -> bool:
        if self.status != EnrolmentStatus.PENDING or not eligible:
            return False

        self.status = EnrolmentStatus.ACTIVE
        return True

    def withdraw(self) -> bool:
        if self.status != EnrolmentStatus.ACTIVE:
            return False

        self.status = EnrolmentStatus.WITHDRAWN
        return True
```

### Important observation

A state machine diagram can help us derive valid transitions.

The implementation must enforce those transitions.

A diagram alone does not prevent invalid state changes.

---

# 32. Professional Engineering: When Should You Use Each Diagram? 💼

Not every requirement needs all three diagrams.

Choose the diagram according to the question you need to answer.

| Engineering Situation | Recommended Diagram |
|---|---|
| Designing API interactions | Sequence |
| Documenting student registration workflow | Activity |
| Modelling order lifecycle | State Machine |
| Understanding payment provider communication | Sequence |
| Modelling approval process | Activity |
| Modelling account status changes | State Machine |
| Designing message delivery workflow | Sequence |
| Documenting employee onboarding | Activity |
| Modelling subscription lifecycle | State Machine |

### Example: E-commerce order

- Sequence diagram: Customer, OrderService, PaymentGateway and InventoryService interactions.
- Activity diagram: Place order workflow.
- State machine: Created, Paid, Packed, Shipped, Delivered, Cancelled.

The same system may require all three diagrams.

---

# 33. Common Mistakes and How to Avoid Them 🚨

| Mistake | Why It Is Wrong | Better Approach |
|---|---|---|
| Confusing sequence with activity | Interaction and workflow are different concerns | Choose according to the question |
| Treating lifelines as threads | A lifeline represents a participant, not necessarily an execution thread | Model participants correctly |
| Showing exact duration from arrow spacing | Horizontal and vertical spacing do not automatically represent measured time | Use explicit timing constraints when needed |
| Missing guards | Branch conditions become unclear | Add meaningful conditions |
| Using fork without join logic | Synchronisation becomes ambiguous | Model concurrency deliberately |
| Making every message asynchronous | Waiting and response semantics become unclear | Select appropriate message types |
| Treating activity merge as join | Alternative flows and concurrent flows differ | Use merge for alternatives, join for synchronisation |
| Allowing invalid state transitions | Object lifecycle becomes inconsistent | Define valid transitions |
| Treating every state as a method | States describe conditions, not necessarily operations | Model state and behaviour separately |
| Making one giant diagram | Readability decreases | Split by use case or subsystem |
| Ignoring failures | Design describes only ideal behaviour | Include alternative and exception paths |
| Assuming UML creates implementation | Diagrams do not automatically enforce rules | Implement and test the model |

---

# 34. Practical Engineering Laboratories 🧪

Complete these labs in order.

## Lab 01 — Basic Sequence Diagram

Model a student logging into a university application.

Participants:

- Student.
- LoginPage.
- AuthenticationService.

Deliverable: `LAB-01-LOGIN-SEQUENCE.md`

## Lab 02 — Synchronous and Asynchronous Messages

Model a notification system in which an application sends a notification request to a background service.

Deliverable: `LAB-02-MESSAGE-TYPES.md`

## Lab 03 — Alternative Interaction

Model a login operation with valid and invalid credentials.

Deliverable: `LAB-03-ALT-FRAGMENT.md`

## Lab 04 — Optional Interaction

Model course enrolment with an optional confirmation email.

Deliverable: `LAB-04-OPT-FRAGMENT.md`

## Lab 05 — Loop Interaction

Model bulk notifications to 100 students.

Deliverable: `LAB-05-LOOP-FRAGMENT.md`

## Lab 06 — Parallel Interaction

Model enrolment confirmation and analytics updates running concurrently.

Deliverable: `LAB-06-PAR-FRAGMENT.md`

## Lab 07 — Registration Activity Diagram

Create an activity diagram for new student registration.

Deliverable: `LAB-07-REGISTRATION-ACTIVITY.md`

## Lab 08 — Decision and Merge

Model an examination result publication workflow with approval and rejection.

Deliverable: `LAB-08-DECISION-MERGE.md`

## Lab 09 — Swimlane Activity Diagram

Create a university fee payment workflow involving Student, Application and Payment Department.

Deliverable: `LAB-09-SWIMLANES.md`

## Lab 10 — Fork and Join

Model a process that saves records, sends an email and updates analytics after registration.

Deliverable: `LAB-10-CONCURRENCY.md`

## Lab 11 — State Machine

Model an online order lifecycle.

States:

- Created.
- Paid.
- Processing.
- Shipped.
- Delivered.
- Cancelled.

Deliverable: `LAB-11-ORDER-STATE.md`

## Lab 12 — Advanced State Machine

Model a banking account lifecycle with Active, Frozen and Closed states.

Deliverable: `LAB-12-ACCOUNT-STATE.md`

## Lab 13 — Complete Enrolment Modelling

Create all three diagrams for student course enrolment.

Deliverable: `LAB-13-COMPLETE-ENROLMENT.md`

## Lab 14 — Multi-Language Mapping

Implement the enrolment state machine in C++, Java and Python.

Compare how each language enforces transitions.

Deliverable: `LAB-14-MULTI-LANGUAGE-STATE.md`

---

# 35. Professional Engineering Assignment 💼

## Assignment ID: `STAGE-VI-M33-A01`

### Name: University Management System — Behavioural Blueprint

### Objective

Create behavioural diagrams for important university operations.

### Required scenarios

1. Student registration.
2. Course enrolment.
3. Attendance submission.
4. Examination result publication.
5. Fee payment.
6. Notification delivery.

### Required deliverables

```text
STAGE-VI-M33-A01/
│
├── README.md
│
├── SEQUENCE_DIAGRAMS/
│   ├── student-registration.puml
│   ├── course-enrolment.puml
│   ├── attendance-submission.puml
│   ├── result-publication.puml
│   └── notification-delivery.puml
│
├── ACTIVITY_DIAGRAMS/
│   ├── registration-workflow.puml
│   ├── enrolment-workflow.puml
│   ├── fee-payment-workflow.puml
│   └── examination-workflow.puml
│
├── STATE_DIAGRAMS/
│   ├── enrolment-lifecycle.puml
│   ├── examination-lifecycle.puml
│   └── payment-lifecycle.puml
│
├── INTERACTION_SPECIFICATION.md
├── WORKFLOW_SPECIFICATION.md
├── STATE_TRANSITION_SPECIFICATION.md
├── FAILURE_SCENARIOS.md
├── DESIGN_DECISIONS.md
└── DESIGN_REVIEW.md
```

### Evaluation criteria

| Category | Weight |
|---|---:|
| Sequence diagram correctness | 20% |
| Activity diagram correctness | 20% |
| State machine correctness | 20% |
| Decision and failure modelling | 10% |
| Concurrency modelling | 10% |
| UML notation | 10% |
| Documentation and review | 10% |
| **Total** | **100%** |

---

# 36. Advanced Engineering Challenge 🔥

## Challenge ID: `STAGE-VI-M33-C01`

### Name: AI Companion Platform — Behavioural Modelling

Design the behaviour of a modular AI companion application.

### Scenario

A user sends a message.

The system:

1. Receives the message.
2. Authenticates the user.
3. Loads conversation context.
4. Retrieves relevant memory.
5. Selects an AI model provider.
6. Generates a response.
7. Stores the assistant message.
8. Updates relevant memory.
9. Streams or returns the response.

### Required sequence diagram

Include:

- User.
- ChatInterface.
- ConversationService.
- MemoryService.
- ModelRouter.
- AIModelProvider.
- MessageRepository.

Model the normal path and important failure paths.

### Required activity diagram

Represent:

- Input validation.
- Authentication.
- Context retrieval.
- Model selection.
- Response generation.
- Response delivery.

Include alternative paths for unavailable providers and invalid requests.

### Required state machine

Model the lifecycle of a conversation message.

Possible states:

- Created.
- Validating.
- Accepted.
- Processing.
- Completed.
- Failed.
- Cancelled.

### Advanced questions

1. Should memory retrieval block the entire response workflow?
2. Can response streaming begin before all post-processing finishes?
3. What happens if the AI provider times out?
4. Can a failed message be retried?
5. How do you prevent duplicate processing?
6. Which operations may run concurrently?
7. What state should a cancelled request enter?

Explain your answers and justify your modelling choices.

---

# 37. Technical Assessment 📝

## Section A — Sequence Diagrams

1. Define a sequence diagram.
2. What is a lifeline?
3. What is an activation bar?
4. Differentiate synchronous and asynchronous messages.
5. What is a return message?
6. What is a self-message?
7. What is a create message?
8. What is a delete message?
9. Explain the `alt` fragment.
10. Explain the `opt` fragment.

## Section B — Activity Diagrams

11. Define an activity diagram.
12. What is an initial node?
13. What is an action node?
14. What is a decision node?
15. Differentiate decision and merge nodes.
16. What is a fork node?
17. What is a join node?
18. What is a swimlane?
19. Differentiate control flow and object flow.
20. Explain concurrent activity execution.

## Section C — State Machines

21. Define a state machine diagram.
22. What is a state?
23. What is a transition?
24. What is an event?
25. What is a guard?
26. Explain transition effects.
27. Differentiate entry, exit and do behaviours.
28. What is a composite state?
29. What are history pseudostates?
30. Why should invalid transitions be excluded?

## Section D — Engineering Application

31. Model a login sequence.
32. Create a registration activity diagram.
33. Model a payment lifecycle.
34. Explain sequence versus activity diagrams.
35. Explain activity versus state machine diagrams.
36. Model a many-step approval workflow.
37. Explain how to model failure handling.
38. Identify concurrent operations in a notification system.
39. Design a state machine for an online order.
40. Explain how UML behavioural models guide implementation and testing.

---

# 38. Professional Assessment 🤝

| Skill | Evidence |
|---|---|
| Interaction Modelling | Complete sequence diagrams |
| Workflow Modelling | Activity diagrams |
| Lifecycle Modelling | State machine diagrams |
| Failure Analysis | Alternative and error paths |
| Concurrency Analysis | Fork/join and parallel interactions |
| UML Tooling | PlantUML source files |
| Technical Documentation | Behavioural specifications |
| Review | Correctness and readability |
| Communication | Ability to explain diagrams |

---

# 39. Mastery and Progress Tracker 📊

| Learning Area | Status |
|---|---|
| Behavioural UML Fundamentals | ⬜ Not Started |
| Sequence Diagrams | ⬜ Not Started |
| Actors and Participants | ⬜ Not Started |
| Lifelines | ⬜ Not Started |
| Messages | ⬜ Not Started |
| Activations | ⬜ Not Started |
| Synchronous and Asynchronous Calls | ⬜ Not Started |
| Combined Fragments | ⬜ Not Started |
| Activity Diagrams | ⬜ Not Started |
| Actions and Control Flow | ⬜ Not Started |
| Decisions and Merges | ⬜ Not Started |
| Forks and Joins | ⬜ Not Started |
| Swimlanes | ⬜ Not Started |
| Object Flows | ⬜ Not Started |
| State Machines | ⬜ Not Started |
| States and Transitions | ⬜ Not Started |
| Events and Guards | ⬜ Not Started |
| Entry, Exit and Do Behaviours | ⬜ Not Started |
| Composite States | ⬜ Not Started |
| PlantUML | ⬜ Not Started |
| Multi-Language Mapping | ⬜ Not Started |
| Assignment | ⬜ Not Started |
| Advanced Challenge | ⬜ Not Started |

### Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Diagram Concepts Understood |
| L2 | Individual Diagrams Created |
| L3 | Complete Behavioural Models Produced |
| L4 | Complex Workflows and Failure Paths Modelled |
| L5 | Professional Behavioural Design Defended |

---

# 40. Completion Criteria 🎓

Module 33 is complete when you can:

- [ ] Explain the purpose of behavioural UML.
- [ ] Create sequence diagrams.
- [ ] Identify actors and participants.
- [ ] Model lifelines and activations.
- [ ] Represent synchronous and asynchronous messages.
- [ ] Model alternatives using `alt`.
- [ ] Model optional interactions using `opt`.
- [ ] Model repetition using `loop`.
- [ ] Model concurrency using `par`.
- [ ] Create activity diagrams.
- [ ] Model decision and merge nodes.
- [ ] Model fork and join nodes.
- [ ] Create swimlane diagrams.
- [ ] Represent object flows.
- [ ] Create state machine diagrams.
- [ ] Model states and transitions.
- [ ] Use guards and effects.
- [ ] Model entry, exit and do behaviours.
- [ ] Understand composite states.
- [ ] Generate diagrams using PlantUML.
- [ ] Complete `STAGE-VI-M33-A01`.
- [ ] Present your behavioural design professionally.

---

# 41. Recommended Learning Resources 📖

- UML Specification: https://www.omg.org/spec/UML/
- PlantUML Sequence Diagrams: https://plantuml.com/sequence-diagram
- PlantUML Activity Diagrams: https://plantuml.com/activity-diagram-beta
- PlantUML State Diagrams: https://plantuml.com/state-diagram
- Mermaid Documentation: https://mermaid.js.org/
- Object Management Group: https://www.omg.org/

---

# 42. The Final Mental Model 🧠

Let's remember everything using one simple idea.

Imagine a software application as a movie.

The objects are the characters.

The sequence diagram shows their conversations.

The activity diagram shows the story's workflow.

The state machine diagram shows how each character changes over time.

```text
                🎬 SOFTWARE SYSTEM
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       SEQUENCE      ACTIVITY       STATE
       DIAGRAM       DIAGRAM        MACHINE
          |             |             |
          v             v             v
       OBJECT        PROCESS        OBJECT
    INTERACTIONS    WORKFLOW       LIFECYCLE
          |             |             |
          +-------------+-------------+
                        |
                        v
                BEHAVIOURAL MODEL
```

## Golden Rules 🏆

1. Sequence diagrams model interactions and message ordering.
2. Lifelines represent participants in an interaction.
3. Time progresses from top to bottom.
4. Synchronous and asynchronous messages have different waiting semantics.
5. Combined fragments represent alternatives, optional behaviour, repetition and concurrency.
6. Activity diagrams model workflows.
7. Decisions choose alternative paths.
8. Merges combine alternative paths.
9. Forks create concurrent flows.
10. Joins synchronise concurrent flows.
11. State machines model object lifecycles.
12. Transitions connect states.
13. Events trigger transitions.
14. Guards control whether transitions can occur.
15. Entry, exit and do behaviours describe actions associated with states.
16. Sequence, activity and state diagrams are complementary, not interchangeable.
17. Every important failure path should be considered.
18. Behavioural models should remain consistent with requirements and implementation.

---

# 43. Module Status 🚀

| Component | Status |
|---|---|
| Behavioural UML Foundations | Documentation Complete |
| Sequence Diagrams | Documentation Complete |
| Message Types | Documentation Complete |
| Combined Fragments | Documentation Complete |
| Activity Diagrams | Documentation Complete |
| Decision and Merge Nodes | Documentation Complete |
| Fork and Join | Documentation Complete |
| Swimlanes | Documentation Complete |
| State Machine Diagrams | Documentation Complete |
| Events and Guards | Documentation Complete |
| Entry, Exit and Do Behaviours | Documentation Complete |
| Composite States | Documentation Complete |
| PlantUML | Documentation Complete |
| Multi-Language Perspective | Documentation Complete |
| Practical Labs | Pending Execution |
| Professional Assignment | Pending Execution |
| Advanced Engineering Challenge | Pending Execution |
| Mastery Assessment | Pending Execution |

---

# 44. Next Module Preview 🔭

## Module 34 — Class Relationships and Architectural Modelling 🏛️

We have now learned:

- How to analyse software requirements.
- How to model classes and objects.
- How to represent interactions.
- How to model workflows.
- How to describe object lifecycles.

Next, we will connect these ideas to larger architectural structures.

Module 34 will explore:

- Architectural relationships.
- Component diagrams.
- Package diagrams.
- Deployment diagrams.
- Architectural boundaries.
- Subsystems.
- Layer relationships.
- Component communication.
- Architectural constraints.

**Final takeaway:** A sequence diagram tells the conversation, an activity diagram tells the journey, and a state machine diagram tells the object's life story. 🎬🧠
