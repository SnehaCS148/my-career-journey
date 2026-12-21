# 🔴 REDIS LEVEL 03 — MODULE 01
# Internal Architecture & Source Engineering

### 🧠 From Redis User to Redis Internal Systems Engineer

> **Module Mission:** Understand how Redis works internally, investigate its source code, trace command execution, understand network communication and build educational tools that demonstrate Redis internals.

---

# 📍 00. MODULE INTRODUCTION — WELCOME INSIDE REDIS!

Welcome to Module 01! 🚀

Ab tak tum Redis ke saath commands execute kar rahe the:

```redis
SET student:name Aman
GET student:name
DEL student:name
```

Aur Redis response de raha tha.

Lekin ek second...

Kabhi socha hai ki jab tum `GET student:name` type karte ho, toh Redis ke andar exactly kya hota hai? 🤔

Kya Redis command ko directly samajh leta hai?

Kya command internet se travel karke server tak jaati hai?

Kya Redis pehle command ko read karta hai, phir check karta hai ki command valid hai, phir data search karta hai?

Aur response wapas kaise aata hai?

**Yahi questions Module 01 solve karega.**

## 00.1 — A simple real-world analogy

Imagine tum ek restaurant mein gaye. 🍕

Tum waiter ko bolte ho:

> "Bhaiya, ek pizza order karna hai."

Ab restaurant mein kya hoga?

1. Waiter tumhari request receive karega.
2. Request kitchen tak pahunchayega.
3. Kitchen order samjhega.
4. Chef pizza prepare karega.
5. Pizza waiter ko diya jayega.
6. Waiter tumhe pizza serve karega.

Redis bhi ek similar request-processing journey follow karta hai.

```text
          👨‍💻 CLIENT
               │
               │ Command: GET user:101
               ▼
        🌐 NETWORK CONNECTION
               │
               ▼
        📥 INPUT BUFFER
               │
               ▼
        🧩 COMMAND PARSER
               │
               ▼
        🔎 COMMAND LOOKUP
               │
               ▼
        ⚙️ COMMAND EXECUTION
               │
               ▼
        🧠 REDIS DATA
               │
               ▼
        📦 RESPONSE GENERATION
               │
               ▼
        📤 NETWORK RESPONSE
               │
               ▼
          👨‍💻 CLIENT
```

Yahi Redis command lifecycle hai.

Is module mein hum is entire journey ke har component ko deeply understand karenge.

---

# 🎯 01. MODULE LEARNING OBJECTIVES

Module complete hone ke baad tum:

- Redis server architecture explain kar sakoge.
- Redis process aur thread model samajh sakoge.
- Event-driven architecture explain kar sakoge.
- Blocking aur non-blocking I/O compare kar sakoge.
- TCP sockets aur file descriptors understand kar sakoge.
- Redis event loop ka role explain kar sakoge.
- Redis command execution lifecycle trace kar sakoge.
- Command registration aur dispatch samajh sakoge.
- RESP2 aur RESP3 protocol fundamentals understand kar sakoge.
- RESP messages parse karne wala educational parser build kar sakoge.
- Redis keyspace aur dictionary organisation samajh sakoge.
- Redis internal data structures investigate kar sakoge.
- Redis atomicity aur transaction behaviour explain kar sakoge.
- Redis source code navigate kar sakoge.
- GDB aur debugging tools use kar sakoge.
- Redis commands ke execution paths investigate kar sakoge.
- Meaningful tests aur engineering documentation likh sakoge.

## Module completion targets

| Requirement | Target |
|---|---:|
| Core topics | 8 |
| Engineering projects | 8 |
| Practical labs | 15+ |
| Source investigation exercises | 10+ |
| Testing categories | 8 |
| Meaningful implementation LOC | 3,000+ |
| Documentation | Complete |

⚠️ **3,000+ LOC is a mandatory implementation target.**

Ye target actual source code, tests, utilities, protocol implementation aur experiments se achieve karna hai.

README mein LOC target likhne se LOC complete nahi ho jaata. Implementation aur verification separately karni hogi.

---

# 🗺️ 02. MODULE LEARNING MAP

```text
             M01 — INTERNAL ARCHITECTURE
                         │
          ┌──────────────┼──────────────┐
          │              │              │
          ▼              ▼              ▼
      SERVER          NETWORK         COMMAND
     ARCHITECTURE      LAYER          EXECUTION
          │              │              │
          ▼              ▼              ▼
       PROCESS         SOCKETS        PARSING
       THREADS          TCP          DISPATCH
       MEMORY          BUFFERS       EXECUTION
          │              │              │
          └──────────────┼──────────────┘
                         │
                         ▼
                  RESP PROTOCOL
                         │
                         ▼
                    KEYSPACE
                         │
                         ▼
                INTERNAL DATA TYPES
                         │
                         ▼
                     ATOMICITY
                         │
                         ▼
                  SOURCE DEBUGGING
                         │
                         ▼
                  ENGINEERING LABS
```

## Topic sequence

| Topic | Name | Difficulty |
|---|---|---|
| M01.01 | Redis Server Architecture | Beginner → Intermediate |
| M01.02 | Event Loop & Non-Blocking I/O | Intermediate |
| M01.03 | Command Execution Lifecycle | Intermediate |
| M01.04 | RESP Protocol Engineering | Intermediate |
| M01.05 | Keyspace & Internal Data Organisation | Intermediate → Advanced |
| M01.06 | Internal Data Structure Representation | Advanced |
| M01.07 | Atomicity & Execution Guarantees | Intermediate → Advanced |
| M01.08 | Source Code Reading & Debugging | Advanced |

---

# 🧩 03. TOPIC 01 — REDIS SERVER ARCHITECTURE

## 3.1 — What is a server?

Sabse pehle ek simple question.

Server kya hota hai?

Imagine tumhara friend tumhe message bhejta hai:

> "Bhai, kal college aa raha hai?"

Tumhara phone message receive karta hai aur tum reply karte ho.

Yahan:

- Friend = Request sender
- Phone = Request receiver
- Message = Request
- Reply = Response

Computer server bhi isi principle par work karta hai.

A server is a program or system that provides services or resources to other programs called clients.

Example:

```text
CLIENT                         SERVER
  │                               │
  │────── Request ───────────────▶│
  │                               │
  │                               │
  │◀───── Response ───────────────│
  │                               │
```

Redis server ek database server hai.

It receives commands from clients, executes them and returns responses.

## 3.2 — What is Redis Server?

Redis Server is the running Redis process responsible for:

1. Accepting client connections.
2. Receiving commands.
3. Parsing requests.
4. Executing operations.
5. Managing in-memory data.
6. Generating responses.
7. Handling persistence-related work.
8. Supporting replication and other server features.

Start Redis:

```bash
redis-server
```

Connect using:

```bash
redis-cli
```

Now execute:

```redis
PING
```

Expected response:

```text
PONG
```

Congratulations! 🎉

Tumne client aur Redis server ke beech communication establish kar li.

Lekin internally multiple components involved hain.

## 3.3 — Redis architecture components

Redis ko ek single mysterious box ki tarah mat dekho.

Iske andar different responsibilities wale components hote hain.

```text
                  REDIS SERVER
                       │
       ┌───────────────┼────────────────┐
       │               │                │
       ▼               ▼                ▼
   NETWORKING       EXECUTION        STORAGE
       │               │                │
   TCP Sockets      Commands          Keyspace
   Connections      Validation        Dictionaries
   Buffers          Dispatch          Objects
       │               │                │
       └───────────────┼────────────────┘
                       │
           ┌───────────┼───────────┐
           │           │           │
           ▼           ▼           ▼
       PERSISTENCE  REPLICATION  CONFIGURATION
           │           │           │
           ▼           ▼           ▼
          RDB         Primary     Settings
          AOF         Replica     Runtime
```

### A. Networking Layer

Its responsibility is communication.

It handles:

- Client connections
- TCP sockets
- Input data
- Output data
- Connection events
- Network buffers
- Connection closure

### B. Command Execution Layer

Its responsibility is processing Redis commands.

It handles:

- Command identification
- Argument validation
- Command execution
- Error generation
- Response preparation

### C. Storage Layer

Its responsibility is managing Redis data.

It handles:

- Keys
- Values
- Database dictionaries
- Redis objects
- Data structures
- Expiration metadata

### D. Persistence Layer

Its responsibility is saving data to durable storage.

Major mechanisms:

- RDB
- AOF

In this module, we will understand their place in the architecture. Deep persistence engineering is covered in Module 02.

### E. Replication Layer

Its responsibility is maintaining data copies across Redis instances.

Primary-replica replication is covered in detail in Module 03.

---

## 3.4 — What is a process?

Now CSE fundamentals enter the classroom. 😎

A process is a running instance of a program.

Suppose tumne calculator application open ki.

Your operating system creates a process to execute it.

Similarly, when Redis starts:

```bash
redis-server
```

The operating system runs a Redis server process.

A process has resources such as:

- Virtual address space
- Memory mappings
- File descriptors
- Execution state
- Operating-system-managed resources

### Process example

```text
Operating System
       │
       ├── Browser Process
       │
       ├── Terminal Process
       │
       ├── Redis Server Process
       │
       └── Python Process
```

Each process represents a running program instance.

### Practical experiment

Start Redis:

```bash
redis-server
```

In another terminal:

```bash
ps aux | grep redis
```

You should be able to identify the Redis process.

On Windows, you can inspect running processes using:

```powershell
Get-Process redis*
```

The exact process name depends on how Redis is installed.

### Important vocabulary

| Term | Meaning |
|---|---|
| Program | Executable instructions stored somewhere |
| Process | Running instance of a program |
| PID | Process ID |
| Memory | Resources used by a process |
| File descriptor | Operating-system handle for an I/O resource |
| Thread | Execution path within a process |

---

## 3.5 — What is a thread?

Imagine one restaurant has multiple workers.

One worker receives orders.

Another prepares food.

Another delivers food.

Each worker performs a different execution task.

A thread is an execution path inside a process.

A process can contain one or multiple threads.

```text
             REDIS PROCESS
                   │
        ┌──────────┼──────────┐
        │          │          │
        ▼          ▼          ▼
      THREAD 1   THREAD 2   THREAD 3
        │          │          │
     Command     Background   I/O
     Execution   Work         Tasks
```

This is a conceptual illustration, not a complete map of Redis's actual thread responsibilities.

### Process vs thread

| Feature | Process | Thread |
|---|---|---|
| Meaning | Running program instance | Execution path inside a process |
| Memory | Separate virtual address space | Shares process address space |
| Resources | Own process resources | Shares many process resources |
| Communication | Often requires IPC | Can share process memory |
| Creation cost | Generally higher | Generally lower |
| Failure isolation | Usually stronger | Threads share process fate |

### Does Redis use only one thread?

This is an important interview question.

