# SQLite L1 — Module 05 🐍
# Storage Engine, B-Tree Internals, Transactions and Concurrency Foundations 🔐

> 🏛️ Subject: 04 — Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🏆 Tier: A — Deep Engineering  
> 🎯 Level: L1 — Understand  
> 📚 Module: 05 of 05  
> 🔬 Focus: Storage Engine, Database File Format, B-Tree Internals, ACID, Journaling, WAL, Locking, Concurrency and Crash Recovery

---

# 1. The Biggest Responsibility of a Database — Protecting Data ❤️

Imagine you are developing a banking application. 🏦

Aman has ₹5,000 in his account. 💰

Riya has ₹2,000 in her account. 💰

Aman transfers ₹1,000 to Riya. 🔄

After a successful transfer:

| Person | Before | After |
|---|---:|---:|
| Aman | ₹5,000 | ₹4,000 |
| Riya | ₹2,000 | ₹3,000 |

Total money before transfer:

```text
5000 + 2000 = ₹7000
```

Total money after transfer:

```text
4000 + 3000 = ₹7000
```

Everything is correct. ✅

But imagine the laptop crashes after deducting money from Aman and before adding it to Riya. 💥

The database might contain:

| Person | Balance |
|---|---:|
| Aman | ₹4,000 |
| Riya | ₹2,000 |

Where did ₹1,000 go? 😭

This is a database consistency problem. 🚨

A reliable database must protect operations against incomplete writes, concurrent modifications and unexpected failures. 🔐

SQLite provides mechanisms such as:

- Transactions. 🔄
- Rollback journals. 📒
- Write-Ahead Logging. 📝
- Locking and concurrency control. 🔐
- Crash recovery. 🛡️
- Synchronisation with storage. 💾

Our mission is to understand how these mechanisms work together. 🧠

---

# 2. Storage Engine — The Department Responsible for Data 📦

In Module 01, we learned that SQLite is an embedded database engine. 🐍

In Module 04, we explored how its B-Trees organise records and indexes. 🌳

Now let's connect these concepts. 🔗

A database storage engine is responsible for managing how database information is stored, accessed and modified. 🧠

SQLite's storage architecture includes several cooperating components. ⚙️

Conceptual architecture:

```text
              APPLICATION
                   |
                   v
              SQL ENGINE
                   |
                   v
                 VDBE
                   |
                   v
                B-TREE
                   |
                   v
                 PAGER
                   |
        +----------+----------+
        |          |          |
        v          v          v
      CACHE     JOURNAL     FILE I/O
        |          |          |
        +----------+----------+
                   |
                   v
             STORAGE DEVICE
```

Let's understand the components. 🔬

## 2.1 B-Tree Layer 🌳

The B-Tree layer manages table and index structures. 🧠

Its responsibilities include:

- Searching for records. 🔍
- Inserting records. ➕
- Updating records. ✏️
- Deleting records. ❌
- Managing B-Tree pages. 📦
- Maintaining tree organisation. 🌳

## 2.2 Pager Layer 📦

The Pager is responsible for database-page management and important parts of transaction and file-access coordination. 🧠

It helps manage:

- Reading pages. 📖
- Writing pages. ✏️
- Cached pages. 🧠
- Database locks. 🔐
- Journal interaction. 📒
- Transaction-related page state. 🔄

## 2.3 Operating System Interface ⚙️

SQLite interacts with the operating system through its Virtual File System abstraction, commonly called VFS. 🧠

The VFS provides an interface for operations such as:

- Opening files. 📁
- Reading and writing files. 📦
- Locking. 🔐
- Synchronising data. 💾
- Managing file-related operations. ⚙️

This abstraction helps SQLite work across different operating systems and storage environments. 🌍

---

# 3. Understanding the SQLite Database File Format 📁

A SQLite database is commonly stored in a file. 🐍

Example:

```text
university.db
```

But what exactly is inside this file? 🤔

It contains structured binary information organised into pages. 📦

Conceptual representation:

```text
+----------------------------------+
| SQLite Database File             |
+----------------------------------+
| Database Header                  |
+----------------------------------+
| Page 2                           |
+----------------------------------+
| Page 3                           |
+----------------------------------+
| Page 4                           |
+----------------------------------+
| Page 5                           |
+----------------------------------+
| ...                              |
+----------------------------------+
```

## 3.1 Database Header 🧾

The first 100 bytes of a SQLite database file form its database header. 🔬

The header contains information about the database format and configuration. 🧠

Important fields include:

- Database page size. 📦
- File format write version. 📝
- File format read version. 📖
- Reserved space information. 📐
- Database size in pages. 🔢
- Schema format information. 🧩
- Text encoding. 🌍
- Application ID. 🆔
- User version. 🔖

The database header starts with a specific SQLite format signature. 🔐

```text
SQLite format 3
```

This signature helps identify a SQLite database file. 🧠

## 3.2 Database Page Size 📏

SQLite stores database content in fixed-size pages. 📦

Common page sizes include:

```text
512 bytes
1024 bytes
2048 bytes
4096 bytes
8192 bytes
16384 bytes
32768 bytes
65536 bytes
```

A common default is 4096 bytes. 🧠

The selected page size influences storage organisation and I/O behaviour. 🔬

## 3.3 Why are pages important? 🤔

Imagine a library with thousands of books. 📚

Instead of managing every letter separately, the library organises information into books, sections and pages. 🧠

SQLite similarly organises information into database pages and B-Tree structures. 🌳

This makes storage management more systematic. ⚙️

---

# 4. B-Tree Internals — What Is Actually Inside a Page? 🌳

In Module 04, we learned how B-Trees support efficient searching. 🔍

Now let's look deeper into their physical organisation. 🧠

SQLite uses four main B-Tree page types. 🔬

| Page type | Purpose |
|---|---|
| Interior table B-Tree page | Routes searches through table B-Trees |
| Leaf table B-Tree page | Stores table records |
| Interior index B-Tree page | Routes searches through index B-Trees |
| Leaf index B-Tree page | Stores index entries |

## 4.1 Leaf Table B-Tree Page 🍃

A leaf table page stores table records in its cells. 📦

For an ordinary rowid table, each table B-Tree record is associated with a rowid key. 🔑

Conceptually:

```text
+--------------------------------+
| Page Header                    |
+--------------------------------+
| Cell Pointer Array             |
+--------------------------------+
| Cell 1                         |
+--------------------------------+
| Cell 2                         |
+--------------------------------+
| Cell 3                         |
+--------------------------------+
| Free Space                     |
+--------------------------------+
```

## 4.2 Interior Table B-Tree Page 🌳

An interior table page contains information used to navigate towards child pages. 🧭

It does not work like an ordinary leaf page containing all the table records. 🧠

## 4.3 Leaf Index B-Tree Page 🔍

A leaf index page stores index entries. 🔑

For an ordinary rowid table, the indexed key is associated with a rowid that identifies the corresponding table record. 🧠

## 4.4 Interior Index B-Tree Page 🌳

An interior index page stores separator keys and child-page references used to navigate the index. 🧭

---

# 5. SQLite Records — How Individual Values Are Stored 📦

