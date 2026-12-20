# PostgreSQL L1 — Module 12: Transaction Schedules, Serializability, Precedence Graphs and Recoverability 🧠

> **Tier:** A — Deep Engineering  
> **Mastery level:** L1 — Understand  
> **Technology:** PostgreSQL and Database Systems  
> **Previous module:** Module 11 — Concurrency Control, MVCC, Transaction Isolation and Locking Fundamentals  
> **Next module:** Module 13 — PostgreSQL Transaction Isolation, Anomaly Analysis and Concurrency-Control Engineering

---

# 🎯 1. Learning Mission — Can We Prove That Concurrent Transactions Are Correct?

Imagine a bank has two transactions operating on the same account. 🏦

- Transaction T1 deposits ₹2,000.
- Transaction T2 withdraws ₹1,000.

The initial balance is ₹10,000.

The expected final balance is:

\[
10000 + 2000 - 1000 = 11000
\]

But imagine the database executes their individual operations in an unusual order.

Could the final balance become incorrect? 🤔

Could one transaction overwrite another transaction's changes?

Could a transaction read a value that another transaction later rolls back?

Could a particular execution order be mathematically equivalent to executing transactions one after another?

These are the questions addressed by **transaction scheduling and serializability theory**.

## 1.1 Your Learning Targets

By the end of this module, you should be able to:

1. Explain what a transaction schedule is.
2. Differentiate serial and non-serial schedules.
3. Understand read and write operations.
4. Identify conflicting operations.
5. Determine conflict equivalence.
6. Test conflict serializability.
7. Construct a precedence graph.
8. Detect cycles in a precedence graph.
9. Understand view serializability.
10. Differentiate conflict and view serializability.
11. Understand recoverable schedules.
12. Differentiate recoverable, cascadeless and strict schedules.
13. Solve AKTU and GATE-style schedule questions.
14. Understand how scheduling theory connects to PostgreSQL concurrency control.

Our objective is to develop the ability to inspect a transaction schedule and mathematically determine its correctness properties. 🎯

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Let's quickly connect what we have already learned. 🔗

| Previous module | What we learned | Connection to this module |
|---|---|---|
| Module 05 | SQL execution pipeline | SQL statements are executed by the database |
| Module 07 | Indexes and heap storage | Transactions read and modify stored records |
| Module 09 | Constraints and integrity | Transactions must preserve database rules |
| Module 10 | ACID and transaction management | Transactions provide logical units of work |
| Module 11 | MVCC and locking | PostgreSQL coordinates concurrent transactions |
| Module 12 | Schedules and serializability | We mathematically analyse transaction execution order |

Remember:

**Module 11 explained how PostgreSQL coordinates concurrent work.**

**Module 12 explains how we mathematically reason about the correctness of that work.**

This distinction is important. ❤️

---

# 🧩 3. What Is a Transaction Schedule?

Let's begin with a simple definition.

A **transaction schedule** is an ordering of operations from multiple transactions that preserves the original order of operations within each individual transaction.

In simple words:

Imagine three students performing different tasks.

Each student has their own fixed task order.

The teacher may allow them to perform their tasks in an interleaved order, but one student's internal task order must remain unchanged.

That combined execution order is similar to a transaction schedule.

## 3.1 Understand With a Simple Example

Suppose we have two transactions.

### Transaction T1

```text
T1:
1. Read account A
2. Update account A
3. Commit
```

### Transaction T2

```text
T2:
1. Read account B
2. Update account B
3. Commit
```

A schedule combines their operations.

```text
SCHEDULE S1

T1: READ A
T2: READ B
T1: UPDATE A
T2: UPDATE B
T1: COMMIT
T2: COMMIT
```

Notice that the operations are interleaved.

However, the original order inside T1 is preserved.

The original order inside T2 is also preserved.

Therefore, this is a valid interleaved schedule.

## 3.2 Why Do We Need Schedules?

Schedules help us analyse:

- Transaction execution order.
- Concurrent access.
- Conflicting operations.
- Data consistency.
- Serializability.
- Recoverability.
- Possible transaction anomalies.

Without schedules, it becomes difficult to reason mathematically about complex concurrent execution.

---

# 🔤 4. Transaction Notation — Learn the Language First

Before solving schedules, you must understand their notation.

Database textbooks commonly use the following symbols.

| Notation | Meaning |
|---|---|
| `r1(A)` | Transaction T1 reads data item A |
| `w1(A)` | Transaction T1 writes data item A |
| `c1` | Transaction T1 commits |
| `a1` | Transaction T1 aborts |
| `r2(B)` | Transaction T2 reads data item B |
| `w2(B)` | Transaction T2 writes data item B |

Here:

- `r` means read.
- `w` means write.
- The number identifies the transaction.
- The letter identifies the data item.

## 4.1 Example

Consider:

```text
r1(A)
w1(A)
r2(A)
w2(A)
c1
c2
```

Translate it:

| Step | Operation | Meaning |
|---|---|---|
| 1 | `r1(A)` | T1 reads A |
| 2 | `w1(A)` | T1 writes A |
| 3 | `r2(A)` | T2 reads A |
| 4 | `w2(A)` | T2 writes A |
| 5 | `c1` | T1 commits |
| 6 | `c2` | T2 commits |

The important point is that the schedule describes the ordering of operations.

It does not automatically tell us the actual numerical values being stored.

## 4.2 Visual Memory Trick

```text
r1(A)
 | |
 | +---- Data item A
 |
 +------ Read operation by T1
```

Similarly:

```text
w2(B)
 | |
 | +---- Data item B
 |
 +------ Write operation by T2
```

Once you understand this notation, schedule questions become much easier. 😎

---

# 🚦 5. Serial Schedules

A serial schedule executes one transaction completely before starting another transaction.

There is no interleaving of operations from different transactions.

## 5.1 Example

Suppose:

```text
T1:
r1(A)
w1(A)
c1
```

```text
T2:
r2(B)
w2(B)
c2
```

A serial schedule could be:

```text
S1:

r1(A)
w1(A)
c1
r2(B)
w2(B)
c2
```

Here T1 finishes before T2 begins.

Another possible serial schedule is:

```text
S2:

r2(B)
w2(B)
c2
r1(A)
w1(A)
c1
```

Here T2 finishes before T1 begins.

## 5.2 Number of Possible Serial Orders

Suppose there are \(n\) independent transactions.

The number of possible serial transaction orders is:

\[
n!
\]

For two transactions:

\[
2! = 2
\]

For three transactions:

\[
3! = 6
\]

For four transactions:

\[
4! = 24
\]

This factorial growth makes it increasingly difficult to manually compare all serial execution orders.

Fortunately, conflict serializability gives us a useful graph-based method.

---

# 🔀 6. Non-Serial Schedules

A non-serial schedule interleaves operations from multiple transactions.

Example:

```text
SCHEDULE S3

r1(A)
r2(B)
w1(A)
w2(B)
c1
c2
```

Here the operations of T1 and T2 are mixed.

A non-serial schedule is not automatically incorrect.

That is extremely important.

A database should support concurrent execution.

The real question is:

**Does the interleaved schedule preserve an acceptable correctness property?**

This is where serializability comes in.

---

# 🧠 7. What Is Serializability?

Serializability is a correctness criterion for concurrent transaction schedules.

A schedule is serializable if its effect is equivalent to an appropriate serial execution of the same transactions.

Imagine two ways of completing the same work.

### Method A — Serial Execution

```text
T1 completes
      |
      v
T2 completes
```

### Method B — Concurrent Execution

```text
T1:  A1 ---- A2 -------- A3
T2:       B1 ---- B2
```

If the concurrent execution is equivalent to a valid serial execution according to the relevant serializability definition, it is serializable.

The purpose is to gain concurrency without sacrificing the required correctness.

## 7.1 Two Important Types

There are two major forms of serializability studied in DBMS theory:

1. Conflict serializability.
2. View serializability.

They are related, but they are not identical.

We will understand both carefully.

---

# ⚔️ 8. Conflicting Operations — The Most Important Foundation

Before constructing precedence graphs, you must understand conflicts.

Two operations conflict if all three conditions are satisfied:

1. They belong to different transactions.
2. They operate on the same data item.
3. At least one of them is a write operation.

This is the central rule.

## 8.1 The Three Conflict Combinations

| Operation 1 | Operation 2 | Conflict? | Reason |
|---|---|---|---|
| Read A | Read A | No | Both only read |
| Read A | Write A | Yes | One writes |
| Write A | Read A | Yes | One writes |
| Write A | Write A | Yes | Both write |

Let's understand each one.

## 8.2 Read-Read: No Conflict

```text
r1(A)
r2(A)
```

Both transactions read A.

Neither modifies it.

Their relative order does not change the database value.

Therefore, these operations do not conflict.

## 8.3 Read-Write: Conflict

```text
r1(A)
w2(A)
```

T1 reads A.

T2 writes A.

Changing their order may change the value observed by T1.

Therefore, they conflict.

## 8.4 Write-Read: Conflict

```text
w1(A)
r2(A)
```

T1 writes A.

T2 reads A.

If their order is reversed, T2 may read a different value.

Therefore, they conflict.

## 8.5 Write-Write: Conflict

```text
w1(A)
w2(A)
```

Both transactions modify the same item.

Their order can determine the final stored value.

Therefore, they conflict.

## 8.6 The Golden Rule

Remember this forever:

**Different transactions + same data item + at least one write = conflict.**

If the data items are different, there is no conflict under this basic conflict-operation model.

If both operations are reads, there is no conflict.

---

# 🔄 9. Conflict Equivalence

Now we can understand conflict equivalence.

Two schedules are conflict equivalent if:

1. They contain the same operations from the same transactions.
2. The relative order of every pair of conflicting operations is identical in both schedules.

Let's understand with an example.