Redis is traditionally described as single-threaded because its core command execution is primarily performed by the main thread.

But modern Redis also supports additional threads for selected networking and background operations.

Therefore, this statement is inaccurate:

> Redis never uses threads.

A more accurate explanation is:

> Redis uses an event-driven architecture with primarily single-threaded command execution, while selected supporting operations can use additional threads.

### Why is this design useful?

Imagine two users simultaneously asking Redis:

```text
Client A → GET user:1
Client B → SET user:2 Aman
```

Redis can manage multiple client connections using its event-driven networking architecture.

The core command execution model avoids many forms of shared-state concurrency complexity.

### What is the trade-off?

A long-running command or script can delay other commands because core command execution is not generally parallelised across arbitrary requests.

Example:

```text
Client A → Expensive operation
Client B → GET user:1
Client C → SET user:2 Aman
```

If Client A's operation occupies the main command execution path for a long time, B and C may experience delays.

This is why understanding command complexity matters.

---

## 3.6 — Redis server startup lifecycle

When Redis starts, it must initialise its internal environment.

A simplified startup journey:

```text
          redis-server
               │
               ▼
        READ CONFIGURATION
               │
               ▼
       INITIALISE SERVER STATE
               │
               ▼
        INITIALISE DATABASES
               │
               ▼
        INITIALISE NETWORKING
               │
               ▼
        INITIALISE EVENT LOOP
               │
               ▼
        LOAD PERSISTED DATA
               │
               ▼
        START SERVER SERVICES
               │
               ▼
        ACCEPT CLIENT REQUESTS
```

This is a learning-level representation. Actual startup ordering and conditional operations depend on Redis version and configuration.

### Startup responsibilities

Study:

- Configuration loading
- Memory and data structures initialisation
- Database initialisation
- Network listener setup
- Event-loop initialisation
- Persistence loading
- Replication-related initialisation
- Background service scheduling

### Source investigation task

Open the official Redis repository:

https://github.com/redis/redis

Investigate the startup path for the Redis release you are studying.

Record:

```text
Redis version:

Entry point:

Main initialisation function:

Configuration handling:

Database initialisation:

Networking initialisation:

Event-loop initialisation:

Persistence loading:

Relevant source files:

Important functions:
```

**Do not memorise filenames from an old tutorial.** Source code evolves, so always verify names and execution paths against the selected release.

---

## 3.7 — Redis main thread and background operations

Redis's main thread is responsible for core command processing and many server activities.

Some work can be delegated to background threads.

Examples of operations that may involve background processing include:

- Background persistence
- AOF rewrite support
- Lazy freeing of selected objects
- Background I/O tasks

The exact division depends on the operation and configuration.

### What is lazy freeing?

Suppose Redis must delete a huge data structure.

Deleting every element synchronously may consume significant time.

Redis provides mechanisms that can defer some memory reclamation work.

One relevant command is:

```redis
UNLINK large:key
```

Compare:

```redis
DEL large:key
UNLINK large:key
```

Both remove the key from the database.

However, `UNLINK` can perform memory reclamation asynchronously when appropriate.

### Experiment

1. Create a large collection.
2. Measure deletion latency with `DEL`.
3. Repeat with `UNLINK`.
4. Compare command latency.
5. Inspect memory after deletion.
6. Document the difference.

Do not assume that `UNLINK` always guarantees a particular latency improvement. Dataset size and runtime conditions matter.

---

## 3.8 — Redis architecture inspection commands

Use these commands to inspect the running server.

```redis
INFO
```

Displays server information and statistics.

```redis
INFO SERVER
```

Displays server-related information.

```redis
INFO CLIENTS
```

Displays client-related information.

```redis
INFO MEMORY
```

Displays memory metrics.

```redis
INFO PERSISTENCE
```

Displays persistence information.

```redis
INFO REPLICATION
```

Displays replication information.

```redis
INFO STATS
```

Displays server statistics.

```redis
ROLE
```

Displays the current instance's role.

### Practical assignment

Create a report called:

`redis-server-architecture-investigation.md`

Include:

1. Redis version.
2. Server uptime.
3. Connected clients.
4. Memory usage.
5. Database information.
6. Persistence status.
7. Replication status.
8. Observations.
9. Questions for further investigation.

### Topic 01 completion checklist

- [ ] Understand client-server architecture.
- [ ] Understand Redis server responsibilities.
- [ ] Understand processes.
- [ ] Understand threads.
- [ ] Compare process and thread.
- [ ] Understand Redis main-thread responsibilities.
- [ ] Understand selected background operations.
- [ ] Inspect server startup.
- [ ] Use Redis INFO commands.
- [ ] Document architecture.

---

# ⚡ 04. TOPIC 02 — EVENT LOOP & NON-BLOCKING I/O

This topic connects Redis with Operating Systems and Computer Networks.

Aur honestly, yahan se backend engineering ka real magic start hota hai. 😭🔥

---

## 4.1 — First understand I/O

I/O means Input/Output.

Examples:

| Operation | Type |
|---|---|
| Reading from keyboard | Input |
| Writing to terminal | Output |
| Receiving network data | Input |
| Sending network data | Output |
| Reading a file | Input |
| Writing a file | Output |

Redis servers communicate with clients through network I/O.

For example:

```text
Client sends:

GET user:101
```

Redis must receive the network data.

After processing the command, Redis sends the response.

That is network I/O.

---

## 4.2 — What is blocking I/O?

Imagine tum ek restaurant mein order dene gaye.

The waiter takes your order and then waits beside your table until the kitchen finishes preparing it.

During this time, the waiter cannot efficiently attend to other customers.

This is similar to blocking behaviour.

In blocking I/O, an operation can wait until the requested I/O event completes.

### Simplified example

```python
import socket

server = socket.socket()

server.bind(("127.0.0.1", 5000))
server.listen()

while True:
    client, address = server.accept()

    data = client.recv(1024)

    client.sendall(b"Received")

    client.close()
```

Here:

- `accept()` can wait for a connection.
- `recv()` can wait for incoming data.
- The code follows a sequential flow.

This is a simplified blocking TCP server.

### What is the problem?

Imagine 100 clients connect.

A single sequential server may struggle to handle them efficiently, especially when one client is slow.

---

## 4.3 — What is non-blocking I/O?

Now imagine a waiter who takes orders from multiple tables.

Instead of standing beside one table waiting, the waiter checks which table needs attention.

This resembles non-blocking I/O.

In non-blocking mode, an I/O operation does not wait indefinitely for data or readiness. It returns control so the program can perform other work.

### Simplified comparison

```text
BLOCKING I/O

Client A → Wait
             │
             ▼
         Data arrives
             │
             ▼
        Continue work


NON-BLOCKING I/O

Check Client A
      │
      ▼
Data ready?
  │       │
 YES      NO
  │       │
  ▼       ▼
Read    Check another client
```

### Python example

```python
import socket

server = socket.socket()

server.setblocking(False)

server.bind(("127.0.0.1", 5000))
server.listen()

while True:
    try:
        client, address = server.accept()

        client.setblocking(False)

    except BlockingIOError:
        pass
```

This only demonstrates non-blocking acceptance.

It is not a complete production-ready event-driven server.

To handle many sockets properly, we need an event notification mechanism.

---

## 4.4 — What is an event?

An event is something that happens and may require the program to respond.

Examples:

- Client connects.
- Client sends data.
- Socket becomes writable.
- Connection closes.
- Timer expires.

A server can register interest in events and respond when those events become ready.

### Event-driven architecture

```text
               EVENT LOOP
                    │
                    ▼
             CHECK EVENT STATE
                    │
         ┌──────────┼──────────┐
         │          │          │
         ▼          ▼          ▼
      CLIENT A   CLIENT B   CLIENT C
         │          │          │
         ▼          ▼          ▼
       READ       WRITE      READ
         │          │          │
         └──────────┼──────────┘
                    │
                    ▼
              NEXT EVENT
```

The event loop coordinates these activities.

---

## 4.5 — What is an event loop?

An event loop is a mechanism that repeatedly processes events that are ready to be handled.

Imagine a teacher managing 40 students.

Instead of waiting for one student to finish every activity, the teacher checks which student needs attention.

A simplified event loop:

```python
while running:

    events = wait_for_events()

    for event in events:

        if event.type == "READ":
            handle_read(event)

        elif event.type == "WRITE":
            handle_write(event)

        elif event.type == "TIMER":
            handle_timer(event)
```

This is conceptual pseudocode.

### Main responsibilities

1. Wait for events.
2. Identify ready events.
3. Dispatch handlers.
4. Process network operations.
5. Manage timers.
6. Repeat.

### Why is it useful?

Because a server may need to manage many connections without creating one dedicated blocking execution path for every connection.

---

## 4.6 — What is a socket?

A socket is a communication endpoint.

Imagine a telephone.

One phone connects to another phone through a communication network.

A network socket is an endpoint through which applications communicate.

Example:

```text
CLIENT SOCKET
      │
      │ TCP CONNECTION
      │
SERVER SOCKET
```

A TCP socket allows two endpoints to exchange a reliable, ordered byte stream.

### Important socket operations

| Operation | Purpose |
|---|---|
| `socket()` | Create a socket |
| `bind()` | Associate a local address |
| `listen()` | Mark a socket as a listening socket |
| `accept()` | Accept an incoming connection |
| `connect()` | Connect to a remote endpoint |
| `send()` | Send bytes |
| `recv()` | Receive bytes |
| `close()` | Close the socket |

### Practical experiment

Create a simple TCP client and server.

Server:

```python
import socket

server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

server.setsockopt(
    socket.SOL_SOCKET,
    socket.SO_REUSEADDR,
    1
)

server.bind(("127.0.0.1", 5000))

server.listen()

print("Server started...")

client, address = server.accept()

print("Connected:", address)

data = client.recv(1024)

print("Received:", data.decode())

client.sendall(b"Hello from server!")

client.close()
server.close()
```

Client:

```python
import socket

client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

client.connect(("127.0.0.1", 5000))

client.sendall(b"Hello Redis Engineering!")

response = client.recv(1024)

print(response.decode())

client.close()
```

Run the server first, then the client.

Observe the connection and response.

---

## 4.7 — What is a file descriptor?

This is an important Operating Systems concept.

A file descriptor is a small integer used by an operating system to identify an open resource associated with a process.

For example, on Unix-like systems:

- Standard input commonly uses descriptor 0.
- Standard output commonly uses descriptor 1.
- Standard error commonly uses descriptor 2.

Sockets also use file descriptors.

Conceptually:

```text
PROCESS
  │
  ├── FD 0 → Standard Input
  │
  ├── FD 1 → Standard Output
  │
  ├── FD 2 → Standard Error
  │
  ├── FD 3 → Client Socket A
  │
  └── FD 4 → Client Socket B
```

The actual numbers are assigned by the operating system and can differ.

