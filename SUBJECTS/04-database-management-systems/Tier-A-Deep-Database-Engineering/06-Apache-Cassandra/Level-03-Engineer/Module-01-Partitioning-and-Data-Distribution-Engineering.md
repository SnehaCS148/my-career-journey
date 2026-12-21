# 🚀 APACHE CASSANDRA
# LEVEL 03 — ENGINEER ⚙️
## MODULE 01 — PARTITIONING AND DATA DISTRIBUTION ENGINEERING

> 🧠 Understand how Cassandra transforms partition keys into tokens, distributes data across nodes, manages token ownership and routes requests through a distributed cluster.

**Level:** 03 — Engineer  
**Module:** 01 of 05  
**Difficulty:** Intermediate → Advanced  
**Primary Domain:** Distributed Systems, Data Partitioning and Cluster Engineering  
**Database:** Apache Cassandra  
**Primary Focus:** Partitioning, hashing, token architecture, consistent hashing, vnodes, data distribution and workload balancing.

---

# 🌟 00. WELCOME TO THE DISTRIBUTED DATA LAB!

Hey engineer! 👨🏻‍💻

Aaj se hum Cassandra ke andar ek interesting mechanism explore karenge.

Ab tak tumne database mein records insert kiye, queries execute ki, tables design ki aur backend applications build ki.

Lekin ab ek important question:

**Jab Cassandra ke paas multiple nodes hote hain, toh woh decide kaise karta hai ki particular data kis node par store hona chahiye?**

Imagine karo:

Tumhare paas 10 lakh students ka data hai.

```text
             🎓 STUDENT DATABASE

             1,000,000 STUDENTS
                      |
                      |
                      v
                CASSANDRA
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        NODE A      NODE B      NODE C
          |           |           |
          v           v           v
       STUDENTS    STUDENTS    STUDENTS
```

Question:

- Student 101 ka data Node A par kyun gaya?
- Student 102 ka data Node B par kyun gaya?
- Kya Cassandra randomly data distribute karta hai?
- Kya har node ko equal data milta hai?
- Agar ek new node add kar dein toh kya hoga?
- Kya data automatically redistribute hoga?

In questions ka answer hai:

# PARTITIONING + TOKEN ARCHITECTURE + DATA DISTRIBUTION

Aur isi ko hum systematically master karenge. 😎

---

# 🎯 01. MODULE LEARNING OBJECTIVES

Module complete karne ke baad tum:

1. Distributed data partitioning explain kar sakoge.
2. Partition aur partition key identify kar sakoge.
3. Primary key aur partition key ka relationship samajh sakoge.
4. Hashing ka role explain kar sakoge.
5. Cassandra token generation samajh sakoge.
6. Murmur3Partitioner understand kar sakoge.
7. Signed 64-bit token space understand kar sakoge.
8. Consistent hashing explain kar sakoge.
9. Cassandra token ring visualise kar sakoge.
10. Token ranges aur ownership analyse kar sakoge.
11. Virtual nodes (vnodes) explain kar sakoge.
12. Physical nodes aur virtual nodes differentiate kar sakoge.
13. Partition distribution investigate kar sakoge.
14. Replica placement aur token ownership distinguish kar sakoge.
15. Coordinator routing understand kar sakoge.
16. Token-aware routing explain kar sakoge.
17. Hot partitions identify kar sakoge.
18. Data skew investigate kar sakoge.
19. Time-bucketed partition design kar sakoge.
20. Cluster expansion aur node removal understand kar sakoge.
21. Partition distribution experiments perform kar sakoge.
22. Distributed workload analysis report bana sakoge.

---

# 🗺️ 02. COMPLETE CHAPTER ROADMAP

| Chapter | Topic | Difficulty |
|---|---|---|
| 01 | Distributed Data Partitioning Fundamentals | 🟢 Beginner |
| 02 | Partition Keys and Data Placement | 🟢 Beginner |
| 03 | Token Architecture and Token Generation | 🟡 Intermediate |
| 04 | Consistent Hashing | 🟡 Intermediate |
| 05 | Cassandra Token Ring | 🟡 Intermediate |
| 06 | Murmur3Partitioner | 🟡 Intermediate |
| 07 | Token Ranges and Ownership | 🟡 Intermediate |
| 08 | Virtual Nodes (vnodes) | 🟡 Intermediate |
| 09 | Partition Distribution Across Nodes | 🟡 Intermediate |
| 10 | Replica Placement and Partition Ownership | 🟡 Intermediate |
| 11 | Data Locality and Routing | 🟡 Intermediate |
| 12 | Coordinator Node and Request Routing | 🟡 Intermediate |
| 13 | Token-Aware Routing | 🔴 Advanced |
| 14 | Hot Partitions and Data Skew | 🔴 Advanced |
| 15 | Partition Size and Distribution Analysis | 🔴 Advanced |
| 16 | Partition Sizing and Workload Engineering | 🔴 Advanced |
| 17 | Node Addition and Token Redistribution | 🔴 Advanced |
| 18 | Node Removal and Data Movement | 🔴 Advanced |
| 19 | Rebalancing and Cluster Expansion | 🔴 Advanced |
| 20 | Partitioning Performance and Optimisation | 🔴 Advanced |

---

# 🧩 CHAPTER 01 — DISTRIBUTED DATA PARTITIONING FUNDAMENTALS

## 1.1 First understand: What is data?

Suppose tum ek school management application bana rahe ho.

Usmein students ka data hai:

| Student ID | Name | Course |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | IT |
| 103 | Sneha | CSE |
| 104 | Priya | ECE |
| 105 | Arjun | CSE |

Initially, ye data ek machine par store ho sakta hai.

But imagine karo application grow kar gayi.

Ab:

- 10 lakh students.
- 50 lakh activities.
- 1 crore notifications.
- Thousands of requests per second.

Ek single machine par sab kuch rakhna problematic ho sakta hai.

Possible problems:

- Storage capacity limitations.
- CPU bottlenecks.
- Memory pressure.
- Network bottlenecks.
- Limited throughput.
- Single-machine failure risk.

Isliye data ko multiple machines mein distribute karna useful hota hai.

## 1.2 What is partitioning?

Partitioning means dividing a dataset into logical groups called partitions.

Simple example:

```text
             12 STUDENTS
                  |
                  v
              PARTITIONING
                  |
          +-------+-------+
          |       |       |
          v       v       v
       GROUP A  GROUP B  GROUP C
          |       |       |
          v       v       v
        NODE A  NODE B  NODE C
```

Instead of maintaining all records on one machine, different partitions can be assigned to different nodes.

## 1.3 Real-life analogy — Library distribution 📚

Imagine ek university mein 3 libraries hain.

```text
           UNIVERSITY LIBRARY SYSTEM
                       |
          +------------+------------+
          |            |            |
          v            v            v
       LIBRARY A    LIBRARY B    LIBRARY C
          |            |            |
          v            v            v
       SCIENCE       HISTORY      COMPUTER
        BOOKS         BOOKS        BOOKS
```

Students ko books chahiye.

System ko pata hona chahiye ki particular book kis library mein available hai.

Distributed databases mein bhi data placement ka decision systematic hona chahiye.

## 1.4 Why does Cassandra partition data?

Cassandra is designed to distribute data across a cluster.

Partitioning helps:

- Spread data across nodes.
- Distribute storage responsibilities.
- Distribute request workload.
- Support horizontal scaling.
- Enable replica placement.
- Reduce dependence on one physical machine.

But partitioning does not automatically guarantee perfectly balanced workload.

We will explore that distinction later.

## 1.5 Horizontal scaling

Horizontal scaling means adding more machines to increase system capacity.

```text
BEFORE SCALING

       APPLICATION
            |
            v
          NODE A


AFTER SCALING

       APPLICATION
            |
      +-----+-----+
      |     |     |
      v     v     v
    NODE A NODE B NODE C
```

Vertical scaling means increasing the resources of an existing machine.

Horizontal scaling means adding machines.

Cassandra primarily uses a distributed, horizontally scalable architecture.

## 1.6 Partitioning vs replication

Very important distinction:

| Partitioning | Replication |
|---|---|
| Distributes logical partitions | Maintains copies of data |
| Determines partition placement | Determines replica placement |
| Helps distribute storage and workload | Helps availability and fault tolerance |
| Related to partitioner and token ownership | Related to replication strategy |

Example:

```text
             ORIGINAL DATA
                   |
                   v
              PARTITIONING
                   |
          +--------+--------+
          |                 |
          v                 v
       PARTITION A       PARTITION B
          |                 |
          v                 v
       NODE A             NODE B
          |
          v
       REPLICATION
          |
       +--+--+
       |     |
       v     v
     NODE C NODE D
```

This diagram is conceptual. Actual replica placement depends on the configured replication strategy and cluster topology.

## 1.7 Quick knowledge check

1. What is partitioning?
2. Why do distributed databases partition data?
3. What is horizontal scaling?
4. Is partitioning the same as replication?
5. Does partitioning guarantee balanced request traffic?

### Mini coding challenge 💻

Create a Python list containing 100 student IDs.

Divide them into three groups.

Print:

- Total students.
- Number of students in each group.
- IDs belonging to each group.

This is only a basic partitioning exercise, not Cassandra's actual token-based placement algorithm.

---

# 🧩 CHAPTER 02 — PARTITION KEYS AND DATA PLACEMENT

Now we reach one of Cassandra's most important concepts.

# PARTITION KEY 🔑

## 2.1 What is a partition key?