## 9.1 Schedule A

```text
S1:

r1(A)
r2(B)
w1(A)
w2(B)
c1
c2
```

## 9.2 Schedule B

```text
S2:

r2(B)
r1(A)
w2(B)
w1(A)
c2
c1
```

T1 works on A.

T2 works on B.

There are no cross-transaction conflicts because they operate on different data items.

Therefore, changing their relative order does not affect conflict ordering.

These schedules are conflict equivalent.

## 9.3 Why Does Conflict Equivalence Matter?

It gives us a way to determine whether an interleaved schedule can be transformed into a serial schedule by swapping adjacent non-conflicting operations.

If such transformations are possible, the schedule is conflict serializable.

---

# 🧬 10. Conflict Serializability

A schedule is conflict serializable if it is conflict equivalent to some serial schedule.

In simple words:

If we can rearrange non-conflicting operations and convert the schedule into a serial order without changing the relative order of conflicting operations, the schedule is conflict serializable.

This is one of the most important DBMS examination concepts.

## 10.1 Visualise the Transformation

```text
INITIAL NON-SERIAL SCHEDULE
             |
             v
     IDENTIFY CONFLICTS
             |
             v
  PRESERVE CONFLICTING ORDER
             |
             v
 SWAP NON-CONFLICTING OPERATIONS
             |
             v
       SERIAL SCHEDULE
             |
             v
  CONFLICT SERIALIZABLE
```

We do not normally perform all these swaps manually.

Instead, we use a precedence graph.

---

# 🕸️ 11. Precedence Graph — Our Main Problem-Solving Tool

A precedence graph is a directed graph used to test conflict serializability.

It is also called a serialization graph in this context.

It contains:

- Nodes representing transactions.
- Directed edges representing ordering dependencies between transactions.

## 11.1 What Is a Node?

Each transaction is represented by one node.

For example:

```text
T1       T2       T3
```

These are three graph nodes.

## 11.2 What Is an Edge?

Suppose T1 performs an operation before a conflicting operation from T2.

Then we draw:

\[
T1 \rightarrow T2
\]

This means T1 must appear before T2 in any serial order equivalent to that conflict ordering.

**Important:** The edge represents a dependency caused by operation order, not necessarily a physical waiting relationship or a lock.

## 11.3 The Three-Step Edge Rule

For every pair of conflicting operations:

1. Identify the two transactions.
2. Check which operation occurs first in the schedule.
3. Draw an edge from the earlier operation's transaction to the later operation's transaction.

For example:

```text
w1(A)
r2(A)
```

Both operations conflict.

T1 occurs first.

Therefore:

\[
T1 \rightarrow T2
\]

## 11.4 Important Graph Rule

If several conflicts produce the same direction between two transactions, only one directed edge is needed.

For example:

\[
T1 \rightarrow T2
\]

may be discovered from three different conflicting operation pairs.

You still draw only one directed edge in the ordinary precedence graph.

---

# 🧪 12. Solved Example 1 — Basic Precedence Graph

Consider:

```text
SCHEDULE S1:

r1(A)
w1(A)
r2(A)
w2(A)
c1
c2
```

We must determine whether the schedule is conflict serializable.

## Step 1 — Identify Transactions

We have:

- T1.
- T2.

Therefore, create two graph nodes.

```text
T1        T2
```

## Step 2 — Identify Conflicts

Examine operations on A.

| Operation pair | Conflict? | Direction |
|---|---|---|
| `r1(A)` before `r2(A)` | No | None |
| `r1(A)` before `w2(A)` | Yes | T1 → T2 |
| `w1(A)` before `r2(A)` | Yes | T1 → T2 |
| `w1(A)` before `w2(A)` | Yes | T1 → T2 |

All conflicts produce the same direction.

Therefore:

\[
T1 \rightarrow T2
\]

## Step 3 — Draw the Graph

```text
       T1  ─────────>  T2
```

## Step 4 — Check for a Cycle

There is no cycle.

The graph is acyclic.

## Step 5 — Determine Serializability

A schedule is conflict serializable if and only if its precedence graph is acyclic.

Therefore:

**S1 is conflict serializable.**

Its equivalent serial order is:

\[
T1 \rightarrow T2
\]

### Final Answer

```text
Conflict serializable: YES
Cycle present: NO
Equivalent serial order: T1, T2
```

---

# 🧪 13. Solved Example 2 — Detecting a Cycle

Now consider:

```text
SCHEDULE S2:

r1(A)
w1(A)
r2(A)
w2(B)
r1(B)
c1
c2
```

We have two transactions.

Let's inspect the conflicts.

## Step 1 — Identify Operations on A

```text
r1(A)
w1(A)
r2(A)
```

The conflicting pair:

```text
w1(A) before r2(A)
```

Therefore:

\[
T1 \rightarrow T2
\]

## Step 2 — Identify Operations on B

```text
w2(B)
r1(B)
```

These operations conflict.

T2 writes B before T1 reads B.

Therefore:

\[
T2 \rightarrow T1
\]

## Step 3 — Construct the Graph

We have:

\[
T1 \rightarrow T2
\]

And:

\[
T2 \rightarrow T1
\]

Visualise:

```text
        +----------------+
        |                |
        v                |
       T1  -----------> T2
        ^                |
        |                |
        +----------------+
```

A directed cycle exists.

## Step 4 — Determine Serializability

The graph is cyclic.

Therefore:

**S2 is not conflict serializable.**

### Final Answer

```text
Conflict serializable: NO
Cycle present: YES
Equivalent conflict-serial serial order: None
```

### Memory Trick

- No cycle = conflict serializable.
- Cycle = not conflict serializable.

This is the central rule of precedence graphs. ❤️

---

# 🧪 14. Solved Example 3 — Three Transactions

Now let's increase the difficulty.

Consider:

```text
SCHEDULE S3:

r1(A)
w1(A)
r2(A)
w2(B)
r3(B)
w3(C)
r1(C)
```

We have three transactions:

- T1.
- T2.
- T3.

## Step 1 — Analyse A

```text
w1(A)
r2(A)
```

Conflict:

\[
T1 \rightarrow T2
\]

## Step 2 — Analyse B

```text
w2(B)
r3(B)
```

Conflict:

\[
T2 \rightarrow T3
\]

## Step 3 — Analyse C

```text
w3(C)
r1(C)
```

Conflict:

\[
T3 \rightarrow T1
\]

## Step 4 — Construct the Graph

```text
       T1 ───────> T2
        ^            |
        |            |
        |            v
        +---------- T3
```

The cycle is:

\[
T1 \rightarrow T2 \rightarrow T3 \rightarrow T1
\]

Therefore, the schedule is not conflict serializable.

### Final Answer

```text
Edges:
T1 -> T2
T2 -> T3
T3 -> T1

Cycle: YES

Conflict serializable: NO
```

---

# 🔍 15. A Faster Method — Conflict Analysis Table

During examinations, you may not have enough time to repeatedly inspect every pair.

Use this systematic table.

| Data item | Conflicting order | Edge |
|---|---|---|
| A | T1 writes before T2 reads | T1 → T2 |
| B | T2 writes before T3 reads | T2 → T3 |
| C | T3 writes before T1 reads | T3 → T1 |

Then draw the graph.

This method reduces mistakes.

**Never draw edges just because two transactions appear next to each other.**

An edge must be justified by an actual conflicting operation pair on the same data item.

---

# 🧠 16. Topological Ordering — Finding the Equivalent Serial Order

Suppose a precedence graph is acyclic.

Can we find the equivalent serial transaction order?

Yes.

We can use topological sorting.

A topological ordering is a linear ordering of graph vertices in which every directed edge goes from an earlier vertex to a later vertex.

## 16.1 Example

Suppose the graph contains:

\[
T1 \rightarrow T2
\]

\[
T1 \rightarrow T3
\]

\[
T2 \rightarrow T4
\]

\[
T3 \rightarrow T4
\]

Visualise:

```text
             T1
            /  \
           v    v
          T2    T3
           \    /
            v  v
             T4
```

Possible serial orders include:

\[
T1,T2,T3,T4
\]

And:

\[
T1,T3,T2,T4
\]

Both satisfy the graph's dependencies.

There may be multiple valid topological orders.

## 16.2 Important Distinction

A cyclic precedence graph has no topological ordering.

An acyclic precedence graph has at least one topological ordering.

That is why topological sorting is useful when determining equivalent serial orders.

---

# 👁️ 17. View Serializability

Conflict serializability is not the only form of serializability.

We also have **view serializability**.

It is based on preserving the read-from relationships and final writes of transactions.

Let's understand the three conditions.

Two schedules are view equivalent if:

1. If a transaction reads the initial value of a data item in one schedule, it must read the initial value in the other schedule too.
2. If a transaction reads a value written by another transaction in one schedule, it must read the value written by the same transaction in the other schedule.
3. The transaction performing the final write of each data item must be the same in both schedules.

These rules preserve important data-flow relationships.

## 17.1 What Is an Initial Read?

Suppose A initially contains 100.

```text
r1(A)
```

If T1 reads the original value before any transaction writes A, this is an initial read.

The equivalent schedule must preserve that relationship.

## 17.2 What Is a Read-From Relationship?

Consider:

```text
w1(A)
r2(A)
```

T2 reads the value written by T1.

We say:

**T2 reads A from T1.**

A view-equivalent schedule must preserve this read-from relationship.

## 17.3 What Is the Final Write?

Consider:

```text
w1(A)
w2(A)
```

T2 performs the final write on A.

A view-equivalent schedule must preserve T2 as the final writer of A.

---

# ⚔️ 18. Conflict Serializability vs View Serializability

These two concepts are related.

Every conflict-serializable schedule is also view-serializable.

However, not every view-serializable schedule is conflict-serializable.

This is a very important DBMS theory result.