Consider:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT,
    marks INTEGER
);
```

Insert:

```sql
INSERT INTO students
VALUES (101, 'Aman', 90);
```

Conceptually, the record contains:

```text
+------------------------+
| Record Header          |
+------------------------+
| Serial Type Information|
+------------------------+
| Value: Aman            |
+------------------------+
| Value: 90              |
+------------------------+
```

SQLite uses a record format involving a record header and a payload. 🔬

The record header contains serial-type information describing the stored values. 🧠

## 5.1 Serial Types

SQLite uses serial types to describe the representation of values in record payloads. 🔢

These distinguish values such as:

- NULL.
- Integer values.
- REAL values.
- TEXT values.
- BLOB values.

The record format is designed to store values efficiently. 📦

## 5.2 Why do integers sometimes use fewer bytes? 🤔

Consider:

```text
1
100
1000000
```

A small integer can require fewer bytes than a large integer in SQLite's record format. 🔢

This helps make storage more efficient. 🚀

## 5.3 Overflow Pages 📦

What happens when a record payload is too large to fit within the space available on its B-Tree page? 🤔

SQLite may store part of the payload on overflow pages. 🧠

Conceptually:

```text
          B-TREE PAGE
               |
               v
       +---------------+
       | Record Header |
       | Payload Part  |
       +---------------+
               |
               v
          OVERFLOW PAGE
               |
               v
       +---------------+
       | Payload Part  |
       +---------------+
               |
               v
          NEXT PAGE
```

Overflow pages allow SQLite to handle large record payloads without requiring the entire payload to fit within one B-Tree cell. 🔬

---

# 6. Transactions — One Complete Logical Operation 🔄

A transaction is a logical unit of database work. 🧠

It may contain one or multiple SQL statements. 📚

The important idea is that the statements are treated as one coordinated operation. 🔐

Imagine a bank transfer:

```text
TRANSACTION START
       |
       v
Deduct ₹1000 from Aman
       |
       v
Add ₹1000 to Riya
       |
       v
TRANSACTION COMMIT
```

If something fails:

```text
TRANSACTION START
       |
       v
Deduct ₹1000 from Aman
       |
       v
ERROR OCCURS
       |
       v
ROLLBACK
       |
       v
Restore previous state
```

This is the fundamental purpose of transaction management. 🧠

## 6.1 SQLite Transaction Commands

SQLite supports the standard transaction-control commands:

```sql
BEGIN;
```

```sql
COMMIT;
```

```sql
ROLLBACK;
```

Let's understand them. 🔬

### BEGIN

Starts a transaction. 🚀

```sql
BEGIN;
```

### COMMIT

Attempts to commit the current transaction. 🔐

```sql
COMMIT;
```

### ROLLBACK

Aborts the current transaction and undoes its uncommitted changes. 🔄

```sql
ROLLBACK;
```

---

# 7. ACID Properties — The Four Pillars of Transaction Reliability 🏛️

ACID is one of the most important DBMS concepts. 🎓

It stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

Let's understand these through our banking example. 🏦

## 7.1 Atomicity — All or Nothing ❤️

Imagine transferring ₹1,000. 💰

Two operations are required:

1. Deduct ₹1,000 from Aman. ➖
2. Add ₹1,000 to Riya. ➕

Atomicity means the transaction should not leave only one of these operations committed as a partial transfer. 🔐

Conceptually:

```text
         TRANSACTION
              |
       +------+------+
       |             |
       v             v
    DEDUCT          CREDIT
       |             |
       +------+------+
              |
              v
          COMMIT
```

If the operation fails before commit, its uncommitted changes can be rolled back. 🔄

## 7.2 Consistency — Preserve Valid Database Rules ⚖️

Suppose the bank requires:

```text
Total money before transfer
=
Total money after transfer
```

The database transaction must preserve this business invariant when the operation is correctly designed. 🧠

Consistency also includes database constraints such as:

- PRIMARY KEY.
- FOREIGN KEY.
- UNIQUE.
- CHECK.
- NOT NULL.

A transaction should move the database from one valid state to another valid state. 🔐

**Important:** ACID consistency does not mean SQLite automatically understands every business rule. ⚠️

Application logic and database constraints must correctly define the required invariants. 🧠

## 7.3 Isolation — Transactions Should Not Interfere Incorrectly 🔐

Imagine two people try to reserve the final seat in a course simultaneously. 🎓

Without appropriate concurrency control, both applications might incorrectly believe the seat is available. 😵

Isolation helps control how concurrent transactions observe and modify data. 🧠

SQLite uses locking and transaction mechanisms to coordinate database access. ⚙️

## 7.4 Durability — Committed Data Should Survive Failures 💾

Imagine the application reports:

```text
Payment successful!
```

Then the computer suddenly loses power. ⚡

The user expects the committed transaction to survive. 🔐

Durability is the guarantee that committed changes survive failures within the database's documented durability model and configuration. 🧠

SQLite's journaling, WAL and synchronisation mechanisms help provide this protection. 🛡️

However, durability depends on configuration and the actual storage environment. ⚠️

---

# 8. SQLite Transaction Modes — DEFERRED, IMMEDIATE and EXCLUSIVE 🚦

SQLite supports three transaction-start modes. 🧠

```sql
BEGIN DEFERRED;
```

```sql
BEGIN IMMEDIATE;
```

```sql
BEGIN EXCLUSIVE;
```

These modes influence when write-related locking is attempted. 🔐

## 8.1 DEFERRED

This is the default transaction mode when `BEGIN` is used without a mode. 🧠

Example:

```sql
BEGIN DEFERRED;
```

The transaction does not immediately acquire a write transaction. 🔍

It begins with deferred locking behaviour and acquires the necessary locks when database access requires them. ⚙️

## 8.2 IMMEDIATE

```sql
BEGIN IMMEDIATE;
```

This attempts to start a write transaction immediately. 🔐

If another connection already holds a conflicting write transaction, SQLite may return a busy result or wait according to the configured busy-handling behaviour. ⚠️

## 8.3 EXCLUSIVE

```sql
BEGIN EXCLUSIVE;
```

In rollback-journal mode, EXCLUSIVE obtains an exclusive lock that prevents other connections from reading the database while held. 🔒

In WAL mode, EXCLUSIVE and IMMEDIATE have equivalent locking behaviour for this purpose. 🔬

### Comparison

| Mode | General behaviour |
|---|---|
| DEFERRED | Delays write-lock acquisition |
| IMMEDIATE | Attempts to start a write transaction immediately |
| EXCLUSIVE | Acquires exclusive transaction access according to journal-mode rules |

---

# 9. Autocommit — What Happens When You Don't Write BEGIN? 🤔

Consider:

```sql
INSERT INTO students(name)
VALUES ('Aman');
```

You did not explicitly write:

```sql
BEGIN;
```

So what happens? 🤔

SQLite normally operates in autocommit mode when no explicit transaction is active. 🧠

An individual statement that writes data is automatically handled as a transaction. 🔄

Conceptually:

```text
SQL STATEMENT
      |
      v
AUTOMATIC TRANSACTION
      |
      v
EXECUTE WRITE
      |
      v
COMMIT
      |
      v
AUTOCOMMIT MODE
```

If you explicitly start a transaction, the statements are grouped until COMMIT or ROLLBACK. 🔐

---

# 10. Rollback Journal — SQLite's Traditional Recovery Mechanism 📒

Now comes an important concept. 🔥

Suppose SQLite needs to modify a database page. ✏️

What if the application crashes before the operation is completed? 💥

How can SQLite restore the previous database state? 🤔

One solution is the rollback-journal mechanism. 📒

## 10.1 Basic idea

Before overwriting a database page, SQLite records the original page content in a rollback journal when operating in a rollback-journal mode. 🧠

This helps restore the original state if the transaction does not complete successfully. 🔐

Conceptual example:

```text
ORIGINAL DATABASE PAGE
          |
          v
SAVE ORIGINAL CONTENT
          |
          v
ROLLBACK JOURNAL
          |
          v
MODIFY DATABASE PAGE
          |
          v