A partition key is the part of a table's primary key used to identify a partition.

Cassandra uses the partition key to calculate a token.

That token determines the partition's position in the token space.

Think of it like a postal code.

```text
       HOME ADDRESS
             |
             v
        POSTAL CODE
             |
             v
      DELIVERY LOCATION
```

Similarly:

```text
        PARTITION KEY
              |
              v
          HASHING
              |
              v
            TOKEN
              |
              v
        TOKEN OWNERSHIP
              |
              v
        PARTITION PLACEMENT
```

## 2.2 Primary key in Cassandra

Cassandra primary keys have two important components:

1. Partition key.
2. Clustering columns.

Example:

```sql
CREATE TABLE students_by_id (
    student_id UUID,
    name TEXT,
    email TEXT,
    course TEXT,
    PRIMARY KEY (student_id)
);
```

Here:

```text
PRIMARY KEY
     |
     v
STUDENT_ID
     |
     v
PARTITION KEY
```

The entire primary key is also the partition key because no clustering columns are defined.

## 2.3 Composite primary key

Consider:

```sql
CREATE TABLE student_activities (
    student_id UUID,
    activity_date DATE,
    activity_id TIMEUUID,
    activity_type TEXT,
    PRIMARY KEY (
        (student_id, activity_date),
        activity_id
    )
);
```

Let's decode it.

```text
PRIMARY KEY
    |
    +----------------------------+
    |                            |
    v                            v
PARTITION KEY              CLUSTERING KEY
    |                            |
    |                            |
    v                            v
student_id                  activity_id
activity_date
```

Here:

- `student_id` and `activity_date` together form the composite partition key.
- `activity_id` is the clustering column.

Rows with the same complete partition key belong to the same logical partition.

## 2.4 Composite partition key

The syntax:

```sql
PRIMARY KEY (
    (student_id, activity_date),
    activity_id
)
```

means:

```text
PARTITION KEY:
(student_id, activity_date)

CLUSTERING COLUMN:
activity_id
```

Both partition-key components participate in token generation.

Changing either component can result in a different partition key and therefore a different token.

## 2.5 Partition key vs clustering column

| Property | Partition key | Clustering column |
|---|---|---|
| Main role | Identifies partition | Organises rows inside partition |
| Token calculation | Yes | No, not independently |
| Partition placement | Determines token | Does not independently determine token |
| Ordering | Not its primary purpose | Controls row ordering |
| Composite support | Yes | Yes |

## 2.6 Why partition-key design matters

Suppose we create:

```sql
CREATE TABLE student_activities (
    student_id UUID,
    activity_id TIMEUUID,
    activity_type TEXT,
    PRIMARY KEY (student_id, activity_id)
);
```

All activity rows for one student belong to one partition.

This may work well for students with moderate activity volume.

But what if one student generates millions of activities?

The partition may become very large.

Possible consequences:

- Large reads.
- Storage pressure.
- Hot partitions.
- Increased latency.
- Compaction and operational complications.

A better model may introduce time buckets:

```sql
CREATE TABLE student_activities_by_day (
    student_id UUID,
    activity_date DATE,
    activity_id TIMEUUID,
    activity_type TEXT,
    PRIMARY KEY (
        (student_id, activity_date),
        activity_id
    )
);
```

Now the student's activities are divided by date.

## 2.7 Query-first modelling reminder

Cassandra data modelling starts with application access patterns.

Example requirements:

1. Find student by ID.
2. Find activities for a student on a specific date.
3. Find courses for a student.
4. Find recent activities for a student.

Each query may need a purpose-built table.

Do not design a table solely because it resembles a relational database schema.

## 2.8 Lab — Inspect primary keys

Create a keyspace:

```sql
CREATE KEYSPACE IF NOT EXISTS distribution_lab
WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 1
};
```

Create a table:

```sql
CREATE TABLE IF NOT EXISTS distribution_lab.student_events (
    student_id UUID,
    event_date DATE,
    event_id TIMEUUID,
    event_type TEXT,
    PRIMARY KEY (
        (student_id, event_date),
        event_id
    )
);
```

Inspect:

```sql
DESCRIBE TABLE distribution_lab.student_events;
```

Answer:

- What is the partition key?
- What is the clustering column?
- Which columns determine the partition token?
- Which column organises rows inside a partition?

## 2.9 Knowledge checkpoint

- [ ] Understand partition key.
- [ ] Understand primary key.
- [ ] Understand composite partition key.
- [ ] Understand clustering columns.
- [ ] Explain partition placement.
- [ ] Design a query-specific partition key.

---

# 🧩 CHAPTER 03 — TOKEN ARCHITECTURE AND TOKEN GENERATION

Now we enter Cassandra's mathematical side. 🧮

Don't worry.

Hum maths ko step-by-step samjhenge.

## 3.1 What is a token?

A token is a numerical value associated with a partition key.

Cassandra's partitioner calculates this value.

Example:

```text
PARTITION KEY
      |
      v
HASH FUNCTION
      |
      v
   TOKEN
```

The token determines the partition's location in Cassandra's token space.

## 3.2 Why do we need tokens?

Imagine 10 lakh records.

Cassandra needs a systematic way to distribute these records across cluster nodes.

If the database simply used arbitrary manual assignments, managing cluster expansion and node removal would become more complicated.

Tokens provide a common numerical space for partition placement.

## 3.3 Token generation example

Imagine a simplified hash function:

```text
INPUT: STUDENT-101

HASH FUNCTION
      |
      v
OUTPUT: 4500
```

This `4500` is an illustrative token.

Real Cassandra uses its configured partitioner.

For the common Murmur3Partitioner:

- The partition key is encoded.
- Murmur3 hashing is applied.
- A signed 64-bit token is produced.

## 3.4 Signed 64-bit integer

A signed 64-bit integer uses 64 bits to represent positive and negative values.

For Cassandra's Murmur3 token space, the range is:

```text
-2^63  to  2^63 - 1
```

In decimal:

```text
-9,223,372,036,854,775,808

             to

 9,223,372,036,854,775,807
```

This is a huge numerical range.

Imagine a number line:

```text
MIN TOKEN                         MAX TOKEN

   -∞ ------------------------------- +∞
```

More accurately, the token domain has finite signed 64-bit boundaries.

## 3.5 Important distinction: Token is not row ID

A token:

- Is calculated from the partition key.
- Is used for partition placement.
- Is not normally a user-facing identifier.
- Does not independently identify every row.
- Does not replace the primary key.

Two different partition keys can theoretically produce the same token because hashing maps a large input space into a finite output space.

This is called a hash collision.

Cassandra still distinguishes partitions using their actual partition-key values.

## 3.6 Token calculation using CQL

Cassandra provides a `token()` function.

Example:

```sql
SELECT
    student_id,
    token(student_id)
FROM distribution_lab.students_by_id
WHERE student_id =
    11111111-1111-1111-1111-111111111111;
```

This example assumes the table exists and `student_id` is its partition key.

For a composite partition key, the token function must receive all partition-key components in the correct order.

## 3.7 Why token values can look random

Hashing aims to spread different input keys throughout the token space.

For example:

```text
STUDENT-101  → TOKEN A
STUDENT-102  → TOKEN B
STUDENT-103  → TOKEN C
STUDENT-104  → TOKEN D
```

Small input changes can produce very different hash outputs.

This helps avoid simple sequential clustering of partition keys.

But hashing does not guarantee that the actual workload is evenly distributed.

A popular key can still receive millions of requests.

## 3.8 Mini experiment — Hash distribution

Generate 10,000 sample identifiers.

Calculate a suitable 64-bit hash for each.

Plot the resulting values.

Observe:

- Are values spread across the range?
- Are there clusters?
- How many values fall into each interval?

For an accurate Cassandra comparison, use the actual Cassandra Murmur3Partitioner implementation rather than a different hash function.

---

# 🧩 CHAPTER 04 — CONSISTENT HASHING

## 4.1 What is hashing?

Hashing transforms input data into a fixed-size output.

Example:

```text
"AMAN"
   |
   v
HASH FUNCTION
   |
   v
123456
```

The output is called a hash value.

Hash functions are useful in:

- Distributed databases.
- Hash tables.
- Data partitioning.
- File integrity systems.
- Caching.
- Cryptography.

Not all hash functions are cryptographic.

Murmur3 is a non-cryptographic hash function.

## 4.2 What is consistent hashing?

Consistent hashing is a technique used to map keys and nodes into a shared hash space.

It helps minimise data movement when the set of nodes changes.

Imagine 3 nodes:

```text
NODE A
NODE B
NODE C
```

Data keys are mapped into the same token space.

Each token range is owned by a node.

When a new node is added, only selected token ranges need to change ownership rather than every key being remapped in a completely new global layout.

## 4.3 Why ordinary modulo hashing can be problematic

Consider a naive partitioning rule:

```python
node = hash(key) % number_of_nodes
```

Suppose:

```text
Number of nodes = 3
```

Now add a fourth node.

The modulus changes.

Many keys may map to different nodes.

```text
3 NODES
   |
   v
KEY % 3
   |
   v
PLACEMENT

ADD NODE

4 NODES
   |
   v
KEY % 4
   |
   v
MANY KEYS REMAPPED
```

This can create substantial data movement.

## 4.4 Consistent hashing concept

Imagine a circular token space.

```text
              TOKEN SPACE

                 NODE A
                    |
              .-----------.
           .-'             '-.
         /                     \
        |                       |
   NODE D                       NODE B
        |                       |
         \                     /
           '-.             .-'
              '-----------'
                    |
                 NODE C
```