## 18.1 Why Can They Differ?

The difference becomes especially important when a transaction performs a **blind write**.

A blind write is a write operation performed without the transaction first reading that data item.

Example:

```text
w1(A)
```

T1 writes A without reading it first.

Blind writes can create schedules that are view-serializable but not conflict-serializable.

## 18.2 Solved Example

Consider:

```text
SCHEDULE S4:

w1(A)
w2(A)
w1(A)
```

There are two transactions:

- T1.
- T2.

Both perform writes on A.

### Step 1 — Conflict Analysis

First pair:

```text
w1(A)
w2(A)
```

Conflict direction:

\[
T1 \rightarrow T2
\]

Second relevant pair:

```text
w2(A)
w1(A)
```

Conflict direction:

\[
T2 \rightarrow T1
\]

### Step 2 — Construct the Graph

```text
       T1 <--------> T2
```

There is a cycle.

Therefore:

**S4 is not conflict serializable.**

### Step 3 — Check View Serializability

Now compare the schedule with the serial order:

```text
T2:
w2(A)

T1:
w1(A)
```

In both schedules:

- There are no reads, so there are no read-from relationships to preserve.
- T1 performs the final write on A.

Therefore, the schedules are view equivalent.

So S4 is view serializable.

### Final Result

| Property | Result |
|---|---|
| Conflict serializable | No |
| View serializable | Yes |

This is a classic example of the difference between the two concepts.

---

# 📊 19. Relationship Between Serializability Types

Remember this relationship:

```text
        CONFLICT SERIALIZABLE
                  |
                  v
          VIEW SERIALIZABLE
```

Every conflict-serializable schedule is view-serializable.

The reverse is not always true.

The set of conflict-serializable schedules is therefore a subset of the view-serializable schedules.

Formally:

\[
ConflictSerializable \subseteq ViewSerializable
\]

This is one of the most important theoretical relationships in DBMS.

---

# 🚨 20. Recoverability — What Happens When Transactions Fail?

Serializability asks whether concurrent execution is equivalent to an acceptable serial execution.

Recoverability asks a different question:

**Can the database safely recover when transactions commit or abort?**

Imagine:

- T1 writes A.
- T2 reads the value written by T1.
- T2 commits.
- T1 later aborts.

What happens?

T2 has already committed using a value that was never successfully committed by T1.

This is a serious problem.

Let's understand recoverability.

## 20.1 Recoverable Schedule

A schedule is recoverable if a transaction does not commit before the transaction from which it read has committed.

Suppose:

```text
w1(A)
r2(A)
c1
c2
```

T2 reads A from T1.

But T1 commits before T2 commits.

Therefore, the schedule is recoverable.

### Visualisation

```text
T1                         T2

WRITE A
    |
    v
                             READ A
    |
    v
COMMIT
    |
    v
                             COMMIT
```

T2 waits to commit until T1 commits.

This preserves recoverability.

---

# ⚠️ 21. Non-Recoverable Schedule

Consider:

```text
w1(A)
r2(A)
c2
a1
```

Let's understand.

1. T1 writes A.
2. T2 reads the value written by T1.
3. T2 commits.
4. T1 aborts.

Problem?

T2 committed based on a value from a transaction that eventually aborted.

T2 cannot simply pretend that its committed result is valid.

This schedule is non-recoverable.

### Visualisation

```text
T1                         T2

WRITE A
    |
    v
                             READ A
    |
    v
                             COMMIT
    |
    v
ABORT
```

T2 commits before T1.

That violates recoverability.

---

# 🧹 22. Cascading Rollback

Now imagine multiple transactions depend on an uncommitted value.

Consider:

```text
w1(A)
r2(A)
r3(A)
a1
```

T1 writes A.

T2 reads the value from T1.

T3 also reads the value from T1.

Then T1 aborts.

What happens?

Both T2 and T3 have consumed an invalid value.

They may also need to roll back.

This is called a **cascading rollback**.

## 22.1 Visualisation

```text
              T1
          WRITES A
              |
        +-----+-----+
        |           |
        v           v
       T2           T3
    READS A       READS A
        |           |
        +-----+-----+
              |
              v
          T1 ABORTS
              |
        +-----+-----+
        |           |
        v           v
       T2           T3
      ABORT        ABORT
```

The rollback spreads from one transaction to dependent transactions.

This is why databases try to prevent transactions from reading uncommitted values when stronger recoverability guarantees are required.

---

# 🛡️ 23. Cascadeless Schedules

A schedule is cascadeless if a transaction reads a data item only after the transaction that last wrote that item has committed.

In simpler language:

**Never allow a transaction to read an uncommitted value written by another transaction.**

Example:

```text
w1(A)
c1
r2(A)
c2
```

T1 writes A.

T1 commits.

Only then does T2 read A.

This is cascadeless.

## 23.1 Why Is It Useful?

Because if T1 commits before T2 reads its value, T2 does not need to roll back merely because T1 later aborts.

T1 has already committed.