COMMIT OR RECOVER
```

## 10.2 Why save the old page? 🤔

Because if the transaction fails, SQLite can use the journal to restore the original database page. 🔄

Imagine changing a document. 📄

Before editing, you save a backup copy. 🗂️

If the edit goes wrong, you restore the previous copy. 🔐

The rollback journal follows a similar idea at database-page level. 🧠

## 10.3 Simplified rollback-journal example

Suppose page 10 contains:

```text
BALANCE = ₹5000
```

A transaction wants to change it to:

```text
BALANCE = ₹4000
```

Before modifying the database page, the original page content is protected in the rollback journal. 📒

If the transaction fails, recovery can restore the original page content. 🔄

This is a conceptual example; the actual journaling protocol includes additional metadata and carefully ordered file operations. 🔬

---

# 11. Rollback Journal Modes — Different Locking and Recovery Strategies ⚙️

SQLite supports several rollback-journal modes. 🧠

Common modes include:

- DELETE.
- TRUNCATE.
- PERSIST.
- MEMORY.
- OFF.

Let's understand them. 🔬

## 11.1 DELETE

```sql
PRAGMA journal_mode = DELETE;
```

The rollback journal is normally deleted when the transaction completes successfully. 📒

## 11.2 TRUNCATE

```sql
PRAGMA journal_mode = TRUNCATE;
```

Instead of deleting the journal file, SQLite truncates it. ✂️

## 11.3 PERSIST

```sql
PRAGMA journal_mode = PERSIST;
```

The journal file remains, but its header is invalidated so it is not treated as an active hot journal. 🧠

## 11.4 MEMORY

```sql
PRAGMA journal_mode = MEMORY;
```

The rollback journal is stored in memory. 🧠

This can reduce some file I/O but sacrifices important crash-recovery protection. ⚠️

## 11.5 OFF

```sql
PRAGMA journal_mode = OFF;
```

This disables the rollback journal. 🚨

It is generally unsafe for normal applications that require reliable crash recovery. ⚠️

### Comparison

| Mode | Journal handling |
|---|---|
| DELETE | Delete journal after successful commit |
| TRUNCATE | Truncate journal |
| PERSIST | Retain journal but invalidate its header |
| MEMORY | Keep journal in memory |
| OFF | Disable rollback journaling |

---

# 12. Hot Journals — Recovering from an Interrupted Transaction 🚨

Imagine:

1. SQLite begins a transaction. 🔄
2. Original pages are recorded in the rollback journal. 📒
3. Database pages begin changing. ✏️
4. The system crashes before commit. 💥

When SQLite later opens the database, it may detect a hot journal. 🔍

A hot journal is a rollback journal that indicates an incomplete transaction requiring recovery. 🧠

SQLite can use the journal to restore the database to its prior consistent state before normal access continues. 🔐

Conceptual recovery:

```text
APPLICATION CRASH
       |
       v
DATABASE REOPENED
       |
       v
HOT JOURNAL DETECTED
       |
       v
READ SAVED PAGES
       |
       v
RESTORE DATABASE PAGES
       |
       v
DATABASE RECOVERED
```

The actual recovery protocol includes locking, journal validation and carefully ordered writes. 🔬

---

# 13. WAL — Write-Ahead Logging 📝

Now let's meet one of SQLite's most important features. 🚀

WAL means:

**Write-Ahead Logging.** 🧠

In rollback-journal mode, original page content is saved before the database page is overwritten. 📒

In WAL mode, modified page content is first written to a separate WAL file rather than immediately replacing the corresponding database page. 📝

This is the central idea. 🔥

## 13.1 Traditional rollback-journal model

```text
DATABASE
   |
   v
SAVE OLD PAGE
   |
   v
ROLLBACK JOURNAL
   |
   v
MODIFY DATABASE PAGE
```

## 13.2 WAL model

```text
DATABASE
   |
   |
   | Original database pages remain
   |
   v

APPLICATION WRITE
       |
       v
WRITE NEW PAGE CONTENT
       |
       v
     WAL FILE
       |
       v
COMMIT RECORD
       |
       v
TRANSACTION COMMITTED
```

WAL stands for writing new changes ahead into a log. 🧠

## 13.3 Enable WAL mode

```sql
PRAGMA journal_mode = WAL;
```

SQLite normally returns the selected journal mode. 🔍

Check:

```sql
PRAGMA journal_mode;
```

Expected:

```text
wal
```

## 13.4 What files appear?

A WAL-mode database may have related files:

```text
university.db
university.db-wal
university.db-shm
```

### university.db

The main database file. 📁

### university.db-wal

Contains WAL frames holding modified database-page content and transaction information. 📝

### university.db-shm

Supports coordination among connections using the WAL shared-memory indexing mechanism. 🧠

The SHM file is generally a reconstructible coordination structure rather than the durable record of committed database changes. 🔬

---

# 14. WAL Frames — Understanding How WAL Stores Changes 📦

A WAL file contains a header followed by frames. 🧠

A frame contains information such as:

- Page number. 🔢
- Database-size information associated with commit frames. 📏
- Checksums. 🔐
- Page content. 📦

Conceptual representation:

```text
              WAL FILE
                 |
       +---------+---------+
       |         |         |
       v         v         v
     HEADER   FRAME 1   FRAME 2
                 |         |
                 v         v
             PAGE 10    PAGE 12
```

Suppose a transaction modifies page 10 and page 12. ✏️

SQLite can append the modified page content to the WAL. 📝

A commit record indicates that the transaction has committed. 🔐

The main database file may not yet contain these latest versions of the pages. 🧠

SQLite can still read the committed data by considering the main database and the relevant WAL frames together. 🔬

---

# 15. WAL Checkpointing — Moving Changes Back into the Main Database 🔄

If every change stays in the WAL forever, the WAL file would keep growing. 📈

That is not desirable. 😵

SQLite uses checkpointing to transfer WAL content back into the main database file. 🧠

Conceptual flow:

```text
        WAL FILE
            |
            v
    COMMITTED PAGE FRAMES
            |
            v
       CHECKPOINT
            |
            v
      MAIN DATABASE
            |
            v
   WAL CAN BE REUSED
   OR RESET WHEN SAFE
```

Checkpointing does not mean the application is performing a new transaction. 🔬

It is a maintenance operation that reconciles committed WAL changes with the main database file. 🧠

## 15.1 Checkpoint modes

SQLite provides checkpoint modes including:

- PASSIVE.
- FULL.
- RESTART.
- TRUNCATE.

Example:

```sql
PRAGMA wal_checkpoint(PASSIVE);
```

Another example:

```sql
PRAGMA wal_checkpoint(TRUNCATE);
```

These modes differ in how aggressively checkpointing waits for readers and handles WAL reuse. 🔬

## 15.2 Why can a WAL file remain large? 🤔

Long-running readers can prevent checkpointing from fully advancing or resetting the WAL. 🧠

This is related to snapshot visibility and reader end marks. 🔍

Therefore, a large WAL file does not necessarily mean something is broken. ⚠️

Investigate active readers, checkpoint progress and workload behaviour. 🔬

---

# 16. WAL Reader Snapshots — How Readers See Consistent Data 👀

Imagine one connection is reading the database. 👀

At the same time, another connection writes new data. ✏️

What should the reader see? 🤔

It should observe a consistent database snapshot according to SQLite's transaction rules. 🧠

In WAL mode, a reader establishes an end mark that determines which committed WAL content is visible to that read transaction. 🔬

Conceptual example:

```text
TIME ---------------------------->

Reader begins
     |
     v
Snapshot established
     |
     | Reads older committed state
     |
Writer commits new transaction
     |
     v
New WAL frames appended
     |
     |