Partition keys are hashed into positions on this space.

A node owns token ranges according to the ring's ownership arrangement.

## 4.5 Adding a node

Suppose we have:

```text
BEFORE

NODE A
NODE B
NODE C
```

Add NODE D.

Some token ranges are reassigned to the new node.

```text
AFTER

NODE A
NODE B
NODE C
NODE D
```

The important idea:

Only affected token ranges need to move, not every partition in the entire cluster.

## 4.6 Consistent hashing does not mean perfect balance

Important engineering lesson:

Consistent hashing helps manage placement and node membership changes.

It does not automatically guarantee:

- Equal disk usage.
- Equal request traffic.
- Equal CPU consumption.
- Equal partition sizes.
- Equal replica workload.

Those require additional analysis.

---

# 🧩 CHAPTER 05 — CASSANDRA TOKEN RING

## 5.1 What is a token ring?

Cassandra organises token ownership in a logical ring.

Each node owns one or more token ranges.

The ring is a logical representation of token-space ownership.

```text
                 NODE A
              .-----------.
            /               \
           /                 \
      NODE D                 NODE B
           \                 /
            \               /
              '-----------'
                 NODE C
```

Again, this is a visual abstraction.

It does not mean Cassandra nodes are physically connected in a circular cable or network.

## 5.2 Linear representation

The ring can also be imagined as a wrapped number line.

```text
MIN TOKEN -------------------------- MAX TOKEN
    |                                  |
    +-------------- WRAP --------------+
```

The maximum and minimum token boundaries connect logically.

## 5.3 How ownership works

A node owns token ranges.

A partition's token determines the range to which it belongs.

Conceptual example:

| Token range | Owning node |
|---|---|
| Range A | Node 1 |
| Range B | Node 2 |
| Range C | Node 3 |

Actual ownership depends on the cluster's token configuration.

## 5.4 Token ring vs physical topology

Do not confuse:

**Logical token ownership**

with:

**Physical node placement**

A node may own multiple token ranges.

Nodes may belong to different racks and data centres.

Replication strategy determines where replicas are placed.

## 5.5 Inspect the token ring

Useful commands:

```bash
nodetool status
```

Displays cluster node information, including ownership-related information.

```bash
nodetool ring
```

Displays token-ring information where supported by the Cassandra version.

Check the available command options:

```bash
nodetool help
```

Remember:

Command output and behaviour can vary between Cassandra releases and distributions.

## 5.6 Practical exercise

Create a token-ring notebook.

Document:

- Node address.
- Data centre.
- Rack.
- Token ownership.
- Node status.
- Number of owned token ranges where applicable.

Use a real multi-node cluster for meaningful distribution experiments.

---

# 🧩 CHAPTER 06 — MURMUR3PARTITIONER

## 6.1 What is a partitioner?

A partitioner is responsible for mapping partition keys into token values.

It determines the hashing mechanism used for token generation.

The partitioner is a fundamental part of Cassandra's data distribution architecture.

## 6.2 Murmur3Partitioner

Murmur3Partitioner is the common default partitioner in modern Cassandra deployments.

It uses Murmur3 hashing to generate signed 64-bit token values from partition keys.

Conceptually:

```text
       PARTITION KEY
              |
              v
       KEY ENCODING
              |
              v
       MURMUR3 HASH
              |
              v
       SIGNED 64-BIT TOKEN
              |
              v
        TOKEN OWNERSHIP
```

## 6.3 Why Murmur3?

Murmur3 is designed to provide fast, well-distributed non-cryptographic hashing.

It is useful for data distribution.

It is not designed to protect passwords or provide cryptographic security.

## 6.4 Example

Imagine these partition keys:

```text
STUDENT-101
STUDENT-102
STUDENT-103
STUDENT-104
```

Their tokens may be widely distributed throughout the token space.

The actual token values depend on the encoded partition key and Murmur3 implementation.

Never invent token values in an operational report.

Retrieve or calculate them using the actual Cassandra implementation.

## 6.5 Partition key encoding

For composite partition keys, Cassandra encodes the components in a specific binary format before hashing.

Therefore, do not calculate a composite token by casually concatenating strings.

For accurate results, use Cassandra's own implementation or a verified compatible driver function.

## 6.6 Practical inspection

Example CQL:

```sql
SELECT
    student_id,
    token(student_id)
FROM distribution_lab.students_by_id;
```

A broad table scan may be expensive on a large table.

Use this kind of query only with an appropriately sized development dataset or controlled environment.

## 6.7 Research task

Investigate:

1. What is MurmurHash3?
2. What is a 64-bit signed integer?
3. Why is Murmur3 not cryptographic?
4. How does Cassandra encode composite partition keys?
5. How does the token relate to vnode ownership?

Deliverable:

`docs/MURMUR3_TOKEN_RESEARCH.md`

---

# 🧩 CHAPTER 07 — TOKEN RANGES AND OWNERSHIP

## 7.1 What is a token range?

A token range represents a section of the token space.

Nodes own token ranges.

For a simplified example:

```text
TOKEN SPACE

-1000       -500        0        500       1000
  |-----------|---------|---------|----------|
       A           B         C         D
```

This is an illustrative range layout, not actual Cassandra token output.

## 7.2 Ownership

Ownership means a node is responsible for a token range in the cluster's token arrangement.

A node may own multiple ranges.

This becomes especially important with vnodes.

## 7.3 Primary ownership vs replica placement

Suppose a partition token falls within Node A's owned range.

Node A is the primary owner in the token-range sense.

However, other nodes may hold replicas according to the replication strategy.

```text
            PARTITION TOKEN
                   |
                   v
             TOKEN RANGE
                   |
                   v
              NODE A
            PRIMARY OWNER
                   |
                   v
              REPLICATION
              /        \
             v          v
          NODE B      NODE C
          REPLICA     REPLICA
```

The phrase "primary owner" here refers to token-range ownership, not a master node in a master-slave architecture.

Cassandra remains peer-to-peer.

## 7.4 Token ownership is not the same as replica count

A node can own a token range and also hold replicas for other ranges.

This means physical storage responsibilities can overlap.

## 7.5 Inspect ownership

Useful commands:

```bash
nodetool status
```

```bash
nodetool ring
```

For a partition-specific endpoint investigation, consult the command options for your Cassandra release:

```bash
nodetool help getendpoints
```

The endpoint lookup can help identify nodes holding replicas for a given partition.

## 7.6 Ownership analysis

Create a report containing:

- Node name.
- Node address.
- Data centre.
- Rack.
- Token ranges.
- Ownership percentage.
- Node status.

Remember:

Token ownership percentage is not equivalent to actual request load or disk utilisation.

---

# 🧩 CHAPTER 08 — VIRTUAL NODES (VNODES)

## 8.1 What is a virtual node?

A virtual node is a token range assigned to a physical Cassandra node.

Imagine a company with three employees.

Initially, each employee manages one large territory.

```text
EMPLOYEE A → TERRITORY A
EMPLOYEE B → TERRITORY B
EMPLOYEE C → TERRITORY C
```

Now divide each territory into smaller regions.

```text
EMPLOYEE A
  ├── REGION 1
  ├── REGION 2
  └── REGION 3
```

The employee is physical.

The regions are logical.

Similarly:

- Physical node = actual Cassandra machine.
- Vnode = logical token range owned by that node.

## 8.2 Physical node vs virtual node

| Physical Node | Virtual Node |
|---|---|
| Actual machine/process | Logical token range |
| Has CPU and RAM | Does not represent separate hardware |
| Has storage | Shares its physical node's resources |
| Runs Cassandra | Belongs to a Cassandra node's token ownership |

## 8.3 Why vnodes exist

Without vnodes, a physical node may own one or a small number of large ranges.

With vnodes, ownership is divided across multiple token ranges.

Benefits can include:

- More flexible data distribution.
- More manageable node expansion.
- Better balancing of token ownership.
- Distribution of ranges among nodes.

## 8.4 Vnode visualisation

```text
             PHYSICAL NODE A
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
      VNODE 1     VNODE 2     VNODE 3


             PHYSICAL NODE B
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
      VNODE 4     VNODE 5     VNODE 6
```

The number of vnodes is configurable and should be selected according to the Cassandra version, topology and operational requirements.

Do not assume every cluster has the same vnode configuration.

## 8.5 Vnodes and balancing

Vnodes can improve token-range distribution.

But they do not guarantee balanced:

- Partition sizes.
- Request rates.
- CPU usage.
- Network traffic.
- Disk utilisation.

For example:

```text
NODE A
Token ownership: 33%
Requests:        20%

NODE B
Token ownership: 33%
Requests:        70%

NODE C
Token ownership: 34%
Requests:        10%
```

Token ownership is similar, but request distribution is not.

## 8.6 Vnode disadvantages and trade-offs

Vnodes also introduce operational considerations:

- More token ranges to manage.
- Streaming complexity during topology changes.
- Potentially different repair and operational overhead.
- More complicated ownership visualisation.

The right configuration is workload and deployment dependent.

## 8.7 Practical lab

1. Inspect the cluster's vnode configuration.
2. Record the number of tokens per node.
3. Compare ownership across nodes.
4. Investigate token-range distribution.
5. Document the difference between ownership balance and workload balance.

---

# 🧩 CHAPTER 09 — PARTITION DISTRIBUTION ACROSS NODES

## 9.1 What is partition distribution?