This prevents cascading rollback caused by dirty reads.

---

# 🔐 24. Strict Schedules

A strict schedule is stronger than a cascadeless schedule.

A schedule is strict if, after a transaction writes a data item, no other transaction may read or write that same item until the writing transaction commits or aborts.

This means:

- No dirty reads.
- No conflicting writes based on an uncommitted write.

Example:

```text
w1(A)
c1
r2(A)
w2(A)
c2
```

This schedule is strict with respect to A.

T2 accesses A only after T1 commits.

## 24.1 Why Is Strictness Useful?

Strict schedules simplify recovery.

If a transaction aborts, other transactions have not already read or overwritten its uncommitted written values.

This reduces complicated cascading recovery situations.

Strict two-phase locking is one common way of ensuring strict schedules.

We will study locking protocols in a later module.

---

# 🧬 25. Recoverability Hierarchy

Now let's connect the three important schedule classes.

```text
             STRICT
                |
                v
           CASCADELESS
                |
                v
           RECOVERABLE
```

Formally:

\[
Strict \subseteq Cascadeless \subseteq Recoverable
\]

This means:

- Every strict schedule is cascadeless.
- Every cascadeless schedule is recoverable.
- Not every recoverable schedule is cascadeless.
- Not every cascadeless schedule is strict.

## 25.1 Comparison Table

| Schedule type | Reads uncommitted data? | Overwrites uncommitted writes? | Recoverable? |
|---|---|---|---|
| Recoverable | May | May | Yes, commit ordering is safe |
| Cascadeless | No | May | Yes |
| Strict | No | No | Yes |

The table describes the standard schedule classifications, not every possible implementation detail of a particular DBMS.

### Memory Trick

Think of three safety levels:

- Recoverable: Commit in a safe dependency order.
- Cascadeless: Do not read uncommitted values.
- Strict: Do not read or overwrite uncommitted written values.

---

# 🧪 26. Solved Example 4 — Classify a Schedule

Consider:

```text
SCHEDULE S5:

w1(A)
r2(A)
c1
c2
```

Let's classify it.

### Step 1 — Does T2 read an uncommitted value?

T2 reads A before T1 commits.

Yes.

### Step 2 — Is the schedule cascadeless?

No.

Cascadeless schedules do not permit reading uncommitted values.

### Step 3 — Is it strict?

No.

A strict schedule does not allow another transaction to read a value written by an uncommitted transaction.

### Step 4 — Is it recoverable?

T2 reads A from T1.

T1 commits before T2 commits.

Therefore, the schedule is recoverable.

### Final Answer

| Property | Result |
|---|---|
| Recoverable | Yes |
| Cascadeless | No |
| Strict | No |

---

# 🧪 27. Solved Example 5 — Strict Schedule

Consider:

```text
SCHEDULE S6:

w1(A)
c1
r2(A)
w2(A)
c2
```

### Step 1 — Check the First Write

T1 writes A.

### Step 2 — Check T1's Completion

T1 commits.

### Step 3 — Check T2's Access

T2 reads A only after T1 commits.

T2 writes A only after T1 commits.

Therefore, T2 does not access an uncommitted version written by T1.

### Final Answer

- Recoverable: Yes.
- Cascadeless: Yes.
- Strict: Yes.

---

# 🔍 28. Serializability and Recoverability Are Different Questions

This distinction is extremely important.

A schedule can be:

- Conflict serializable but not recoverable.
- Recoverable but not conflict serializable.
- Both conflict serializable and recoverable.
- Neither.

These properties analyse different aspects of transaction execution.

Serializability focuses on equivalence to serial execution.

Recoverability focuses on safe commit and abort dependencies.

Do not confuse them during examinations.

## 28.1 Comparison

| Concept | Main question |
|---|---|
| Conflict serializability | Can the schedule be transformed into an equivalent serial schedule by preserving conflict order? |
| View serializability | Does the schedule preserve initial reads, read-from relationships and final writes? |
| Recoverability | Are commit dependencies safe if transactions abort? |
| Cascadelessness | Are reads of uncommitted writes prevented? |
| Strictness | Are reads and writes of items protected until the writing transaction ends? |

---

# 🏢 29. Industry Connection — Why Does This Theory Matter?

Imagine a digital banking platform.

Thousands of customers are transferring money.

A transaction may read an account balance, modify it and commit.

Another transaction may simultaneously modify the same account.

The database must prevent invalid concurrent outcomes.

Our theory helps engineers reason about this.

## 29.1 Banking

Important requirements include:

- Preventing lost updates.
- Preserving transaction dependencies.
- Handling concurrent account modifications.
- Maintaining safe commit and rollback behaviour.

## 29.2 E-Commerce

Important requirements include:

- Preventing inventory overselling.
- Coordinating simultaneous purchases.
- Maintaining consistent order records.
- Recovering from failed order workflows.

## 29.3 Booking Systems

Important requirements include:

- Preventing conflicting reservations.
- Handling concurrent availability checks.
- Enforcing booking constraints.
- Managing lock waits and retries.