### Why does Redis care?

An event loop can monitor socket file descriptors and respond when their readiness state changes.

This is one of the foundations of efficient event-driven networking.

---

## 4.8 — I/O multiplexing

Suppose one server has 1,000 client sockets.

How can it monitor all of them?

One approach is I/O multiplexing.

The operating system provides mechanisms that allow an application to wait for readiness events across multiple file descriptors.

Common mechanisms:

- `select`
- `poll`
- `epoll` on Linux
- `kqueue` on supported Unix-like systems

Redis has an abstraction for event handling and uses platform-appropriate mechanisms.

### select

A classic mechanism for monitoring multiple descriptors.

### poll

Another readiness notification mechanism.

### epoll

A Linux-specific event notification mechanism.

### kqueue

Available on supported BSD-family systems and macOS.

### Conceptual comparison

| Mechanism | General characteristic |
|---|---|
| select | Classic descriptor readiness API |
| poll | Poll-based descriptor monitoring |
| epoll | Linux event notification facility |
| kqueue | Event notification mechanism on supported systems |

Do not assume Redis uses the same backend on every operating system.

Investigate the selected platform and Redis source version.

---

## 4.9 — Redis event loop internals

Redis has an event-loop abstraction traditionally associated with its `ae` subsystem.

The event-loop system manages file events and time events.

Study:

- Event-loop creation
- File-event registration
- File-event deletion
- Readable events
- Writable events
- Time-event registration
- Time-event execution
- Event dispatch
- Event-loop iteration

### Simplified Redis event-loop model

```text
             REDIS EVENT LOOP
                     │
                     ▼
             WAIT FOR EVENTS
                     │
          ┌──────────┴──────────┐
          │                     │
          ▼                     ▼
      FILE EVENTS           TIME EVENTS
          │                     │
     ┌────┴────┐                │
     │         │                │
     ▼         ▼                ▼
    READ     WRITE          TIMER TASK
     │         │                │
     └─────────┴────────────────┘
                     │
                     ▼
               NEXT ITERATION
```

### Source investigation

Search the Redis source repository for:

- Event-loop implementation
- File-event handling
- Time-event handling
- Event backend implementation
- Server event registration
- Client socket callbacks

A useful source-code investigation path is the event-loop subsystem and its callers.

Avoid assuming that every Redis release uses identical internal filenames or function signatures.

---

## 4.10 — What is head-of-line blocking?

Imagine a queue with 10 students.

The first student is taking a very long time.

Everyone behind that student must wait.

This resembles head-of-line blocking.

In Redis, an expensive command or long-running script can delay later commands on the main execution path.

Example:

```text
Client A → Expensive operation
Client B → GET user:1
Client C → PING

If A occupies the command execution path:

B and C may wait.
```

### Why is this important?

Because Redis performance depends not only on how quickly an individual command executes but also on how that command affects other clients.

### Study

- Command complexity
- Blocking operations
- Slow scripts
- Large responses
- Long-running commands
- Latency spikes
- Event-loop responsiveness

### Practical experiment

1. Execute simple commands.
2. Record latency.
3. Introduce an intentionally expensive test workload.
4. Execute other commands concurrently.
5. Observe latency changes.
6. Inspect SLOWLOG.
7. Document the results.

Never run destructive or resource-exhausting experiments on a production Redis server.

---

## 4.11 — Build your own event-loop laboratory

Project:

`event-loop-lab/`

Create three implementations:

### Version A — Blocking server

- One client at a time.
- Blocking `accept`.
- Blocking `recv`.
- Sequential handling.

### Version B — Non-blocking server

- Non-blocking sockets.
- Handle `BlockingIOError`.
- Maintain connection state.

### Version C — Selector-based server

Use Python's `selectors` module.

Example:

```python
import selectors
import socket

selector = selectors.DefaultSelector()

server = socket.socket()

server.setsockopt(
    socket.SOL_SOCKET,
    socket.SO_REUSEADDR,
    1
)

server.bind(("127.0.0.1", 5000))
server.listen()

server.setblocking(False)

selector.register(
    server,
    selectors.EVENT_READ,
    data=None
)

while True:

    events = selector.select()

    for key, mask in events:

        if key.data is None:

            client, address = key.fileobj.accept()

            client.setblocking(False)

            selector.register(
                client,
                selectors.EVENT_READ,
                data=bytearray()
            )

        else:

            client = key.fileobj

            try:
                data = client.recv(1024)

                if not data:
                    selector.unregister(client)
                    client.close()
                    continue

                client.sendall(b"ACK: " + data)

            except BlockingIOError:
                continue
```

This is an educational starting point. A production-quality server needs careful handling of partial writes, connection state, exceptions and resource cleanup.

### Experiment comparison

Measure:

- Number of concurrent clients
- Response time
- CPU usage
- Memory consumption
- Connection errors
- Throughput

### Topic 02 completion checklist

- [ ] Understand I/O.
- [ ] Understand blocking I/O.
- [ ] Understand non-blocking I/O.
- [ ] Understand event-driven architecture.
- [ ] Understand event loops.
- [ ] Understand sockets.
- [ ] Understand TCP.
- [ ] Understand file descriptors.
- [ ] Understand I/O multiplexing.
- [ ] Compare select, poll and epoll.
- [ ] Investigate Redis event-loop source.
- [ ] Understand head-of-line blocking.
- [ ] Build blocking server.
- [ ] Build non-blocking server.
- [ ] Build selector-based server.

---

# ⚙️ 05. TOPIC 03 — REDIS COMMAND EXECUTION LIFECYCLE

This is the heart of Module 01.

We are now going to follow one Redis command from the client to the server and back.

---

## 5.1 — What happens when you execute GET?

You type:

```redis
GET student:name
```

Redis must perform multiple steps.

Let's investigate.

### Complete lifecycle

```text
                  CLIENT
                    │
                    ▼
             SEND COMMAND
                    │
                    ▼
              TCP SOCKET
                    │
                    ▼
              RECEIVE DATA
                    │
                    ▼
              INPUT BUFFER
                    │
                    ▼
              RESP PARSER
                    │
                    ▼
             COMMAND LOOKUP
                    │
                    ▼
             ARGUMENT CHECK
                    │
                    ▼
            COMMAND EXECUTION
                    │
                    ▼
              KEY LOOKUP
                    │
                    ▼
              FETCH VALUE
                    │
                    ▼
            RESPONSE GENERATION
                    │
                    ▼
              OUTPUT BUFFER
                    │
                    ▼
             NETWORK SEND
                    │
                    ▼
                  CLIENT
```

This is a simplified conceptual pipeline.

Actual Redis internals include additional details such as command flags, ACL checks, client state, database selection and other execution hooks.

---

## 5.2 — Step 1: Client sends the command

A Redis client prepares the command arguments.

Example:

```python
import redis

client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)

client.set("student:name", "Aman")

result = client.get("student:name")

print(result)
```

The client library is responsible for communicating with Redis using the Redis protocol.

The Python application does not need to manually construct RESP messages.

The Redis client library handles that.

---

## 5.3 — Step 2: Network receives data

The command travels over the network connection.

Redis receives bytes from the client socket.

Remember:

TCP provides a byte stream.

It does not preserve application-level command boundaries.

Therefore, the server must understand the protocol framing.

For example, one command could arrive in multiple TCP reads.

A single read could also contain bytes from multiple commands.

This is why protocol parsing must handle buffered input correctly.

---

## 5.4 — Step 3: Input buffering

A buffer is temporary memory used to hold data during processing.

Imagine a water tank.

Water enters, is stored temporarily and then used.

Similarly, incoming network bytes can be stored in an input buffer before parsing.

```text
NETWORK BYTES
      │
      ▼
INPUT BUFFER
      │
      ▼
PROTOCOL PARSER
      │
      ▼
COMMAND ARGUMENTS
```

Study:

- Input buffers
- Dynamic buffers
- Buffer capacity
- Partial reads
- Incomplete messages
- Multiple commands in one buffer
- Buffer management

### Why are partial reads important?

Suppose the command is:

```text
SET user:name Aman
```

But the operating system delivers the bytes in multiple reads.

Read 1:

```text
SET user:
```

Read 2:

```text
name Aman
```

A parser must not assume that every socket read contains a complete command.

---

## 5.5 — Step 4: Protocol parsing

The server must interpret the incoming bytes.

Redis uses RESP.

We will study RESP deeply in Topic 04.

For now, understand the purpose:

```text
RAW BYTES
    │
    ▼
PROTOCOL PARSER
    │
    ▼
COMMAND NAME + ARGUMENTS
```

For:

```redis
SET student:name Aman
```

The parser conceptually identifies:

```python
[
    b"SET",
    b"student:name",
    b"Aman"
]
```

The exact internal representation used by Redis is implementation-specific.

---

## 5.6 — Step 5: Command lookup

Redis must identify which command implementation should execute.

Example:

```redis
GET student:name
```

Redis needs to find the command definition associated with `GET`.

Conceptually:

```text
COMMAND NAME
     │
     ▼
COMMAND TABLE
     │
     ▼
GET COMMAND DEFINITION
     │
     ▼
EXECUTION HANDLER
```

Study:

- Command table
- Command metadata
- Command registration
- Command lookup
- Command aliases
- Command flags
- Subcommands

### Important concept: command metadata

A command has more than just a name.

Its metadata may describe:

- Arity
- Flags
- Key specifications
- Execution categories
- Permissions
- Complexity
- Other command properties

These properties are important for server behaviour and client/tool integration.

---

## 5.7 — Step 6: Command validation

Redis must verify that the command can be executed.

Example:

```redis
SET
```

This is incomplete because `SET` requires additional arguments.

Redis returns an error instead of executing an invalid request.

Study:

- Argument count
- Syntax validation
- Option validation
- Key validation
- ACL permissions
- Command restrictions
- Error generation

### Experiment

Execute:

```redis
SET student:name Aman
```

Then:

```redis
SET
```

Then:

```redis
UNKNOWNCOMMAND
```

Observe the different responses.

Record:

```text
Input:
Expected behaviour:
Actual response:
Error type:
Explanation:
```

---

## 5.8 — Step 7: Command execution

After validation, Redis executes the command handler.

For example:

```redis
SET student:name Aman
```

The server performs the appropriate data operation.

For:

```redis
GET student:name
```

Redis looks up the key and prepares its value.

### Important concepts

- Command implementation
- Execution handler
- Database selection
- Key lookup
- Data type validation
- Object access
- Expiration checks
- Data modification

### Wrong-type experiment

Execute:

```redis
SET mykey Aman
```

Then:

```redis
LPUSH mykey hello
```

Redis returns a wrong-type error because the existing key contains a string, not a list.

This demonstrates that command execution involves data-type validation.

---

## 5.9 — Step 8: Data lookup

Redis maintains a keyspace.

For:

```redis
GET student:name
```

Redis searches for the requested key in the selected database.

Conceptually:

```text
DATABASE
    │
    ▼
KEYSPACE DICTIONARY
    │
    ▼
LOOKUP student:name
    │
    ▼
VALUE FOUND?
   / \
 YES  NO
  │    │
  ▼    ▼
VALUE NULL
```

Actual lookup includes relevant expiration and internal object handling.

---

## 5.10 — Step 9: Response generation

After command execution, Redis prepares the response.

Example:

```redis
GET student:name
```

If the value is:

```text
Aman
```

Redis returns a RESP-encoded response.

The client library decodes it into an application-level value.

Conceptually:

```text
REDIS INTERNAL RESULT
          │
          ▼
    RESP ENCODING
          │
          ▼
      NETWORK BYTES
          │
          ▼
    CLIENT DECODING
          │
          ▼
    APPLICATION VALUE
```

---

## 5.11 — Step 10: Response transmission

Redis sends the response through the client connection.

Important concepts:

- Output buffers
- Writable events
- Partial writes
- Socket backpressure
- Client disconnection
- Response queueing

### What is backpressure?

Imagine a water pipe.

Water enters faster than it can leave.

The system must manage the imbalance.

In networking, backpressure happens when data cannot be transmitted or consumed as quickly as it is produced.

A slow client can cause output-buffer growth and resource pressure.

Redis has client output-buffer controls and limits to manage certain scenarios.

### Practical investigation

Use a test client that reads responses slowly.

Observe:

- Client output-buffer information
- Connection behaviour
- Memory consumption
- Disconnection policies

Do this only in an isolated environment.

---

## 5.12 — Command lifecycle tracing project

Build:

`redis-command-tracer/`

Your tool should explain a command as a sequence of logical stages.

Example output:

```text
====================================
       REDIS COMMAND TRACE
====================================

Command:
GET student:name

Stage 01:
Client command prepared

Stage 02:
Protocol request transmitted

Stage 03:
Server receives request

Stage 04:
Command parsed

Stage 05:
Command identified

Stage 06:
Arguments validated

Stage 07:
Execution performed

Stage 08:
Key lookup completed

Stage 09:
Response encoded

Stage 10:
Response returned

====================================
```

### Important honesty requirement

A client-side tool cannot directly claim it has observed every internal Redis execution stage merely because a command succeeded.

Build two modes:

**Mode A — Logical trace**

Shows the expected lifecycle based on Redis architecture.

**Mode B — Source investigation**

Links lifecycle stages to actual source functions and records debugging observations from the selected Redis version.

This distinction is essential for accurate engineering documentation.

### Topic 03 completion checklist

- [ ] Understand client command submission.
- [ ] Understand TCP byte streams.
- [ ] Understand input buffering.
- [ ] Understand protocol parsing.
- [ ] Understand command lookup.
- [ ] Understand command metadata.
- [ ] Understand validation.
- [ ] Understand execution handlers.
- [ ] Understand key lookup.
- [ ] Understand response encoding.
- [ ] Understand output buffering.
- [ ] Understand backpressure.
- [ ] Trace multiple Redis commands.
- [ ] Build command tracer.

---

# 🌐 06. TOPIC 04 — RESP PROTOCOL ENGINEERING

Now we enter networking protocol engineering.

This topic is particularly important because Redis clients and servers need a shared communication language.

---

## 6.1 — What is a protocol?

Imagine tum Hindi bolte ho aur tumhara friend Japanese samajhta hai.

Communication difficult ho jayegi.

A protocol solves this problem by defining common rules.

In computer networks, a protocol defines how systems exchange information.

Examples:

- HTTP
- HTTPS
- TCP
- DNS
- SMTP
- RESP

Redis uses RESP to communicate with clients.

RESP stands for:

**REdis Serialization Protocol.**

---

## 6.2 — Why does Redis need RESP?

Consider this command:

```redis
SET username Aman
```

A human understands this text.

But a computer needs a defined structure to know:

- How many arguments exist?
- Where does each argument begin?
- How long is each argument?
- Which bytes belong to the command?
- How should the response be interpreted?

RESP defines those rules.

---

## 6.3 — RESP2 data types

RESP2 includes these important data types:

| Type | Prefix | Meaning |
|---|---|---|
| Simple String | `+` | Simple textual response |
| Error | `-` | Error response |
| Integer | `:` | Integer response |
| Bulk String | `$` | Length-prefixed byte string |
| Array | `*` | Collection of RESP values |

Each RESP value is encoded with a specific framing format.

---

## 6.4 — Simple Strings

Example:

```text
+OK\r\n
```

Meaning:

- `+` identifies a simple string.
- `OK` is the content.
- `\r\n` terminates the response.

Another example:

```text
+PONG\r\n
```

This is the response to:

```redis
PING
```

---

## 6.5 — Error responses

Example:

```text
-ERR unknown command\r\n
```

The `-` prefix identifies an error response.

Example:

```redis
UNKNOWNCOMMAND
```

Redis returns an error because the command does not exist.

### Important distinction

An error response is not the same as a simple string response.

Your RESP parser must preserve the difference.

---

## 6.6 — Integer responses

RESP2 integer example:

```text
:100\r\n
```

This represents integer `100`.

Example command:

```redis
INCR counter
```

The command returns an integer result.

---

## 6.7 — Bulk Strings

A bulk string contains a byte sequence with an explicit length.

Example:

```text
$4\r\nAman\r\n
```

Breakdown:

```text
$4       → Bulk string, 4 bytes
Aman     → Payload
\r\n     → Terminator
```

Why length?

Because a payload may contain arbitrary bytes.

The parser should not simply search for the next newline to determine where every bulk string ends.

### Null bulk string

RESP2:

```text
$-1\r\n
```

This represents a null bulk string.

Example:

```redis
GET missing:key
```

The key does not exist, so the response represents a null result.

---

## 6.8 — Arrays

An array groups multiple RESP values.

Example:

```text
*2\r\n
$3\r\nGET\r\n
$4\r\nname\r\n
```

Breakdown:

```text
*2     → Array containing 2 elements

$3     → First bulk string has 3 bytes
GET    → First element

$4     → Second bulk string has 4 bytes
name   → Second element
```

A Redis command can be encoded as an array of bulk strings.

Example:

```redis
SET name Aman
```

RESP representation:

```text
*3\r\n
$3\r\nSET\r\n
$4\r\nname\r\n
$4\r\nAman\r\n
```

### Visual structure

```text
               ARRAY: 3 ITEMS
                     │
          ┌──────────┼──────────┐
          │          │          │
          ▼          ▼          ▼
         SET        name       Aman
          │          │          │
        BULK       BULK       BULK
       STRING     STRING     STRING
```

---

## 6.9 — RESP3

RESP3 extends the protocol with additional data types and richer communication capabilities.

Important RESP3 types include:

| Prefix | Type |
|---|---|
| `+` | Simple String |
| `-` | Simple Error |
| `:` | Integer |
| `$` | Blob String |
| `*` | Array |
| `_` | Null |
| `#` | Boolean |
| `,` | Double |
| `(` | Big Number |
| `!` | Blob Error |
| `=` | Verbatim String |
| `%` | Map |
| `~` | Set |
| `>` | Push |
| `|` | Attribute |

Learn these types and their framing rules from the official protocol specification.

### Why does RESP3 matter?

It provides richer response representations.

For example, RESP3 supports maps, sets, booleans and push messages as dedicated types.

This can make certain responses more expressive than RESP2.

---

## 6.10 — RESP2 vs RESP3

| Feature | RESP2 | RESP3 |
|---|---|---|
| Simple strings | Yes | Yes |
| Errors | Yes | Yes |
| Integers | Yes | Yes |
| Bulk strings | Yes | Yes |
| Arrays | Yes | Yes |
| Maps | No dedicated map type | Yes |
| Sets | No dedicated set type | Yes |
| Booleans | No dedicated boolean type | Yes |
| Push messages | No dedicated push type | Yes |
| Attributes | No | Yes |

Redis clients can negotiate protocol behaviour using supported commands and connection settings.

Investigate:

```redis
HELLO 3
```

This requests RESP3.

---

## 6.11 — Understand CRLF

RESP framing uses:

```text
\r\n
```

This means:

- `\r` = Carriage Return
- `\n` = Line Feed

Together they form CRLF.

In Python:

```python
CRLF = b"\r\n"
```

Why use explicit bytes?

Because RESP operates on byte sequences, not merely human-readable strings.

---

## 6.12 — Why binary safety matters

Imagine a value contains:

- Null bytes
- Newline bytes
- Arbitrary binary content

A protocol that assumes all data is ordinary text may interpret the content incorrectly.

RESP bulk strings use lengths, which helps preserve binary data.

Example:

```python
payload = b"Aman\x00Developer"
```

This is a byte sequence.

Your parser must not accidentally treat the null byte as the end of the value.

### Engineering rule

Always distinguish:

```python
str
```

from:

```python
bytes
```

They are not interchangeable.

---

## 6.13 — Build a Mini RESP Parser

Now let's implement something useful. 😎

Project:

`mini-resp-parser/`

### Required features

Your parser must support:

- Simple strings
- Errors
- Integers
- Bulk strings
- Null bulk strings
- Arrays
- Nested arrays
- Incomplete input
- Malformed input
- Binary payloads
- Input-size limits

Later, extend it for RESP3.

### Suggested project structure

```text
mini-resp-parser/
│
├── README.md
├── pyproject.toml
│
├── src/
│   └── resp_parser/
│       ├── __init__.py
│       ├── parser.py
│       ├── encoder.py
│       ├── types.py
│       ├── errors.py
│       ├── buffer.py
│       └── limits.py
│
└── tests/
    ├── test_simple_string.py
    ├── test_errors.py
    ├── test_integer.py
    ├── test_bulk_string.py
    ├── test_array.py
    ├── test_nested_array.py
    ├── test_binary_data.py
    ├── test_partial_input.py
    └── test_invalid_input.py
```

### Basic parser design

```python
class RESPParser:

    def parse(self, data: bytes):
        if not data:
            raise ValueError("Empty RESP input")

        prefix = data[:1]

        if prefix == b"+":
            return self.parse_simple_string(data)

        if prefix == b"-":
            return self.parse_error(data)

        if prefix == b":":
            return self.parse_integer(data)

        if prefix == b"$":
            return self.parse_bulk_string(data)

        if prefix == b"*":
            return self.parse_array(data)

        raise ValueError("Unsupported RESP type")
```

This is an architectural skeleton, not a complete parser.

A proper implementation must return how many bytes were consumed, distinguish incomplete input from malformed input and recursively parse nested structures.

### Recommended parser result model

```python
from dataclasses import dataclass
from typing import Any


@dataclass
class ParseResult:
    value: Any
    consumed: int
```