Partition distribution describes how partitions are mapped to nodes through token ownership.

Example:

```text
         12 PARTITIONS
                |
                v
        TOKEN CALCULATION
                |
        +-------+-------+
        |       |       |
        v       v       v
      NODE A  NODE B  NODE C
        |       |       |
        4       4       4
```

This is an idealised example.

Actual distribution may be uneven.

## 9.2 Why can distribution become uneven?

Possible reasons:

- Poor partition-key selection.
- Small sample size.
- Skewed key generation.
- Uneven workload.
- Large partitions.
- Unequal node capacity.
- Topology and token configuration.

## 9.3 Important: Equal partition count does not mean equal storage

Imagine:

```text
NODE A
100 PARTITIONS
Average size: 1 KB

NODE B
100 PARTITIONS
Average size: 100 MB
```

Both nodes have the same number of partitions.

But their storage usage is completely different.

Therefore, measure more than partition count.

## 9.4 Distribution metrics

Important metrics:

- Number of partitions.
- Estimated partition size.
- Disk usage.
- Read requests.
- Write requests.
- Read latency.
- Write latency.
- CPU utilisation.
- Network throughput.

## 9.5 Practical experiment

Create 100,000 synthetic partition keys.

Use a verified Murmur3 implementation.

Divide the token space into equal-width intervals.

Count tokens in each interval.

Visualise the results.

Question:

Does the key distribution appear reasonably uniform?

Now generate skewed keys.

Observe what changes.

---

# 🧩 CHAPTER 10 — REPLICA PLACEMENT AND PARTITION OWNERSHIP

This chapter connects partitioning with replication.

## 10.1 Partition ownership

Partition ownership identifies the node responsible for a token range.

## 10.2 Replica placement

Replica placement determines which nodes maintain copies of a partition.

Suppose:

```text
PARTITION P
     |
     v
TOKEN RANGE OWNER
     |
     v
NODE A
     |
     +----------------+
     |                |
     v                v
  NODE B           NODE C
```

Here:

- Node A owns the relevant token range.
- Nodes B and C hold replicas.
- Exact placement depends on the replication strategy and topology.

## 10.3 Replication Factor example

Suppose RF = 3 within one data centre.

Then the partition has three replicas in that replication scope.

```text
       PARTITION P

       +----+----+----+
       |    |    |    |
       v    v    v    v
      NODE A NODE B NODE C
```

The replication factor is not the number of token ranges owned by a node.

## 10.4 Why rack awareness matters

Imagine three replicas are placed in the same physical rack.

If that rack loses power, all three replicas may become unavailable.

Topology-aware placement tries to distribute replicas across failure domains.

Example:

```text
              DATA CENTRE
                   |
        +----------+----------+
        |          |          |
        v          v          v
      RACK 1     RACK 2     RACK 3
        |          |          |
        v          v          v
      NODE A     NODE B     NODE C
```

NetworkTopologyStrategy and the configured snitch help Cassandra account for data-centre and rack topology.

## 10.5 Important distinction

| Concept | Question answered |
|---|---|
| Partitioning | Which logical partition is this? |
| Token | Where does its key map in token space? |
| Ownership | Which node owns the token range? |
| Replication | Which nodes hold copies? |
| Consistency | How many responses are required? |

Keep these five concepts separate.

---

# 🧩 CHAPTER 11 — DATA LOCALITY AND ROUTING

## 11.1 What is data locality?

Data locality refers to how close a request is to the data it needs.

In distributed systems, distance can mean:

- Network hops.
- Network latency.
- Data-centre boundaries.
- Rack boundaries.
- Physical geography.

## 11.2 Why does locality matter?

Suppose your API runs in DC1.

Your Cassandra replicas are in DC1 and DC2.

Accessing a nearby replica may have lower latency than accessing a distant data centre.

Conceptually:

```text
            API IN DC1
                 |
        +--------+--------+
        |                 |
        v                 v
     NODE A             NODE D
      DC1                DC2
        |                 |
        v                 v
   LOWER NETWORK       LONGER NETWORK
   DISTANCE            DISTANCE
```

Actual latency depends on network conditions and routing.

## 11.3 Local data-centre configuration

The Cassandra driver can be configured with knowledge of the application's local data centre.

This helps the driver choose suitable nodes according to its load-balancing policy.

Example with Python driver concepts:

```python
from cassandra.cluster import Cluster
from cassandra.policies import DCAwareRoundRobinPolicy

cluster = Cluster(
    contact_points=["127.0.0.1"],
    load_balancing_policy=(
        DCAwareRoundRobinPolicy(
            local_dc="dc1"
        )
    )
)
```

This is an illustrative configuration.

The configured data-centre name must match the actual Cassandra topology.

Production configurations should also consider authentication, TLS, contact points and driver compatibility.

## 11.4 Locality is not just geography

A request may have good network locality but still suffer from:

- Hot partitions.
- Slow disks.
- High CPU.
- Large result sets.
- Compaction pressure.
- Replica contention.

Therefore, locality is one performance factor, not the entire performance story.

---

# 🧩 CHAPTER 12 — COORDINATOR NODE AND REQUEST ROUTING

## 12.1 What is a coordinator?

A coordinator is the Cassandra node that receives and handles a particular client request.

Important:

Cassandra is peer-to-peer.

There is no permanent master node that handles all database requests.

Any suitable node can act as coordinator.

## 12.2 Request flow

Suppose the application wants to retrieve a student's profile.

```text
          PYTHON APPLICATION
                   |
                   v
              NODE A
             COORDINATOR
                   |
          +--------+--------+
          |                 |
          v                 v
        NODE B            NODE C
        REPLICA           REPLICA
          |                 |
          +--------+--------+
                   |
                   v
                RESULT
```

The coordinator:

1. Receives the request.
2. Determines the relevant replica set.
3. Sends requests to required replicas.
4. Collects acknowledgements or data.
5. Applies the configured consistency behaviour.
6. Returns the result or error.

## 12.3 Coordinator selection

The client driver selects a node according to its load-balancing policy.

The selected node becomes coordinator for that request.

Different requests may use different coordinators.

## 12.4 Coordinator is not necessarily the partition owner

A coordinator may not own the target partition's primary token range.

It can coordinate the request on behalf of the client.

This is an important distinction.

## 12.5 Coordinator overload

A coordinator may experience heavy load because of:

- High request rate.
- Expensive queries.
- Large partitions.
- Many replica interactions.
- Network congestion.
- Poor client routing.

Investigate coordinator-side metrics and workload distribution when debugging latency.

---

# 🧩 CHAPTER 13 — TOKEN-AWARE ROUTING

Now we reach an important performance optimisation.

## 13.1 What is token-aware routing?

Token-aware routing is a driver routing strategy that uses knowledge of partition tokens and replica placement to prefer a node that is a replica for the target partition.

This can reduce unnecessary network hops.

## 13.2 Without token-aware routing

```text
APPLICATION
     |
     v
RANDOM COORDINATOR
     |
     v
PARTITION REPLICA
```

The first node may not hold the target partition.

## 13.3 With token-aware routing

```text
APPLICATION
     |
     v
TOKEN-AWARE DRIVER
     |
     v
TARGET REPLICA
```

The driver can prefer an appropriate replica when the query and routing metadata allow it.

## 13.4 Why is it useful?

Potential benefits:

- Better data locality.
- Reduced coordination hops.
- Lower network overhead.
- Improved latency in suitable workloads.

## 13.5 Important limitations

Token-aware routing depends on:

- Driver support.
- Correct partition-key metadata.
- Prepared statement metadata.
- Available topology information.
- Load-balancing policy configuration.

If the driver cannot determine the partition key for a request, token-aware routing may not be applicable.

## 13.6 Python driver example

The Python driver's load-balancing configuration can use a token-aware policy layered over a data-centre-aware policy.

Illustrative configuration:

```python
from cassandra.cluster import Cluster
from cassandra.policies import (
    DCAwareRoundRobinPolicy,
    TokenAwarePolicy
)

base_policy = DCAwareRoundRobinPolicy(
    local_dc="dc1"
)

cluster = Cluster(
    contact_points=["127.0.0.1"],
    load_balancing_policy=(
        TokenAwarePolicy(base_policy)
    )
)
```

Exact driver policy behaviour and configuration should be verified against the installed driver version.

## 13.7 Experiment

Compare:

- Ordinary round-robin routing.
- Data-centre-aware routing.
- Token-aware routing.

Measure:

- Request latency.
- Coordinator selection.
- Network hops where observable.
- Throughput.
- Replica locality.

Do not claim performance improvements without measuring them.

---

# 🧩 CHAPTER 14 — HOT PARTITIONS AND DATA SKEW

This is one of the most important real-world problems.

## 14.1 What is a hot partition?

A hot partition is a partition that receives disproportionately high traffic or workload.

Imagine:

```text
NODE A
   |
   +-- PARTITION 1
   +-- PARTITION 2
   +-- PARTITION 3


NODE B
   |
   +-- PARTITION 4
   +-- PARTITION 5
   +-- PARTITION 6
```

Suppose Partition 1 receives 90% of requests.

Even if storage is distributed, the workload is not balanced.

## 14.2 Real-world example

Suppose a social media platform has a celebrity account.

Millions of users open that account.

If the data model directs a very large amount of traffic to one partition, that partition can become hot.

## 14.3 Hot partition symptoms

Possible signs:

- High latency for specific keys.
- Uneven request rates.
- Concentrated coordinator or replica workload.
- Large partition sizes.
- High disk I/O.
- Node-level performance imbalance.

## 14.4 What is data skew?

Data skew means data or workload is unevenly distributed.

Example:

```text
IDEAL DISTRIBUTION

NODE A  ███████
NODE B  ███████
NODE C  ███████


SKEWED DISTRIBUTION

NODE A  ███
NODE B  ███████████████████
NODE C  █████
```

## 14.5 Why hashing does not eliminate hot partitions

Hashing distributes different keys across token space.

But if one key is extremely popular, every request for that key still targets the same partition.

```text
1,000,000 REQUESTS
         |
         v
   SAME PARTITION KEY
         |
         v
    SAME PARTITION
```

Hashing cannot split the workload for one logical partition automatically.

## 14.6 Solutions

Possible strategies:

### Time bucketing

Add a time dimension to the partition key.

```text
(student_id, activity_date)
```

### Controlled sharding

Divide a very hot logical entity across multiple partitions using a carefully designed shard identifier.

### Query-specific tables

Create different tables for distinct access patterns.

### Workload redesign

Reduce repeated requests and avoid unnecessary large reads.

### Caching

Use caching where the consistency and freshness requirements permit it.

## 14.7 Sharding example

Imagine a popular counter.

Instead of:

```text
counter_id = GLOBAL_COUNTER
```

A carefully designed sharded approach may use:

```text
GLOBAL_COUNTER + SHARD_1
GLOBAL_COUNTER + SHARD_2
GLOBAL_COUNTER + SHARD_3
```

Requests are distributed across shards.

But reads must combine the shard values.

This changes application complexity and consistency semantics.

Never introduce sharding without evaluating the full read/write workload.

---

# 🧩 CHAPTER 15 — PARTITION SIZE AND DISTRIBUTION ANALYSIS

## 15.1 What is partition size?

Partition size is the amount of data associated with one logical Cassandra partition.

It includes stored row and cell data and can involve additional storage-engine overhead.

A partition may grow as more rows are inserted.

## 15.2 Why should we care?

Very large partitions can cause:

- Expensive reads.
- Large result sets.
- Increased memory pressure.
- Compaction complications.
- Unpredictable latency.
- Operational difficulties.

## 15.3 Example

Bad conceptual design:

```text
PARTITION KEY = STUDENT_ID

STUDENT 101
   |
   +-- 10,000 ACTIVITIES
   +-- 20,000 NOTIFICATIONS
   +-- 30,000 EVENTS
   +-- 50,000 LOGS
```

Better approach:

Design separate tables and bounded partitions around actual access patterns.

## 15.4 Partition sizing questions

Before finalising a partition design, ask:

1. How many rows can one partition contain?
2. How much data can it store?
3. How frequently will it be read?
4. How frequently will it be updated?
5. Can one key become unusually popular?
6. Is the partition bounded?
7. Does the query retrieve a controlled amount of data?
8. Does the partition key match the access pattern?

## 15.5 Estimating partition size

A simplified planning estimate:

```text
Estimated partition size
    ≈
Number of rows
    ×
Average row data size
    +
Storage overhead
```

This is a rough model, not an exact SSTable or on-disk size calculation.

Actual storage depends on:

- Encoding.
- Compression.
- Metadata.
- Tombstones.
- Cell structure.
- SSTable layout.
- Compaction.
- Other storage-engine overhead.

## 15.6 Practical analysis

Create synthetic data with:

- Small partitions.
- Medium partitions.
- Large partitions.

Measure:

- Query latency.
- Rows returned.
- Data size.
- Disk usage.
- Read behaviour.

Compare the results.

---

# 🧩 CHAPTER 16 — PARTITION SIZING AND WORKLOAD ENGINEERING

## 16.1 What is workload engineering?

Workload engineering means designing a database around how an application actually uses it.

Cassandra is query-driven.

Therefore, partition design must consider both data volume and access patterns.

## 16.2 Example: StudentHub

Suppose requirements include:

```text
1. Get student profile.
2. Get student activities for a date.
3. Get course enrolments.
4. Get recent notifications.
```

Possible tables:

```text
students_by_id
student_activities_by_day
courses_by_student
notifications_by_student_month
```

Each table supports a particular query.

## 16.3 Time bucketing

Suppose one student generates 1 million events per year.

Keeping every event in one partition may create an oversized partition.

Instead:

```text
STUDENT 101

2026-01-01 → PARTITION A
2026-01-02 → PARTITION B
2026-01-03 → PARTITION C
```

Now queries can target specific date buckets.

## 16.4 Choosing bucket size

Possible buckets:

- Hourly.
- Daily.
- Weekly.
- Monthly.

Selection depends on:

- Write volume.
- Read patterns.
- Retention period.
- Maximum partition size.
- Query latency.
- Data lifecycle.

There is no universally correct bucket size.

## 16.5 Over-bucketing

Too many tiny partitions can increase metadata and query-management overhead.

## 16.6 Under-bucketing

Too few large partitions can create:

- Hot partitions.
- Large reads.
- Storage problems.
- Increased latency.

The objective is not simply "make partitions smaller".

The objective is to create partitions that match workload characteristics.

## 16.7 Workload modelling worksheet

For each table, document:

| Question | Example |
|---|---|
| Main query | Get activities by student and day |
| Partition key | student_id + activity_date |
| Clustering key | activity_id |
| Expected rows | Estimate from workload |
| Expected size | Estimate from row size |
| Read frequency | Requests per minute |
| Write frequency | Events per second |
| Retention | Business-defined |
| Pagination | Required or not |
| Hot-key risk | Low, medium or high |

---

# 🧩 CHAPTER 17 — NODE ADDITION AND TOKEN REDISTRIBUTION

## 17.1 Why add nodes?

A Cassandra cluster may need more nodes when:

- Storage demand increases.
- Request throughput increases.
- Existing nodes approach capacity.
- New failure-domain capacity is required.

## 17.2 Before adding a node

Evaluate:

- Current cluster health.
- Token configuration.
- Data-centre topology.
- Rack placement.
- Disk capacity.
- Network bandwidth.
- Replication strategy.
- Streaming capacity.
- Repair status.

## 17.3 What happens when a node joins?

A new node receives token ownership according to cluster configuration.

Existing data must be streamed to the new node for the ranges it becomes responsible for.

Conceptually:

```text
BEFORE

NODE A
NODE B
NODE C


ADD NODE D


AFTER

NODE A
NODE B
NODE C
NODE D
```

The cluster redistributes affected token ranges.

## 17.4 Streaming

Streaming is the process through which Cassandra transfers data between nodes during operations such as bootstrap and topology changes.

It can consume:

- Network bandwidth.
- Disk I/O.
- CPU.
- Memory.

## 17.5 Why topology changes need planning

Adding a node is not just turning on another server.

Poorly planned topology changes may cause:

- Network saturation.
- Streaming pressure.
- Increased latency.
- Disk capacity problems.
- Temporary operational instability.

## 17.6 Practical lab

In a disposable multi-node cluster:

1. Record initial topology.
2. Record token ownership.
3. Add a node using a version-appropriate procedure.
4. Monitor node state.
5. Observe streaming.
6. Inspect final ownership.
7. Compare the cluster before and after.

Never perform node bootstrap experiments on production infrastructure without an approved operational plan.

---

# 🧩 CHAPTER 18 — NODE REMOVAL AND DATA MOVEMENT

## 18.1 Why remove a node?

Possible reasons:

- Hardware replacement.
- Capacity changes.
- Infrastructure migration.
- Node retirement.
- Topology redesign.

## 18.2 What happens when a node leaves?

The remaining cluster must maintain the required ownership and replica placement.

The exact process depends on how the node is removed.

## 18.3 Decommission

Decommission is an orderly operation for removing a node from the cluster.

The node streams the relevant data to appropriate remaining nodes as part of the procedure.

Conceptually:

```text
BEFORE

NODE A
NODE B
NODE C
NODE D

REMOVE NODE D

AFTER

NODE A
NODE B
NODE C
```

## 18.4 Failed node vs intentional removal

Important distinction:

| Failed node | Intentional removal |
|---|---|
| Unexpected unavailability | Planned operation |
| Recovery workflow may be required | Decommission can be appropriate |
| Data state may be uncertain | Controlled data movement |
| Requires failure investigation | Requires capacity and topology planning |

Do not decommission a node merely because it is temporarily down.

## 18.5 Operational commands

For cluster inspection:

```bash
nodetool status
```

For command help:

```bash
nodetool help
```

Decommission is a state-changing operation.

Study the version-specific command and preconditions before running it.

---

# 🧩 CHAPTER 19 — REBALANCING AND CLUSTER EXPANSION

## 19.1 What is rebalancing?

Rebalancing means adjusting data and workload responsibilities across cluster resources.

In Cassandra, token ownership and replica placement determine data responsibilities.

Topology changes can cause data to move between nodes.

## 19.2 Why rebalancing matters

Imagine:

```text
NODE A: 90% STORAGE USED
NODE B: 30% STORAGE USED
NODE C: 35% STORAGE USED
```

This indicates potential imbalance.

But before changing the cluster, investigate the cause.

Possible reasons:

- Uneven token ownership.
- Large partitions.
- Skewed workload.
- Different node capacities.
- Replica placement.
- Compaction-related temporary disk usage.

## 19.3 Token balance vs storage balance vs workload balance

These are three separate concepts.