Reader continues using its snapshot
```

The existing reader does not automatically switch to every newly committed version while continuing its established read transaction. 🧠

A later read transaction can observe the newer committed state. 🔍

---

# 17. WAL vs Rollback Journal — The Important Comparison ⚖️

| Feature | Rollback Journal | WAL |
|---|---|---|
| Main idea | Save original pages before overwriting | Append modified pages to WAL |
| Write destination | Main database after journal protection | WAL file initially |
| Reader/writer coexistence | More restrictive | Readers can coexist with a writer |
| Multiple simultaneous writers | No | No |
| Recovery | Restore original pages if needed | Replay committed WAL information |
| Maintenance | Journal cleanup | Checkpointing |
| Additional files | Journal file when needed | WAL and SHM files |

### Important lesson ❤️

WAL allows readers and a writer to work concurrently in many situations. 🚀

But SQLite still permits only one active write transaction per database file at a time. ⚠️

WAL does not turn SQLite into a multi-writer distributed database. 😂

---

# 18. ACID Durability and PRAGMA synchronous 🔐

Now we investigate an important configuration. 🧠

SQLite provides the `synchronous` PRAGMA. ⚙️

It influences how SQLite synchronises database changes with the storage system. 💾

Common settings include:

- OFF.
- NORMAL.
- FULL.
- EXTRA.

Example:

```sql
PRAGMA synchronous = FULL;
```

The exact durability implications depend on the journal mode and storage environment. 🔬

## 18.1 OFF

Reduces synchronisation work but provides weaker protection against power loss and system crashes. ⚠️

## 18.2 NORMAL

Uses a reduced synchronisation strategy compared with FULL. 🧠

Its durability characteristics differ between journal modes. 🔬

## 18.3 FULL

Requests stronger synchronisation behaviour for transaction durability. 🔐

In WAL mode, FULL synchronises the WAL at transaction commit according to SQLite's documented behaviour. 🧠

## 18.4 EXTRA

In rollback-journal DELETE mode, EXTRA adds additional directory synchronisation protection around journal deletion. 🔬

### Engineering warning ⚠️

Do not select a durability setting merely because it appears faster. 🚨

Understand the consequences for power loss, operating-system crashes and the actual storage device. 💾

---

# 19. ACID in Practice — A Complete Banking Transaction 🏦

Let's implement a simplified bank transfer. 🚀

Create a table:

```sql
CREATE TABLE accounts (
    account_id INTEGER PRIMARY KEY,
    owner TEXT NOT NULL,
    balance INTEGER NOT NULL
        CHECK (balance >= 0)
);
```

Insert accounts:

```sql
INSERT INTO accounts
VALUES
(1, 'Aman', 500000),
(2, 'Riya', 200000);
```

Assume balances are stored in paise. 💰

Aman transfers ₹1,000, represented as 100000 paise. 🔄

Transaction:

```sql
BEGIN IMMEDIATE;

UPDATE accounts
SET balance = balance - 100000
WHERE account_id = 1
AND balance >= 100000;

UPDATE accounts
SET balance = balance + 100000
WHERE account_id = 2;

COMMIT;
```

This is a conceptual starting example, not a complete production-safe transfer implementation. ⚠️

A production implementation must also verify that:

- The debit affected exactly one expected row. 🔍
- The credit affected exactly one expected row. 🔍
- Both accounts exist. 👥
- Duplicate requests are handled safely. 🔐
- Errors cause rollback. 🚨
- Business invariants remain valid. 🧠

A more careful Python implementation:

```python
import sqlite3

def transfer_money(db_path, sender_id, receiver_id, amount):
    if amount <= 0:
        raise ValueError("Amount must be positive")

    connection = sqlite3.connect(
        db_path,
        timeout=5
    )

    try:
        connection.execute("BEGIN IMMEDIATE")

        debit = connection.execute(
            """
            UPDATE accounts
            SET balance = balance - ?
            WHERE account_id = ?
            AND balance >= ?
            """,
            (amount, sender_id, amount)
        )

        if debit.rowcount != 1:
            raise ValueError(
                "Sender does not exist or has insufficient funds"
            )

        credit = connection.execute(
            """
            UPDATE accounts
            SET balance = balance + ?
            WHERE account_id = ?
            """,
            (amount, receiver_id)
        )

        if credit.rowcount != 1:
            raise ValueError("Receiver account does not exist")

        connection.commit()

    except Exception:
        connection.rollback()
        raise

    finally:
        connection.close()
```

### Why BEGIN IMMEDIATE?

It attempts to acquire the write transaction before performing the transfer. 🔐

This avoids beginning with a read transaction and later unexpectedly needing to upgrade it to a writer. 🧠

### Why parameterised queries?

They separate SQL structure from supplied values and reduce SQL injection risk. 🔐

### Why verify rowcount?

Because a successful SQL statement execution does not necessarily mean the intended account was updated. 🔍

---

# 20. SQLite Concurrency — Multiple Connections, One Database 👥

Imagine three applications accessing the same SQLite database. 🧠

```text
       APPLICATION A
             |
             v
       +-------------+
       |             |
       |             |
       v             v

       SQLITE DATABASE

       ^             ^
       |             |
       +-------------+
             |
       APPLICATION B
```

SQLite supports multiple database connections. 🐍

But concurrency rules depend on the journal mode and locking state. 🔬

The key principle is:

**SQLite allows multiple readers, but only one active writer per database file at a time.** 🧠

## 20.1 Multiple readers

Several connections can read database content concurrently under appropriate conditions. 👥

## 20.2 Writer coordination

When a connection needs to write, SQLite coordinates write access through its locking and transaction mechanisms. 🔐

A second writer may need to wait or receive a busy result. ⏳

## 20.3 WAL concurrency

In WAL mode, readers can often continue reading while a writer appends new changes to the WAL. 🚀

This improves reader/writer coexistence. 🧠

It does not allow multiple simultaneous write transactions. ⚠️

---

# 21. Locking — How SQLite Controls Database Access 🔐

Locking prevents incompatible operations from interfering with one another. 🧠

SQLite's locking behaviour differs between rollback-journal mode and WAL mode. 🔬

## 21.1 Rollback-journal locking states

The traditional rollback-journal locking model includes:

- UNLOCKED.
- SHARED.
- RESERVED.
- PENDING.
- EXCLUSIVE.

Let's understand them conceptually. 🧠

### UNLOCKED

No relevant database lock is held by the connection. 🔓

### SHARED

A connection can read the database while compatible shared locks exist. 👀

Multiple readers can hold SHARED locks. 👥

### RESERVED

A connection has indicated an intention to write, while existing readers can generally continue. ✏️

Only one RESERVED lock holder is allowed. 🔐

### PENDING

The writer is moving towards exclusive access and new readers are prevented from entering. ⏳

### EXCLUSIVE

The connection has exclusive access to the database file. 🔒

Conceptual progression:

```text
UNLOCKED
    |
    v
 SHARED
    |
    v
 RESERVED
    |
    v
 PENDING
    |
    v
 EXCLUSIVE
```

This is a simplified conceptual sequence, not a requirement that every transaction passes through every state in every situation. 🔬

## 21.2 WAL locking

WAL mode uses a different coordination mechanism involving shared-memory state and WAL-specific locks. 🧠

It should not be explained as simply applying the rollback-journal lock sequence unchanged. ⚠️

---

# 22. SQLITE_BUSY and SQLITE_LOCKED — Understanding Common Errors 🚨

Suppose two applications attempt conflicting database operations. 😵

SQLite may return an error. ⚠️

Two important result categories are:

- SQLITE_BUSY.
- SQLITE_LOCKED.

## 22.1 SQLITE_BUSY

Generally indicates that a required lock or database resource is currently unavailable because of another connection or process. ⏳

Example:

A second connection attempts a write while another connection already has an active write transaction. 🔐

## 22.2 SQLITE_LOCKED

Generally indicates a locking conflict within the relevant SQLite connection or shared-cache context. 🔬

The exact cause depends on the API and connection arrangement. 🧠

### Important distinction

These errors are not interchangeable. ⚠️

Investigate the exact result code and connection state before choosing a fix. 🔍

---

# 23. Busy Timeout — Should SQLite Wait or Fail Immediately? ⏳

Suppose one connection is holding a conflicting lock. 🔒

Another connection wants to write. ✏️

SQLite can wait for a configured period before returning SQLITE_BUSY. 🧠

Example:

```sql
PRAGMA busy_timeout = 5000;
```

This requests a busy timeout of 5000 milliseconds. ⏱️

Python example:

```python
import sqlite3