For incomplete data, use a dedicated result or exception type.

Do not confuse incomplete input with invalid input.

### Suggested internal types

```python
@dataclass
class SimpleString:
    value: str


@dataclass
class RESPError:
    message: str


@dataclass
class RESPInteger:
    value: int


@dataclass
class BulkString:
    value: bytes | None


@dataclass
class RESPArray:
    values: list
```

### Example tests

```python
def test_simple_string(parser):
    result = parser.parse(b"+OK\r\n")

    assert result.value == "OK"


def test_integer(parser):
    result = parser.parse(b":100\r\n")

    assert result.value == 100


def test_bulk_string(parser):
    result = parser.parse(b"$4\r\nAman\r\n")

    assert result.value == b"Aman"
```

Add comprehensive tests for malformed and partial messages.

### Important security requirements

A network-facing parser must protect against:

- Extremely large declared lengths
- Excessively nested arrays
- Integer overflow
- Invalid framing
- Resource exhaustion
- Unexpected EOF
- Malformed terminators

Implement configurable limits.

### RESP encoder

Build the reverse operation too.

```python
class RESPEncoder:

    def encode_simple_string(self, value: str) -> bytes:
        ...

    def encode_integer(self, value: int) -> bytes:
        ...

    def encode_bulk_string(self, value: bytes | None) -> bytes:
        ...

    def encode_array(self, values: list) -> bytes:
        ...
```

Your parser and encoder should support round-trip tests.

### Topic 04 completion checklist

- [ ] Understand communication protocols.
- [ ] Understand RESP.
- [ ] Understand RESP2.
- [ ] Understand RESP3.
- [ ] Understand simple strings.
- [ ] Understand error responses.
- [ ] Understand integers.
- [ ] Understand bulk strings.
- [ ] Understand arrays.
- [ ] Understand null values.
- [ ] Understand binary safety.
- [ ] Understand CRLF.
- [ ] Implement RESP parser.
- [ ] Implement RESP encoder.
- [ ] Test incomplete messages.
- [ ] Test malformed messages.
- [ ] Test nested arrays.
- [ ] Implement parser resource limits.

---

# 🧠 07. TOPIC 05 — REDIS KEYSPACE & INTERNAL DATA ORGANISATION

Now we enter the storage internals.

You already know that Redis stores data using keys.

Example:

```redis
SET user:101 Aman
SET user:102 Rahul
SET user:103 Sneha
```

But how does Redis organise these keys internally?

---

## 7.1 — What is a database?

A database is an organised collection of data.

Imagine a school register.

It contains:

- Student ID
- Student name
- Roll number
- Department

Data is organised so that it can be found and updated.

Redis also organises data.

Its basic model is:

```text
KEY → VALUE
```

Example:

```text
student:name → Aman
student:age  → 20
student:city → Delhi
```

---

## 7.2 — What is a keyspace?

A keyspace is the collection of keys managed by a Redis database.

Imagine a cupboard.

Each box has a label.

The labels are keys.

The contents of each box are values.

```text
             REDIS DATABASE
                   │
                KEYSPACE
                   │
       ┌───────────┼───────────┐
       │           │           │
       ▼           ▼           ▼
   user:101     user:102    order:501
       │           │           │
       ▼           ▼           ▼
      VALUE       VALUE       VALUE
```

### Practical commands

```redis
SET user:101 Aman
SET user:102 Rahul

KEYS *
```

`KEYS *` is useful for small controlled experiments but can block the server when used against a large production keyspace.

Prefer:

```redis
SCAN 0
```

For production-oriented iteration.

---

## 7.3 — What is a hash table?

A hash table is a data structure that stores information using a hash function.

Imagine you have 100 students.

Instead of searching every student one by one, you calculate where a student's record should be stored.

A hash function helps map a key to a location.

```text
       KEY
        │
        ▼
   HASH FUNCTION
        │
        ▼
    HASH VALUE
        │
        ▼
     BUCKET
        │
        ▼
     DATA
```

Redis uses dictionary structures in important internal areas, including keyspace organisation.

### Basic hash table concepts

Study:

- Hash function
- Hash value
- Bucket
- Collision
- Chaining
- Load factor
- Resizing
- Rehashing
- Lookup complexity

---

## 7.4 — Hash collisions

A collision happens when different keys map to the same bucket.

Example:

```text
hash("Aman") → 10
hash("Rahul") → 10
```

Both keys map to the same bucket.

The hash table must handle this.

### Why does this matter?

Because hash-table performance depends on:

- Hash distribution
- Load factor
- Collision handling
- Resizing strategy

### Practical assignment

Implement a small hash table in Python.

Required operations:

```python
class HashTable:

    def set(self, key, value):
        ...

    def get(self, key):
        ...

    def delete(self, key):
        ...

    def resize(self):
        ...
```

This is a learning implementation.

Compare its behaviour with Redis's dictionary implementation at a conceptual and source-code level.

---

## 7.5 — Redis database organisation

Redis supports logical databases.

You can inspect the selected database using:

```redis
SELECT 0
```

Then:

```redis
SET name Aman
```

Switch:

```redis
SELECT 1
```

Then:

```redis
GET name
```

The key will not be found in database 1 because the value was stored in database 0.

### Important concept

Logical database selection is not the same as running multiple independent Redis server processes.

Different logical databases share the same Redis server process and resources.

Study:

- Database index
- Database dictionary
- Keyspace isolation
- Shared process memory
- Database selection

---

## 7.6 — Key lookup lifecycle

For:

```redis
GET user:101
```

A simplified lookup process:

```text
REQUEST KEY
     │
     ▼
SELECTED DATABASE
     │
     ▼
DATABASE KEYSPACE
     │
     ▼
HASH / DICTIONARY LOOKUP
     │
     ▼
KEY FOUND?
   /     \
 YES     NO
  │       │
  ▼       ▼
 VALUE   NULL
```

Additional considerations:

- Expiration
- Key existence
- Data type
- Access permissions
- Internal object representation

---

## 7.7 — Key expiration metadata

Redis supports expiration metadata.

Example:

```redis
SET session:101 active EX 300
```

The key has a time-to-live.

Inspect:

```redis
TTL session:101
```

Study:

- Key dictionary
- Expiration dictionary
- Expiration timestamp
- Passive expiration
- Active expiration

Detailed expiration engineering belongs to Module 02.

Here, understand where expiration fits into key lookup and database organisation.

---

## 7.8 — Key naming architecture

Good key naming matters in real applications.

Example:

```text
user:101:profile
user:101:settings
user:101:session
order:501:details
product:201:inventory
```

Study:

- Namespaces
- Prefixes
- Hierarchical naming
- Hash tags
- Environment prefixes
- Key length
- Key naming consistency

### Practical challenge

Design a key naming convention for:

1. Student Management System
2. E-commerce Platform
3. Learning Management System
4. Chat Application
5. Gaming Leaderboard

Document your design.

### Topic 05 completion checklist

- [ ] Understand keyspace.
- [ ] Understand dictionaries.
- [ ] Understand hash tables.
- [ ] Understand hash functions.
- [ ] Understand collisions.
- [ ] Understand resizing.
- [ ] Understand logical databases.
- [ ] Understand key lookup.
- [ ] Understand expiration metadata.
- [ ] Design consistent key naming.
- [ ] Implement a learning hash table.
- [ ] Investigate Redis dictionary source code.

---

# 🧬 08. TOPIC 06 — REDIS INTERNAL DATA STRUCTURE REPRESENTATION

Level 01 mein tumne Redis data structures use kiye the.

Ab hum unke internal representations investigate karenge.

Ek important concept:

**The data structure you use through Redis commands is not necessarily represented internally using one simple implementation.**

Redis may use different encodings depending on data type, size and implementation details.

---

## 8.1 — What is an internal representation?

Imagine tumhare paas 100 books hain.

You can store them:

- In one large box.
- In multiple small boxes.
- On separate shelves.
- In a numbered rack.

The information is the same.

But the storage arrangement differs.

Computer systems also use different internal representations for data.

### Why?

Because every representation has trade-offs.

- Memory consumption
- Lookup speed
- Insertion speed
- Deletion speed
- Cache locality
- Implementation complexity

---

## 8.2 — Redis Objects

Redis internally uses object representations for data.

Study:

- Object type
- Encoding
- Reference counting
- Object sharing concepts
- Object allocation
- Object lifetime
- Memory management

Use:

```redis
OBJECT ENCODING mykey
```

To inspect the encoding of a key.

Remember that object encodings can differ across Redis versions.

---

## 8.3 — Strings and SDS

Redis uses a structure known as Simple Dynamic Strings (SDS).

Why not simply use ordinary C strings everywhere?

Traditional C strings use a null terminator to identify the end.

SDS provides additional metadata and supports binary-safe operations.

Study:

- Length
- Allocated capacity
- Dynamic growth
- Binary safety
- Append operations
- Reallocation
- Memory management

### Simple analogy

A normal string can be imagined as a notebook where you must search for a special ending marker.

An SDS structure maintains useful information about the string's length and allocation.

### Practical exercise

Investigate the SDS implementation in Redis source.

Record:

```text
Structure:
Length metadata:
Allocation metadata:
Growth behaviour:
Relevant functions:
Memory implications:
```

---

## 8.4 — Hashes

Redis hashes represent field-value mappings.

Example:

```redis
HSET user:101 name Aman age 20 city Delhi
```

Conceptually:

```text
user:101
   │
   ├── name → Aman
   ├── age  → 20
   └── city → Delhi
```

Study:

- Hash table representation
- Compact representations
- Field lookup
- Encoding transitions
- Memory efficiency
- Operation complexity

Investigate:

```redis
OBJECT ENCODING user:101
```

---

## 8.5 — Lists

Redis lists support ordered sequences.

Example:

```redis
LPUSH tasks task1 task2 task3
```

Study:

- Quicklist
- Packed nodes
- List nodes
- Memory locality
- Insertion
- Deletion
- Traversal
- Complexity

### Why Quicklist?

Redis list internals have evolved.

Modern Redis uses Quicklist-based organisation, which combines linked-node organisation with compact packed representations.

Investigate the actual implementation in your chosen Redis source version.

Do not rely on outdated descriptions that assume every Redis list is simply a conventional linked list.

---

## 8.6 — Sets

Redis sets represent collections of unique members.

Example:

```redis
SADD skills Python C Java
```

Study:

- Hash table representation
- Integer set representation
- Compact encoding
- Encoding conversion
- Membership testing
- Memory trade-offs

An integer set representation can be useful for suitable integer-only sets.

As the dataset changes, Redis may switch to another representation.

---

## 8.7 — Sorted Sets

Sorted sets store unique members associated with scores.

Example:

```redis
ZADD leaderboard 100 Aman
ZADD leaderboard 150 Rahul
ZADD leaderboard 120 Sneha
```

Study:

- Skip lists
- Hash table support
- Score ordering
- Member lookup
- Range queries
- Rank queries
- Encoding transitions

### What is a skip list?

Imagine a road with multiple express lanes.

The bottom lane contains every location.

Higher lanes skip some locations, allowing faster navigation.

A skip list uses multiple levels of forward links to support efficient ordered operations.

```text
Level 3:  A ───────────────▶ H
Level 2:  A ─────▶ D ─────▶ H
Level 1:  A ─▶ B ─▶ D ─▶ F ─▶ H
```

This is a conceptual illustration.

Study:

- Node levels
- Forward pointers
- Randomised level selection
- Search
- Insert
- Delete
- Expected complexity

---

## 8.8 — Streams

Redis Streams support append-oriented data and consumer-group processing.

Example:

```redis
XADD events * user Aman action login
```

Study:

- Stream entries
- Entry IDs
- Radix-tree-based organisation
- Internal indexing
- Consumer groups
- Pending entries
- Stream trimming

Understand how the public data structure relates to internal storage.

---

## 8.9 — Encoding comparison laboratory

Create datasets:

```redis
HSET hash:small a 1 b 2
SADD set:small 1 2 3
ZADD zset:small 1 Aman 2 Rahul
```

Inspect:

```redis
OBJECT ENCODING hash:small
OBJECT ENCODING set:small
OBJECT ENCODING zset:small
```

Then create larger datasets.

Compare the encodings.

### Record your observations

| Data type | Dataset size | Observed encoding | Memory usage |
|---|---:|---|---:|
| Hash | Small | Record actual result | Measure |
| Hash | Large | Record actual result | Measure |
| Set | Small | Record actual result | Measure |
| Set | Large | Record actual result | Measure |
| Sorted Set | Small | Record actual result | Measure |
| Sorted Set | Large | Record actual result | Measure |

Do not fill this table with guessed results.

Measure them.

### Topic 06 completion checklist

- [ ] Understand Redis objects.
- [ ] Understand object encodings.
- [ ] Investigate SDS.
- [ ] Investigate hash internals.
- [ ] Investigate Quicklist.
- [ ] Investigate set representations.
- [ ] Understand skip lists.
- [ ] Investigate sorted-set internals.
- [ ] Understand Stream organisation.
- [ ] Compare internal encodings.
- [ ] Document memory trade-offs.

---

# 🔐 09. TOPIC 07 — REDIS ATOMICITY & EXECUTION GUARANTEES

Now we enter concurrency and transaction engineering.

Imagine two users are trying to purchase the last available product.

Only one item remains.

Both users send a purchase request.

If both requests independently read stock as 1, both may attempt to purchase the same item.

This is a race-condition problem.

Redis provides mechanisms for atomic operations and transaction-like workflows.

---

## 9.1 — What is atomicity?

Atomicity means an operation is treated as one indivisible operation at the relevant execution boundary.

Imagine a light switch.

It should be either ON or OFF.

You should not observe a half-completed switch operation.

In Redis, individual commands are generally atomic with respect to the main command execution model.

Example:

```redis
INCR counter
```

The increment is performed as one Redis command.

Concurrent clients cannot interleave another ordinary command halfway through that individual command's execution.

---

## 9.2 — Why atomicity matters

Suppose:

```text
Initial counter = 10
```

Two clients execute:

```redis
INCR counter
```

Expected final value:

```text
12
```

Redis executes each increment as an atomic command.

### But what about multiple commands?

Consider:

```redis
GET stock
DECR stock
```

These are two separate commands.

Another client could modify the stock between them.

That can produce race conditions.

---

## 9.3 — What is a race condition?

A race condition occurs when the correctness of an operation depends on the timing or interleaving of concurrent activities.

Example:

```text
Stock = 1

Client A reads stock = 1
Client B reads stock = 1

Client A purchases item
Client B purchases item
```

The application may incorrectly process two purchases.

This is why atomic workflows matter.

---

## 9.4 — Redis MULTI and EXEC

Redis supports transaction command grouping using:

```redis
MULTI
```

Commands are queued.

Then:

```redis
EXEC
```

executes the queued commands.

Example:

```redis
MULTI
INCR account:101
INCR account:102
EXEC
```

### Transaction lifecycle

```text
             MULTI
               │
               ▼
         TRANSACTION MODE
               │
               ▼
        QUEUE COMMANDS
               │
               ▼
              EXEC
               │
               ▼
       EXECUTE QUEUED COMMANDS
               │
               ▼
           RESPONSES
```

### Important distinction

Redis transactions do not provide full SQL-style rollback semantics.

For example, if a command has a runtime error during transaction execution, other queued commands are not automatically rolled back.

Understand the exact behaviour of command errors and transaction execution.

---

## 9.5 — WATCH and optimistic concurrency

Redis supports optimistic concurrency using:

```redis
WATCH
```

Imagine you are editing a shared document.

You read its current version.

Before saving, you check whether someone else modified it.

If the document changed, you retry.

This is the basic idea behind optimistic concurrency control.

### Example workflow

```redis
WATCH account:101
GET account:101

MULTI
SET account:101 800
EXEC
```

If a watched key changes before `EXEC`, the transaction can abort.

The client should handle this and retry when appropriate.

### Study

- WATCH
- MULTI
- EXEC
- UNWATCH
- Optimistic concurrency
- Transaction retry
- Conflict detection

---

## 9.6 — Lua scripting

Redis supports Lua scripting for server-side execution.

Example:

```lua
local value = redis.call("GET", KEYS[1])

if not value then
    return 0
end

return tonumber(value)
```

Lua scripts execute atomically relative to other Redis command execution.

However, long-running scripts can block other commands.

### Study

- EVAL
- EVALSHA
- Script caching
- KEYS and ARGV
- Atomic execution
- Script errors
- Script time limits
- Script design

### Practical experiment

Implement a stock reservation script.

Requirements:

1. Read stock.
2. Verify stock is sufficient.
3. Decrement stock.
4. Return success or failure.

Test concurrent clients.

Ensure all keys used in the script are explicitly declared and compatible with the deployment topology.

---

## 9.7 — Redis Functions

Redis also supports server-side functions.

Study:

- Function libraries
- Function registration
- Function execution
- Function persistence
- Function deployment
- Function permissions
- Error handling

Understand how Functions differ from ad hoc scripts.

---

## 9.8 — Command execution and atomicity limitations

Redis atomicity does not solve every distributed-systems problem.

For example:

- A client may disconnect after Redis executes a command.
- The client may not know whether the command succeeded.
- Retrying a non-idempotent operation may duplicate effects.
- A replica may lag behind the primary.
- A failover may result in loss of some acknowledged writes.

Therefore, application correctness requires additional engineering.

Study:

- Idempotency
- Retry safety
- Duplicate requests
- Transaction boundaries
- Client timeouts
- Unknown execution outcomes
- Consistency

### Wallet transfer challenge

Initial data:

```text
Account A = 1000
Account B = 500
```

Transfer:

```text
200
```

Expected result:

```text
Account A = 800
Account B = 700
```

Requirements:

- Reject insufficient balance.
- Prevent negative balances.
- Avoid partial transfer.
- Test concurrent transfers.
- Handle missing accounts.
- Handle invalid input.
- Test retries.
- Document failure behaviour.

### Topic 07 completion checklist

- [ ] Understand atomic commands.
- [ ] Understand race conditions.
- [ ] Understand MULTI.
- [ ] Understand EXEC.
- [ ] Understand WATCH.
- [ ] Understand optimistic concurrency.
- [ ] Understand Lua scripts.
- [ ] Understand Redis Functions.
- [ ] Understand transaction errors.
- [ ] Understand idempotency.
- [ ] Build wallet transfer experiment.
- [ ] Test concurrent operations.

---

# 🔬 10. TOPIC 08 — SOURCE CODE READING & DEBUGGING

This topic transforms you from someone who knows Redis concepts into someone who can investigate Redis implementation.

Source-code reading is a serious engineering skill.

You do not need to understand the entire Redis codebase in one day.

You need a systematic approach.

---

## 10.1 — What is source code?

Source code is the human-readable representation of a program.

For example:

```python
def add(a, b):
    return a + b
```

This is source code.

Redis is primarily implemented in C.

Its source code contains:

- Server logic
- Networking logic
- Data structures
- Command implementations
- Persistence
- Replication
- Cluster functionality
- Tests

Official repository:

https://github.com/redis/redis

---

## 10.2 — Why investigate Redis source code?

Imagine a Redis command is unexpectedly slow.

Documentation may tell you what the command does.

But source-code investigation can help you understand how the command is implemented.

Similarly, source code can help answer:

- How is a command registered?
- How does Redis parse requests?
- How are dictionaries organised?
- How are internal objects represented?
- How does the event loop dispatch events?
- How are errors generated?
- How are memory operations handled?

### Engineering mindset

Do not ask only:

> "What does this command do?"

Also ask:

> "Which internal mechanism makes this behaviour possible?"

---

## 10.3 — Source investigation workflow

Use this workflow for every investigation.

```text
        SELECT REDIS VERSION
                │
                ▼
         DEFINE QUESTION
                │
                ▼
        FIND RELEVANT SOURCE
                │
                ▼
       IDENTIFY ENTRY FUNCTION
                │
                ▼
        TRACE CALL RELATIONSHIPS
                │
                ▼
       INSPECT DATA STRUCTURES
                │
                ▼
        RUN CONTROLLED TEST
                │
                ▼
       VERIFY OBSERVED BEHAVIOUR
                │
                ▼
       DOCUMENT CONCLUSION
```

---

## 10.4 — Learn Git before source investigation

Useful commands:

```bash
git clone https://github.com/redis/redis.git
```

Move into the repository:

```bash
cd redis
```

Inspect repository state:

```bash
git status
```

Inspect recent commits:

```bash
git log --oneline -10
```

Inspect branches:

```bash
git branch -a
```

Inspect a file's history:

```bash
git log --oneline -- src/server.c
```

Search code:

```bash
git grep "function_name"
```

Search for a command:

```bash
git grep "getCommand"
```

The exact search term should match your chosen source version.

### Version discipline

Before investigating, record:

```text
Redis release:
Git commit:
Operating system:
Compiler:
Build configuration:
```

Never compare source-level behaviour from different versions without acknowledging the difference.

---

## 10.5 — Build Redis from source

Follow the build instructions in the repository for your selected release and operating system.

A typical Unix-like workflow may look like:

```bash
git clone https://github.com/redis/redis.git

cd redis

make
```

The exact dependencies and build instructions may vary.

After building, test the resulting executable using the instructions provided by that release.

### Build investigation checklist

- [ ] Compiler installed.
- [ ] Required build dependencies installed.
- [ ] Repository cloned.
- [ ] Version selected.
- [ ] Build completed.
- [ ] Tests executed.
- [ ] Redis binary identified.
- [ ] Local test instance started.