## 29.4 Distributed Applications

A distributed application may involve multiple databases and independent services.

A local database schedule cannot prove that the entire distributed workflow is atomic.

Distributed workflows may require:

- Sagas.
- Compensating transactions.
- Idempotency.
- Transactional outbox patterns.
- Distributed transaction protocols.

These concepts will become relevant when we study distributed databases and production systems.

---

# 🐘 30. Connection to PostgreSQL — How Does This Theory Apply?

Our mathematical schedule examples are database-system concepts.

PostgreSQL implements concurrency control using MVCC, locks and transaction isolation mechanisms.

Let's connect the theory to PostgreSQL.

| DBMS concept | PostgreSQL connection |
|---|---|
| Transaction | `BEGIN`, `COMMIT`, `ROLLBACK` |
| Concurrent execution | Multiple database sessions |
| Read visibility | MVCC snapshots |
| Conflicting updates | Row-level locking and update coordination |
| Isolation | READ COMMITTED, REPEATABLE READ, SERIALIZABLE |
| Deadlocks | Deadlock detection and transaction abort |
| Strict access behaviour | Locking and transaction coordination |
| Recovery | WAL and transaction recovery |

## 30.1 Important Distinction

A precedence graph is primarily a theoretical analysis tool.

PostgreSQL does not need to construct the same textbook precedence graph for every SQL statement in order to execute transactions.

Instead, it uses its own concurrency-control mechanisms.

For example:

- MVCC determines visibility.
- Row locks coordinate conflicting updates.
- SSI tracks relevant dependencies for SERIALIZABLE execution.
- Deadlock detection resolves circular lock waits.

Understanding schedule theory helps you reason about the guarantees these mechanisms are designed to provide.

---

# 🧪 31. Practical Engineering Lab — Transaction Schedule Simulator

Let's build a small manual schedule-analysis exercise.

Create three transactions.

```text
T1:
r1(A)
w1(A)
r1(B)
w1(B)

T2:
r2(A)
w2(A)

T3:
r3(B)
w3(B)
```

Now consider this schedule:

```text
SCHEDULE LAB:

r1(A)
r2(A)
w1(A)
w2(A)
r3(B)
w1(B)
w3(B)
```

## Task 1 — Identify Conflicts

For every pair of operations:

- Confirm whether the data items match.
- Confirm whether at least one operation is a write.
- Record the order.

## Task 2 — Draw the Precedence Graph

Create nodes:

```text
T1
T2
T3
```

Add edges according to the conflicting operation pairs.

## Task 3 — Detect Cycles

Determine whether the graph is acyclic.

## Task 4 — Determine Serializability

If acyclic, provide one valid topological ordering.

If cyclic, explain why the schedule is not conflict serializable.

## Task 5 — Analyse Recoverability

Now add commit operations to the schedule.

Determine which transactions read values written by other transactions.

Check whether the commit order is recoverable.

## Task 6 — Classify Strictness

Determine whether any transaction reads or overwrites a value written by another transaction before its writer commits.

This exercise combines the major concepts from today's module.

---

# 📝 32. AKTU Semester Examination Preparation

These are the concepts you should be prepared to explain and solve.

## Important Definitions

**1. Transaction schedule**

A transaction schedule is an ordering of operations from multiple transactions that preserves the order of operations within each individual transaction.

**2. Serial schedule**

A serial schedule executes one transaction completely before another transaction begins.

**3. Conflict**

Two operations conflict when they belong to different transactions, access the same data item and at least one operation is a write.

**4. Conflict serializability**

A schedule is conflict serializable if it is conflict equivalent to some serial schedule.

**5. View serializability**

A schedule is view serializable if it is view equivalent to some serial schedule.

**6. Precedence graph**

A directed graph representing the ordering dependencies between transactions caused by conflicting operations.

**7. Recoverable schedule**

A schedule in which a transaction commits only after the transactions from which it has read have committed.

**8. Cascadeless schedule**

A schedule in which transactions read values only after the transaction that last wrote those values has committed.

**9. Strict schedule**

A schedule in which no transaction can read or write a data item written by another transaction until that writer commits or aborts.

## Important Long-Answer Questions

1. Explain transaction schedules with examples.
2. Differentiate serial and non-serial schedules.
3. Explain conflicting and non-conflicting operations.
4. Explain conflict equivalence.
5. Explain conflict serializability using a precedence graph.
6. Explain view serializability.
7. Differentiate conflict and view serializability.
8. Explain recoverable schedules.
9. Differentiate recoverable, cascadeless and strict schedules.
10. Explain cascading rollback with an example.

## Diagram Practice

Practise drawing:

- Serial versus non-serial schedules.
- Transaction interleaving.
- Precedence graph.
- Cyclic precedence graph.
- Acyclic precedence graph.
- Cascading rollback.
- Recoverability hierarchy.

---

# 🎓 33. GATE Preparation — Important Problem-Solving Patterns