connection = sqlite3.connect(
    "university.db",
    timeout=5
)
```

The connection may wait up to the configured timeout for certain busy conditions. ⏳

### Important lesson

A longer timeout is not a universal solution. ⚠️

If the application regularly holds transactions open for too long, increasing the timeout may only hide the underlying design problem. 🧠

---

# 24. Deadlocks and SQLite — Is It the Same as PostgreSQL or MySQL? 🤔

In PostgreSQL and MySQL, database engines support complex concurrent transaction models with different lock types and deadlock-detection mechanisms. 🧠

SQLite has a different concurrency architecture. 🐍

Because SQLite permits only one writer at a time per database file, many traditional multi-writer deadlock scenarios do not arise in the same way. 🔐

However, applications can still encounter:

- Busy errors. ⏳
- Lock conflicts. 🔒
- Failed transaction upgrades. ⚠️
- Long-running read/write interactions. 🧠
- Application-level resource deadlocks. 🚨

For example, an application can create a situation in which one thread waits for another thread to finish while the other thread waits for a resource held by the first. 😵

That is an application-level deadlock even if SQLite itself is not reporting a traditional database deadlock. 🧠

---

# 25. Read Transactions and Snapshot Behaviour 👀

Imagine a reader starts a transaction. 📖

It reads the current balance:

```text
Aman = ₹5000
```

Another connection commits an update:

```text
Aman = ₹4000
```

What does the first reader observe? 🤔

The answer depends on the transaction and journal mode. 🔬

In WAL mode, a read transaction uses a consistent snapshot based on its established WAL end mark. 🧠

Therefore, the reader can continue observing the earlier committed state while a later transaction commits newer changes. 👀

A new read transaction can observe the updated value. 🎯

This is an important foundation for understanding snapshot-based concurrency. 🔐

---

# 26. Crash Recovery — What Happens When the System Suddenly Stops? 💥

Let's imagine a transaction is being written. ✏️

Suddenly:

- Laptop battery dies. 🔋
- Operating system crashes. 💥
- Application is forcefully terminated. 🚨
- Device loses power. ⚡

What happens next? 🤔

SQLite's recovery mechanism depends on the journal mode. 🧠

## 26.1 Rollback-journal recovery

If an incomplete transaction leaves a hot journal, SQLite can use the original page contents in that journal to restore the database. 📒

## 26.2 WAL recovery

In WAL mode, SQLite examines the WAL and identifies valid committed transactions. 📝

Committed changes can be recovered from the WAL, while incomplete or invalid trailing transaction data is not treated as committed. 🔐

Conceptual flow:

```text
        SYSTEM CRASH
             |
             v
       DATABASE REOPEN
             |
             v
     JOURNAL MODE CHECK
             |
       +-----+-----+
       |           |
       v           v
   ROLLBACK       WAL
    JOURNAL       MODE
       |           |
       v           v
   JOURNAL       READ WAL
   RECOVERY      STRUCTURES
       |           |
       v           v
   RESTORE       IDENTIFY
   OLD PAGES     COMMITTED
                 CHANGES
       |           |
       +-----+-----+
             |
             v
       CONSISTENT STATE
```

This is a simplified conceptual model. 🔬

Actual recovery includes checksums, locking, file-format validation and other implementation details. 🧠

---

# 27. VACUUM — Rebuilding the Database File 🧹

Imagine you repeatedly insert and delete records. 🔄

The database file may contain unused space. 📦

SQLite can reuse free pages, but the database file does not necessarily shrink immediately. 🧠

VACUUM rebuilds the database file to reclaim unused space and reorganise storage. 🧹

Example:

```sql
VACUUM;
```

### What does VACUUM do conceptually?

```text
DATABASE BEFORE
+----------------------+
| Used pages           |
| Free pages           |
| Fragmented space     |
+----------------------+
          |
          v
        VACUUM
          |
          v
DATABASE REBUILT
+----------------------+
| Used pages           |
| More compact layout  |
+----------------------+
```

### Important considerations ⚠️

VACUUM can require significant temporary disk space and time. ⏳

It may require exclusive access or be blocked by conflicting database activity. 🔐

It should not be run blindly as a frequent performance fix. 🧠

---

# 28. Auto-VACUUM — Managing Free Pages Automatically ⚙️

SQLite also supports auto-vacuum modes. 🧠

Common modes:

- NONE.
- FULL.
- INCREMENTAL.

## 28.1 NONE

```sql
PRAGMA auto_vacuum = NONE;
```

SQLite does not automatically move pages to reclaim free space at transaction commit. 📦

## 28.2 FULL

```sql
PRAGMA auto_vacuum = FULL;
```

SQLite attempts to reclaim free pages at transaction commit by moving pages and updating references. 🔄

## 28.3 INCREMENTAL

```sql
PRAGMA auto_vacuum = INCREMENTAL;
```

Allows controlled incremental reclamation using:

```sql
PRAGMA incremental_vacuum;
```

### Important distinction

Changing auto_vacuum configuration on an existing database can require additional steps such as VACUUM to rebuild the file structure. 🔬

Always verify the database's current settings and official instructions before changing them. 🧠

---

# 29. WAL Maintenance and Checkpoint Management 📝

WAL mode introduces a separate maintenance responsibility. ⚙️

The WAL file may grow when checkpointing cannot advance sufficiently. 📈

Possible reasons include:

- Long-running readers. 👀
- Frequent writes. ✏️
- Checkpoint scheduling. ⏳
- Reader snapshots that prevent reuse. 🔐

Inspect checkpoint status:

```sql
PRAGMA wal_checkpoint(PASSIVE);
```

A result reports checkpoint-related information. 🔍

You can also inspect:

```sql
PRAGMA journal_mode;
```

### Engineering lesson

WAL mode improves reader/writer concurrency, but it requires understanding checkpoint behaviour and WAL lifecycle. 🧠

---

# 30. Foreign Keys and Transaction Integrity 🔗

Remember Module 02, where we learned relational integrity. 🧠

Foreign-key enforcement in SQLite is controlled per connection. 🔐

Enable:

```sql
PRAGMA foreign_keys = ON;
```

Example:

```sql
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);
```

Now a student cannot reference a nonexistent department when foreign-key enforcement is enabled. 🛡️

This is an important example of database consistency. 🧠

---

# 31. Database Integrity Checks — Is the Database Structurally Healthy? 🩺

SQLite provides integrity-checking PRAGMAs. 🔬

## 31.1 Quick check

```sql
PRAGMA quick_check;
```

This performs a faster integrity check than the full integrity check. ⚙️

## 31.2 Full integrity check

```sql
PRAGMA integrity_check;
```

This checks database structural integrity more comprehensively. 🔍

A healthy database commonly returns:

```text
ok
```

## 31.3 Foreign-key check

```sql
PRAGMA foreign_key_check;
```

This checks for foreign-key violations. 🔗

### Important distinction

`integrity_check` and `foreign_key_check` investigate different properties. 🧠

A structurally valid database can still contain application-level business-rule mistakes. ⚠️

---

# 32. Backup and Recovery — Never Confuse a Database Copy with a Safe Backup 🛡️

Imagine your application uses WAL mode. 📝

You copy only:

```text
university.db
```

while committed changes still exist in:

```text
university.db-wal
```

Your copied main database file may not contain all committed data. ⚠️

This is why copying an active database file without a safe procedure can produce an incomplete backup. 🚨

SQLite provides backup mechanisms designed to handle live databases safely. 🔐

## 32.1 SQLite Online Backup API

SQLite's Online Backup API can copy a database while it is in use, subject to its documented concurrency behaviour. 🧠

Python provides a backup interface:

```python
import sqlite3

