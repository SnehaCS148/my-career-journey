# 🧠 REDIS LEVEL 01 — MODULE 03
# Redis Data Structures and Core Mechanisms

> **Level:** Redis L01 — Understand  
> **Module:** M03 — Data Structures and Core Mechanisms  
> **Difficulty:** Beginner → Intermediate → Advanced  
> **Primary Focus:** Redis data types, operations, complexity, internal representations, atomicity, data modelling and real-world engineering.

---

# 🌸 00 — WELCOME TO THE REDIS DATA STRUCTURE LAB

Bhai, imagine karo tum ek huge digital warehouse ke manager ho. 📦

Tumhare paas alag-alag types ka data aata hai:

- Student ka naam.
- Student ki profile.
- Recently viewed courses.
- Unique registered students.
- Leaderboard rankings.
- Real-time activity events.
- User attendance information.
- Approximate visitor counts.
- Geographic coordinates.

Ab question:

Kya tum sab kuch ek hi type ke storage box mein rakhoge?

Obviously nahi!

Naam aur profile alag tarah se organise honge. Ranking aur unique users ka data bhi alag tarah se organise hoga.

Exactly isi problem ko solve karne ke liye Redis different data structures provide karta hai.

## 00.1 Redis Data Structure Universe

```text
                         REDIS
                           |
                   DATA STRUCTURES
                           |
       ┌───────────────────┼────────────────────┐
       |                   |                    |
   BASIC TYPES         COLLECTIONS          SPECIALISED
       |                   |                    |
       |                   |                    |
    STRINGS              HASHES               BITMAPS
                         LISTS                BITFIELDS
                         SETS                 HYPERLOGLOG
                      SORTED SETS             GEO
                        STREAMS
                           |
                    CORE MECHANISMS
                           |
             ┌─────────────┼──────────────┐
             |             |              |
          ATOMICITY     COMPLEXITY     DATA MODELLING
             |             |              |
          TRANSACTIONS  PERFORMANCE     REAL SYSTEMS
          LUA / FCALL   MEMORY          TRADE-OFFS
```

## 00.2 Learning philosophy

Har data structure ko hum 8 questions ke through samjhenge:

1. What is it?
2. Why does it exist?
3. How does it work?
4. Which commands operate on it?
5. What is its time complexity?
6. What happens internally?
7. Where is it used in industry?
8. When should we NOT use it?

## 00.3 Before starting: Redis data type versus internal encoding

Ek extremely important concept.

Redis mein logical data type aur internal encoding same cheez nahi hain.

Example:

```redis
SET student:101:name Aman
TYPE student:101:name
OBJECT ENCODING student:101:name
```

Possible conceptual output:

```text
TYPE:
string

OBJECT ENCODING:
embstr
```

Yahan:

- `string` logical data type hai.
- `embstr` internal representation hai.

Redis logical data types ko efficiently represent karne ke liye different internal encodings use kar sakta hai.

Internal implementation Redis versions ke saath change ho sakti hai.

**Golden rule:** Application design logical data type ke basis par karo. Internal encoding ko performance aur learning investigation ke liye inspect karo, us par application correctness depend mat karao.

---

# 📚 D01 — REDIS STRINGS

## 01.1 String kya hoti hai?

String characters ya bytes ka sequence hota hai.

Example:

```text
Aman
Redis
Hello World
12345
```

Programming mein String ka use text represent karne ke liye hota hai.

Redis mein String data type isse zyada powerful hai.

Redis String binary-safe hoti hai aur different kinds of data store kar sakti hai.

Examples:

- Text.
- Numbers represented as text.
- Serialized JSON.
- Binary data.
- Counters.
- Tokens.
- Encoded application information.

## 01.2 Real-life analogy

Imagine ek labelled storage box.

```text
┌─────────────────────────────┐
│ KEY: student:101:name       │
├─────────────────────────────┤
│ VALUE: Aman                 │
└─────────────────────────────┘
```

Key identifies the box.

Value is the content.

Redis String follows this key-value model.

## 01.3 SET command

Syntax:

```redis
SET key value
```

Example:

```redis
SET student:101:name Aman
```

Response:

```text
OK
```

Now retrieve:

```redis
GET student:101:name
```

Output:

```text
"Aman"
```

### Understanding the operation

```text
SET student:101:name Aman
           |
           v
      Find/Create Key
           |
           v
      Store Value
           |
           v
       Return OK
```

## 01.4 GET command

```redis
GET student:101:name
```

Returns the stored String value.

If key does not exist:

```redis
GET student:999:name
```

The result is a null response.

Important:

Redis distinguishes a missing key from a String containing an empty value.

## 01.5 Updating values

```redis
SET student:101:name Aman
SET student:101:name Aman Singh
GET student:101:name
```

The latest SET replaces the existing value.

## 01.6 SET options

Redis SET supports useful options.

### Expiration

```redis
SET otp:101 482193 EX 120
```

Key expires after 120 seconds.

### Millisecond expiration

```redis
SET otp:101 482193 PX 30000
```

Key expires after 30,000 milliseconds.

### Only create if absent

```redis
SET lock:payment:9001 processing NX
```

`NX` means set only if the key does not already exist.

### Only update if present

```redis
SET student:101:name Aman XX
```

`XX` means set only if the key already exists.

### Return previous value

```redis
SET student:101:name Riya GET
```

This can return the previous value while updating the key, subject to command semantics and server version.

## 01.7 Numeric operations

Redis Strings can represent integer and floating-point numbers.

Example:

```redis
SET views:article:101 100
INCR views:article:101
GET views:article:101
```

Result:

```text
101
```

### INCR

```redis
INCR counter
```

Increments an integer value by one.

### DECR

```redis
DECR counter
```

Decrements an integer value by one.

### INCRBY

```redis
INCRBY counter 10
```

Adds 10.

### DECRBY

```redis
DECRBY counter 5
```

Subtracts 5.

### INCRBYFLOAT

```redis
SET balance:demo 100.50
INCRBYFLOAT balance:demo 10.25
```

Adds a floating-point increment.

**Important:** Floating-point arithmetic follows numeric representation rules. Do not treat it as exact decimal financial arithmetic.

For money, integer minor units such as paise or an appropriate decimal representation in the application are usually safer.

## 01.8 String operations

### APPEND

```redis
SET message "Hello"
APPEND message " Redis"
GET message
```

Result:

```text
Hello Redis
```

### STRLEN

```redis
STRLEN message
```

Returns the String length in bytes.

This is important for UTF-8 text: byte length and visible character count can differ.

### GETRANGE

```redis
SET language "Redis Database"
GETRANGE language 0 4
```

Returns the specified byte range.

### SETRANGE

```redis
SETRANGE language 0 "Hello"
```

Replaces a range of bytes.

Be careful with offsets and binary data.

### MSET

```redis
MSET user:101:name Aman user:102:name Riya
```

Stores multiple key-value pairs in one command.

### MGET

```redis
MGET user:101:name user:102:name
```

Retrieves multiple String values.

## 01.9 String complexity

| Command | Typical Time Complexity |
|---|---:|
| GET | O(1) |
| SET | O(1), excluding value-size-dependent work |
| INCR | O(1) |
| DECR | O(1) |
| APPEND | O(1) amortized, with possible allocation/copying costs |
| STRLEN | O(1) |
| GETRANGE | O(N), where N is returned range size |
| SETRANGE | Depends on affected size and allocation |
| MGET | O(N), where N is number of requested keys |

Complexity notation describes algorithmic growth, not an exact time guarantee.

## 01.10 String use cases

| Application | Redis String Use |
|---|---|
| Session management | Session token |
| Caching | Serialized response |
| Rate limiting | Request counter |
| Analytics | Simple counters |
| Feature flags | Small configuration values |
| OTP system | Temporary verification value |
| Distributed coordination | Carefully designed lock token |

## 01.11 When NOT to use Strings

Suppose you store:

```text
student:101:profile
```

as one giant JSON String.

That may work.

But if you frequently need to update individual profile fields, a Hash or another model may be more suitable.

Choose based on access patterns, update requirements, data size and application complexity.

---

# 📚 D02 — REDIS HASHES

## 02.1 Hash kya hota hai?

A Hash stores field-value pairs under one Redis key.

Imagine a student profile.

```text
Student 101
  |
  ├── name: Aman
  ├── branch: CSE
  ├── year: 2
  └── college: ABC
```

A Redis Hash can represent this structure.

## 02.2 Visual model

```text
KEY: student:101
       |
       v
┌──────────────────────────┐
│ name    -> Aman          │
│ branch  -> CSE           │
│ year    -> 2             │
│ college -> ABC           │
└──────────────────────────┘
```

One Redis key.

Multiple fields.

## 02.3 HSET

Syntax:

```redis
HSET key field value
```

Example:

```redis
HSET student:101 name Aman
HSET student:101 branch CSE
HSET student:101 year 2
```

Multiple fields:

```redis
HSET student:101 name Aman branch CSE year 2
```

## 02.4 HGET

```redis
HGET student:101 name
```

Returns:

```text
Aman
```

## 02.5 HGETALL

```redis
HGETALL student:101
```

Returns all fields and values.

Useful for small or reasonably sized Hashes.

For very large Hashes, retrieving everything at once can become expensive.

## 02.6 HKEYS and HVALS

```redis
HKEYS student:101
```

Returns field names.

```redis
HVALS student:101
```

Returns field values.

## 02.7 HEXISTS

```redis
HEXISTS student:101 name
```

Checks whether a field exists.

## 02.8 HDEL

```redis
HDEL student:101 year
```

Deletes a field.

## 02.9 HLEN

```redis
HLEN student:101
```

Returns the number of fields.

## 02.10 Numeric Hash operations

```redis
HSET student:101 points 100
HINCRBY student:101 points 10
```

Now points become 110.

For floating-point increments:

```redis
HINCRBYFLOAT student:101 rating 0.5
```

## 02.11 HSCAN

```redis
HSCAN student:101 0
```

Iterates through fields incrementally.

Useful when a Hash contains many fields.

## 02.12 Hash complexity