```text
TOKEN BALANCE
      |
      v
How token ownership is distributed.


STORAGE BALANCE
      |
      v
How much disk data each node stores.


WORKLOAD BALANCE
      |
      v
How much work each node performs.
```

One can be balanced while the others are not.

## 19.4 Expansion planning

Before expansion:

1. Inspect cluster health.
2. Measure storage.
3. Measure request workload.
4. Review token ownership.
5. Check replica placement.
6. Estimate streaming requirements.
7. Plan capacity.
8. Execute controlled expansion.
9. Monitor performance.
10. Verify final topology.

## 19.5 Capacity planning

A simple capacity model:

```text
Total logical data
       |
       v
Replication factor
       |
       v
Approximate replicated data
       |
       v
Add operational headroom
       |
       v
Estimate cluster capacity
```

This is a starting estimate only.

Real capacity planning must include compaction temporary space, snapshots, commit logs, repair activity, tombstones, free-space requirements and node-level overhead.

---

# 🧩 CHAPTER 20 — PARTITIONING PERFORMANCE AND OPTIMISATION

This is where all previous concepts come together.

## 20.1 Performance is multidimensional

A Cassandra query's performance depends on more than token placement.

Important factors:

- Partition-key design.
- Partition size.
- Replica placement.
- Coordinator location.
- Consistency level.
- Network latency.
- Disk I/O.
- Compaction.
- Query shape.
- Workload distribution.

## 20.2 Performance investigation framework

When a query is slow, ask:

```text
             SLOW QUERY
                  |
                  v
          CHECK PARTITION KEY
                  |
                  v
          CHECK PARTITION SIZE
                  |
                  v
          CHECK REPLICA ROUTING
                  |
                  v
          CHECK COORDINATOR
                  |
                  v
          CHECK NETWORK LATENCY
                  |
                  v
          CHECK STORAGE ACTIVITY
                  |
                  v
          CHECK WORKLOAD SKEW
                  |
                  v
           ENGINEERING REPORT
```

## 20.3 Avoid random optimisation

Bad approach:

- Increase every timeout.
- Add nodes immediately.
- Change replication factor randomly.
- Change vnode configuration without analysis.
- Add caching without measuring.

Better approach:

1. Collect metrics.
2. Reproduce the workload.
3. Identify bottleneck.
4. Form a hypothesis.
5. Run a controlled experiment.
6. Compare results.
7. Document trade-offs.

## 20.4 Useful tools

### nodetool

```bash
nodetool status
```

```bash
nodetool ring
```

```bash
nodetool info
```

```bash
nodetool tpstats
```

```bash
nodetool tablestats
```

These commands expose different aspects of cluster and table behaviour.

Availability and output vary by Cassandra version.

### CQL

```sql
SELECT token(student_id)
FROM distribution_lab.students_by_id
WHERE student_id =
    11111111-1111-1111-1111-111111111111;
```

### Monitoring

Explore:

- CPU.
- Memory.
- Disk I/O.
- Network.
- Read latency.
- Write latency.
- Pending tasks.
- Dropped messages.
- Storage utilisation.

---

# 🧪 03. PRACTICAL LABORATORY PROGRAM

This section turns the 20 chapters into practical exercises.

## LAB 01 — Partitioning Fundamentals

Tasks:

1. Create a student dataset.
2. Divide it into logical groups.
3. Understand why partitioning is required.
4. Compare single-node and multi-node concepts.
5. Document benefits and limitations.

Deliverable:

`labs/01-partitioning-fundamentals/`

## LAB 02 — Partition-Key Engineering

Tasks:

1. Create simple primary-key tables.
2. Create composite partition-key tables.
3. Identify partition-key components.
4. Identify clustering columns.
5. Design a student activity table.

Deliverable:

`labs/02-partition-key-engineering/`

## LAB 03 — Token Generation

Tasks:

1. Create a Cassandra table.
2. Insert sample records.
3. Retrieve partition tokens.
4. Record token values.
5. Study signed 64-bit token ranges.

Deliverable:

`labs/03-token-generation/`

## LAB 04 — Consistent Hashing

Tasks:

1. Understand modulo hashing.
2. Simulate node placement.
3. Add a simulated node.
4. Compare key remapping.
5. Implement a consistent-hashing visualisation.

Deliverable:

`labs/04-consistent-hashing/`

## LAB 05 — Token Ring

Tasks:

1. Inspect a Cassandra cluster.
2. Run `nodetool status`.
3. Inspect token-ring information.
4. Record node ownership.
5. Create a token-ring diagram.

Deliverable:

`labs/05-token-ring/`

## LAB 06 — Murmur3 Investigation

Tasks:

1. Study Murmur3.
2. Calculate tokens using a verified implementation.
3. Compare sample key distributions.
4. Study composite-key encoding.
5. Document collision behaviour.

Deliverable:

`labs/06-murmur3-investigation/`

## LAB 07 — Token Ownership

Tasks:

1. Inspect token ranges.
2. Record ownership.
3. Compare node ownership.
4. Distinguish primary ownership from replica placement.
5. Create a report.

Deliverable:

`labs/07-token-ownership/`

## LAB 08 — Vnode Analysis

Tasks:

1. Inspect vnode configuration.
2. Record token counts.
3. Compare ownership distribution.
4. Study topology changes.
5. Document trade-offs.

Deliverable:

`labs/08-vnode-analysis/`

## LAB 09 — Distribution Analysis

Tasks:

1. Generate 100,000 sample keys.
2. Calculate token distribution.
3. Divide the token space into intervals.
4. Count keys per interval.
5. Visualise distribution.

Deliverable:

`labs/09-distribution-analysis/`

## LAB 10 — Replica Placement

Tasks:

1. Configure a test replication strategy.
2. Inspect replica placement.
3. Study rack topology.
4. Compare primary ownership and replicas.
5. Document observations.

Deliverable:

`labs/10-replica-placement/`

## LAB 11 — Locality Investigation

Tasks:

1. Inspect data-centre names.
2. Inspect rack information.
3. Configure local DC in the driver.
4. Study routing policy.
5. Compare network latency where measurable.

Deliverable:

`labs/11-data-locality/`

## LAB 12 — Coordinator Investigation

Tasks:

1. Send requests through different nodes.
2. Understand coordinator selection.
3. Observe request routing.
4. Inspect replica interactions.
5. Document coordinator behaviour.

Deliverable:

`labs/12-coordinator-routing/`

## LAB 13 — Token-Aware Routing

Tasks:

1. Configure token-aware routing.
2. Prepare a partition-key query.
3. Execute repeated requests.
4. Investigate selected coordinators.
5. Compare routing behaviour.

Deliverable:

`labs/13-token-aware-routing/`

## LAB 14 — Hot Partition Experiment

Tasks:

1. Generate uniform requests.
2. Generate highly skewed requests.
3. Identify frequently accessed keys.
4. Analyse request distribution.
5. Propose a partition redesign.

Deliverable:

`labs/14-hot-partition-analysis/`

## LAB 15 — Partition Size Analysis

Tasks:

1. Generate different partition sizes.
2. Measure query latency.
3. Compare result sizes.
4. Inspect table statistics.
5. Document limitations.

Deliverable:

`labs/15-partition-size-analysis/`

## LAB 16 — Workload Engineering

Tasks:

1. Define access patterns.
2. Select partition keys.
3. Design time buckets.
4. Estimate partition size.
5. Document expected read/write frequency.

Deliverable:

`labs/16-workload-engineering/`

## LAB 17 — Node Addition

Tasks:

1. Prepare a disposable multi-node cluster.
2. Record initial topology.
3. Add a node using the documented procedure.
4. Monitor streaming.
5. Verify final ownership.

Deliverable:

`labs/17-node-addition/`

## LAB 18 — Node Removal

Tasks:

1. Prepare a disposable cluster.
2. Inspect current topology.
3. Study decommission preconditions.
4. Remove a node through the appropriate procedure.
5. Verify remaining cluster state.

Deliverable:

`labs/18-node-removal/`

## LAB 19 — Rebalancing Analysis

Tasks:

1. Collect ownership data.
2. Collect storage metrics.
3. Collect workload metrics.
4. Compare imbalances.
5. Recommend an engineering action.

Deliverable:

`labs/19-rebalancing-analysis/`

## LAB 20 — Performance Optimisation

Tasks:

1. Define a representative workload.
2. Establish a baseline.
3. Identify a bottleneck.
4. Propose one change.
5. Run controlled tests.
6. Compare results.
7. Write an optimisation report.

Deliverable:

`labs/20-performance-optimisation/`

---

# 🏆 04. FINAL MODULE PROJECT

# CASSANDRA PARTITION DISTRIBUTION EXPLORER

This is the main implementation project of Module 01.

## 4.1 Project objective

Build an educational engineering platform that helps developers understand and investigate Cassandra partition distribution.

The application should allow a developer to inspect:

- Partition keys.
- Token values.
- Token ranges.
- Node ownership.
- Vnode distribution.
- Replica placement.
- Data skew.
- Hot partitions.

## 4.2 Core architecture

```text
               PARTITION EXPLORER
                       |
          +------------+------------+
          |            |            |
          v            v            v
       FRONTEND      BACKEND      CASSANDRA
          |            |            |
          |            v            |
          |        ANALYSERS        |
          |            |            |
          +------------+------------+
                       |
                       v
                 VISUALISATION
                       |
          +------------+------------+
          |            |            |
          v            v            v
       TOKEN RING   NODE MAP    SKEW REPORT
```

## 4.3 Required features