source = sqlite3.connect("university.db")
destination = sqlite3.connect("university_backup.db")

source.backup(destination)

destination.close()
source.close()
```

This is generally preferable to manually copying an active database file. 🛡️

## 32.2 VACUUM INTO

SQLite also supports:

```sql
VACUUM INTO 'backup.db';
```

This creates a separate database file using the VACUUM process. 📦

It is another useful database-copying mechanism, subject to version and operational constraints. 🔬

## 32.3 Backup verification

A backup is not proven useful merely because a file exists. ⚠️

You should:

1. Verify the file was created. 🔍
2. Open the backup independently. 📂
3. Run integrity checks. 🩺
4. Verify important records. 📊
5. Test restoration. 🔄

---

# 33. Database Corruption — What Should an Engineer Do? 🚨

Imagine SQLite reports:

```text
database disk image is malformed
```

This may indicate database corruption. ⚠️

Possible causes can include:

- Storage-device problems. 💾
- Filesystem issues. 📁
- Unsafe external file manipulation. 🚨
- Hardware or power failures. ⚡
- Software defects. 🐛
- Incorrect handling of database-related files. 📦

### First response

Do not immediately start modifying the damaged database. 🛑

Follow this process:

```text
CORRUPTION DETECTED
        |
        v
STOP RISKY WRITES
        |
        v
PRESERVE ORIGINAL FILES
        |
        v
CREATE SAFE COPIES
        |
        v
INVESTIGATE STORAGE
        |
        v
RUN INTEGRITY CHECKS
        |
        v
ATTEMPT CONTROLLED RECOVERY
```

Use a known-good backup where possible. 🛡️

Avoid blindly deleting WAL, SHM or journal files. 🚨

They may contain information needed for recovery. ⚠️

---

# 34. Database Concurrency in Real Applications 👥

Let's connect SQLite with application architecture. 🚀

Imagine a mobile application with:

- UI thread.
- Background synchronisation worker.
- Notification worker.
- Learning progress service.

All access one local SQLite database. 📱

Conceptual architecture:

```text
              MOBILE APP
                  |
       +----------+----------+
       |          |          |
       v          v          v
      UI       SYNC WORKER  NOTIFICATION
       |          |          |
       +----------+----------+
                  |
                  v
             SQLITE DB
```

Possible problems:

- Long-running transactions. ⏳
- Concurrent writes. 🔐
- Busy errors. 🚨
- Large WAL files. 📈
- Unnecessary database connections. 🔄

### Engineering practices

1. Keep write transactions short. ⏱️
2. Avoid unnecessary work inside transactions. 🧠
3. Use parameterised queries. 🔐
4. Handle SQLITE_BUSY appropriately. ⚙️
5. Use suitable connection-management practices. 📦
6. Monitor WAL growth where relevant. 🔍
7. Test simultaneous reads and writes. 🧪

---

# 35. SQLite Threading Modes — Can Multiple Threads Use SQLite? 🧵

SQLite supports different threading configurations. 🧠

The main modes are:

- Single-thread.
- Multi-thread.
- Serialized.

## 35.1 Single-thread

SQLite mutexing is disabled. ⚠️

The application must ensure that SQLite is not used concurrently in ways that violate this mode's restrictions. 🔐

## 35.2 Multi-thread

Multiple threads can use SQLite, but the same connection or derived objects must not be used simultaneously by multiple threads. 🧵

## 35.3 Serialized

SQLite uses mutexes to make concurrent use of a connection safe according to its serialized-mode rules. 🔐

### Important distinction

Thread-safe SQLite does not mean every database operation can execute as a simultaneous write. ⚠️

Threading safety and database write concurrency are separate concepts. 🧠

Also, Python's `sqlite3` module has its own connection-threading rules and defaults. 🔬

---

# 36. Performance and Reliability — Finding the Right Balance ⚖️

Imagine two SQLite configurations. 🧠

Configuration A:

- Aggressive synchronisation.
- Stronger durability protection.
- More storage synchronisation work.

Configuration B:

- Reduced synchronisation.
- Potentially higher throughput.
- Weaker protection against some failure scenarios.

Which is better? 🤔

There is no universal answer. ⚠️

The correct configuration depends on:

- Data importance. 💎
- Hardware. 💾
- Failure model. ⚡
- Write workload. ✏️
- Read workload. 👀
- Acceptable data-loss risk. 🔐

For a banking-like transaction system, durability deserves strong priority. 🏦

For disposable temporary data, different trade-offs may be acceptable. 🧠

Never weaken durability merely to improve a benchmark without understanding the consequences. 🚨

---

# 37. Practical Lab 01 — Explore SQLite Transaction Behaviour 🔬

Create:

```bash
sqlite3 transaction_lab.db
```

Create:

```sql
CREATE TABLE accounts (
    account_id INTEGER PRIMARY KEY,
    owner TEXT,
    balance INTEGER
);
```

Insert:

```sql
INSERT INTO accounts
VALUES
(1, 'Aman', 5000),
(2, 'Riya', 2000);
```

Start a transaction:

```sql
BEGIN;
```

Update:

```sql
UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;
```

Inspect:

```sql
SELECT * FROM accounts;
```

Now rollback:

```sql
ROLLBACK;
```

Inspect again:

```sql
SELECT * FROM accounts;
```

### Investigation

Explain:

1. Why did the first update appear inside the transaction? 🧠
2. What did ROLLBACK do? 🔄
3. Why did the original balance return? 💰
4. What would COMMIT have done instead? 🔐

---

# 38. Practical Lab 02 — Explore WAL Mode 📝

Open a database:

```bash
sqlite3 wal_lab.db
```

Enable WAL:

```sql
PRAGMA journal_mode = WAL;
```

Check:

```sql
PRAGMA journal_mode;
```

Create a table:

```sql
CREATE TABLE messages (
    message_id INTEGER PRIMARY KEY,
    message TEXT
);
```

Insert:

```sql
INSERT INTO messages(message)
VALUES ('Hello SQLite WAL');
```

Now inspect the database directory from another terminal. 🔍

You may observe:

```text
wal_lab.db
wal_lab.db-wal
wal_lab.db-shm
```

Exact file presence and lifetime depend on active connections, checkpointing and SQLite behaviour. 🔬

### Your mission

1. Explain the role of each file. 🧠
2. Explain why committed changes may exist in the WAL. 📝
3. Explain checkpointing. 🔄
4. Investigate WAL growth under an active reader. 👀

---

# 39. Practical Lab 03 — Two-Connection Concurrency Experiment 👥

Create a Python file:

`concurrency_lab.py`

```python
import sqlite3

db_path = "concurrency_lab.db"

connection = sqlite3.connect(db_path)

connection.execute("""
CREATE TABLE IF NOT EXISTS counter (
    id INTEGER PRIMARY KEY,
    value INTEGER NOT NULL
)
""")

connection.execute("""
INSERT OR IGNORE INTO counter(id, value)
VALUES (1, 0)
""")

connection.commit()
connection.close()

reader = sqlite3.connect(db_path, timeout=5)
writer = sqlite3.connect(db_path, timeout=5)

reader.execute("PRAGMA journal_mode = WAL")

reader.execute("BEGIN")

print(
    "Reader snapshot:",
    reader.execute(
        "SELECT value FROM counter WHERE id = 1"
    ).fetchone()
)

writer.execute("BEGIN IMMEDIATE")