| Command | Typical Complexity |
|---|---:|
| HSET | O(1) per field, amortized |
| HGET | O(1) |
| HDEL | O(1) per field, average |
| HEXISTS | O(1) |
| HLEN | O(1) |
| HGETALL | O(N) |
| HKEYS | O(N) |
| HVALS | O(N) |
| HSCAN | O(1) per call on average, O(N) for full iteration |
| HINCRBY | O(1) |

N generally represents the number of fields or returned elements.

## 02.13 Hash versus JSON String

Suppose you want to store:

```json
{
  "name": "Aman",
  "branch": "CSE",
  "year": 2
}
```

Option A: JSON inside a String.

```redis
SET student:101 '{"name":"Aman","branch":"CSE","year":2}'
```

Option B: Redis Hash.

```redis
HSET student:101 name Aman branch CSE year 2
```

Comparison:

| Requirement | String with JSON | Hash |
|---|---|---|
| Store complete document | Yes | Yes, as fields |
| Update one field | Application usually rewrites document | Direct field update |
| Read one field | Application parses JSON | HGET |
| Nested objects | Natural JSON support | Requires modelling |
| Atomic field update | Requires application strategy or script | Native field command |
| Rich JSON querying | Not by ordinary String commands | Not by Hash commands |

RedisJSON is a separate Redis capability available through supported Redis distributions or modules. It offers JSON-specific operations.

## 02.14 Hash use cases

- User profiles.
- Product attributes.
- Application configuration.
- Small structured records.
- Counters grouped under one entity.

## 02.15 Hash design warning

A Hash is not automatically the best model for every object.

Think about:

- Number of fields.
- Update frequency.
- Access patterns.
- Need for nested data.
- Field expiration requirements.
- Data size.

Some Redis versions provide field-level expiration capabilities for Hashes. Check the deployed server version and command support before relying on them.

---

# 📚 D03 — REDIS LISTS

## 03.1 What is a List?

A List is an ordered collection of elements.

Imagine a line of students waiting for admission.

```text
FRONT
  |
  v
[Aman] -> [Riya] -> [Kabir] -> [Sneha]
                                  |
                                 END
```

Order matters.

Duplicate values are allowed.

## 03.2 Redis List characteristics

- Ordered.
- Duplicate elements allowed.
- Supports insertion and removal at both ends.
- Supports indexed access.
- Useful for queue-like workflows.

## 03.3 LPUSH

Adds elements to the left side.

```redis
LPUSH notifications Aman Riya Kabir
```

Conceptual result:

```text
Kabir -> Riya -> Aman
```

Why reversed?

Because each new argument is pushed onto the left side in order.

## 03.4 RPUSH

Adds elements to the right side.

```redis
RPUSH notifications Aman Riya Kabir
```

Conceptual result:

```text
Aman -> Riya -> Kabir
```

## 03.5 LPOP

Removes and returns the leftmost element.

```redis
LPOP notifications
```

## 03.6 RPOP

Removes and returns the rightmost element.

```redis
RPOP notifications
```

## 03.7 LRANGE

```redis
LRANGE notifications 0 -1
```

Returns the complete List.

Example:

```redis
LRANGE notifications 0 2
```

Returns elements at indexes 0 through 2.

Negative indexes count from the end.

## 03.8 LLEN

```redis
LLEN notifications
```

Returns List length.

## 03.9 LINDEX

```redis
LINDEX notifications 0
```

Returns the element at index 0.

## 03.10 LSET

```redis
LSET notifications 0 "New notification"
```

Updates the element at the specified index.

## 03.11 LREM

```redis
LREM notifications 1 Aman
```

Removes one matching occurrence according to the command's count rules.

Count behaviour:

- Positive count: scan from left to right.
- Negative count: scan from right to left.
- Zero: remove all matching elements.

## 03.12 LTRIM

```redis
LTRIM notifications 0 9
```

Keeps only elements from index 0 through 9.

Useful for maintaining a limited-length recent activity list.

Example:

```redis
LPUSH recent:activities "Opened Redis course"
LTRIM recent:activities 0 99
```

This pattern keeps up to 100 entries.

## 03.13 Queue implementation

A queue follows FIFO:

First In, First Out.

```text
ENQUEUE:
A -> B -> C

DEQUEUE:
Remove A first.
```

Redis List can model a basic queue.

Producer:

```redis
RPUSH tasks task-1
RPUSH tasks task-2
RPUSH tasks task-3
```

Consumer:

```redis
LPOP tasks
```

Result:

```text
task-1
```

## 03.14 Blocking queues

Normal LPOP returns immediately.

What if no task exists?

A worker may need to wait.

Redis provides blocking List operations.

Example:

```redis
BLPOP tasks 0
```

The client waits until an element is available.

Timeout 0 means wait indefinitely.

A producer can add work:

```redis
RPUSH tasks task-1
```

The blocked consumer can receive it.

## 03.15 Reliable queue warning

A simple:

```redis
BLPOP tasks 0
```

removes the task when returned.

If the worker crashes after receiving the task but before processing it, the task can be lost from the queue.

For stronger delivery handling, study:

- BLMOVE.
- LMOVE.
- Processing lists.
- Acknowledgement workflows.
- Redis Streams consumer groups.

Example conceptual reliable-list workflow:

```text
PENDING QUEUE
     |
     v
MOVE TASK ATOMICALLY
     |
     v
PROCESSING QUEUE
     |
     v
WORKER PROCESSES TASK
     |
     v
SUCCESS?
  /       \
YES       NO
 |         |
REMOVE    RETRY / RECOVER
```

## 03.16 List complexity

| Command | Typical Complexity |
|---|---:|
| LPUSH | O(1) per element |
| RPUSH | O(1) per element |
| LPOP | O(1) |
| RPOP | O(1) |
| LLEN | O(1) |
| LINDEX | O(N) |
| LRANGE | O(S+N), where S is starting offset and N is returned elements |
| LSET | O(N) |
| LREM | O(N+M) |
| LTRIM | O(N), depending on removed elements |

## 03.17 List use cases

- Recent activity.
- Simple task queues.
- Notification history.
- Recent searches.
- Ordered event history.
- Small feed buffers.

## 03.18 When NOT to use Lists

If you need:

- Consumer groups.
- Message acknowledgement.
- Pending-message inspection.
- Stream IDs.
- Rich message delivery workflows.

Redis Streams may be more appropriate.

If you need ranking by score, use Sorted Sets instead.

---

# 📚 D04 — REDIS SETS

## 04.1 What is a Set?

A Set is an unordered collection of unique elements.

Imagine a college's registered student list.

If Aman registers twice, the college should not count him as two unique students.

A Set prevents duplicate members.

```text
SET:
{Aman, Riya, Kabir}
```

Adding Aman again does not create another Aman entry.

## 04.2 SADD

```redis
SADD registered:students Aman
SADD registered:students Riya
SADD registered:students Kabir
```

Multiple members:

```redis
SADD registered:students Aman Riya Kabir
```

## 04.3 SMEMBERS

```redis
SMEMBERS registered:students
```

Returns all members.

Remember: Set ordering is not guaranteed.

## 04.4 SISMEMBER

```redis
SISMEMBER registered:students Aman
```

Checks whether a member exists.

## 04.5 SCARD

```redis
SCARD registered:students
```

Returns the number of unique members.

## 04.6 SREM

```redis
SREM registered:students Aman
```

Removes a member.

## 04.7 SPOP

```redis
SPOP registered:students
```

Removes and returns one random member.

Be careful: this changes the Set.

## 04.8 SRANDMEMBER

```redis
SRANDMEMBER registered:students
```

Returns a random member without removing it.

## 04.9 Set mathematics

Sets are especially powerful because they support mathematical operations.

Imagine:

```text
COURSE A:
{Aman, Riya, Kabir}

COURSE B:
{Riya, Kabir, Sneha}
```

### Intersection

Common students:

```redis
SINTER course:A course:B
```

Result:

```text
{Riya, Kabir}
```

### Union

All unique students:

```redis
SUNION course:A course:B
```

Result:

```text
{Aman, Riya, Kabir, Sneha}
```

### Difference

Students in Course A but not Course B:

```redis
SDIFF course:A course:B
```

Result:

```text
{Aman}
```

## 04.10 Store set operations

Redis can store operation results.

```redis
SINTERSTORE common:students course:A course:B
```

Stores the intersection in a destination Set.

Similarly:

```redis
SUNIONSTORE all:students course:A course:B
SDIFFSTORE only:A course:A course:B
```

## 04.11 Set complexity

| Command | Typical Complexity |
|---|---:|
| SADD | O(1) per member, average |
| SREM | O(1) per member, average |
| SISMEMBER | O(1) |
| SCARD | O(1) |
| SMEMBERS | O(N) |
| SPOP | O(1) per returned member, with count-dependent work |
| SRANDMEMBER | Depends on count and sampling |
| SINTER | Depends on input Set sizes |
| SUNION | O(N) across input members |
| SDIFF | Depends on input Set sizes |

## 04.12 Set use cases

- Unique visitors.
- Unique registered users.
- Tags.
- Interests.
- User groups.
- Membership checks.
- Relationship analysis.
- Course enrolment.

## 04.13 Set versus List

| Property | List | Set |
|---|---|---|
| Ordering | Yes | No guaranteed order |
| Duplicates | Allowed | Not allowed |
| Index access | Yes | No |
| Membership lookup | Usually linear | Average O(1) |
| Mathematical operations | Not native | Yes |

## 04.14 Engineering challenge

You have:

```text
course:redis
course:python
course:java
```

Each key stores registered student IDs.

Find:

1. Students registered in all three courses.
2. Students registered in Redis and Python.
3. Students registered in Redis but not Java.
4. Total unique students across all courses.

Design commands using SINTER, SUNION and SDIFF.

---

# 📚 D05 — REDIS SORTED SETS

This is where Redis becomes a leaderboard engine. 🏆

## 05.1 What is a Sorted Set?

A Sorted Set stores unique members with associated scores.

Redis orders members according to their scores.

Imagine a gaming leaderboard:

| Player | Score |
|---|---:|
| Aman | 950 |
| Riya | 1200 |
| Kabir | 800 |