### Feature A — Partition Key Explorer

User can:

- Enter a partition key.
- View calculated token.
- Inspect key components.
- Understand token mapping.

### Feature B — Token Ring Visualiser

Display:

- Token range.
- Nodes.
- Ownership.
- Node status.
- Vnode ranges.

### Feature C — Distribution Analyser

Display:

- Token distribution.
- Interval counts.
- Partition counts.
- Estimated distribution skew.

### Feature D — Replica Placement Viewer

Display:

- Primary token owner.
- Replica nodes.
- Data-centre topology.
- Rack placement.

### Feature E — Hot Partition Detector

Analyse:

- Request frequency.
- Key popularity.
- Partition-level workload.
- Potential hot keys.

### Feature F — Cluster Expansion Simulator

Simulate:

- Adding a node.
- Removing a node.
- Token reassignment.
- Data movement.

Clearly label simulated results.

Do not present simulated placement as actual Cassandra placement.

## 4.4 Technology stack

| Component | Technology |
|---|---|
| Frontend | React |
| Language | TypeScript |
| Backend | Python |
| API | FastAPI |
| Database | Apache Cassandra |
| Driver | Cassandra Python Driver |
| Testing | Pytest |
| API Testing | HTTPX |
| Visualisation | SVG / Recharts / D3 |
| Containerisation | Docker |
| Documentation | Markdown |

## 4.5 Suggested repository structure

```text
cassandra-partition-distribution-explorer/
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── visualisations/
│   │   ├── services/
│   │   └── types/
│   │
│   └── package.json
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   │
│   │   ├── api/
│   │   │   ├── partitions.py
│   │   │   ├── tokens.py
│   │   │   ├── nodes.py
│   │   │   └── analysis.py
│   │   │
│   │   ├── core/
│   │   │   └── config.py
│   │   │
│   │   ├── services/
│   │   │   ├── partition_service.py
│   │   │   ├── token_service.py
│   │   │   └── distribution_service.py
│   │   │
│   │   ├── analyzers/
│   │   │   ├── skew_analyzer.py
│   │   │   ├── vnode_analyzer.py
│   │   │   └── ownership_analyzer.py
│   │   │
│   │   ├── repositories/
│   │   │   └── cassandra_repository.py
│   │   │
│   │   └── schemas/
│   │
│   └── tests/
│       ├── unit/
│       ├── integration/
│       └── distribution/
│
├── labs/
│   ├── 01-partitioning-fundamentals/
│   ├── 02-partition-key-engineering/
│   ├── 03-token-generation/
│   └── ...
│
├── docs/
│   ├── architecture.md
│   ├── partitioning.md
│   ├── token-model.md
│   ├── vnode-analysis.md
│   ├── distribution-report.md
│   └── performance-report.md
│
├── infrastructure/
│   └── docker/
│
├── scripts/
├── .env.example
├── .gitignore
└── README.md
```

## 4.6 Implementation requirements

Your project should:

- Use a verified Murmur3 token calculation.
- Support composite partition keys correctly.
- Distinguish token ownership from replica placement.
- Distinguish actual cluster data from simulated data.
- Use prepared statements for application queries.
- Avoid expensive unrestricted table scans.
- Validate inputs.
- Handle database failures.
- Include unit and integration tests.
- Document version-specific behaviour.

## 4.7 Project engineering documentation

Create:

`docs/ENGINEERING_REPORT.md`

Include:

1. Problem statement.
2. System architecture.
3. Partition-key design.
4. Token calculation approach.
5. Token ownership analysis.
6. Vnode analysis.
7. Replica placement.
8. Distribution measurements.
9. Hot partition investigation.
10. Performance observations.
11. Limitations.
12. Future improvements.

## 4.8 Engineering quality target

Target approximately 3,000+ meaningful implementation LOC where justified.

Quality requirements:

- Correctness.
- Reproducibility.
- Clear architecture.
- Accurate token calculations.
- Useful visualisations.
- Automated testing.
- Technical documentation.

Remember:

**A 1,500-line accurate engineering tool is more valuable than a 5,000-line project containing incorrect distributed-system assumptions.**

---

# 🔬 05. INDUSTRY ENGINEERING CHALLENGES

These are scenarios that test whether you can apply the concepts.

## Challenge 01 — The Uneven Cluster

Your cluster has three nodes.

Token ownership looks reasonably balanced.

But one node has much higher request traffic.

Investigate:

- Hot partitions.
- Key popularity.
- Replica placement.
- Coordinator routing.
- Workload skew.

Deliverable:

A report explaining why token balance does not imply workload balance.

## Challenge 02 — The Giant Student Partition

One student has millions of activity records.

The application retrieves activities for that student.

Performance becomes poor.

Investigate:

- Partition size.
- Clustering columns.
- Time bucketing.
- Query range.
- Data retention.

Deliverable:

A redesigned table with justified partition boundaries.

## Challenge 03 — The New Node Problem

You add a node, but the cluster does not immediately show perfectly balanced disk usage.

Investigate:

- Token ownership.
- Streaming.
- Replica placement.
- Compaction.
- Data volume.
- Workload distribution.

Deliverable:

A topology expansion analysis.

## Challenge 04 — The Wrong Coordinator

An application request is routed through a node that does not hold the target partition.

Investigate:

- Driver load-balancing policy.
- Token awareness.
- Prepared statements.
- Partition-key metadata.
- Local DC configuration.

Deliverable:

A routing experiment and performance report.

## Challenge 05 — The Popular Partition

A popular content record receives millions of requests.

Investigate:

- Partition hotness.
- Caching.
- Controlled sharding.
- Data-model redesign.
- Read distribution.

Deliverable:

A solution comparison including complexity and consistency trade-offs.

## Challenge 06 — Storage Imbalance

Node A stores significantly more data than Node B.

Investigate:

- Token ownership.
- Partition size.
- Replica count.
- Data skew.
- Compaction overhead.

Deliverable:

A storage distribution investigation.

## Challenge 07 — The Multi-DC Placement Problem

Your organisation has two data centres.

You need suitable replica placement and low-latency local reads.

Investigate:

- NetworkTopologyStrategy.
- DC-aware routing.
- Rack topology.
- Consistency levels.
- Replica placement.

Deliverable:

A multi-datacenter architecture proposal.

---

# 🎤 06. INTERVIEW PREPARATION

## Beginner 🟢

1. What is partitioning?
2. What is a partition?
3. What is a partition key?
4. What is the purpose of hashing?
5. What is a token?
6. What is a partitioner?
7. What is a token ring?
8. What is horizontal scaling?
9. What is a composite partition key?
10. What is the difference between partition key and clustering column?

## Intermediate 🟡

11. What is consistent hashing?
12. Why is consistent hashing useful?
13. What is Murmur3Partitioner?
14. What is a signed 64-bit token?
15. What are token ranges?
16. What is token ownership?
17. What are virtual nodes?
18. How do vnodes work?
19. What is the difference between physical and virtual nodes?
20. What is replica placement?

## Advanced 🔴

21. Why does token balance not guarantee workload balance?
22. What causes a hot partition?
23. How can time bucketing reduce partition growth?
24. What is token-aware routing?
25. How does a coordinator differ from a partition owner?
26. What is data locality?
27. How does adding a node affect token ownership?
28. What is streaming during node bootstrap?
29. Why is decommission different from failure recovery?
30. How would you investigate partition distribution imbalance?

## Expert-level discussion 🔬

31. How does composite partition-key encoding affect token calculation?
32. Can different partition keys produce the same token?
33. How does vnode configuration influence operational complexity?
34. Why can equal token ownership coexist with unequal storage?
35. How does NetworkTopologyStrategy affect replica placement?
36. What happens when a hot key targets one logical partition?
37. How would you design partitioning for a high-volume time-series application?
38. How would you benchmark token-aware routing?
39. How would you evaluate cluster expansion risk?
40. How would you distinguish data skew from request skew?

---

# 💻 07. CODING CHALLENGES

## Challenge 01 — Simple Partition Simulator

Write a Python program that:

- Accepts 1,000 IDs.
- Divides them into groups.
- Assigns groups to simulated nodes.
- Displays partition counts.

## Challenge 02 — Hash Distribution Analyser

Write a program that:

- Generates sample keys.
- Calculates 64-bit hash values.
- Divides the hash space into intervals.
- Counts values per interval.
- Displays a distribution report.

Use the correct Cassandra Murmur3 implementation for Cassandra-compatible results.

## Challenge 03 — Token Ring Simulator

Build a circular visualisation that:

- Displays nodes.
- Displays token ranges.
- Maps sample keys to tokens.
- Shows ownership.

## Challenge 04 — Vnode Assignment Simulator

Simulate:

- Three physical nodes.
- Multiple virtual token ranges.
- Ownership assignment.
- Node addition.

Compare ownership before and after expansion.

## Challenge 05 — Hot Partition Detector

Input:

```json
{
  "student-101": 5000,
  "student-102": 100,
  "student-103": 200,
  "student-104": 50
}
```

Output should identify unusually popular keys.

The detector should use configurable thresholds rather than assuming one universal hot-partition threshold.

## Challenge 06 — Partition Size Estimator

Input:

- Number of rows.
- Estimated average row size.
- Additional overhead assumption.

Output:

- Estimated logical partition size.
- Warning if configured planning limits are exceeded.

Clearly label this as an estimate.

## Challenge 07 — Routing Strategy Comparison

Model:

- Round-robin routing.
- Data-centre-aware routing.
- Token-aware routing.