writer.execute("""
UPDATE counter
SET value = value + 1
WHERE id = 1
""")

writer.commit()

print(
    "Reader still sees:",
    reader.execute(
        "SELECT value FROM counter WHERE id = 1"
    ).fetchone()
)

reader.commit()

print(
    "New reader transaction sees:",
    reader.execute(
        "SELECT value FROM counter WHERE id = 1"
    ).fetchone()
)

reader.close()
writer.close()
```

### What should you investigate? 🔬

- Why can the writer commit while the reader has an existing snapshot in WAL mode? 🧠
- Why does the existing reader continue seeing its snapshot? 👀
- Why can a later read observe the new value? 🔄

Run the experiment and record your actual output. 📚

---

# 40. Practical Lab 04 — Integrity and Recovery Investigation 🩺

Create a database and insert sample data. 📦

Run:

```sql
PRAGMA integrity_check;
```

Then:

```sql
PRAGMA quick_check;
```

Then:

```sql
PRAGMA foreign_key_check;
```

Record the results. 📝

Understand which checks investigate structural integrity and which investigate relational constraints. 🔍

Do not deliberately corrupt your primary database for this exercise. 🚨

Use a disposable copy if you later study corruption-recovery behaviour. 🛡️

---

# 41. Practical Lab 05 — Online Backup and Restore 🛡️

Create:

`backup_lab.py`

```python
import sqlite3

source = sqlite3.connect("transaction_lab.db")
destination = sqlite3.connect("transaction_backup.db")

source.backup(destination)

destination.close()
source.close()

backup = sqlite3.connect("transaction_backup.db")

print(
    backup.execute(
        "PRAGMA integrity_check"
    ).fetchall()
)

backup.close()
```

Investigate:

1. Was the backup created? 📁
2. Can it be opened independently? 🔍
3. Does integrity_check report success? 🩺
4. Are the expected records present? 📊

A successful backup exercise should include a restoration or independent-open test, not merely a file-existence check. 🔐

---

# 42. Real-World Case Study — DHritii Local-First Database Architecture 📱

Imagine DHritii Companion OS supports offline operation. 🧠

A user may:

- Create learning notes. 📝
- Complete a lesson. 🎓
- Save a task. 📌
- Queue a synchronisation request. 🔄
- Update local preferences. ⚙️

SQLite can support device-local data management. 📦

A conceptual local database might contain:

```sql
CREATE TABLE learning_progress (
    progress_id INTEGER PRIMARY KEY,
    course_id TEXT NOT NULL,
    lesson_id TEXT NOT NULL,
    completed INTEGER NOT NULL
        CHECK (completed IN (0, 1)),
    updated_at INTEGER NOT NULL
);
```

And:

```sql
CREATE TABLE sync_queue (
    queue_id INTEGER PRIMARY KEY,
    operation_id TEXT NOT NULL UNIQUE,
    operation_type TEXT NOT NULL,
    payload TEXT NOT NULL,
    status TEXT NOT NULL,
    created_at INTEGER NOT NULL
);
```

## 42.1 Why transactions matter

Imagine completing a lesson and adding a sync-queue item. 🔄

Both changes should be coordinated. 🧠

Conceptually:

```text
USER COMPLETES LESSON
         |
         v
BEGIN TRANSACTION
         |
    +----+----+
    |         |
    v         v
UPDATE     ADD SYNC
PROGRESS   QUEUE ITEM
    |         |
    +----+----+
         |
         v
      COMMIT