Redis Sorted Set can represent this naturally.

```text
KEY: leaderboard
      |
      ├── Aman  -> 950
      ├── Riya  -> 1200
      └── Kabir -> 800
```

## 05.2 ZADD

```redis
ZADD leaderboard 950 Aman
ZADD leaderboard 1200 Riya
ZADD leaderboard 800 Kabir
```

Multiple members:

```redis
ZADD leaderboard 950 Aman 1200 Riya 800 Kabir
```

## 05.3 ZRANGE

```redis
ZRANGE leaderboard 0 -1
```

Returns members in ascending score order by default.

To include scores:

```redis
ZRANGE leaderboard 0 -1 WITHSCORES
```

## 05.4 Reverse order

```redis
ZREVRANGE leaderboard 0 -1 WITHSCORES
```

Returns members in descending score order.

## 05.5 ZSCORE

```redis
ZSCORE leaderboard Aman
```

Returns Aman’s score.

## 05.6 ZRANK and ZREVRANK

```redis
ZRANK leaderboard Aman
```

Returns rank in ascending order.

```redis
ZREVRANK leaderboard Aman
```

Returns rank in descending order.

Ranks are zero-based.

This means the highest-ranked player commonly has reverse rank 0.

## 05.7 Increment score

```redis
ZINCRBY leaderboard 50 Aman
```

Adds 50 to Aman’s score.

## 05.8 ZCARD

```redis
ZCARD leaderboard
```

Returns total members.

## 05.9 ZCOUNT

```redis
ZCOUNT leaderboard 800 1000
```

Counts members whose scores fall in the specified range.

## 05.10 Score range query

```redis
ZRANGEBYSCORE leaderboard 800 1000 WITHSCORES
```

Returns members within the score range.

Modern Redis versions also support unified ZRANGE options for score-based queries.

Check command documentation for version-specific syntax.

## 05.11 Remove members

```redis
ZREM leaderboard Aman
```

Remove members by score range:

```redis
ZREMRANGEBYSCORE leaderboard -inf 500
```

## 05.12 Sorted Set internal mental model

Redis Sorted Sets use specialised internal structures.

At a high level, larger Sorted Sets commonly use a combination of:

- A dictionary for member-to-score lookup.
- A skip list for ordered score operations.

Smaller Sorted Sets may use a compact representation.

The exact representation depends on Redis version, configuration and data characteristics.

### What is a skip list?

Imagine a long row of houses.

Walking from house 1 to house 100 one house at a time is slow.

Now imagine express roads connecting selected houses.

```text
LEVEL 2:
1 ----------------------> 50 --------------------> 100

LEVEL 1:
1 ------> 20 ------> 50 ------> 80 ------> 100

LEVEL 0:
1 -> 10 -> 20 -> 30 -> 40 -> 50 -> 60 -> 70 -> 80 -> 90 -> 100
```

Higher levels allow faster navigation.

This is the basic idea behind a skip list.

It provides expected logarithmic search and update behaviour.

## 05.13 Sorted Set complexity

| Command | Typical Complexity |
|---|---:|
| ZADD | O(log N) per member |
| ZREM | O(log N) per member |
| ZSCORE | O(1) |
| ZCARD | O(1) |
| ZRANK | O(log N) |
| ZREVRANK | O(log N) |
| ZRANGE | O(log N + M) |
| ZRANGE by score | O(log N + M) |
| ZCOUNT | O(log N) |
| ZINCRBY | O(log N) |

N = number of members.

M = number of returned or affected members.

## 05.14 Real-world use cases

- Gaming leaderboards.
- Student ranking.
- Trending content.
- Priority ordering.
- Scheduled tasks.
- Top-N analytics.
- Popular product ranking.

## 05.15 Sorted Set versus Set

| Feature | Set | Sorted Set |
|---|---|---|
| Unique members | Yes | Yes |
| Scores | No | Yes |
| Ordering | Unordered | Score-based |
| Ranking | Not native | Native |
| Range queries | No score ranges | Yes |
| Typical membership lookup | O(1) average | O(log N) for ordered structure operations |

## 05.16 Leaderboard engineering challenge

Build a leaderboard with:

- 1,000 students.
- Dynamic scores.
- Top 10 ranking.
- Individual rank lookup.
- Score increment.
- Student removal.

Use:

```redis
ZADD
ZINCRBY
ZREVRANGE
ZREVRANK
ZSCORE
ZREM
```

Think about ties.

Redis uses member ordering as a tie-breaker for equal scores. If your application requires a different ranking policy, define it explicitly.

---

# 📚 D06 — REDIS STREAMS

Welcome to event-driven engineering. 🚀

## 06.1 What is a Stream?

A Stream is an append-oriented data structure that stores entries with unique IDs and field-value data.

Imagine an activity log:

```text
10:00 — Aman logged in
10:01 — Aman opened course
10:02 — Aman completed lesson
10:03 — Aman submitted quiz
```

A Stream can represent this kind of event history.

## 06.2 Stream mental model

```text
STREAM: student:activity
       |
       ├── ID 1 -> login event
       ├── ID 2 -> course opened
       ├── ID 3 -> lesson completed
       └── ID 4 -> quiz submitted
```

Each entry has an ID.

Each entry can contain multiple fields and values.

## 06.3 XADD

Syntax:

```redis
XADD key ID field value [field value ...]
```

Example:

```redis
XADD student:activity * event login student Aman
```

The `*` tells Redis to generate an entry ID.

Example ID format:

```text
1730000000000-0
```

Actual IDs depend on server time and sequence rules.

## 06.4 Read stream entries

```redis
XRANGE student:activity - +
```

Returns entries from beginning to end.

## 06.5 Read newest entries

```redis
XREVRANGE student:activity + -
```

Returns entries in reverse order.

## 06.6 XREAD

```redis
XREAD COUNT 10 STREAMS student:activity 0
```

Reads stream entries after the specified ID.

A blocking read:

```redis
XREAD BLOCK 5000 STREAMS student:activity $
```

Waits for new entries for up to the specified time.

`$` indicates interest in entries arriving after the current end of the Stream at the time the command is evaluated.

## 06.7 Stream trimming

Streams can grow continuously.

This creates a memory-management problem.

Redis supports trimming.

Example:

```redis
XADD student:activity MAXLEN ~ 1000 * event login
```

The approximate trim option helps Redis retain a bounded history efficiently.

Exact trimming behaviour depends on command options and Redis implementation.

## 06.8 Consumer groups

Imagine 1,000 events need processing by multiple workers.

Instead of every worker independently processing every event, a consumer group can distribute work.

```text
               STREAM
                  |
            CONSUMER GROUP
                  |
        ┌─────────┼─────────┐
        |         |         |
      Worker A Worker B Worker C
        |         |         |
      Events    Events    Events
```

## 06.9 Create consumer group

```redis
XGROUP CREATE student:activity workers 0 MKSTREAM
```

This creates a group named `workers`.

The `MKSTREAM` option creates the Stream if it does not exist.

## 06.10 XREADGROUP

```redis
XREADGROUP GROUP workers worker-1 COUNT 5 STREAMS student:activity >
```

Reads new entries for the consumer group.

`>` requests entries that have not yet been delivered to another consumer in that group.

## 06.11 Acknowledgement

After successful processing:

```redis
XACK student:activity workers 1730000000000-0
```

Acknowledgement tells Redis that the entry has been processed by the consumer group.

## 06.12 Pending entries

What if a worker receives an event and crashes before acknowledging it?

Redis tracks pending entries for the consumer group.

Useful commands:

```redis
XPENDING student:activity workers
```

This helps inspect pending delivery state.

## 06.13 Claiming abandoned work

A consumer can inspect and claim messages that were delivered to another consumer but remain pending.

Redis provides commands such as:

```redis
XCLAIM
XAUTOCLAIM
```

These are important for recovery workflows.

## 06.14 Stream delivery model

A simplified workflow:

```text
PRODUCER
   |
   v
XADD
   |
   v
REDIS STREAM
   |
   v
CONSUMER GROUP
   |
   v
WORKER RECEIVES EVENT
   |
   v
PROCESS EVENT
   |
   v
SUCCESS?
  /    \
YES    NO
 |      |
XACK   PENDING
         |
         v
     RECOVERY /
     CLAIMING
```

## 06.15 Important delivery semantics

Acknowledgement does not magically provide exactly-once business processing.

A worker may perform a business operation and crash before acknowledging the event.

Then the event might be delivered again.

Therefore, consumers should generally be designed to handle duplicate processing safely.

This is called idempotent processing.

## 06.16 Idempotency example

Suppose event:

```text
payment:9001:confirmed
```

If delivered twice, the application must avoid charging the customer twice.

A practical design may use:

- Unique event IDs.
- Idempotency keys.
- Processed-event tracking.
- Atomic business-state transitions.

## 06.17 Stream complexity

| Command | Typical Complexity |
|---|---:|
| XADD | O(1) amortized |
| XLEN | O(1) |
| XRANGE | O(log N + M) |
| XREVRANGE | O(log N + M) |
| XREAD | Depends on returned entries |
| XACK | O(1) per ID, with group lookup costs |
| XDEL | O(1) per ID, amortized |
| XPENDING | Depends on requested summary/detail |
| XCLAIM | Depends on claimed entries |
| XAUTOCLAIM | Depends on scanned/claimed pending entries |

N = Stream size.

M = returned entries.

## 06.18 Streams versus Lists

| Feature | List | Stream |
|---|---|---|
| Ordered entries | Yes | Yes |
| Entry IDs | No built-in event IDs | Yes |
| Consumer groups | No native equivalent | Yes |
| Acknowledgements | Must be designed | Supported |
| Pending message tracking | No native equivalent | Yes |
| Event history | Possible, but manual | Natural fit |

## 06.19 Real-world use cases

- Activity event logs.
- Background event processing.
- Notification pipelines.
- Audit event workflows.
- Distributed workers.
- Application integration.

---

# 📚 D07 — REDIS BITMAPS

## 07.1 What is a Bitmap?

A Bitmap is a way to represent information using individual bits.

A bit can contain only:

```text
0 or 1
```

Imagine attendance.

A student either attended or did not attend.

```text
Day 1 -> 1
Day 2 -> 0
Day 3 -> 1
Day 4 -> 1
Day 5 -> 0
```

This is a natural binary representation.

## 07.2 Visual representation

```text
ATTENDANCE

Day:     1  2  3  4  5  6  7
Bit:     1  0  1  1  0  1  1

Meaning:
         P  A  P  P  A  P  P

P = Present
A = Absent
```

## 07.3 SETBIT

Syntax:

```redis
SETBIT key offset value
```

Example:

```redis
SETBIT attendance:student:101 0 1
SETBIT attendance:student:101 1 0
SETBIT attendance:student:101 2 1
```

## 07.4 GETBIT

```redis
GETBIT attendance:student:101 0
```

Returns the bit at the specified offset.

## 07.5 BITCOUNT

```redis
BITCOUNT attendance:student:101
```

Counts the number of set bits.

In our attendance example, this can count present days.

## 07.6 BITPOS

```redis
BITPOS attendance:student:101 1
```

Finds the first position containing the requested bit.

## 07.7 BITOP

Bitmap operations include:

- AND.
- OR.
- XOR.
- NOT.

Example:

```redis
BITOP AND common:attendance attendance:student:101 attendance:student:102
```

This performs a bitwise AND between the source bitmaps and stores the result.

## 07.8 Bitmap use cases

- Daily attendance.
- Feature flags.
- Binary activity tracking.
- User activity by date.
- Compact Boolean state storage.

## 07.9 Memory advantage

A single bit represents one binary state.

Eight bits form one byte.

Therefore, a large number of binary states can be represented compactly.

But remember:

Redis stores values with additional metadata and key overhead.

Do not calculate total Redis memory using bit count alone.

## 07.10 Bitmap design challenge

Create a bitmap for 365 days of student attendance.

Design:

```text
Key:
attendance:student:101:2026

Offset:
Day number minus one
```

For example:

```redis
SETBIT attendance:student:101:2026 0 1
```

Represents attendance on the first day in your chosen calendar mapping.

Be careful about leap years, calendar boundaries and timezone rules in real applications.

---

# 📚 D08 — REDIS BITFIELDS

## 08.1 What is Bitfield?

Bitfield operations allow Redis to read and write integer values at specified bit offsets within a String.

This is useful when compact binary layouts are needed.

Imagine a small control panel.

```text
┌────────────────────────────┐
│ 8-bit field: status        │
│ 8-bit field: level         │
│ 16-bit field: score        │
└────────────────────────────┘
```

Different values occupy different bit ranges.

## 08.2 BITFIELD

Example:

```redis
BITFIELD game:player:101 SET u8 0 10
```

Conceptually:

- `u8` means unsigned 8-bit integer.
- Offset 0 selects the starting bit position.
- Value 10 is written.

Read:

```redis
BITFIELD game:player:101 GET u8 0
```

## 08.3 Signed versus unsigned integers

Unsigned 8-bit values:

```text
0 to 255
```

Signed 8-bit values:

```text
-128 to 127
```

Redis Bitfield supports signed and unsigned integer encodings.

## 08.4 INCRBY

```redis
BITFIELD game:player:101 INCRBY u8 0 5
```

Increments the field by five.

## 08.5 Overflow controls

Bitfield supports overflow behaviour.

Important options include:

- WRAP.
- SAT.
- FAIL.

Conceptually:

```text
WRAP -> Overflow wraps around.
SAT  -> Value saturates at the allowed boundary.
FAIL -> Operation fails.
```

Example:

```redis
BITFIELD game:player:101 OVERFLOW SAT INCRBY u8 0 300
```

The exact result depends on the field's bit width and current value.

## 08.6 Bitfield use cases

- Compact game state.
- Packed counters.
- Small bounded numeric fields.
- Memory-efficient flags and values.
- Protocol-like compact records.

## 08.7 When NOT to use Bitfields

Avoid Bitfields when:

- Data readability is more important than compactness.
- Fields require complex updates.
- Your team cannot easily maintain bit layouts.
- A normal Hash is sufficiently efficient.
- Data needs rich querying.

Compact representation is not automatically good engineering.

---

# 📚 D09 — REDIS HYPERLOGLOG

Now a very interesting data structure. 🧠

## 09.1 The unique counting problem

Suppose a website has:

```text
1,000,000 page visits
```

But you want to know:

```text
How many unique visitors?
```

A normal counter cannot answer this.

You need to track uniqueness.

A Set can track unique identifiers exactly, but a huge Set may consume significant memory.

HyperLogLog offers an approximate distinct-counting approach.

## 09.2 What is HyperLogLog?

HyperLogLog is a probabilistic data structure used for estimating the number of distinct elements in a dataset.

It trades exactness for memory efficiency.

Example:

```text
Unique visitors:
Estimated = 98,500
```

The actual count might be slightly different.

## 09.3 Why probabilistic?

Imagine a stadium.

You want to estimate how many different people attended an event.

Instead of keeping a complete identity record of every visitor, you use a statistical method based on observed patterns.

HyperLogLog uses hashing and probabilistic analysis to estimate cardinality.

## 09.4 What is cardinality?

Cardinality means the number of distinct elements in a collection.

Example:

```text
A = {Aman, Riya, Aman, Kabir}

Cardinality = 3
```

Because there are three unique elements.

## 09.5 PFADD

```redis
PFADD visitors:today user:101
PFADD visitors:today user:102
PFADD visitors:today user:101
```

Adds values to a HyperLogLog structure.

## 09.6 PFCOUNT

```redis
PFCOUNT visitors:today
```

Returns an approximate distinct count.

## 09.7 PFMERGE

```redis
PFMERGE visitors:combined visitors:today visitors:yesterday
```

Combines HyperLogLog structures.

Useful for combining approximate distinct-count datasets.

## 09.8 Exact Set versus HyperLogLog

| Feature | Set | HyperLogLog |
|---|---|---|
| Unique count | Exact | Approximate |
| Stores individual members | Yes | No, not as retrievable members |
| Membership check | Yes | Not supported as an exact member lookup |
| Memory | Depends on members | Compact fixed-size representation within configured limits |
| Main use | Exact membership | Approximate cardinality |

## 09.9 Important limitation

HyperLogLog cannot tell you which users were unique.

It estimates the number of unique values.

It is not a replacement for a Set when you need membership lookup.

## 09.10 Use cases

- Daily unique visitors.
- Unique search queries.
- Approximate active-user analytics.
- Large-scale distinct event counting.
- Traffic estimation.

## 09.11 Engineering challenge

A platform records millions of daily page visits.

Design an approximate unique visitor counter.

Questions:

1. Why not use a normal integer counter?
2. Why might a Set be expensive?
3. Why is HyperLogLog useful?
4. Why can it not support exact user membership checks?
5. When would an exact count be mandatory?

---

# 📚 D10 — REDIS GEOSPATIAL DATA

## 10.1 What is geospatial data?

Geospatial data represents locations on Earth.

Examples:

```text
Delhi:
Latitude  = 28.6139
Longitude = 77.2090
```

```text
Mumbai:
Latitude  = 19.0760
Longitude = 72.8777
```

Redis supports geospatial operations through Sorted Set-based mechanisms.

## 10.2 GEOADD

Syntax:

```redis
GEOADD key longitude latitude member
```

Example:

```redis
GEOADD college:locations 77.2090 28.6139 Delhi
GEOADD college:locations 72.8777 19.0760 Mumbai
```

Important:

Longitude comes first.

Latitude comes second.

Do not reverse them.

## 10.3 GEOPOS

```redis
GEOPOS college:locations Delhi
```

Returns the stored location coordinates.

## 10.4 GEODIST

```redis
GEODIST college:locations Delhi Mumbai km
```

Calculates the distance between two stored members.

## 10.5 GEOSEARCH

```redis
GEOSEARCH college:locations
  FROMLONLAT 77.2090 28.6139
  BYRADIUS 100 km
```

Searches for locations within a radius.

Redis also supports searching relative to an existing member.

## 10.6 Geospatial use cases

- Nearby stores.
- Nearby delivery locations.
- Campus location services.
- Location-based discovery.
- Nearby service providers.

## 10.7 Geospatial limitations

Redis geospatial support is useful, but it is not a complete GIS system.

For complex geographic workloads, you may need a specialised spatial database.

Also understand:

- Coordinate validation.
- Distance units.
- Earth model approximations.
- Boundary behaviour.
- Spatial indexing requirements.
- Geographic data accuracy.

---

# 📚 D11 — PROBABILISTIC STRUCTURES AND REDIS MODULES

Redis supports several additional capabilities through modules and compatible distributions.

Important distinction:

Not every advanced Redis data structure is part of the same built-in core command set.

Some features require modules such as RedisBloom or RedisJSON.

Check availability and licensing/distribution details for the deployment you use.

## 11.1 Bloom Filter

A Bloom Filter is a probabilistic structure used to test whether an item may belong to a set.

It can return:

- Definitely not present.
- Possibly present.

It can produce false positives.

A correctly configured Bloom Filter does not produce false negatives under its normal insertion/query assumptions.

### Mental model

```text
ITEM
  |
  v
MULTIPLE HASH FUNCTIONS
  |
  v
BIT ARRAY POSITIONS
  |
  v
MARK BITS
```

When checking an item:

- If any required bit is zero, the item is definitely absent.
- If all required bits are one, the item may be present.

### Use cases

- Duplicate detection.
- Cache admission.
- Large membership screening.
- Database lookup reduction.

### Limitation

A Bloom Filter cannot retrieve stored elements.

## 11.2 Cuckoo Filter

Cuckoo Filters are another probabilistic membership structure.

They support insertion and membership checking, and commonly support deletion.

They use fingerprints and bucket-based placement.

Use cases:

- Membership screening.
- Approximate duplicate detection.
- Memory-efficient filtering.

## 11.3 Count-Min Sketch

Count-Min Sketch estimates the frequency of elements in a stream.

Example:

```text
Search term:
"Redis"

Estimated frequency:
50,000
```