Compare simulated coordinator choices.

Do not treat simulation as measured Cassandra latency.

## Challenge 08 — Cluster Expansion Analysis

Create a report showing:

- Existing nodes.
- New node.
- Ownership changes.
- Simulated data movement.

## Challenge 09 — Workload Skew Analysis

Generate:

- Uniform workload.
- Moderately skewed workload.
- Highly skewed workload.

Compare request distribution.

## Challenge 10 — Engineering Decision Report

Choose a dataset and design its partition strategy.

Explain:

- Partition key.
- Token behaviour.
- Expected partition size.
- Expected request rate.
- Hot-key risk.
- Bucketing strategy.
- Scaling strategy.

---

# 🧠 08. KNOWLEDGE CHECKPOINT

Try answering these without reading the chapters.

1. What is distributed partitioning?
2. Why does Cassandra partition data?
3. What is a partition key?
4. What is a clustering column?
5. How is a token generated?
6. What is Murmur3Partitioner?
7. What is a signed 64-bit token?
8. What is consistent hashing?
9. What is a token ring?
10. What is token ownership?
11. What is a vnode?
12. Can a physical node own multiple vnodes?
13. Does equal token ownership guarantee equal disk usage?
14. What is replica placement?
15. What is data locality?
16. What is a coordinator?
17. What is token-aware routing?
18. What is a hot partition?
19. What is data skew?
20. Why does time bucketing help?
21. What happens when a new node joins?
22. What is streaming?
23. What is decommission?
24. What is the difference between storage balance and workload balance?
25. How would you investigate an overloaded node?

## Self-assessment

| Correct answers | Understanding |
|---|---|
| 0–5 | Revisit fundamentals |
| 6–10 | Basic understanding |
| 11–15 | Developing understanding |
| 16–20 | Strong understanding |
| 21–25 | Ready for advanced engineering |

---

# 📚 09. OFFICIAL DOCUMENTATION AND RESEARCH

Always verify behaviour against the exact Cassandra and driver version you are using.

## Apache Cassandra

- [Apache Cassandra Documentation](https://cassandra.apache.org/doc/latest/)
- [Cassandra Architecture](https://cassandra.apache.org/doc/latest/cassandra/architecture/)
- [Cassandra Data Distribution](https://cassandra.apache.org/doc/latest/cassandra/architecture/dynamo.html)
- [Cassandra CQL Documentation](https://cassandra.apache.org/doc/latest/cassandra/developing/cql/)
- [Cassandra Configuration](https://cassandra.apache.org/doc/latest/cassandra/managing/configuration/)

## Cassandra Python Driver

- [Python Driver Documentation](https://docs.datastax.com/en/developer/python-driver/)
- [Python Driver API](https://docs.datastax.com/en/developer/python-driver/latest/api/)

## Distributed Systems Research

- [Dynamo: Amazon's Highly Available Key-value Store](https://www.allthingsdistributed.com/files/amazon-dynamo-sosp2007.pdf)
- [Consistent Hashing and Random Trees](https://dl.acm.org/doi/10.1145/258533.258660)

## Practical Tools

- [Docker Documentation](https://docs.docker.com/)
- [Python Documentation](https://docs.python.org/3/)
- [Pytest Documentation](https://docs.pytest.org/)

---

# 📖 10. ENGINEERING GLOSSARY

| Term | Explanation |
|---|---|
| Distributed Database | Database operating across multiple machines |
| Partitioning | Dividing data into logical partitions |
| Partition | Group of rows sharing a partition key |
| Partition Key | Key used to identify a partition |
| Clustering Column | Column controlling row ordering within a partition |
| Hashing | Transforming input into a hash value |
| Partitioner | Component generating partition tokens |
| Token | Numerical representation of a partition key's position |
| Token Ring | Logical token-space ownership arrangement |
| Consistent Hashing | Hash-space technique that limits remapping during topology changes |
| Murmur3 | Non-cryptographic hash function |
| Token Range | Section of token space |
| Ownership | Node responsibility for a token range |
| Vnode | Virtual token range assigned to a physical node |
| Physical Node | Actual Cassandra machine/process |
| Replica | Copy of a partition |
| Replica Placement | Selection of nodes holding replicas |
| Coordinator | Node handling a client request |
| Token-Aware Routing | Driver routing that uses partition-token and replica information |
| Data Locality | Proximity between requests and data |
| Hot Partition | Partition receiving disproportionate workload |
| Data Skew | Uneven data or workload distribution |
| Time Bucketing | Dividing partition data using time intervals |
| Sharding | Dividing a logical workload across multiple partitions |
| Streaming | Data transfer between Cassandra nodes |
| Bootstrap | Process of adding a node to the cluster |
| Decommission | Orderly removal of a node |
| Rebalancing | Adjusting distribution of cluster responsibilities |
| Horizontal Scaling | Adding machines to increase capacity |

---

# 🏁 11. MODULE 01 COMPLETION CHECKLIST

## Fundamentals

- [ ] I understand distributed partitioning.
- [ ] I understand why partitioning is necessary.
- [ ] I can explain horizontal scaling.
- [ ] I can differentiate partitioning and replication.

## Partition Keys

- [ ] I understand primary keys.
- [ ] I understand partition keys.
- [ ] I understand composite partition keys.
- [ ] I understand clustering columns.
- [ ] I can design a partition key for a query.

## Tokens and Hashing

- [ ] I understand hashing.
- [ ] I understand token generation.
- [ ] I understand Murmur3Partitioner.
- [ ] I understand signed 64-bit token space.
- [ ] I understand consistent hashing.
- [ ] I can inspect token values.

## Token Ring and Vnodes

- [ ] I understand token ring.
- [ ] I understand token ranges.
- [ ] I understand ownership.
- [ ] I understand vnodes.
- [ ] I can inspect node ownership.

## Distribution and Routing

- [ ] I understand replica placement.
- [ ] I understand data locality.
- [ ] I understand coordinator routing.
- [ ] I understand token-aware routing.
- [ ] I can investigate routing behaviour.

## Workload Engineering

- [ ] I can identify hot partitions.
- [ ] I understand data skew.
- [ ] I can estimate partition sizes.
- [ ] I can design time buckets.
- [ ] I can investigate storage imbalance.

## Cluster Engineering

- [ ] I understand node addition.
- [ ] I understand streaming.
- [ ] I understand decommission.
- [ ] I understand rebalancing.
- [ ] I can document topology changes.

## Final project

- [ ] Partition Distribution Explorer implemented.
- [ ] Token calculations validated.
- [ ] Token ring visualisation completed.
- [ ] Vnode analysis completed.
- [ ] Distribution analysis completed.
- [ ] Hot partition detector implemented.
- [ ] Automated tests written.
- [ ] Engineering report completed.

---

# 🌌 12. FINAL MENTAL MODEL

Let's compress the entire module into one visual.

```text
                    APPLICATION
                         |
                         v
                    DATA REQUEST
                         |
                         v
                    PARTITION KEY
                         |
                         v
                      HASHING
                         |
                         v
                       TOKEN
                         |
                         v
                    TOKEN SPACE
                         |
                         v
                    TOKEN RING
                         |
                         v
                  TOKEN OWNERSHIP
                         |
                         v
                  PHYSICAL NODE
                         |
                         v
                 REPLICA PLACEMENT
                         |
                         v
                 COORDINATOR ROUTING
                         |
                         v
                   DATA ACCESS
```

And when the cluster grows:

```text
             EXISTING CLUSTER
                    |
                    v
                NEW NODE
                    |
                    v
              TOKEN ASSIGNMENT
                    |
                    v
              DATA STREAMING
                    |
                    v
             UPDATED OWNERSHIP
                    |
                    v
             EXPANDED CLUSTER
```

---

# 💙 13. FINAL ENGINEERING LESSON

Ek baat yaad rakhna.

Beginner developer poochta hai:

> "Mera data kis node par store hua?"

Database engineer poochta hai:

> "How is the partition key mapped to a token, how is that token range owned, how are replicas selected, and what happens to data placement when cluster topology changes?"

Aur experienced distributed-systems engineer uske baad poochta hai:

- Is the distribution actually balanced?
- Are hot partitions creating bottlenecks?
- Is the driver routing requests efficiently?
- Is the replica topology failure-aware?
- What is the impact of adding a node?
- How much data needs to be streamed?
- Is the partition size sustainable?
- What evidence supports the architecture decision?

Yahi engineering mindset develop karna hai. 🧠

```text
UNDERSTAND
    |
    v
EXPERIMENT
    |
    v
MEASURE
    |
    v
ANALYSE
    |
    v
OPTIMISE
    |
    v
DOCUMENT
    |
    v
ENGINEER
```

**Don't just learn where Cassandra stores data. Understand why it stores data there, how it decides that location, and what happens when the cluster changes.** 🚀

---

# 🚀 NEXT MISSION

## LEVEL 03 — MODULE 02
# REPLICATION AND CONSISTENCY ENGINEERING

Next module mein hum investigate karenge:

- Replication Factor.
- SimpleStrategy.
- NetworkTopologyStrategy.
- Rack-aware placement.
- Consistency levels.
- QUORUM and LOCAL_QUORUM.
- Read repair.
- Hinted handoff.
- Anti-entropy repair.
- Merkle trees.
- Multi-datacenter replication.
- Replica divergence.

**Module 01 taught us where partitions belong. Module 02 will teach us where their copies belong and how Cassandra coordinates consistency between them.** 😎🔥