GATE questions often provide a schedule and ask you to determine one or more properties.

Learn to solve them systematically.

## Pattern A — Conflict Identification

Given a schedule:

```text
r1(A)
w2(A)
r3(B)
w1(B)
```

Identify all conflicting pairs.

Do not create an edge between operations on different data items.

## Pattern B — Precedence Graph

Given several transactions, construct the graph.

Then check whether a cycle exists.

## Pattern C — Equivalent Serial Order

If the graph is acyclic, perform topological sorting.

Provide one or more valid serial orders.

## Pattern D — View Serializability

Check:

1. Initial reads.
2. Read-from relationships.
3. Final writes.

Do not rely only on the precedence graph.

## Pattern E — Recoverability

Track which transaction reads from which transaction.

Then inspect commit order.

## Pattern F — Schedule Classification

Determine whether the schedule is:

- Recoverable.
- Cascadeless.
- Strict.

Remember the hierarchy.

\[
Strict \subseteq Cascadeless \subseteq Recoverable
\]

---

# 🧠 34. Independent Practice — Test Your Understanding

Try these without looking at the explanations above.

## Question 1

Consider:

```text
r1(A)
r2(A)
w1(A)
w2(A)
```

Identify all conflict edges.

Is the schedule conflict serializable?

## Question 2

Consider:

```text
w1(A)
r2(A)
w2(B)
r1(B)
```

Construct the precedence graph.

Does it contain a cycle?

## Question 3

Consider:

```text
w1(A)
w2(A)
w1(A)
```

Is the schedule conflict serializable?

Is it view serializable?

Explain the role of blind writes.

## Question 4

Consider:

```text
w1(A)
r2(A)
c1
c2
```

Is the schedule recoverable?

Is it cascadeless?

Is it strict?

## Question 5

Consider:

```text
w1(A)
c1
r2(A)
c2
```

Classify the schedule.

## Question 6

Explain why every conflict-serializable schedule is view-serializable.

## Question 7

Explain why a recoverable schedule may still cause cascading rollback.

## Question 8

Explain why a strict schedule is always recoverable.

---

# 🏆 35. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Schedule fundamentals | Explain transaction schedules |
| Serial execution | Identify serial schedules |
| Non-serial execution | Identify interleaved schedules |
| Operation notation | Correctly interpret read, write, commit and abort |
| Conflict identification | Identify conflicting operation pairs |
| Conflict equivalence | Explain preservation of conflict order |
| Conflict serializability | Test schedules using graph theory |
| Precedence graph | Construct correct directed edges |
| Cycle detection | Identify cyclic and acyclic graphs |
| Topological ordering | Find equivalent serial orders |
| View serializability | Check initial reads, read-from relationships and final writes |
| Blind writes | Explain their importance |
| Recoverability | Analyse transaction commit dependencies |
| Cascading rollback | Explain dependent transaction failures |
| Cascadelessness | Identify dirty-read-free schedules |
| Strictness | Identify schedules that prevent reads and writes of uncommitted written items |

**Mastery rule:** You should be able to solve a three-transaction precedence-graph question independently and explain why the resulting schedule is or is not conflict serializable. 🧠

---

# 🔗 36. Knowledge Bridge — What Comes Next?

We have now learned the mathematical foundations of transaction scheduling.

But there is an important question remaining.

**How do actual database systems prevent these anomalies rather than merely analyse them after they happen?** 🤔

We already know PostgreSQL has:

- MVCC.
- Row-level locks.
- Table-level locks.
- Transaction snapshots.
- Isolation levels.
- Deadlock detection.

Now we need to connect these mechanisms to actual anomaly prevention.

## Next Module 13

**PostgreSQL Transaction Isolation, Anomaly Analysis and Concurrency-Control Engineering**

We will explore:

1. Dirty reads and why PostgreSQL prevents them.
2. Non-repeatable reads.
3. Phantom reads.
4. Lost updates.
5. Write skew.
6. Read skew.
7. Snapshot isolation.
8. Serializable Snapshot Isolation.
9. PostgreSQL isolation-level experiments.
10. Concurrent banking and booking scenarios.
11. Transaction retries.
12. Practical concurrency debugging.
13. Industry concurrency-control patterns.

---

# ❤️ Final Thought — Learn to Think Like a Database Engineer

A beginner asks:

"Did my SQL query execute successfully?"

An intermediate developer asks:

"Did my transaction commit?"

A database engineer asks:

"Was the execution correct under concurrency, did it preserve the required serializability and recoverability guarantees, and can I prove it?" 🧠

That difference is what we are building.

Remember:

- Schedules describe execution order. 🧩
- Conflicts describe operation dependencies. ⚔️
- Precedence graphs reveal ordering cycles. 🕸️
- Serializability checks correctness against serial execution. 🎯
- Recoverability protects safe transaction completion. 🛡️
- Strictness simplifies failure recovery. 🔐

**Don't just learn to execute transactions; learn to reason about whether their execution is correct.** 🚀