It is useful when tracking approximate frequencies without storing an exact counter for every distinct element.

It can overestimate counts due to hash collisions.

## 11.4 Top-K

Top-K structures help identify frequently occurring elements.

Example:

```text
Most popular search terms:

1. Redis
2. Python
3. Java
4. Docker
5. Kubernetes
```

This is useful for trending analytics.

## 11.5 Feature comparison

| Structure | Main Purpose | Important Limitation |
|---|---|---|
| Bloom Filter | Approximate membership | False positives |
| Cuckoo Filter | Approximate membership | Fingerprint collisions |
| Count-Min Sketch | Approximate frequency | Overestimation |
| Top-K | Frequent item identification | Approximate ranking behaviour |

---

# 📚 D12 — PUB/SUB: MESSAGE DISTRIBUTION

## 12.1 What is Pub/Sub?

Pub/Sub stands for Publish/Subscribe.

It is a messaging pattern.

One application publishes a message to a channel.

Other applications subscribe to that channel.

```text
             PUBLISHER
                 |
                 v
             CHANNEL
                 |
        ┌────────┼────────┐
        |        |        |
     Client A Client B Client C
      SUB       SUB      SUB
```

## 12.2 Subscribe

```redis
SUBSCRIBE notifications
```

A client subscribes to the channel.

## 12.3 Publish

Another client publishes:

```redis
PUBLISH notifications "New course available"
```

Subscribed clients receive the message while subscribed.

## 12.4 Pattern subscription

```redis
PSUBSCRIBE course:*
```

Subscribes to matching channels.

## 12.5 Pub/Sub characteristics

- Messages are delivered to currently connected subscribers.
- Traditional Pub/Sub does not retain a durable message history.
- Offline subscribers do not automatically receive messages published while they were disconnected.
- It is useful for live notification and broadcast workflows.

## 12.6 Pub/Sub versus Streams

| Feature | Pub/Sub | Streams |
|---|---|---|
| Live message delivery | Yes | Yes, through reads |
| Durable event history | No traditional retained history | Yes |
| Consumer groups | No | Yes |
| Acknowledgement | No | Yes, consumer-group workflow |
| Offline recovery | Not built into traditional Pub/Sub | Supported through stored entries |
| Main use | Broadcast messaging | Event processing |

Choose carefully.

If a message must be processed later even after a worker disconnects, traditional Pub/Sub alone is not sufficient.

---

# 📚 D13 — COMMAND ATOMICITY AND CORE EXECUTION MECHANISMS

Now we move from data structures to the rules that make Redis operations reliable.

## 13.1 What is atomicity?

Atomicity means an operation is treated as one indivisible unit with respect to other operations.

Imagine a bank account.

Balance:

```text
1000
```

Two users try to update it.

If operations are not coordinated correctly, the final value may be wrong.

Atomic commands help avoid certain race conditions.

## 13.2 Atomic Redis command

```redis
INCR page:views
```

The increment operation is atomic.

Multiple clients can increment the same counter without needing to implement a separate read-modify-write sequence.

## 13.3 Dangerous read-modify-write pattern

Imagine:

```text
GET counter
```

Application adds one.

Then:

```text
SET counter new_value
```

Two clients may read the same old value before either writes.

This can produce lost updates.

Use:

```redis
INCR counter
```

when your intended operation is an atomic increment.

## 13.4 MULTI and EXEC

Redis supports transactions using:

```redis
MULTI
SET user:101:status active
INCR user:101:login_count
EXEC
```

Commands are queued after MULTI.

EXEC executes the queued commands as a transaction.

## 13.5 DISCARD

```redis
MULTI
SET demo:key value
DISCARD
```

Cancels the queued transaction.

## 13.6 WATCH

WATCH provides optimistic concurrency control.

Example conceptual workflow:

```text
WATCH account:101:balance
       |
       v
READ CURRENT VALUE
       |
       v
PREPARE UPDATE
       |
       v
MULTI
       |
       v
QUEUE COMMANDS
       |
       v
EXEC
```

If a watched key changes before EXEC, the transaction is aborted.

The application must handle retry logic.

## 13.7 Transaction limitation

Redis transactions do not provide traditional SQL-style rollback for every execution-time command error.

A transaction's queued commands execute sequentially during EXEC, and an individual command error does not automatically roll back other successful commands.

Understand this before designing financial or critical workflows.

## 13.8 Lua scripting

Redis supports server-side Lua scripting.

Example:

```redis
EVAL "return redis.call('INCR', KEYS[1])" 1 page:views
```

This script increments one key.

Scripts execute atomically with respect to other Redis commands while running.

But long-running scripts can block normal command processing.

Keep scripts efficient.

## 13.9 Redis Functions

Redis Functions provide a managed server-side programming capability.

They allow reusable functions to be deployed and called within Redis.

Example command family:

```redis
FUNCTION LOAD
FCALL
FUNCTION LIST
FUNCTION DELETE
```

Functions are useful when related operations should execute close to the data.

Their deployment and lifecycle should be managed carefully.

## 13.10 Pipelining versus transactions

These are not the same.

| Feature | Pipelining | MULTI/EXEC |
|---|---|---|
| Main goal | Reduce network round trips | Execute queued commands transactionally |
| Atomicity | No | Yes, for queued command execution |
| Network efficiency | Yes | Can also reduce round trips |
| Command isolation | No transaction guarantee | Commands execute as transaction |
| Use case | Batch independent operations | Coordinated multi-command operations |

---

# 📚 D14 — TIME COMPLEXITY AND PERFORMANCE ENGINEERING

Bhai, ab algorithms ka connection samjho. 🧠

A data structure is not only about how data is stored.

It also determines how efficiently operations can be performed.

## 14.1 What is time complexity?

Time complexity describes how an algorithm's work grows as input size increases.

We commonly use Big-O notation.

| Notation | Meaning |
|---|---|
| O(1) | Constant |
| O(log N) | Logarithmic |
| O(N) | Linear |
| O(N log N) | Linearithmic |
| O(N²) | Quadratic |

## 14.2 Example

Suppose you have 1,000,000 records.

Operation A:

```text
O(1)
```

The work does not grow linearly with the number of records for the specified operation.

Operation B:

```text
O(N)
```

The work may grow proportionally to the number of records.

This difference can be significant.

## 14.3 Why command complexity matters

Imagine:

```redis
SMEMBERS users
```

If the Set contains 10 members, it is small.

If the Set contains 10 million members, returning every member can become expensive.

The command's O(N) complexity matters.

## 14.4 Command complexity cheat sheet

| Data Structure | Command | Typical Complexity |
|---|---|---:|
| String | GET | O(1) |
| String | SET | O(1), excluding value-size work |
| Hash | HGET | O(1) |
| Hash | HGETALL | O(N) |
| List | LPUSH | O(1) per element |
| List | LINDEX | O(N) |
| Set | SISMEMBER | O(1) average |
| Set | SMEMBERS | O(N) |
| Sorted Set | ZADD | O(log N) per member |
| Sorted Set | ZRANK | O(log N) |
| Sorted Set | ZRANGE | O(log N + M) |
| Stream | XADD | O(1) amortized |
| Bitmap | GETBIT | O(1) |
| Bitmap | BITCOUNT | Depends on scanned bytes |
| HyperLogLog | PFADD | O(1) per item, fixed-structure processing |
| HyperLogLog | PFCOUNT | Bounded by internal structure size |

Exact command complexity should always be checked against the official documentation for the deployed Redis version.

## 14.5 Complexity versus latency

Big-O is not a stopwatch.

Two O(1) commands may have different real execution times.

Why?

- Different data sizes.
- Different memory access patterns.
- Network overhead.
- CPU cache behaviour.
- Allocation costs.
- Server load.

## 14.6 Performance engineering principles

1. Avoid unnecessary full collection retrieval.
2. Prefer incremental scans for large datasets.
3. Use the correct data structure.
4. Understand command complexity.
5. Avoid very large payloads without a reason.
6. Monitor latency.
7. Benchmark realistic workloads.
8. Consider memory overhead.
9. Use pipelining when appropriate.
10. Avoid blocking the server with expensive work.

---

# 📚 D15 — REDIS DATA MODELLING

This is where everything comes together.

Data modelling means deciding how application data should be represented and accessed.

## 15.1 Start with application questions

Suppose CampusFlow needs to store:

- Student profiles.
- Course membership.
- Leaderboards.
- Notifications.
- Activity events.
- Unique visitor analytics.

Do not immediately start writing commands.

First understand the operations the application needs.

## 15.2 Workload-driven design

| Requirement | Candidate Structure |
|---|---|
| Store one simple value | String |
| Store profile fields | Hash |
| Maintain ordered recent items | List |
| Track unique memberships | Set |
| Rank students by score | Sorted Set |
| Maintain event history | Stream |
| Track Boolean attendance | Bitmap |
| Store packed numeric fields | Bitfield |
| Approximate unique visitors | HyperLogLog |
| Search nearby locations | Geospatial |
| Live broadcast messages | Pub/Sub |

## 15.3 One requirement, multiple possible designs

Requirement:

Store a student profile.

Option A:

```redis
SET student:101 '{"name":"Aman","branch":"CSE"}'
```

Option B:

```redis
HSET student:101 name Aman branch CSE
```

Option C:

Use RedisJSON where supported and appropriate.

Which is best?

It depends on:

- Whether you read the whole profile.
- Whether you update individual fields.
- Whether you need nested JSON operations.
- Whether the module is available.
- Memory requirements.
- Team experience.

There is no universal winner.

## 15.4 Data modelling anti-patterns

### Anti-pattern 1 — One giant key

Storing an entire application's state in one huge String.

Problems:

- Large updates.
- Unnecessary data transfer.
- Application-side parsing.
- Potential contention.

### Anti-pattern 2 — Unbounded Lists

Continuously pushing events without trimming or retention strategy.

Problems:

- Uncontrolled memory growth.
- Increasing retrieval cost.
- Operational difficulty.

### Anti-pattern 3 — Wrong collection

Using a List when you need unique membership.

Problems:

- Duplicates.
- Linear membership checks.