---

## 10.6 — Learn debugging fundamentals

A debugger allows you to inspect program execution.

Important concepts:

- Breakpoint
- Step into
- Step over
- Step out
- Call stack
- Local variables
- Watchpoints
- Memory inspection
- Stack frames

### GDB

GDB is a debugger commonly used for C and C++ programs.

Useful commands:

```gdb
break main
run
next
step
continue
backtrace
print variable
```

### LLDB

Another debugger.

Useful commands:

```lldb
breakpoint set --name main
run
next
step
continue
bt
```

### Debugging experiment

Build Redis with debug symbols using the release's supported build options.

Then:

1. Start the debugger.
2. Set a breakpoint in a relevant function.
3. Start Redis.
4. Trigger a test operation.
5. Observe the call stack.
6. Inspect variables.
7. Document the execution path.

A breakpoint in the main process entry point is only a starting point. For a command investigation, identify the actual relevant functions first.

---

## 10.7 — Learn memory debugging

Redis is an in-memory database.

Memory debugging is therefore essential.

Study:

- Memory allocation
- Memory deallocation
- Use-after-free
- Double free
- Buffer overflow
- Memory leaks
- Invalid memory access

### Useful tools

**AddressSanitizer**

Helps detect several memory-safety errors.

**Valgrind**

Can help detect memory errors and leaks on supported platforms.

**GDB**

Helps inspect memory and execution state.

**Linux perf**

Helps profile CPU and performance behaviour.

**strace**

Helps inspect system calls on Linux.

Do not use all tools blindly.

Select the tool based on the question you are investigating.

---

## 10.8 — Redis diagnostic tools

### SLOWLOG

```redis
SLOWLOG GET 20
```

Investigates commands that exceed configured slow-log thresholds.

### MONITOR

```redis
MONITOR
```

Displays commands processed by Redis in real time.

Use cautiously because it can introduce overhead and expose sensitive command data.

Do not leave it running unnecessarily in production.

### LATENCY

```redis
LATENCY LATEST
```

Displays recent latency events when latency monitoring is configured and applicable.

### MEMORY

```redis
MEMORY DOCTOR
```

Provides memory-related diagnostics.

### CLIENT

```redis
CLIENT LIST
```

Displays client connection information.

### INFO

```redis
INFO
```

Provides server metrics and status information.

---

## 10.9 — Source investigation notebook

Create:

`docs/source-investigation/`

For every investigation, write:

```markdown
# Source Investigation

## Investigation ID

SRC-001

## Question

How does Redis process a GET command?

## Redis Version

Record exact version.

## Source Location

Record relevant source files.

## Important Functions

Record function names.

## Execution Flow

Describe the call sequence.

## Data Structures

Describe relevant structures.

## Experiment

Explain the test performed.

## Observations

Record actual observations.

## Conclusion

Explain the result.

## Limitations

Mention version-specific or incomplete findings.
```

This notebook will become extremely useful when working on open-source repositories.

---

# 🛠️ 11. COMPLETE MODULE PROJECTS

Now let's convert knowledge into engineering tools.

There are eight major projects.

Each project must have working implementation, tests and documentation.

---

## PROJECT 01 — REDIS SOURCE EXPLORER

### Objective

Build a source investigation tool and knowledge base.

### Features

- Redis version tracking.
- Source file catalogue.
- Component classification.
- Function investigation records.
- Command execution paths.
- Architecture notes.
- Source references.
- Investigation reports.

### Suggested structure

```text
redis-source-explorer/
│
├── src/
│   ├── explorer/
│   │   ├── repository.py
│   │   ├── version.py
│   │   ├── search.py
│   │   ├── indexer.py
│   │   ├── components.py
│   │   └── reports.py
│
├── investigations/
├── tests/
└── README.md
```

---

## PROJECT 02 — MINI RESP PARSER

### Objective

Implement RESP parsing and encoding.

### Features

- RESP2 simple strings.
- Errors.
- Integers.
- Bulk strings.
- Null bulk strings.
- Arrays.
- Nested arrays.
- Partial input.
- Malformed input.
- Binary safety.
- Parser limits.

### Advanced extension

Add RESP3 support.

---

## PROJECT 03 — REDIS COMMAND TRACER

### Objective

Build a command execution investigation tool.

### Features

- Command metadata catalogue.
- Command argument inspection.
- Logical execution tracing.
- Source references.
- Error classification.
- Trace reports.

### Example

```text
COMMAND: SET

Arguments:
3

Logical stages:
1. Receive
2. Parse
3. Lookup
4. Validate
5. Execute
6. Respond

Status:
Completed
```

Clearly distinguish logical tracing from direct runtime observation.

---

## PROJECT 04 — EVENT LOOP LAB

### Objective

Demonstrate different network-server architectures.

### Features

- Blocking TCP server.
- Non-blocking TCP server.
- Selector-based server.
- Multi-client support.
- Connection lifecycle management.
- Performance measurement.
- Error handling.

### Advanced extension

Implement a selector-based server with:

- Partial reads.
- Partial writes.
- Output buffering.
- Connection timeouts.
- Graceful shutdown.

---

## PROJECT 05 — REDIS PROTOCOL CLIENT

### Objective

Build a minimal client that communicates with Redis using RESP.

### Features

- TCP connection.
- RESP encoding.
- RESP decoding.
- PING.
- GET.
- SET.
- DEL.
- Error handling.
- Connection closure.

### Advanced extension

Add:

- Authentication.
- Database selection.
- Timeouts.
- Connection pooling.
- RESP3 negotiation.

Do not confuse this educational client with a complete production Redis client.

---

## PROJECT 06 — INTERNAL DATA STRUCTURE LAB

### Objective

Understand Redis data structure implementations.

### Features

- Hash table experiment.
- Dynamic string experiment.
- Linked structure experiment.
- Skip-list experiment.
- Encoding investigation.
- Memory measurement.
- Complexity analysis.

### Advanced extension

Compare your educational implementations with the corresponding Redis source.

---

## PROJECT 07 — REDIS DEBUGGING TOOLKIT

### Objective

Build a collection of diagnostics and investigation utilities.

### Features

- Redis connection check.
- Version information.
- Server INFO report.
- Client report.
- Memory report.
- Slow-log inspection.
- Latency inspection.
- Error collection.
- Diagnostic export.

---

## PROJECT 08 — ATOMIC WALLET ENGINE

### Objective

Build a wallet service that demonstrates atomic operations and concurrency.

### Features

- Create accounts.
- Read balances.
- Deposit.
- Withdraw.
- Transfer.
- Validate insufficient balance.
- Prevent invalid transfers.
- Concurrent transaction tests.
- Idempotency experiments.

### Example

```text
ACCOUNT A: ₹1,000
ACCOUNT B: ₹500

TRANSFER: ₹200

EXPECTED:

ACCOUNT A: ₹800
ACCOUNT B: ₹700
```

### Failure scenarios

- Missing account.
- Insufficient balance.
- Invalid amount.
- Concurrent transfer.
- Client timeout.
- Duplicate retry.
- Script error.

---

# 🧪 12. PRACTICAL LABS — REQUIRED EXPERIMENTS

These labs are mandatory.

Do not simply read them.

Execute them and record the output.

| Lab | Experiment | Main Learning |
|---|---|---|
| LAB-01 | Inspect Redis process | Process architecture |
| LAB-02 | Inspect Redis server INFO | Server components |
| LAB-03 | Build TCP server | Client-server communication |
| LAB-04 | Build blocking server | Blocking I/O |
| LAB-05 | Build non-blocking server | Non-blocking I/O |
| LAB-06 | Build selector server | Event-driven architecture |
| LAB-07 | Inspect socket connections | Network behaviour |
| LAB-08 | Trace GET and SET | Command lifecycle |
| LAB-09 | Inspect command errors | Validation |
| LAB-10 | Capture RESP messages | Protocol engineering |
| LAB-11 | Build RESP parser | Serialization |
| LAB-12 | Inspect keyspace | Data organisation |
| LAB-13 | Investigate object encodings | Internal representation |
| LAB-14 | Test concurrent operations | Atomicity |
| LAB-15 | Debug a Redis execution path | Source engineering |

---

# 🧰 13. DEVELOPMENT ENVIRONMENT

This module involves Python, C, networking, Redis source and debugging tools.

A recommended environment:

| Tool | Purpose |
|---|---|
| Python 3 | Educational tools and experiments |
| C compiler | Redis source compilation |
| Git | Source version management |
| Redis Server | Runtime experiments |
| Redis CLI | Command inspection |
| GDB or LLDB | Debugging |
| Docker | Isolated environments |
| pytest | Python tests |
| Wireshark | Network inspection |
| Linux tools | Process and system investigation |

### Suggested environment

Linux is particularly useful for source investigation and debugging.

Windows users can use WSL2 or a suitable Linux development environment.

### Verify installations

```bash
python --version
```

```bash
git --version
```

```bash
redis-server --version
```

```bash
redis-cli --version
```

```bash
gcc --version
```

```bash
gdb --version
```

Some tools may not be installed by default.

---

# 🧪 14. TESTING STRATEGY

A project that works once is not necessarily reliable.

We need tests.

### 14.1 Unit testing

Test individual functions.

Example:

```python
def add(a, b):
    return a + b


def test_add():
    assert add(2, 3) == 5
```

### 14.2 Parser testing

Test:

- Simple strings.
- Integers.
- Bulk strings.
- Arrays.
- Nested arrays.
- Null values.
- Invalid framing.
- Incomplete messages.

### 14.3 Integration testing

Test actual communication with a running Redis instance.

### 14.4 Concurrency testing

Run multiple clients simultaneously.

### 14.5 Failure testing

Test:

- Connection refusal.
- Connection closure.
- Timeout.
- Malformed data.
- Redis restart.
- Partial network input.

### 14.6 Regression testing

After changing code, run existing tests again.

### 14.7 Performance testing

Measure:

- Throughput.
- Latency.
- CPU.
- Memory.
- Error rate.

### 14.8 Source validation

When documenting Redis internals, verify conclusions against:

1. Selected Redis source version.
2. Official documentation.
3. Reproducible experiments.

---

# 📊 15. IMPLEMENTATION REQUIREMENTS — 3,000+ LOC

This is a mandatory requirement.

The goal is to build actual engineering tools rather than create a README full of theory.

## Suggested LOC allocation

| Component | Target LOC |
|---|---:|
| Redis source explorer | 350 |
| RESP parser and encoder | 450 |
| Redis protocol client | 400 |
| Command tracer | 400 |
| Event-loop laboratory | 350 |
| Internal data structure experiments | 350 |
| Atomicity experiments | 250 |
| Debugging and diagnostic utilities | 200 |
| Tests and integration utilities | 400 |
| **Total** | **3,150+** |

These are planned implementation allocations.