```

If one operation fails, the application should avoid committing an inconsistent local state. 🔐

## 42.2 Why WAL may help

The application may have active readers while background workers update local data. 👀

WAL mode can improve reader/writer coexistence. 🚀

However, the application must still coordinate writers and manage transactions appropriately. ⚠️

## 42.3 Why idempotency matters

A synchronisation request may be retried after a network interruption. 🌐

If the same operation is applied twice, the result should not accidentally duplicate business actions. 🔐

An operation ID and appropriate server-side idempotency strategy can help. 🧠

SQLite provides local persistence, but it does not automatically solve distributed synchronisation. ⚠️

---

# 43. Common SQLite Engineering Mistakes 🚨

## Mistake 1 — Assuming WAL supports multiple writers

WAL improves reader/writer coexistence but still permits only one active writer per database file. ⚠️

## Mistake 2 — Deleting the WAL file manually

The WAL may contain committed changes that have not yet been checkpointed. 🚨

Do not manually delete active database-related files. 🛑

## Mistake 3 — Keeping transactions open too long

Long-running transactions can increase lock contention and interfere with checkpoint progress. ⏳

## Mistake 4 — Using synchronous OFF without understanding the risks

Reduced synchronisation can weaken durability guarantees. ⚠️

## Mistake 5 — Assuming COMMIT always succeeds

A commit can fail because of locking, I/O or other database errors. 🚨

Applications must handle errors correctly. 🔐

## Mistake 6 — Copying active database files carelessly

A main database file alone may not contain all committed changes in WAL mode. ⚠️

Use a supported backup method. 🛡️

## Mistake 7 — Treating integrity_check as a business-rule validator

A structurally healthy database can still contain logically incorrect application data. 🧠

## Mistake 8 — Using VACUUM as a routine performance shortcut

VACUUM has resource and operational costs. ⚙️

Use it for a justified maintenance objective. 🧹

## Mistake 9 — Assuming every SQLITE_BUSY means the database is corrupted

Busy errors generally indicate a concurrency or locking condition, not structural corruption. 🔐

## Mistake 10 — Assuming SQLite is unsuitable for every concurrent application

SQLite can support substantial real-world workloads when the access pattern and concurrency requirements fit its architecture. 🐍

---

# 44. AKTU Examination Preparation 🎓

## Important short-answer questions

1. Define a database transaction. 🔄
2. Explain ACID properties. 🏛️
3. What is a rollback journal? 📒
4. What is Write-Ahead Logging? 📝
5. Define checkpointing. 🔄
6. What is a WAL frame? 📦
7. Differentiate rollback journal and WAL. ⚖️
8. Explain SQLite transaction modes. 🚦
9. What is autocommit mode? 🧠
10. What is SQLITE_BUSY? 🚨
11. Define crash recovery. 🛡️
12. What is VACUUM? 🧹
13. Explain PRAGMA synchronous. 🔐
14. What is a hot journal? 📒
15. Explain the purpose of integrity_check. 🩺

## Important long-answer questions

1. Explain SQLite storage architecture with a suitable diagram. ⚙️
2. Explain SQLite database file format and page organisation. 📦
3. Explain B-Tree page structures and overflow pages. 🌳
4. Explain ACID properties using a banking transaction. 🏦
5. Explain rollback-journal-based recovery. 📒
6. Explain WAL architecture and checkpointing. 📝
7. Compare rollback-journal and WAL modes. ⚖️
8. Explain SQLite locking and concurrency behaviour. 🔐
9. Explain crash recovery in SQLite. 💥
10. Explain database backup and integrity checking. 🛡️

---

# 45. GATE-Oriented Practice 🧠

## Question 1 — ACID

Which ACID property ensures that a transaction is treated as an all-or-nothing operation? 🤔

A. Consistency  
B. Atomicity  
C. Isolation  
D. Durability

**Answer: B — Atomicity** 🎯

## Question 2 — WAL

What is the primary idea behind Write-Ahead Logging? 🤔

A. Always overwrite the database page before recording changes.  
B. Record modified database-page content in the WAL before checkpointing it into the main database.  
C. Disable transactions.  
D. Store every query in memory forever.

**Answer: B** 🎯

## Question 3 — SQLite concurrency

Which statement is correct about SQLite WAL mode? 🧠

A. It allows unlimited simultaneous writers.  
B. It eliminates the need for transactions.  
C. It allows readers to coexist with a writer in many situations.  
D. It removes database locking completely.

**Answer: C** 🎯

## Question 4 — Transaction commands

Which command permanently commits the current transaction if successful? 🤔

A. BEGIN  
B. ROLLBACK  
C. COMMIT  
D. SAVEPOINT

**Answer: C — COMMIT** 🎯

## Question 5 — Recovery

Which SQLite mechanism can restore original database-page contents after an interrupted rollback-journal transaction? 🤔

A. Hot-journal recovery  
B. UNION  
C. GROUP BY  
D. CREATE INDEX

**Answer: A** 🎯

## Question 6 — WAL maintenance

Which operation transfers committed WAL content into the main database file? 🤔

A. VACUUM  
B. Checkpoint  
C. SELECT  
D. ANALYZE

**Answer: B — Checkpoint** 🎯

---

# 46. Final L1 Capstone — Build a Reliable SQLite Application 🏆

Now we combine everything from all five SQLite L1 modules. 🚀

## Project name

**DHritii Local Data Reliability Engine** 🐍

## Objective

Build a small local-first application database that can store data, process queries, enforce integrity and recover from normal transaction failures. 🔐

## Required components

```text
dhritii-local-data-engine/
|
+-- database/
|   +-- companion.db
|
+-- sql/
|   +-- schema.sql
|   +-- indexes.sql
|   +-- queries.sql
|   +-- triggers.sql
|
+-- src/
|   +-- database.py
|   +-- transactions.py
|   +-- backup.py
|   +-- repository.py
|
+-- experiments/
|   +-- typing.md
|   +-- query-plans.md
|   +-- transactions.md
|   +-- wal.md
|   +-- concurrency.md
|
+-- tests/
|   +-- test_integrity.py
|   +-- test_transactions.py
|   +-- test_queries.py
|   +-- test_backup.py
|
+-- docs/
|   +-- architecture.md
|   +-- recovery-plan.md
|   +-- design-decisions.md
|
+-- README.md
```

## Functional requirements 🎯

1. Create a relational schema. 🧩
2. Use appropriate SQLite data types and constraints. 🔐
3. Implement CRUD operations. 📝
4. Implement parameterised queries. 🛡️
5. Create suitable indexes. 🔍
6. Inspect query plans. 🔬
7. Implement transaction-based operations. 🔄
8. Enable and investigate WAL mode. 📝
9. Test concurrent readers and writers. 👥
10. Implement database backup. 🛡️
11. Run integrity checks. 🩺
12. Document recovery procedures. 📚

## Reliability requirements

Your implementation must demonstrate:

- No partial transaction when an expected operation fails. 🔐
- Correct handling of insufficient account balance. 💰
- Correct handling of missing records. 🔍
- Correct rollback behaviour. 🔄
- Safe parameterised SQL. 🛡️
- Verified backup creation. 📦
- Appropriate handling of busy conditions. ⏳

## Evidence-based completion

You must provide actual:

- SQL statements. 📚
- Test results. 🧪
- Query-plan output. 🔍
- Transaction experiments. 🔄
- Backup verification. 🛡️
- Design explanations. 🧠

Reading the module alone does not establish practical mastery. 🎯

---

# 47. Complete SQLite L1 — What Have We Learned? 🏆

Congratulations! ❤️

We have completed the five-module conceptual foundation for SQLite. 🐍

Let's revisit the journey. 🚀

## Module 01 — Database Foundations and Architecture 🏛️

We learned:

- What databases are. 🧠
- What DBMS means. 📚
- Embedded database architecture. 📦
- SQLite's internal components. ⚙️
- Database ecosystem and use cases. 🌍

## Module 02 — Relational Theory and Data Modelling 🧩

We learned:

- Relations and tuples. 📊
- Keys and constraints. 🔑
- Functional dependencies. 🧠
- ER modelling. 🗺️
- Normalisation. 📚
- Relational algebra. 🔬

## Module 03 — Data Types and SQL Semantics 📝

We learned:

- Dynamic typing. 🐍
- Storage classes. 🔢
- Type affinity. 🧩
- NULL semantics. 🕳️
- SQL expressions. 🧮
- Joins, CTEs and window functions. 🔗

## Module 04 — Query Planning and Indexing 🔍

We learned:

- Query processing. ⚙️
- VDBE. 🤖
- Database pages. 📦
- B-Trees. 🌳
- Rowid. 🔑
- Index engineering. 🔍
- Query plans. 📊

## Module 05 — Storage and Transaction Reliability 🔐

We learned:

- Storage engine architecture. 📦
- Database file internals. 📁
- ACID properties. 🏛️
- Rollback journals. 📒
- WAL. 📝
- Checkpointing. 🔄
- Locking and concurrency. 🔐
- Crash recovery. 💥
- Backup and integrity. 🛡️

---

# 48. SQLite L1 Mastery Checklist 🎯

## Conceptual understanding

- [ ] Explain SQLite's embedded architecture. 🧠
- [ ] Explain its database file structure. 📁
- [ ] Understand the five storage classes. 🔢
- [ ] Explain type affinity. 🧩
- [ ] Understand relational modelling. 📚
- [ ] Explain normalisation. 🧠
- [ ] Understand SQL query semantics. 🔍
- [ ] Explain B-Tree structures. 🌳
- [ ] Understand rowid and WITHOUT ROWID. 🔑
- [ ] Explain index structures. 🔍
- [ ] Understand query planning. ⚙️
- [ ] Explain ACID properties. 🏛️
- [ ] Understand rollback journals. 📒
- [ ] Explain WAL. 📝
- [ ] Understand checkpointing. 🔄
- [ ] Explain SQLite concurrency. 👥
- [ ] Understand crash recovery. 💥
- [ ] Explain backup and integrity checks. 🛡️

## Practical understanding

- [ ] Create and inspect a SQLite database. 🗄️
- [ ] Create relational schemas. 🧩
- [ ] Execute complex SQL queries. 🔍
- [ ] Investigate storage classes. 🔬
- [ ] Create and inspect indexes. 🌳
- [ ] Read EXPLAIN QUERY PLAN output. 📊
- [ ] Execute transactions. 🔄
- [ ] Reproduce rollback behaviour. 🧪
- [ ] Enable WAL mode. 📝
- [ ] Investigate concurrent readers and writers. 👥
- [ ] Create and verify backups. 🛡️
- [ ] Complete the final capstone. 🏆

---

# 49. Bridge to SQLite L2 — IMPLEMENT 🚀

Now comes an important transition. 🧠

L1 taught us how SQLite works conceptually. 📚

L2 will teach us to implement real database-backed systems using SQLite. 🛠️

We will move from understanding to execution. 🚀

The next level will cover:

1. SQLite Installation, Development Environment and Configuration. 🧰
2. Database Administration, Connection Management and Security Boundaries. 🔐
3. Schema, Data Modelling, Constraints and Database Implementation. 🧩
4. SQL Programming, Application Integration and Transaction Engineering. ⚙️
5. Testing, Performance, Backup, Recovery and Deployment Capstone. 🏆

The goal is to build independently working SQLite applications, not merely execute isolated SQL commands. 🧠

---

# Final Message ❤️

A database is not just a place where information sits. 🧠

It is an engineered system that must preserve correctness while handling reads, writes, failures, concurrency and storage constraints. 🔐

A transaction must be complete. 🔄

A committed change must be protected. 💾

A failed operation must not silently destroy consistency. 🛡️

A database engineer must understand not only how to store information, but also how to protect it when everything around the database goes wrong. 🚀

**SQLite L1 learning material: COMPLETE.** 🏆

Aur bhai, ab tum sirf SQL commands likhne wale developer nahi ban rahe — tum database ke andar chalne wali machinery ko samajhne wale engineer ban rahe ho. 😂❤️