### Anti-pattern 4 — Set for ranking

Using a Set for a leaderboard.

Problems:

- No score-based ordering.
- No native rank lookup.

### Anti-pattern 5 — HyperLogLog for exact membership

Trying to retrieve individual users from a HyperLogLog.

Impossible by design.

### Anti-pattern 6 — Pub/Sub for durable work

Assuming disconnected workers will receive missed messages later.

Traditional Pub/Sub does not provide durable message history.

### Anti-pattern 7 — Unbounded key growth

Creating millions of keys with no lifecycle or retention strategy.

Problems:

- Memory growth.
- Harder operational management.
- More complicated capacity planning.

---

# 🏗️ D16 — COMPLETE APPLICATION CASE STUDY: CAMPUSFLOW

Let's build the mental architecture of a student platform.

## 16.1 Requirements

CampusFlow supports:

1. Student profiles.
2. Course enrolment.
3. Course progress.
4. Leaderboards.
5. Activity event processing.
6. Attendance tracking.
7. Unique visitor analytics.
8. Live notifications.
9. Nearby campus discovery.

## 16.2 Data model

### Student profile

```redis
HSET student:101 name Aman branch CSE year 2
```

Structure: Hash.

### Session

```redis
SET session:abc123 student:101 EX 1800
```

Structure: String.

### Course membership

```redis
SADD course:redis:students student:101 student:102
```

Structure: Set.

### Course progress

```redis
HSET student:101:course:redis progress 45 status learning
```

Structure: Hash.

### Leaderboard

```redis
ZADD leaderboard:redis 950 student:101
```

Structure: Sorted Set.

### Recent activity

```redis
LPUSH student:101:recent "Completed Redis lesson"
LTRIM student:101:recent 0 49
```

Structure: List.

### Event history

```redis
XADD student:events * student 101 event lesson_completed course redis
```

Structure: Stream.

### Attendance

```redis
SETBIT attendance:student:101 0 1
```

Structure: Bitmap.

### Unique visitors

```redis
PFADD analytics:visitors:today user:101
```

Structure: HyperLogLog.

### Nearby campuses

```redis
GEOADD campuses 77.2090 28.6139 Delhi
```

Structure: Geospatial.

### Live notifications

```redis
PUBLISH notifications "New lesson available"
```

Mechanism: Pub/Sub.

## 16.3 Architecture overview

```text
                       CAMPUSFLOW
                           |
                     BACKEND API
                           |
         ┌─────────────────┼──────────────────┐
         |                 |                  |
      PROFILES           COURSES           ANALYTICS
         |                 |                  |
       HASH             SET / HASH       HLL / BITMAP
         |                 |                  |
         └─────────────────┼──────────────────┘
                           |
                   REDIS DATA LAYER
                           |
       ┌───────────────────┼──────────────────┐
       |                   |                  |
    LEADERBOARD          EVENTS          NOTIFICATIONS
       |                   |                  |
   SORTED SET            STREAM             PUB/SUB
       |                   |                  |
       └───────────────────┼──────────────────┘
                           |
                       APPLICATION
```

## 16.4 Engineering questions

For every structure, ask:

- What is the expected data volume?
- How often is it updated?
- How often is it read?
- Does the data need persistence?
- Can it be recomputed?
- Can it expire?
- Is approximate data acceptable?
- What happens when Redis becomes unavailable?
- Is eviction safe?
- What are the security requirements?

---

# 🧪 D17 — PRACTICAL COMMAND LABORATORY

These labs turn concepts into real command experience.

Use a local development Redis instance.

Do not run destructive experiments on production data.

## Lab 01 — String operations

```redis
SET lab:string "Redis"
GET lab:string
APPEND lab:string " Database"
STRLEN lab:string
INCR lab:counter
INCRBY lab:counter 10
DECR lab:counter
MSET lab:a one lab:b two
MGET lab:a lab:b
```

Tasks:

- Observe each response.
- Explain the counter.
- Compare SET and APPEND.
- Explain MGET behaviour.

## Lab 02 — Hash operations

```redis
HSET lab:student name Aman branch CSE year 2
HGET lab:student name
HGETALL lab:student
HEXISTS lab:student branch
HINCRBY lab:student year 1
HLEN lab:student
HKEYS lab:student
HVALS lab:student
HDEL lab:student branch
```

Tasks:

- Create a student record.
- Update individual fields.
- Remove one field.
- Explain Hash versus JSON String.

## Lab 03 — List operations

```redis
LPUSH lab:queue task-1 task-2
RPUSH lab:queue task-3
LRANGE lab:queue 0 -1
LLEN lab:queue
LINDEX lab:queue 0
LPOP lab:queue
RPOP lab:queue
```

Tasks:

- Compare LPUSH and RPUSH.
- Implement a queue.
- Explain FIFO.
- Investigate blocking operations.

## Lab 04 — Set operations

```redis
SADD lab:course:A Aman Riya Kabir
SADD lab:course:B Riya Kabir Sneha
SMEMBERS lab:course:A
SINTER lab:course:A lab:course:B
SUNION lab:course:A lab:course:B
SDIFF lab:course:A lab:course:B
SCARD lab:course:A
SISMEMBER lab:course:A Aman
```

Tasks:

- Find common members.
- Find unique members.
- Explain Set mathematics.

## Lab 05 — Sorted Set operations

```redis
ZADD lab:leaderboard 950 Aman 1200 Riya 800 Kabir
ZRANGE lab:leaderboard 0 -1 WITHSCORES
ZREVRANGE lab:leaderboard 0 -1 WITHSCORES
ZSCORE lab:leaderboard Aman
ZINCRBY lab:leaderboard 100 Aman
ZREVRANK lab:leaderboard Aman
ZCARD lab:leaderboard
```

Tasks:

- Build a leaderboard.
- Update scores.
- Find rank.
- Explain tie handling.

## Lab 06 — Streams

```redis
XADD lab:events * user Aman action login
XADD lab:events * user Riya action course_opened
XLEN lab:events
XRANGE lab:events - +
XREVRANGE lab:events + -
```

Tasks:

- Add events.
- Read entries.
- Understand event IDs.
- Investigate stream trimming.

## Lab 07 — Consumer groups

```redis
XGROUP CREATE lab:events workers 0 MKSTREAM
XREADGROUP GROUP workers worker-1 COUNT 5 STREAMS lab:events >
XPENDING lab:events workers
```

Acknowledge an actual returned event ID:

```redis
XACK lab:events workers <event-id>
```

Tasks:

- Create a consumer group.
- Read messages.
- Inspect pending entries.
- Acknowledge successfully processed entries.
- Investigate recovery.

## Lab 08 — Bitmaps

```redis
SETBIT lab:attendance 0 1
SETBIT lab:attendance 1 0
SETBIT lab:attendance 2 1
GETBIT lab:attendance 0
BITCOUNT lab:attendance
BITPOS lab:attendance 1
```

Tasks:

- Store attendance.
- Count present days.
- Investigate offsets.

## Lab 09 — Bitfields

```redis
BITFIELD lab:packed SET u8 0 10
BITFIELD lab:packed GET u8 0
BITFIELD lab:packed INCRBY u8 0 5
```

Tasks:

- Store a small integer.
- Read it.
- Increment it.
- Study signed and unsigned representations.

## Lab 10 — HyperLogLog

```redis
PFADD lab:visitors user:101 user:102 user:103
PFADD lab:visitors user:101
PFCOUNT lab:visitors
```

Tasks:

- Add repeated users.
- Compare with a Set.
- Explain approximate cardinality.

## Lab 11 — Geospatial

```redis
GEOADD lab:locations 77.2090 28.6139 Delhi
GEOADD lab:locations 72.8777 19.0760 Mumbai
GEOPOS lab:locations Delhi
GEODIST lab:locations Delhi Mumbai km
```

Tasks:

- Add locations.
- Retrieve coordinates.
- Calculate distances.
- Explore GEOSEARCH.

## Lab 12 — Transactions

```redis
MULTI
SET lab:transaction:name Aman
INCR lab:transaction:count
EXEC
```

Tasks:

- Observe queued commands.
- Execute a transaction.
- Study DISCARD.
- Study WATCH.

---

# 🧰 D18 — IMPLEMENTATION ENGINEERING TRACK

## Mandatory implementation target: 3,000+ meaningful LOC

This module has a mandatory practical engineering requirement.

At least 3,000 meaningful lines of implementation code should be developed across the module's projects.

This is a target, not a claim that implementation has already happened.

Do not count:

- Blank lines.
- Artificial padding.
- Repeated boilerplate.
- Duplicate implementations.
- Comments as substitute for functionality.

Count meaningful application code, tests, utilities and engineering implementations.

## 18.1 Suggested repository structure

```text
redis-data-structures-lab/
│
├── README.md
│
├── infrastructure/
│   ├── redis.conf
│   ├── docker-compose.yml
│   └── scripts/
│
├── src/
│   ├── strings/
│   ├── hashes/
│   ├── lists/
│   ├── sets/
│   ├── sorted_sets/
│   ├── streams/
│   ├── bitmaps/
│   ├── bitfields/
│   ├── hyperloglog/
│   ├── geospatial/
│   ├── pubsub/
│   ├── transactions/
│   └── common/
│
├── applications/
│   ├── leaderboard/
│   ├── task_queue/
│   ├── event_processor/
│   ├── attendance/
│   ├── analytics/
│   └── campusflow/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── concurrency/
│   └── performance/
│
├── benchmarks/
│
├── reports/
│
└── docs/
```

## 18.2 Planned LOC allocation

| Engineering Domain | Planned LOC |
|---|---:|
| Strings and Hash application services | 450 |
| Lists, Sets and Sorted Set systems | 550 |
| Streams and event processing | 550 |
| Bitmaps, Bitfields and HyperLogLog | 400 |
| Geospatial and Pub/Sub applications | 350 |
| Transactions and atomic workflows | 350 |
| Testing, benchmarking and utilities | 450 |
| **Total** | **3,100 LOC** |

These are planning targets. Verify actual meaningful source-code LOC after implementation.

## 18.3 Project 01 — Redis Student Profile Service

Use:

- Hashes.
- Strings.
- Expiration.

Features:

- Create student profile.
- Read profile.
- Update individual fields.
- Delete profile.
- Validate inputs.
- Handle missing data.
- Manage session keys.

Engineering concerns:

- Data consistency.
- Key naming.
- Validation.
- Error handling.
- Connection management.

## 18.4 Project 02 — Redis Leaderboard Engine

Use:

- Sorted Sets.

Features:

- Register players.
- Update scores.
- Fetch top N players.
- Retrieve individual rank.
- Remove players.
- Handle score updates.
- Generate leaderboard snapshots.

Advanced concerns:

- Tie-breaking.
- Concurrent score updates.
- Large leaderboards.
- Pagination.
- Performance benchmarks.

## 18.5 Project 03 — Redis Task Queue

Use:

- Lists.
- Blocking operations.
- Reliable processing patterns.

Features:

- Producer.
- Consumer.
- Task status.
- Processing queue.
- Retry logic.
- Failure handling.
- Dead-letter workflow.

Advanced concerns:

- Worker crashes.
- Duplicate processing.
- Atomic task movement.
- Recovery.
- Backpressure.

## 18.6 Project 04 — Redis Event Processing Engine

Use:

- Streams.
- Consumer groups.

Features:

- Event producer.
- Multiple consumers.
- Consumer group creation.
- Event acknowledgement.
- Pending-entry inspection.
- Recovery of abandoned messages.
- Idempotent processing.

Advanced concerns:

- Duplicate deliveries.
- Consumer failures.
- Stream retention.
- Consumer lag.
- Event ordering.

## 18.7 Project 05 — Attendance Analytics Engine

Use:

- Bitmaps.
- Hashes.

Features:

- Record attendance.
- Retrieve attendance.
- Calculate attendance count.
- Compare attendance.
- Generate reports.

Advanced concerns:

- Calendar mapping.
- Leap years.
- Timezones.
- Missing dates.
- Large student populations.

## 18.8 Project 06 — Visitor Analytics Engine

Use:

- HyperLogLog.
- Strings.
- Optional Sets for exact comparison experiments.

Features:

- Record visitor identifiers.
- Estimate daily unique visitors.
- Merge daily estimates.
- Generate reports.
- Compare approximate and exact approaches.

Advanced concerns:

- Estimation error.
- Cardinality.
- Data retention.
- Analytics aggregation.

## 18.9 Project 07 — Geo Discovery Service

Use:

- Geospatial commands.

Features:

- Register locations.
- Search nearby locations.
- Calculate distances.
- Return coordinates.
- Validate geographic inputs.

Advanced concerns:

- Coordinate order.
- Distance units.
- Location accuracy.
- Geographic boundaries.

## 18.10 Project 08 — Atomic Workflow Service

Use:

- MULTI/EXEC.
- WATCH.
- Lua.
- Redis Functions where supported.

Features:

- Atomic counters.
- Inventory updates.
- Concurrent state transitions.
- Idempotency mechanisms.
- Retry handling.

Advanced concerns:

- Race conditions.
- Transaction aborts.
- Script execution time.
- Partial business workflows.
- Failure recovery.

---

# 🏭 D19 — INDUSTRY FAILURE SCENARIOS

A good engineer does not only understand the happy path.

A good engineer asks:

"What happens when things go wrong?"

## Scenario 01 — Leaderboard ranking is incorrect

Possible causes:

- Wrong score update.
- Wrong ordering direction.
- Incorrect tie policy.
- Application-side sorting bug.
- Duplicate member assumptions.

Investigate:

```redis
ZRANGE leaderboard 0 -1 WITHSCORES
ZREVRANGE leaderboard 0 -1 WITHSCORES
ZSCORE leaderboard Aman
ZREVRANK leaderboard Aman
```

## Scenario 02 — Tasks disappear

Possible causes:

- Worker received a task and crashed.
- LPOP removed the task before processing.
- Incorrect queue recovery.
- Application deleted data accidentally.

Engineering approach:

- Identify delivery guarantees.
- Introduce a processing state.
- Design recovery.
- Make task processing idempotent.
- Consider Streams for richer delivery management.

## Scenario 03 — Duplicate events

Possible causes:

- Consumer retry.
- Worker crash before acknowledgement.
- Application retry.
- Producer retry.

Engineering approach:

- Use event IDs.
- Track processed events.
- Design idempotent operations.
- Separate delivery from business completion.

## Scenario 04 — Analytics count differs from exact users

Possible cause:

HyperLogLog is approximate.

Engineering approach:

- Understand estimation error.
- Decide whether approximate analytics are acceptable.
- Use exact storage for workloads requiring exact membership or counting.

## Scenario 05 — Memory grows continuously

Possible causes:

- Unbounded Lists.
- Untrimmed Streams.
- Expiration not configured.
- Excessive key creation.
- Large collections.
- Application bug.

Engineering approach:

- Inspect INFO MEMORY.
- Inspect INFO KEYSPACE.
- Review collection growth.
- Define retention.
- Introduce bounded data models.

## Scenario 06 — Pub/Sub notifications disappear

Possible cause:

Subscribers were disconnected when messages were published.

Engineering approach:

- Determine whether durable delivery is required.
- Use Streams when retained event history and consumer-group workflows are needed.
- Add application-level recovery.

---

# 🧠 D20 — ADVANCED ENGINEERING QUESTIONS

## Data structure selection

1. Why is a Hash useful for structured records?
2. Why is a Set useful for unique membership?
3. Why is a Sorted Set suitable for leaderboards?
4. Why are Streams more suitable than traditional Pub/Sub for durable event workflows?
5. Why can HyperLogLog not replace a Set?
6. When would a Bitmap be better than a Hash?
7. Why should very large collections be retrieved incrementally?
8. Why is a List not a full replacement for a message broker?

## Internal engineering

9. What is the difference between logical type and internal encoding?
10. What is a skip list?
11. Why do Sorted Sets need efficient ordered operations?
12. Why can data structure encoding change with dataset characteristics?
13. What does amortized complexity mean?
14. Why can an O(1) command still have noticeable latency?
15. What is the relationship between memory representation and performance?

## Reliability

16. What is idempotency?
17. Why can Streams deliver an event again?
18. What is the purpose of XACK?
19. What is the pending entries list?
20. How can abandoned work be recovered?
21. Why does MULTI/EXEC not provide automatic rollback for every execution-time error?
22. Why should Lua scripts remain short?

## Architecture

23. When should you use Redis instead of a relational database?
24. When should Redis complement another database?
25. Why is data modelling workload-dependent?
26. What are the risks of storing everything as Strings?
27. Why is retention strategy important?
28. How do memory limits influence structure selection?

---

# 🎓 D21 — AKTU, GATE AND CORE CSE CONNECTIONS

Redis is a practical technology, but the underlying concepts connect directly with core Computer Science.

## 21.1 Data Structures

| Redis Topic | CSE Concept |
|---|---|
| Strings | Arrays and byte sequences |
| Hashes | Hash tables |
| Lists | Linked structures and sequences |
| Sets | Set theory and hashing |
| Sorted Sets | Ordered structures and skip lists |
| Streams | Logs and message queues |
| Bitmaps | Bit manipulation |
| HyperLogLog | Probability and hashing |
| Geospatial | Spatial indexing concepts |

## 21.2 Algorithms

Study:

- Hash lookup.
- Search complexity.
- Skip lists.
- Bitwise operations.
- Probabilistic algorithms.
- Cardinality estimation.
- Amortized analysis.
- Concurrency control.

## 21.3 Database Systems

Study:

- Logical data modelling.
- Atomic operations.
- Transactions.
- Durability.
- Event processing.
- Data retention.
- Access patterns.
- Consistency.

## 21.4 Operating Systems

Study:

- Memory allocation.
- Data representation.
- Process concurrency.
- Event-driven systems.
- Resource constraints.

## 21.5 Computer Networks

Study:

- Client-server communication.
- Request-response.
- Message distribution.
- Network latency.
- Protocol behaviour.

---

# 🎤 D22 — INTERVIEW QUESTION BANK

## Beginner

1. What are Redis data structures?
2. What is a Redis String?
3. What is the difference between a Hash and a String?
4. What is a Redis List?
5. What is a Set?
6. What is a Sorted Set?
7. What is a Stream?
8. What is HyperLogLog?
9. What is a Bitmap?
10. What is Pub/Sub?

## Intermediate

11. Explain LPUSH versus RPUSH.
12. Explain Set intersection and union.
13. How does Redis implement leaderboards?
14. Explain Sorted Set ranking.
15. What is the purpose of Stream consumer groups?
16. Explain XACK.
17. What is the difference between Streams and Pub/Sub?
18. Explain Bitmap attendance tracking.
19. Explain HyperLogLog cardinality estimation.
20. Compare List and Stream.

## Advanced

21. Explain the high-level internal structure of a Redis Sorted Set.
22. What is a skip list?
23. Why does Redis use compact internal representations?
24. Explain approximate versus exact data structures.
25. How would you design a reliable task-processing system?
26. How would you handle duplicate Stream deliveries?
27. Explain Redis transaction behaviour.
28. Compare WATCH with ordinary command execution.
29. When would you use Lua scripting?
30. How would you design a high-volume leaderboard?

## System design

31. Design a real-time gaming leaderboard.
32. Design a notification system.
33. Design a distributed event-processing system.
34. Design a daily attendance analytics service.
35. Design a unique visitor analytics system.
36. Design a nearby campus discovery service.
37. Design a reliable background task queue.
38. Design a high-volume course activity feed.
39. Design a rate limiter.
40. Design a cache with bounded memory.

---

# 📝 D23 — KNOWLEDGE ASSESSMENT

## Section A — MCQs

**Q1. Which Redis data structure stores unique unordered members?**

A. List  
B. Set  
C. String  
D. Stream

**Q2. Which data structure is suitable for a leaderboard?**

A. Hash  
B. List  
C. Sorted Set  
D. Bitmap

**Q3. Which command increments a String integer?**

A. ADD  
B. INCR  
C. PLUS  
D. SUM