### What counts?

✅ Meaningful application code.

✅ Protocol parser and encoder.

✅ TCP networking implementation.

✅ Data structure implementation.

✅ Debugging utilities.

✅ Unit tests.

✅ Integration tests.

✅ Concurrency tests.

✅ Useful automation scripts.

### What does not count?

❌ Blank lines.

❌ Artificial padding.

❌ Repeated boilerplate.

❌ Duplicate implementations.

❌ Comments pretending to be code.

❌ Generated dependencies.

### LOC verification

Use a source-code counting tool such as `cloc`:

```bash
cloc .
```

Or use another language-aware LOC tool.

Maintain separate reports for:

- Production implementation.
- Tests.
- Scripts.
- Documentation.

Do not combine documentation and source LOC into one misleading implementation number.

---

# 📁 16. REPOSITORY STRUCTURE

Recommended final structure:

```text
redis-level-03-module-01/
│
├── README.md
│
├── docs/
│   ├── architecture/
│   ├── source-investigation/
│   ├── command-lifecycle/
│   ├── protocol/
│   ├── data-structures/
│   ├── debugging/
│   └── experiments/
│
├── projects/
│   │
│   ├── redis-source-explorer/
│   │
│   ├── mini-resp-parser/
│   │
│   ├── redis-command-tracer/
│   │
│   ├── event-loop-lab/
│   │
│   ├── redis-protocol-client/
│   │
│   ├── internal-data-structure-lab/
│   │
│   ├── redis-debugging-toolkit/
│   │
│   └── atomic-wallet-engine/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── concurrency/
│   ├── protocol/
│   └── failure/
│
├── scripts/
│   ├── setup/
│   ├── benchmark/
│   └── diagnostics/
│
├── benchmarks/
│
├── reports/
│
└── .github/
    └── workflows/
```

---

# 🧠 17. INTERVIEW & CONCEPTUAL QUESTIONS

These questions are designed to check actual understanding.

## Beginner level

1. What is Redis?
2. What is a Redis server?
3. What is a client?
4. What is a process?
5. What is a thread?
6. What is a socket?
7. What is a protocol?
8. What is RESP?
9. What is a keyspace?
10. What is an event loop?

## Intermediate level

11. Why is Redis described as single-threaded?
12. Does Redis use additional threads?
13. What is non-blocking I/O?
14. What is I/O multiplexing?
15. What is a file descriptor?
16. What happens when a client sends a Redis command?
17. How does command lookup work conceptually?
18. Why does RESP use length-prefixed bulk strings?
19. What is the difference between RESP2 and RESP3?
20. Why are input buffers necessary?

## Advanced level

21. What is head-of-line blocking?
22. How can a slow client affect Redis?
23. How does the event loop manage socket readiness?
24. What are the responsibilities of Redis command metadata?
25. Why does Redis use different internal data representations?
26. What is SDS?
27. What is Quicklist?
28. How does a skip list work?
29. How does Redis handle command atomicity?
30. Why does Redis not provide automatic rollback for every transaction error?

## Engineering scenario questions

31. A Redis command is unexpectedly slow. How would you investigate?
32. A client receives a timeout. Does that prove the command failed?
33. A RESP parser receives incomplete data. What should happen?
34. A slow client is not consuming responses. What could happen?
35. Two users try to purchase the last product. How would you protect the operation?
36. How would you investigate a Redis command at source-code level?
37. How would you compare Redis internal encodings?
38. How would you reproduce an intermittent network issue?

---

# 📝 18. MODULE ASSESSMENT

The module is divided into four evaluation categories.

| Category | Weight |
|---|---:|
| Conceptual understanding | 20% |
| Practical implementation | 30% |
| Testing and debugging | 25% |
| Documentation and engineering reasoning | 25% |
| **Total** | **100%** |

### Minimum completion requirements

- Complete all eight topics.
- Complete all mandatory labs.
- Build all eight projects.
- Write meaningful automated tests.
- Document source-code investigations.
- Verify the 3,000+ meaningful LOC target.
- Explain the internal architecture without relying on memorised definitions.

Suggested passing score: 80%.

---

# 📚 19. OFFICIAL RESOURCES

Use these resources as your primary technical references.

### Redis

- Redis documentation: https://redis.io/docs/latest/
- Redis commands: https://redis.io/docs/latest/commands/
- Redis protocol specification: https://redis.io/docs/latest/develop/reference/protocol-spec/
- Redis source code: https://github.com/redis/redis
- Redis internals and architecture documentation: https://redis.io/docs/latest/operate/oss_and_stack/

### Networking

- Python socket documentation: https://docs.python.org/3/library/socket.html
- Python selectors documentation: https://docs.python.org/3/library/selectors.html
- Linux socket documentation: https://man7.org/linux/man-pages/man7/socket.7.html
- Linux epoll documentation: https://man7.org/linux/man-pages/man7/epoll.7.html

### Debugging

- GDB documentation: https://www.sourceware.org/gdb/documentation/
- Valgrind documentation: https://valgrind.org/docs/manual/
- Git documentation: https://git-scm.com/doc

### Testing

- pytest documentation: https://docs.pytest.org/
- Docker documentation: https://docs.docker.com/

---

# 🏁 20. FINAL MODULE COMPLETION CHECKLIST

## Topic 01 — Server Architecture

- [ ] Client-server model understood.
- [ ] Redis server responsibilities understood.
- [ ] Process and thread concepts understood.
- [ ] Redis execution model understood.
- [ ] Main-thread responsibilities investigated.
- [ ] Background operations investigated.
- [ ] Server startup lifecycle documented.
- [ ] INFO commands investigated.

## Topic 02 — Event Loop

- [ ] I/O fundamentals understood.
- [ ] Blocking I/O implemented.
- [ ] Non-blocking I/O implemented.
- [ ] Event-driven architecture understood.
- [ ] Event loop implemented.
- [ ] TCP sockets understood.
- [ ] File descriptors understood.
- [ ] I/O multiplexing understood.
- [ ] select, poll and epoll compared.
- [ ] Redis event-loop source investigated.
- [ ] Head-of-line blocking understood.

## Topic 03 — Command Execution

- [ ] Command lifecycle understood.
- [ ] Input buffering understood.
- [ ] Protocol parsing understood.
- [ ] Command lookup understood.
- [ ] Command metadata understood.
- [ ] Argument validation understood.
- [ ] Command execution investigated.
- [ ] Key lookup understood.
- [ ] Response encoding understood.
- [ ] Output buffering understood.
- [ ] Backpressure understood.
- [ ] Command tracer implemented.

## Topic 04 — RESP

- [ ] RESP fundamentals understood.
- [ ] RESP2 understood.
- [ ] RESP3 understood.
- [ ] Simple strings implemented.
- [ ] Errors implemented.
- [ ] Integers implemented.
- [ ] Bulk strings implemented.
- [ ] Arrays implemented.
- [ ] Nested arrays implemented.
- [ ] Binary safety tested.
- [ ] Partial input handled.
- [ ] Malformed input handled.
- [ ] RESP encoder implemented.

## Topic 05 — Keyspace

- [ ] Keyspace understood.
- [ ] Dictionary concepts understood.
- [ ] Hash table implemented.
- [ ] Collision handling understood.
- [ ] Resizing understood.
- [ ] Logical databases understood.
- [ ] Key lookup investigated.
- [ ] Expiration metadata understood.
- [ ] Key naming conventions designed.

## Topic 06 — Internal Data Structures

- [ ] Redis object representation understood.
- [ ] SDS investigated.
- [ ] Hash internals investigated.
- [ ] Quicklist investigated.
- [ ] Set representations investigated.
- [ ] Skip list implemented or investigated.
- [ ] Sorted-set internals investigated.
- [ ] Stream internals investigated.
- [ ] Encoding comparisons documented.

## Topic 07 — Atomicity

- [ ] Atomic commands understood.
- [ ] Race conditions understood.
- [ ] MULTI/EXEC implemented in experiments.
- [ ] WATCH investigated.
- [ ] Optimistic concurrency understood.
- [ ] Lua scripting investigated.
- [ ] Redis Functions investigated.
- [ ] Idempotency understood.
- [ ] Concurrent wallet operations tested.

## Topic 08 — Source Engineering

- [ ] Redis source cloned.
- [ ] Redis version recorded.
- [ ] Source architecture investigated.
- [ ] Command execution path traced.
- [ ] Event-loop source investigated.
- [ ] Debugger configured.
- [ ] Breakpoints tested.
- [ ] Call stack investigated.
- [ ] Memory debugging tools explored.
- [ ] Source investigation reports written.

## Final engineering requirements

- [ ] All eight projects implemented.
- [ ] All mandatory labs completed.
- [ ] Unit tests passed.
- [ ] Integration tests passed.
- [ ] Failure tests passed.
- [ ] Documentation completed.
- [ ] LOC verified.
- [ ] Final assessment completed.

---

# ❤️ 21. THE FINAL MISSION

Bhai, ek important baat yaad rakhna.

Redis ke commands seekhna relatively easy hai.

Lekin Redis internally kaise work karta hai, ye samajhna actual engineering hai.

Aaj tumne dekha:

```text
CLIENT
  │
  ▼
NETWORK
  │
  ▼
EVENT LOOP
  │
  ▼
PROTOCOL
  │
  ▼
COMMAND EXECUTION
  │
  ▼
KEYSPACE
  │
  ▼
INTERNAL DATA STRUCTURES
  │
  ▼
RESPONSE
```

Ye sirf ek diagram nahi hai.

Ye ek real database server ki internal journey ka conceptual map hai.

Aur ab tumhara kaam hai is map ko source code, experiments aur implementation ke through verify karna.

### Remember these three engineering rules:

**Rule 01 — Never memorise what you can investigate.** 🔍

Source code dekho, functions trace karo aur actual behaviour verify karo.

**Rule 02 — Never trust a performance claim without measurement.** 📊

Benchmark karo, latency measure karo aur environment document karo.

**Rule 03 — Never call an implementation complete without testing it.** 🧪

Code likho, failure simulate karo aur tests run karo.

---

## 🚀 NEXT DESTINATION

```text
REDIS LEVEL 03 — ENGINEER
          │
          ▼
       MODULE 01
  INTERNAL ARCHITECTURE
          │
          ▼
    SOURCE INVESTIGATION
          │
          ▼
    PRACTICAL IMPLEMENTATION
          │
          ▼
    3,000+ MEANINGFUL LOC
          │
          ▼
       MODULE 01 DONE
          │
          ▼
       MODULE 02
 MEMORY, PERSISTENCE &
 PERFORMANCE ENGINEERING
```

**Module 01 ka final objective: Redis ko black box ki tarah use karna band karo. Uske internal mechanisms ko samajhna aur investigate karna seekho.** 🔥

Let's engineer, not just execute commands. 😎🚀