**Q4. Which command adds a member to a Set?**

A. SADD  
B. LPUSH  
C. ZADD  
D. HSET

**Q5. Which Redis data structure supports consumer groups?**

A. List  
B. Set  
C. Stream  
D. String

**Q6. Which command counts set bits in a Bitmap?**

A. BITGET  
B. BITCOUNT  
C. BITLEN  
D. BITSUM

**Q7. HyperLogLog is mainly used for:**

A. Exact member retrieval  
B. Approximate distinct counting  
C. Sorting data  
D. Geographic search

**Q8. Which command retrieves a Hash field?**

A. GET  
B. HGET  
C. SGET  
D. ZGET

**Q9. Which command publishes a Pub/Sub message?**

A. SEND  
B. BROADCAST  
C. PUBLISH  
D. XADD

**Q10. Which command acknowledges a Stream consumer-group message?**

A. XACK  
B. XDELIVER  
C. XCONFIRM  
D. XCOMMIT

### Answer Key

```text
Q1  -> B
Q2  -> C
Q3  -> B
Q4  -> A
Q5  -> C
Q6  -> B
Q7  -> B
Q8  -> B
Q9  -> C
Q10 -> A
```

## Section B — Practical questions

1. Create a student profile using a Hash.
2. Implement a recent activity List.
3. Find common course members using Sets.
4. Build a Sorted Set leaderboard.
5. Create a Stream and a consumer group.
6. Store attendance in a Bitmap.
7. Estimate unique visitors with HyperLogLog.
8. Store locations and calculate distances.
9. Compare Pub/Sub with Streams.
10. Implement a safe atomic counter.

## Section C — Design questions

1. Which structure would you use for a user profile and why?
2. Which structure would you use for unique users?
3. Which structure would you use for ranked scores?
4. Which structure would you use for event processing?
5. How would you recover from worker failure?
6. How would you avoid unbounded memory growth?
7. How would you handle duplicate event delivery?
8. When would an approximate count be acceptable?
9. How would you design a real-time notification service?
10. How would you choose between Redis and a relational database?

---

# 📖 D24 — REDIS DATA STRUCTURE GLOSSARY

| Term | Meaning |
|---|---|
| String | Binary-safe key-value data type |
| Hash | Field-value collection |
| List | Ordered sequence allowing duplicates |
| Set | Unordered collection of unique members |
| Sorted Set | Unique members associated with scores |
| Stream | Append-oriented event data structure |
| Bitmap | Bit-oriented operations over String data |
| Bitfield | Integer operations over selected bit ranges |
| HyperLogLog | Approximate distinct-counting structure |
| Geospatial | Location-oriented Sorted Set operations |
| Pub/Sub | Publish/subscribe messaging |
| Bloom Filter | Probabilistic membership structure |
| Cuckoo Filter | Probabilistic membership structure |
| Count-Min Sketch | Approximate frequency estimation |
| Cardinality | Number of distinct elements |
| Atomicity | Indivisible operation semantics |
| Idempotency | Repeating an operation safely without unintended duplicate effects |
| Skip List | Probabilistic ordered data structure |
| Pipeline | Sending multiple commands without waiting after each |
| Consumer Group | Coordinated Stream consumer mechanism |
| Acknowledgement | Confirmation that a message was processed |
| Complexity | Growth of algorithmic work with input size |

---

# 🏁 D25 — MODULE COMPLETION CHECKLIST

Reading the README is not the same as mastering Redis.

Complete the following.

## Conceptual understanding

- [ ] Understand Redis logical data types.
- [ ] Explain internal encoding.
- [ ] Understand Strings.
- [ ] Understand Hashes.
- [ ] Understand Lists.
- [ ] Understand Sets.
- [ ] Understand Sorted Sets.
- [ ] Understand Streams.
- [ ] Understand Bitmaps.
- [ ] Understand Bitfields.
- [ ] Understand HyperLogLog.
- [ ] Understand Geospatial commands.
- [ ] Understand Pub/Sub.
- [ ] Understand probabilistic structures.
- [ ] Understand atomicity.
- [ ] Understand transactions.
- [ ] Understand Lua scripting.
- [ ] Understand Redis Functions.
- [ ] Understand command complexity.
- [ ] Understand data modelling.

## Practical mastery

- [ ] Complete String lab.
- [ ] Complete Hash lab.
- [ ] Complete List lab.
- [ ] Complete Set lab.
- [ ] Complete Sorted Set lab.
- [ ] Complete Stream lab.
- [ ] Complete consumer group lab.
- [ ] Complete Bitmap lab.
- [ ] Complete Bitfield lab.
- [ ] Complete HyperLogLog lab.
- [ ] Complete Geospatial lab.
- [ ] Complete transaction lab.
- [ ] Compare Pub/Sub and Streams.
- [ ] Record actual command outputs.

## Engineering mastery

- [ ] Build Student Profile Service.
- [ ] Build Leaderboard Engine.
- [ ] Build Task Queue.
- [ ] Build Event Processing Engine.
- [ ] Build Attendance Analytics Engine.
- [ ] Build Visitor Analytics Engine.
- [ ] Build Geo Discovery Service.
- [ ] Build Atomic Workflow Service.
- [ ] Write unit tests.
- [ ] Write integration tests.
- [ ] Benchmark realistic workloads.
- [ ] Document design trade-offs.
- [ ] Reach 3,000+ meaningful implementation LOC.
- [ ] Verify implementation and tests.

---

# 🔗 OFFICIAL DOCUMENTATION AND REFERENCE MATERIAL

Always use the official documentation to verify command syntax and version-specific behaviour.

1. Redis Documentation  
   https://redis.io/docs/latest/

2. Redis Data Types  
   https://redis.io/docs/latest/develop/data-types/

3. Redis Commands  
   https://redis.io/docs/latest/commands/

4. Redis Strings  
   https://redis.io/docs/latest/develop/data-types/strings/

5. Redis Hashes  
   https://redis.io/docs/latest/develop/data-types/hashes/

6. Redis Lists  
   https://redis.io/docs/latest/develop/data-types/lists/

7. Redis Sets  
   https://redis.io/docs/latest/develop/data-types/sets/

8. Redis Sorted Sets  
   https://redis.io/docs/latest/develop/data-types/sorted-sets/

9. Redis Streams  
   https://redis.io/docs/latest/develop/data-types/streams/

10. Redis Bitmaps  
    https://redis.io/docs/latest/develop/data-types/bitmaps/

11. Redis HyperLogLog  
    https://redis.io/docs/latest/develop/data-types/probabilistic/

12. Redis Geospatial  
    https://redis.io/docs/latest/develop/data-types/geospatial/

13. Redis Transactions  
    https://redis.io/docs/latest/develop/using-commands/transactions/

14. Redis Programmability  
    https://redis.io/docs/latest/develop/programmability/

15. Redis Pub/Sub  
    https://redis.io/docs/latest/develop/pubsub/

---

# 🎉 REDIS LEVEL 01 — COMPLETE!

Bhai, pause for a second. 🥹

Tumne Redis ke first three modules cover kar liye:

```text
          REDIS LEVEL 01
             UNDERSTAND
                 |
     ┌───────────┼───────────┐
     |           |           |
    M01         M02         M03
     |           |           |
 FUNDAMENTALS  ARCHITECTURE DATA STRUCTURES
     |           |           |
 HISTORY       MEMORY      STRINGS
 KEY-VALUE     KEYSPACE    HASHES
 IN-MEMORY     RESP        LISTS
 USE CASES     TTL         SETS
               EVICTION    SORTED SETS
               SERVER      STREAMS
                           BITMAPS
                           HYPERLOGLOG
                           GEO
                           PUB/SUB
                           ATOMICITY
```

## What you should now be able to do

You should be able to look at an application requirement and reason about which Redis data structure is appropriate.

For example:

```text
Need a simple counter?
        |
        v
      STRING

Need structured fields?
        |
        v
       HASH

Need unique membership?
        |
        v
       SET

Need ranking?
        |
        v
    SORTED SET

Need event processing?
        |
        v
      STREAM

Need approximate unique counts?
        |
        v
    HYPERLOGLOG

Need compact binary states?
        |
        v
      BITMAP
```

But remember: selecting the data structure is only the beginning.

Real database engineering requires understanding:

- Data lifecycle.
- Memory consumption.
- Concurrency.
- Failure recovery.
- Performance.
- Persistence.
- Security.
- Scalability.
- Operational trade-offs.

**Redis Level 01 — Learning material complete.**

**Practical implementation — Separate engineering milestone; mark complete only after code, tests, benchmarks and documentation have been verified.**

---

# 🚀 NEXT DESTINATION

## REDIS LEVEL 02 — IMPLEMENT

Now that you understand Redis concepts, the next stage will move towards practical application engineering.

### Planned modules

**M01 — Redis Development Environment, CLI and Client Programming**

- Redis installation and environment setup.
- Redis CLI mastery.
- Python client programming.
- Node.js client programming.
- Connection management.
- Error handling.
- Testing and development workflows.

**M02 — Advanced Data Operations and Application Integration**

- Transactions and atomic workflows.
- Pipelining.
- Lua and Functions.
- Caching patterns.
- Rate limiting.
- Session management.
- Reliable messaging.
- Application integration.

**M03 — Full-Stack Redis Application Engineering**

- Complete application architecture.
- Backend integration.
- Frontend integration.
- Authentication and sessions.
- Real-time features.
- Background workers.
- Monitoring.
- Testing.
- Deployment-oriented engineering.

---

## ❤️ One final message

Bhai, Redis ka real magic commands mein nahi hai.

Real magic is baat mein hai ki tum ek real-world problem dekhkar identify kar pao:

**"Is problem ko solve karne ke liye kaunsa data structure best hai, kyun hai, aur us choice ka performance aur memory par kya impact padega?"**

Jab tum ye confidently kar paoge, tab tum Redis use karne wale developer se aage badhkar Redis-based systems design karne wale engineer banoge.

Keep building. Keep experimenting. Keep questioning.

Aur haan...

**Leaderboard mein khud ko first rank par rakhne ke liye score manually change mat karna.** 😂🏆
