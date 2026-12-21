# 🔍 ELASTICSEARCH — MODULE 01
# Foundations & Core Architecture

> 🦚 **Our mission:** Understand how Elasticsearch works from the ground up, from a simple JSON document to a distributed search engine capable of finding relevant information across millions of documents.

---

# 🌈 MODULE 01 — THE BIG PICTURE

Welcome, my friend! 😭💙

Today, we're building something interesting.

Imagine opening an online shopping website.

You type:

```text
wireless headphones with noise cancellation
```

Within a fraction of a second, the website displays:

- Wireless headphones.
- Noise-cancelling earbuds.
- Bluetooth headsets.
- Products with similar descriptions.
- Relevant brands.
- Matching categories.

Now here's the interesting question:

**How does the computer find these products without opening and reading every single product description?**

Suppose the platform contains:

```text
10,000,000 products
```

And every product has:

- Product name.
- Description.
- Brand.
- Category.
- Price.
- Rating.
- Availability.
- Specifications.

Searching all these descriptions manually would be expensive.

This is where Elasticsearch enters our story.

But before touching Elasticsearch, we need to understand the problem it solves.

---

# 🧭 CONTENT MAP

This module contains seven major learning domains.

| Domain | Topic | What we will understand |
|---|---|---|
| 01 | Search Engine Fundamentals | How search engines find information |
| 02 | Elasticsearch Architecture | How Elasticsearch organises and distributes data |
| 03 | Installation & Environment | How to run and communicate with Elasticsearch |
| 04 | Documents, Indices & Data Modelling | How to represent and store information |
| 05 | Text Analysis & Inverted Indexing | How text becomes searchable |
| 06 | Core Search & Query DSL | How to retrieve information |
| 07 | Search Relevance | How Elasticsearch ranks results |

We will finish with practical exercises, debugging, interview questions, and a complete mini-project.

---

# 🏗️ DOMAIN 01 — SEARCH ENGINE FUNDAMENTALS

# 1. What Is a Search Engine?

Let's start with the simplest possible explanation.

A search engine is a system that helps users find information from a collection of stored data.

For example:

Imagine a library containing 100,000 books.

You ask:

> Find books about computer programming written for beginners.

A librarian could manually open every book and inspect its content.

But that would take a very long time.

Instead, a library can maintain a catalogue containing:

- Book titles.
- Authors.
- Categories.
- Keywords.
- Descriptions.
- Publication dates.

The librarian searches the catalogue and finds relevant books.

A search engine does something similar, but electronically and at much larger scales.

## 1.1 What Does a Search Engine Actually Do?

A search engine generally performs two major activities:

### A. Indexing

Indexing means processing information and organising it so that it can be searched efficiently.

Imagine receiving these three products:

```json
{
  "name": "Wireless Headphones",
  "description": "Bluetooth headphones with noise cancellation"
}
```

```json
{
  "name": "Gaming Mouse",
  "description": "Wireless gaming mouse with RGB lighting"
}
```

```json
{
  "name": "Bluetooth Earbuds",
  "description": "Compact wireless earbuds for music"
}
```

A search engine does not have to start reading all three descriptions from scratch every time someone searches.

It can prepare an index containing searchable terms and their document locations.

We will understand exactly how this works when we reach inverted indexes.

### B. Retrieval

Retrieval means finding information that matches a user's search request.

For example:

```text
wireless headphones
```

The search engine uses its index to identify matching documents.

It may then rank those documents according to relevance.

### Visualisation

```text
             DOCUMENTS
                 |
                 |
                 ▼
             INDEXING
                 |
                 ▼
           SEARCH INDEX
                 |
                 |
            USER QUERY
                 |
                 ▼
             RETRIEVAL
                 |
                 ▼
           RANKED RESULTS
```

💡 Remember:

- Indexing prepares the information.
- Retrieval uses the prepared information to find matches.

They are related but different operations.

---

# 2. Search Engine vs Database

This is an extremely important distinction.

A database and a search engine can both store information and retrieve it.

So why do we need two different technologies?

Let's understand with an example.

Suppose we have a product table:

| ID | Name | Price | Description |
|---|---|---:|---|
| 1 | Wireless Headphones | 2500 | Bluetooth audio device |
| 2 | Gaming Mouse | 1200 | Wireless gaming accessory |
| 3 | Bluetooth Earbuds | 1800 | Compact audio device |

We want to find a product with an exact ID.

A relational database is excellent for this:

```sql
SELECT *
FROM products
WHERE id = 1;
```

Now imagine a user searches:

```text
headphones for travelling with good noise reduction
```

The system may need to:

- Understand individual words.
- Analyse word variations.
- Find related descriptions.
- Match several fields.
- Rank documents.
- Handle misspellings.
- Apply business-specific relevance rules.

This is where a specialised search engine becomes useful.

## 2.1 Relational Database

A relational database organises information into tables containing rows and columns.

Example:

```text
PRODUCTS
---------------------------------
id | name              | price
---------------------------------
1  | Headphones        | 2500
2  | Gaming Mouse      | 1200
3  | Bluetooth Earbuds | 1800
```

It is particularly useful for:

- Transactions.
- Relationships.
- Constraints.
- Structured queries.
- Consistency requirements.
- Business records.

## 2.2 Search Engine

A search engine organises searchable information using structures optimised for retrieval.

It can support:

- Full-text search.
- Relevance ranking.
- Text analysis.
- Fuzzy matching.
- Highlighting.
- Search suggestions.
- Aggregations.
- Vector similarity search.

## 2.3 Comparison

| Feature | Relational Database | Elasticsearch |
|---|---|---|
| Primary purpose | General data management | Search and analytics |
| Data representation | Tables and rows | JSON documents |
| Query interface | SQL | Query DSL, ES\|QL, APIs |
| Full-text capabilities | Available, depending on database | Core strength |
| Relevance ranking | Usually requires additional design | Built-in scoring |
| Distributed search | Depends on database architecture | Core architectural capability |
| Transactions | Strong relational transaction support | Different write and consistency model |
| Exact filtering | Excellent | Excellent |
| Text analysis | Database-dependent | Rich analysis pipeline |
| Vector retrieval | Database-dependent | Supported |

### ⚠️ Important engineering lesson

Elasticsearch should not automatically replace your primary database.

A common architecture is:

```text
             USER
               |
               ▼
          APPLICATION
               |
       ┌───────┴────────┐
       |                |
       ▼                ▼
   PostgreSQL       Elasticsearch
       |                |
       ▼                ▼
 Authoritative       Searchable
 Business Data      Representation
       |                |
       └───────┬────────┘
               |
               ▼
          SEARCH RESULTS
```

PostgreSQL may own the authoritative product records.

Elasticsearch may maintain a searchable copy of those records.

This creates a synchronisation problem: when a product changes in PostgreSQL, the search representation must eventually be updated too.

That problem belongs to distributed application engineering, and we will revisit it in Module 02.

---

# 3. Structured, Semi-Structured & Unstructured Data

Before building a search engine, we need to understand the kinds of information it handles.

## 3.1 Structured Data

Structured data follows a clearly defined organisation.

Example:

| ID | Name | Age |
|---|---|---:|
| 1 | Aman | 20 |
| 2 | Rahul | 21 |
| 3 | Sneha | 19 |

Every record has the same fields.

A database knows:

- ID is an integer.
- Name is text.
- Age is an integer.

This is structured data.

### Real-world examples

- Employee records.
- Product prices.
- Bank transactions.
- Student information.
- Inventory records.

## 3.2 Semi-Structured Data

Semi-structured data does not necessarily follow one rigid table structure, but it contains organisational information.

JSON is a common example.

```json
{
  "name": "Wireless Headphones",
  "price": 2500,
  "brand": {
    "name": "SoundMax",
    "country": "India"
  },
  "features": [
    "Bluetooth",
    "Noise Cancellation"
  ]
}
```

Notice something interesting.

Some products may contain additional fields that other products do not have.

One product may have a battery capacity.

Another may have a screen size.

JSON allows this flexible representation.

Elasticsearch uses JSON documents as its main data representation.

## 3.3 Unstructured Data

Unstructured data does not naturally follow a fixed tabular schema.

Examples:

- Articles.
- Emails.
- Product descriptions.
- PDF content.
- Customer reviews.
- Support conversations.
- Natural-language documents.

Example:

```text
These headphones are excellent for travelling.
The battery lasts a long time and the noise
cancellation works surprisingly well.
```

This is ordinary human-readable text.

A search engine must process it before efficiently searching its individual terms.

### Quick comparison

| Data Type | Example |
|---|---|
| Structured | SQL table |
| Semi-structured | JSON document |
| Unstructured | Article or paragraph |

Elasticsearch can work with all these kinds of information when they are represented appropriately.

---

# 4. What Is Information Retrieval?

Now let's introduce an important academic and engineering term.

**Information Retrieval (IR)** is the process of finding relevant information from a large collection of information resources.

For example:

You search:

```text
best programming books for beginners
```

Your search engine has 100,000 documents.

Which documents should it return?

It needs to identify:

1. Which documents match?
2. How well do they match?
3. Which results should appear first?
4. Which results are less useful?
5. How should the results be presented?

This entire problem belongs to information retrieval.

## 4.1 Document

In information retrieval, a document is a unit of information that can be retrieved.

A document does not have to mean a Microsoft Word file.

It could be:

- One product.
- One blog article.
- One email.
- One support ticket.
- One log event.
- One knowledge-base entry.

For our shopping platform, each product can be treated as a document.

## 4.2 Query

A query is the user's request for information.

Example:

```text
affordable wireless headphones
```

A query may contain:

- Words.
- Phrases.
- Filters.
- Conditions.
- Ranges.
- Geographic constraints.

## 4.3 Retrieval

Retrieval identifies documents that satisfy the search conditions.

## 4.4 Ranking

Ranking determines the order in which retrieved documents should appear.

Imagine:

| Product | Match |
|---|---|
| Wireless Headphones | Excellent |
| Bluetooth Earbuds | Good |
| Gaming Mouse | Weak |

A search engine should ideally rank the most useful results higher.

## 4.5 Relevance

Relevance describes how useful a document is for a particular search request.

A document can match a query without being highly relevant.

For example:

Search:

```text
wireless headphones
```

Result A:

```text
Wireless Headphones with Active Noise Cancellation
```

Result B:

```text
Wireless Gaming Mouse
```

Both contain the word wireless.

But Result A is much more relevant.

This is why search engines need relevance scoring.

---

# 5. Full-Text Search vs Exact-Match Search

These two concepts are fundamental.

## 5.1 Exact-Match Search

Exact-match search looks for a particular value.

Suppose:

```json
{
  "brand": "SoundMax"
}
```

We want products whose brand is exactly:

```text
SoundMax
```

We do not want:

- SoundMax Pro.
- SoundMax Wireless.
- SoundMax Accessories.

We want the exact indexed value.

This is suitable for:

- Product IDs.
- Email addresses.
- Brand names.
- Categories.
- Status values.
- Tags.

In Elasticsearch, `keyword` fields are commonly used for exact matching.

## 5.2 Full-Text Search

Full-text search works with human-readable text.

Suppose a product description is:

```text
Premium wireless headphones with powerful
bass and active noise cancellation.
```

A user searches:

```text
wireless headphones
```

The search engine analyses the text and finds matching terms.

It may also handle:

- Capitalisation.
- Tokenisation.
- Stemming.
- Stop words.
- Language-specific variations.

This is why full-text search requires text analysis.

## 5.3 Important Difference

Consider:

```text
SoundMax Wireless Headphones
```

An exact-match query for:

```text
SoundMax
```

against a `keyword` field representing the entire product name does not mean "find the word SoundMax anywhere inside this value."

A full-text query against a `text` field can match the analysed term `soundmax`.

Remember:

**Exact matching and full-text matching are different operations.**

---

# 6. What Is an Index?

Now we reach one of the most important concepts in Elasticsearch.

In ordinary database terminology, an index is often an additional data structure that helps locate rows.

In Elasticsearch, an **index** is a named collection of related JSON documents.

Think of it as a digital cupboard.

Inside the cupboard are many documents belonging to the same logical collection.

Example:

```text
             ELASTICSEARCH
                   |
          ┌────────┼────────┐
          |        |        |
          ▼        ▼        ▼
       products   users    orders
          |        |        |
          ▼        ▼        ▼
       Product    User     Order
       Documents Documents Documents
```

An index may contain millions of documents.

Example index:

```text
products
```

It may contain:

```text
Document 1 → Headphones
Document 2 → Gaming Mouse
Document 3 → Bluetooth Earbuds
Document 4 → Laptop
Document 5 → Keyboard
```

### Important terminology

| Term | Meaning |
|---|---|
| Index | Named collection of documents |
| Document | Individual JSON record |
| Field | A property inside a document |
| Mapping | Rules describing fields and their types |
| Setting | Configuration controlling index behaviour |

We will study all five in detail.

---

# 7. What Is an Inverted Index?

Now, my friend, this is the heart of full-text search. ❤️

Pay attention because once you understand this concept, Elasticsearch will become much easier.

Imagine we have three documents.

**Document 1**

```text
The cat drinks milk
```

**Document 2**

```text
The dog drinks water
```

**Document 3**

```text
The cat eats fish
```

A simple approach would be:

When someone searches `cat`, open Document 1, inspect it, open Document 2, inspect it, open Document 3, inspect it.

This is essentially examining documents one by one.

But imagine having 100 million documents.

Not ideal, right? 😂

So we organise information differently.

Instead of storing only:

```text
Document → Words
```

we build:

```text
Word → Documents containing that word
```

That is an inverted index.

## 7.1 Forward Representation

First, look at the documents in their normal form.

```text
Document 1 → cat, drinks, milk
Document 2 → dog, drinks, water
Document 3 → cat, eats, fish
```

This is a document-to-terms representation.

## 7.2 Inverted Representation

Now reverse the relationship.

```text
cat     → Document 1, Document 3
dog     → Document 2
drinks  → Document 1, Document 2
milk    → Document 1
water   → Document 2
eats    → Document 3
fish    → Document 3
```

This is an inverted index.

When a user searches:

```text
cat
```

The engine can use the term's posting list to identify matching documents.

No need to read every document description from the beginning.

### Visualisation

```text
              TERM DICTIONARY
                    |
       ┌────────────┼────────────┐
       |            |            |
       ▼            ▼            ▼
      CAT          DOG         DRINKS
       |            |            |
       ▼            ▼            ▼
     [1,3]         [2]          [1,2]
       |            |            |
       ▼            ▼            ▼
   DOCUMENT 1   DOCUMENT 2   DOCUMENT 1
   DOCUMENT 3                DOCUMENT 2
```

## 7.3 What Is a Term Dictionary?

A term dictionary is an organised collection of unique terms present in an index.

Example:

```text
cat
dog
drinks
eats
fish
milk
water
```

The dictionary helps locate the posting list associated with a term.

## 7.4 What Is a Posting List?

A posting list is a list of documents containing a particular term.

Example:

```text
Term: cat

Posting List:
[Document 1, Document 3]
```

Real Lucene postings can contain additional information, including term frequencies, positions, and offsets depending on the indexed field and configuration.

## 7.5 What Is Term Frequency?

Term frequency measures how often a term appears in a document.

Example:

```text
Document 1:
cat cat cat drinks milk
```

The term `cat` appears three times.

Its term frequency is 3.

This can contribute to relevance scoring.

## 7.6 What Is Document Frequency?

Document frequency measures how many documents contain a particular term.

Example:

```text
cat → Document 1, Document 3, Document 8
```

Document frequency:

```text
DF(cat) = 3
```

A term appearing in nearly every document may be less useful for distinguishing relevant documents than a rare term.

This idea contributes to traditional information retrieval scoring models.

## 7.7 Why Is It Called Inverted?

Because the normal representation is:

```text
Document → Terms
```

The inverted representation is:

```text
Terms → Documents
```

The direction of the relationship is reversed.

And that is the whole idea.

No magic. Just a clever data structure. 😂

### Important limitation

An inverted index does not automatically understand meaning.

If someone searches:

```text
cheap headphones
```

the words `cheap` and `affordable` are different terms unless additional analysis, synonyms, or other retrieval techniques connect them.

We will learn how Elasticsearch handles this.

---

# 8. Search Latency and Near-Real-Time Search

## 8.1 What Is Latency?

Latency is the time taken to complete an operation.

Suppose:

```text
User sends search request
       |
       ▼
Elasticsearch processes query
       |
       ▼
Results returned
```

If the request takes 40 milliseconds:

```text
Search latency = 40 ms
```

Lower latency generally means faster responses, but performance must also be evaluated under concurrent workloads.

## 8.2 What Is Near-Real-Time Search?

Elasticsearch is commonly described as a near-real-time search engine.

This means newly indexed documents become searchable after a refresh operation, rather than necessarily becoming visible to search immediately when the indexing request returns.

Consider:

```text
10:00:00 → Document indexed
10:00:00 → Search request
10:00:01 → Refresh
10:00:01 → Document becomes searchable
```

The actual timing depends on refresh behaviour and configuration.

### Why not make every document searchable immediately?

Making every individual write immediately visible can introduce additional overhead.

Elasticsearch balances indexing efficiency and search visibility.

### Remember the difference

- Indexing acknowledgement: the write operation has been accepted according to the configured durability and response semantics.
- Search visibility: the document is available to search after refresh.

These are not identical guarantees.

---

# 🏗️ DOMAIN 02 — ELASTICSEARCH ARCHITECTURE

# 9. What Is Elasticsearch?

Elasticsearch is a distributed search and analytics engine built on Apache Lucene.

Let's break that sentence apart.

### Distributed

A distributed system uses multiple connected machines or processes to cooperate.

### Search

It retrieves documents based on search conditions.

### Analytics

It can calculate summaries and statistics over indexed data.

### Engine

It provides the underlying functionality used by applications and services.

### Built on Apache Lucene

Lucene provides the core indexing and search library.

Elasticsearch adds distributed architecture, APIs, cluster coordination, data management, and other capabilities around it.

Official reference:

https://www.elastic.co/docs/reference/elasticsearch

---

# 10. What Is Apache Lucene?

Lucene is a search-engine library written in Java.

A library is reusable code that other software can use.

Imagine you want to build a search engine.

You need to implement:

- Inverted indexes.
- Text analysis.
- Document indexing.
- Search execution.
- Ranking.
- Segment management.

This is a substantial engineering task.

Lucene provides many of these core search capabilities.

Elasticsearch builds on Lucene and provides a distributed search platform.

### Architecture

```text
             APPLICATION
                  |
                  ▼
             ELASTICSEARCH
                  |
          ┌───────┼────────┐
          |       |        |
          ▼       ▼        ▼
        REST    CLUSTER   DATA
        APIs   MANAGEMENT
                  |
                  ▼
             APACHE LUCENE
                  |
                  ▼
             SEARCH INDEX
```

### Important distinction

Lucene is a library.

Elasticsearch is a distributed server and search platform built using that library.

They are not interchangeable names for the same product.

---

# 11. What Is a Cluster?

A cluster is a collection of Elasticsearch nodes working together.

Imagine a company has three servers.

```text
            ELASTICSEARCH CLUSTER
                      |
          ┌───────────┼───────────┐
          |           |           |
          ▼           ▼           ▼
        NODE 1      NODE 2      NODE 3
```

These nodes cooperate to provide a logical search service.

The application can communicate with the cluster through its REST APIs.

## 11.1 Why Use a Cluster?

Suppose one machine has limited storage and processing capacity.

A cluster can distribute data and workload across multiple machines.

Potential advantages:

- Greater aggregate capacity.
- Distributed indexing.
- Distributed search.
- Redundancy.
- Failure tolerance.
- Horizontal scaling.

But adding nodes also introduces networking, coordination, and operational complexity.

More nodes do not automatically make every query faster.

---

# 12. What Is a Node?

A node is an individual running Elasticsearch instance that participates in a cluster.

Think of a cluster as a company and each node as one employee with specific responsibilities.

Different nodes can have different roles.

## 12.1 Master-Eligible Node

A master-eligible node can participate in master elections.

The elected master node manages cluster-wide coordination tasks.

Examples of responsibilities include:

- Maintaining cluster state.
- Managing index metadata.
- Coordinating shard allocation decisions.
- Processing cluster-level changes.

The master node is not the same as a master database server that handles every user query.

## 12.2 Data Node

A data node stores shard data and performs data-related operations.

It handles work such as:

- Indexing documents.
- Searching stored data.
- Running aggregations.
- Reading shard data.

## 12.3 Ingest Node

An ingest node can process documents through ingest pipelines before indexing.

For example:

```text
Incoming JSON
      |
      ▼
Ingest Pipeline
      |
      ├── Convert field
      ├── Extract timestamp
      ├── Remove unnecessary field
      └── Enrich information
      |
      ▼
Indexed Document
```

This is useful when data needs transformation during ingestion.

## 12.4 Coordinating Node

A coordinating node receives requests from clients and coordinates their execution across relevant shards.

For example, a search request may involve several shards.

The coordinating node can:

1. Receive the request.
2. Determine the target shards.
3. Send shard-level requests.
4. Collect responses.
5. Merge and process results.
6. Return the final response.

Every node can perform the coordinating role, although dedicated coordinating-only nodes can be configured.

## 12.5 Other Node Roles

Elasticsearch has additional roles for specialised workloads and operations.

Depending on version and deployment, roles can include:

- Machine-learning nodes.
- Transform nodes.
- Remote-cluster client roles.
- Voting-only nodes.
- Dedicated master roles.
- Frozen-tier-related roles.

Do not assume every cluster needs every role.

Node design depends on workload and deployment requirements.

---

# 13. What Is Cluster State?

Cluster state is the information Elasticsearch uses to understand the current structure and configuration of the cluster.

It includes information such as:

- Node membership.
- Index metadata.
- Mapping information.
- Cluster settings.
- Shard allocation information.
- Routing information.

Imagine the cluster is a large office.

Cluster state is the office's current organisational chart:

- Who works here?
- Which department owns which responsibility?
- Where is each resource located?
- What configuration is active?

The elected master manages cluster-state updates.

Cluster state is distributed to nodes so they can operate with a consistent view of cluster metadata.

---

# 14. What Is a Shard?

This is another extremely important concept.

An index may contain millions or billions of documents.

Keeping the entire index as one indivisible unit on one machine would limit the system's ability to distribute its workload.

Elasticsearch divides an index into smaller units called shards.

A shard is a self-contained Lucene index.

Example:

```text
                 PRODUCTS INDEX
                       |
             ┌─────────┼─────────┐
             |         |         |
             ▼         ▼         ▼
          SHARD 0   SHARD 1   SHARD 2
             |         |         |
             ▼         ▼         ▼
         Products  Products  Products
          1–1000   1001–2000 2001–3000
```

This is a conceptual illustration. Actual document distribution is determined by Elasticsearch routing.

## 14.1 Primary Shard

A primary shard is the original shard that owns a portion of an index's documents.

Every document belongs to exactly one primary shard.

## 14.2 Replica Shard

A replica shard is a copy of a primary shard.

Why do we need replicas?

Imagine a node storing a primary shard fails.

If another eligible node contains a healthy replica, Elasticsearch can promote that replica to primary.

This helps maintain availability.

Replicas can also serve search requests.

### Comparison

| Primary Shard | Replica Shard |
|---|---|
| Owns the original shard data | Copies a primary shard |
| Every document belongs to one primary | Replicates the primary's data |
| Defines the primary shard count at index creation | Replica count can be changed dynamically |
| Can be promoted from a replica after failure | Can become primary after promotion |

## 14.3 Why Can't a Replica Always Sit on the Same Node?

If the primary and its replica were placed on the same machine, a machine failure could remove both copies.

Elasticsearch prevents a primary shard and its replica from being allocated to the same node.

This is a basic redundancy principle.

## 14.4 Shard Routing

When a document is indexed, Elasticsearch determines which primary shard should own it.

A simplified routing model uses a hash of the routing value and the number of primary shards.

Conceptually:

```text
Document ID / Routing Value
            |
            ▼
        Hash Function
            |
            ▼
     Primary Shard Number
            |
            ▼
       Target Primary
```

This is why documents can be distributed across shards.

## 14.5 Shard Allocation

Shard allocation means deciding which nodes should hold particular shards.

Elasticsearch considers cluster topology and allocation rules.

It attempts to distribute shards while respecting constraints.

## 14.6 Horizontal Scaling

Horizontal scaling means adding more machines to increase overall system capacity.

Example:

```text
Before:

        NODE 1
           |
        All Data


After:

       NODE 1      NODE 2      NODE 3
          \           |          /
           \          |         /
            └──── CLUSTER ─────┘
```

Elasticsearch can redistribute eligible shards as cluster membership changes.

However, horizontal scaling does not mean every operation becomes proportionally faster.

Network traffic, shard count, query design, and hardware still matter.

---

# 15. Cluster Health

Elasticsearch exposes cluster-health information.

There are three important health states.

## 15.1 Green

All primary and replica shards are allocated.

This indicates that all configured shard copies are available.

## 15.2 Yellow

All primary shards are allocated, but at least one replica shard is unassigned.

The index data remains available through its primary shards, but the configured replica redundancy is incomplete.

A single-node development cluster with one replica per primary commonly appears yellow because Elasticsearch cannot place the replica on the same node as its primary.

## 15.3 Red

At least one primary shard is unassigned.

This means some data may be unavailable.

### Comparison

| Status | Meaning |
|---|---|
| Green | All primary and replica shards allocated |
| Yellow | All primaries allocated, some replicas unavailable |
| Red | At least one primary unavailable |

### Useful API

```http
GET /_cluster/health
```

A response contains fields such as:

```json
{
  "cluster_name": "my-cluster",
  "status": "green",
  "number_of_nodes": 3,
  "active_primary_shards": 3,
  "active_shards": 6
}
```

This is illustrative output.

---

# 16. How Indexing Works in a Cluster

Let's follow one product document.

```json
{
  "product_id": 101,
  "name": "Wireless Headphones",
  "price": 2500
}
```

The application sends it to Elasticsearch.

Conceptually:

```text
             APPLICATION
                  |
                  ▼
          ELASTICSEARCH API
                  |
                  ▼
        COORDINATING NODE
                  |
                  ▼
          ROUTING DECISION
                  |
                  ▼
           PRIMARY SHARD
                  |
                  ▼
          REPLICA SHARD(S)
```

The primary shard processes the indexing operation and replication follows the configured write protocol.

The response is returned after the operation satisfies its acknowledgement requirements.

Remember:

The exact internal execution and acknowledgement steps involve more detail than this simplified diagram.

The key idea is that Elasticsearch distributes indexing responsibility through primary and replica shards.

---

# 17. How Distributed Search Works

Suppose the products index has three primary shards.

A user searches:

```text
wireless headphones
```

The query may need to examine all three shards.

```text
              SEARCH REQUEST
                     |
                     ▼
             COORDINATING NODE
                     |
          ┌──────────┼──────────┐
          |          |          |
          ▼          ▼          ▼
       SHARD 0    SHARD 1    SHARD 2
          |          |          |
          ▼          ▼          ▼
       Results    Results    Results
          |          |          |
          └──────────┼──────────┘
                     |
                     ▼
             MERGE RESULTS
                     |
                     ▼
              RANKED RESPONSE
```

This general process is known as scatter-gather search.

### Scatter

The coordinating node sends work to the relevant shards.

### Gather

The coordinating node collects and combines their results.

This is one reason distributed search can scale.

But it also introduces network and coordination overhead.

---

# 🖥️ DOMAIN 03 — INSTALLATION & DEVELOPMENT ENVIRONMENT

# 18. Understanding the Elasticsearch Runtime

Before installation, let's understand what actually runs.

Elasticsearch is primarily written in Java.

Java is a programming language and runtime ecosystem.

Elasticsearch uses the Java Virtual Machine (JVM) to execute its compiled Java code.

## 18.1 What Is the JVM?

JVM means Java Virtual Machine.

It provides the execution environment for Java bytecode.

A simplified flow:

```text
Java Source Code
       |
       ▼
    Compiler
       |
       ▼
  Java Bytecode
       |
       ▼
      JVM
       |
       ▼
 Machine Execution
```

The JVM also manages memory and garbage collection.

## 18.2 What Is Heap Memory?

Heap memory is an area of memory used for dynamically allocated objects.

Elasticsearch uses JVM heap memory for internal operations.

For example:

- Cluster metadata.
- Indexing structures.
- Query-related objects.
- Caches.
- Internal coordination.

The heap must be configured appropriately.

Too little heap can cause memory pressure.

Too much heap can also create problems because the operating system needs memory for filesystem caching and other processes.

**Do not randomly set a huge JVM heap.**

Follow the current Elasticsearch sizing and deployment guidance.

## 18.3 Garbage Collection

Garbage collection is the process of reclaiming memory occupied by objects that are no longer needed.

For example:

```java
Product product = new Product();
product = null;
```

If no references to the object remain, it may eventually become eligible for garbage collection.

Frequent or expensive garbage collection can affect latency.

We will investigate JVM performance in Module 03.

---

# 19. Choosing an Installation Method

There are several ways to run Elasticsearch.

## 19.1 Local Installation

Install Elasticsearch directly on your operating system.

Useful for:

- Learning.
- Debugging.
- Development.
- Local experiments.

## 19.2 Docker

Docker runs applications inside containers.

A container packages an application and its dependencies into an isolated runtime environment.

Useful for:

- Reproducible development.
- Temporary environments.
- Integration testing.
- Multi-service applications.

## 19.3 Elastic Cloud

Elastic Cloud is Elastic's managed cloud offering.

It reduces some infrastructure-management responsibilities.

Useful for:

- Hosted deployments.
- Managed infrastructure.
- Production workloads.
- Learning without managing every server component.

## 19.4 Which Should We Use?

For learning:

- Start with a local development deployment or Docker.
- Learn REST APIs.
- Understand authentication.
- Inspect cluster health.
- Build indexes.
- Run queries.

For production:

- Evaluate security.
- Availability.
- Monitoring.
- Backups.
- Capacity.
- Operational responsibilities.

---

# 20. Setting Up a Local Development Environment

We will use a local Elasticsearch deployment.

The exact commands depend on your operating system and the version you select.

A simple option is Docker.

## 20.1 Check Docker

```bash
docker --version
```

This checks whether Docker CLI is available.

Check whether Docker is running:

```bash
docker info
```

If Docker is unavailable, install and configure it before proceeding.

## 20.2 Run Elasticsearch

For a controlled local learning environment, follow Elastic's current official Docker instructions:

https://www.elastic.co/docs/deploy-manage/deploy/self-managed/install-elasticsearch-docker

Do not blindly copy old Docker commands from outdated tutorials.

Modern Elasticsearch installations have security enabled by default in standard self-managed distributions.

They may require:

- Authentication.
- Password configuration.
- TLS certificates.
- Certificate verification.

Do not expose an unsecured Elasticsearch port to the public internet.

## 20.3 Verify the Server

Once Elasticsearch is running, connect through an authenticated HTTPS request.

Conceptually:

```bash
curl --cacert http_ca.crt \
  -u elastic \
  https://localhost:9200
```

This command assumes:

- Elasticsearch is running locally.
- The CA certificate is available.
- You know the configured `elastic` account password.

If prompted, enter the password securely.

A successful response contains information such as:

```json
{
  "name": "node-1",
  "cluster_name": "elasticsearch",
  "version": {
    "number": "..."
  },
  "tagline": "You Know, for Search"
}
```

The exact version and node information depend on your environment.

## 20.4 What Does Port 9200 Mean?

A port is a logical communication endpoint used by network services.

Elasticsearch commonly exposes its HTTP REST API on port:

```text
9200
```

An application sends HTTP requests to that endpoint.

For example:

```text
https://localhost:9200
```

Here:

- `https` means encrypted HTTP communication.
- `localhost` means the local machine.
- `9200` is the server port.

---

# 21. Understanding REST APIs

Before writing Elasticsearch queries, we need to understand REST.

REST stands for Representational State Transfer.

It is an architectural style commonly used for designing web APIs.

An API allows one software system to communicate with another.

Example:

```text
React Frontend
      |
      ▼
FastAPI Backend
      |
      ▼
Elasticsearch REST API
```

The backend sends an HTTP request to Elasticsearch.

Elasticsearch processes it and returns a response.

## 21.1 HTTP Methods

Different HTTP methods represent different operations.

| Method | General Purpose |
|---|---|
| GET | Retrieve information |
| POST | Submit data or execute operations |
| PUT | Create or replace a resource |
| DELETE | Remove a resource |
| PATCH | Partially modify a resource |

Elasticsearch uses these methods through its REST APIs.

For example:

```http
GET /products/_search
```

This requests a search against the products index.

```http
PUT /products
```

This creates an index if it does not already exist.

```http
DELETE /products
```

This deletes the index.

⚠️ Be careful with DELETE operations.

They can permanently remove indexed information.

---

# 22. Using Kibana Dev Tools

Kibana is part of the Elastic ecosystem.

It provides interfaces for exploring, visualising, and managing Elasticsearch data.

One especially useful feature is Dev Tools.

Dev Tools allows us to execute Elasticsearch API requests without manually writing every curl command.

Example:

```http
GET /
```

Then:

```http
GET /_cluster/health
```

Then:

```http
GET /_cat/nodes?v
```

The `_cat` APIs provide human-readable cluster information.

You can use Kibana Dev Tools for most of our learning exercises.

### Why is this useful?

It allows us to focus on Elasticsearch requests rather than repeatedly handling shell quoting, authentication flags, and certificate paths.

---

# 23. Cluster Inspection APIs

Let's learn some important APIs.

## 23.1 Cluster Health

```http
GET /_cluster/health
```

Shows:

- Cluster health.
- Node count.
- Active shards.
- Unassigned shards.

## 23.2 Node Information

```http
GET /_nodes
```

Returns information about nodes in the cluster.

## 23.3 Node Statistics

```http
GET /_nodes/stats
```

Provides detailed node-level statistics.

## 23.4 Index Information

```http
GET /_cat/indices?v
```

Lists indices in a readable format.

## 23.5 Shard Information

```http
GET /_cat/shards?v
```

Lists shard allocation and status.

## 23.6 Cluster Settings

```http
GET /_cluster/settings?include_defaults=true
```

Displays cluster settings, including defaults.

### Learning task

Run each API and write down:

1. What information does it return?
2. What is the purpose of that information?
3. Which API would you use when diagnosing a cluster problem?

Do not just copy responses.

Understand them.

---

# 📦 DOMAIN 04 — DOCUMENTS, INDICES & DATA MODELLING

# 24. What Is JSON?

JSON stands for JavaScript Object Notation.

It is a lightweight text format for representing structured information.

Example:

```json
{
  "name": "Wireless Headphones",
  "price": 2500,
  "available": true
}
```

JSON contains key-value pairs.

Here:

- `name` is a key.
- `"Wireless Headphones"` is its value.
- `price` is a key.
- `2500` is its value.
- `available` is a key.
- `true` is its value.

## 24.1 JSON Data Types

JSON supports:

### String

```json
{
  "name": "Aman"
}
```

A string contains text.

### Number

```json
{
  "age": 20,
  "price": 2500.50
}
```

Numbers can represent integers or decimal values.

### Boolean

```json
{
  "available": true
}
```

A Boolean has two possible values:

```text
true
false
```

### Null

```json
{
  "middle_name": null
}
```

Null represents an absent or unknown value in the JSON data model.

### Object

```json
{
  "brand": {
    "name": "SoundMax",
    "country": "India"
  }
}
```

An object contains nested key-value pairs.

### Array

```json
{
  "features": [
    "Bluetooth",
    "Noise Cancellation",
    "Wireless"
  ]
}
```

An array contains an ordered collection of values.

---

# 25. What Is a Document in Elasticsearch?

A document is the basic unit of information stored in an Elasticsearch index.

Example:

```json
{
  "product_id": 101,
  "name": "Wireless Headphones",
  "brand": "SoundMax",
  "price": 2500,
  "available": true
}
```

This entire JSON object is one document.

Think of a document as one complete product record.

## 25.1 Document ID

Every Elasticsearch document has an identifier called `_id`.

Example:

```text
products
   |
   ├── ID: 101
   ├── ID: 102
   ├── ID: 103
   └── ID: 104
```

The ID identifies a document within its index.

You can specify an ID yourself or allow Elasticsearch to generate one.

## 25.2 Metadata Fields

Elasticsearch maintains metadata associated with documents.

Important examples include:

| Metadata | Purpose |
|---|---|
| `_index` | Identifies the index |
| `_id` | Document identifier |
| `_version` | Internal version information |
| `_seq_no` | Sequence number associated with an operation |
| `_primary_term` | Primary-term information used in concurrency control |
| `_source` | Original submitted document content when stored |

Some metadata is managed internally.

You do not manually control every metadata field.

## 25.3 What Is `_source`?

`_source` contains the original JSON document submitted during indexing when source storage is enabled.

Example response:

```json
{
  "_index": "products",
  "_id": "101",
  "_source": {
    "product_id": 101,
    "name": "Wireless Headphones",
    "price": 2500
  }
}
```

Notice:

The response contains metadata and the original document content.

These are different things.

---

# 26. What Is an Index in Practice?

Let's create our first index.

In Kibana Dev Tools:

```http
PUT /products
```

This creates an index called:

```text
products
```

Now verify:

```http
GET /_cat/indices?v
```

You should see the index listed.

### Important naming rules

Index names should be:

- Lowercase.
- Meaningful.
- Consistent.
- Suitable for automated management.

Avoid names that make operational maintenance confusing.

For example:

```text
products
orders
customers
support-tickets
```

are more understandable than:

```text
data1
abc
newtable-final-final
```

😂

---

# 27. Index a Document

Now insert a product.

```http
POST /products/_doc/101
{
  "product_id": 101,
  "name": "Wireless Headphones",
  "brand": "SoundMax",
  "price": 2500,
  "available": true
}
```

Let's understand the request.

```text
POST
```

The HTTP method.

```text
/products
```

The target index.

```text
/_doc
```

The document endpoint.

```text
/101
```

The document identifier.

The JSON body contains the product information.

## 27.1 Retrieve the Document

```http
GET /products/_doc/101
```

This retrieves the document with ID `101`.

## 27.2 Update a Document

A partial update can use:

```http
POST /products/_update/101
{
  "doc": {
    "price": 2300
  }
}
```

This updates the price field.

## 27.3 Delete a Document

```http
DELETE /products/_doc/101
```

This removes the document.

## 27.4 Delete an Index

```http
DELETE /products
```

This deletes the entire index.

⚠️ Never confuse deleting a document with deleting an index.

Deleting an index removes its documents and index-level structures.

---

# 28. PUT vs POST for Document Indexing

You will see both methods.

Example with PUT:

```http
PUT /products/_doc/101
{
  "name": "Wireless Headphones"
}
```

This indexes a document using the specified ID.

Example with POST:

```http
POST /products/_doc
{
  "name": "Wireless Headphones"
}
```

This lets Elasticsearch generate an ID.

### General idea

- PUT with a specified document ID: index or replace the document at that ID.
- POST without an ID: create a document using an automatically generated ID.
- POST to `_update`: execute an update operation.

Do not assume HTTP PUT and POST have identical semantics in Elasticsearch.

---

# 29. What Is a Mapping?

Now we reach one of the most important data-modelling concepts.

A mapping defines how Elasticsearch interprets the fields in documents.

Imagine a product contains:

```json
{
  "name": "Wireless Headphones",
  "price": 2500,
  "available": true
}
```

Elasticsearch needs to know:

- Is `name` searchable text?
- Is `price` a number?
- Is `available` a Boolean?

Mapping provides those field definitions.

Think of mapping as a data dictionary that tells Elasticsearch how to understand each field.

## 29.1 Why Are Mappings Important?

Suppose the price is treated as text.

Then numerical operations such as numeric range filtering and sorting will not behave as intended.

Consider:

```text
"100"
"20"
"3"
```

Lexicographical ordering of strings is different from numerical ordering.

Numerically:

```text
3 < 20 < 100
```

As strings, the ordering can be different.

Correct field types matter.

## 29.2 Explicit Mapping

Explicit mapping means defining field types yourself.

Example:

```http
PUT /products
{
  "mappings": {
    "properties": {
      "product_id": {
        "type": "integer"
      },
      "name": {
        "type": "text"
      },
      "brand": {
        "type": "keyword"
      },
      "price": {
        "type": "float"
      },
      "available": {
        "type": "boolean"
      }
    }
  }
}
```

Let's explain every line.

`mappings` contains the mapping configuration.

`properties` contains the field definitions.

`product_id` is an integer.

`name` is analysed text.

`brand` is a keyword field.

`price` is a floating-point number.

`available` is a Boolean.

### Why use explicit mapping?

It gives you control over:

- Field types.
- Search behaviour.
- Sorting.
- Aggregations.
- Analysis.
- Storage-related choices.

For production systems, explicit mappings are generally safer than relying entirely on automatic inference.

---

# 30. Dynamic Mapping

What if you create an index and start inserting documents without defining all the field types?

Elasticsearch can infer mappings automatically.

This is called dynamic mapping.

Example:

```http
PUT /students/_doc/1
{
  "name": "Aman",
  "age": 20,
  "active": true
}
```

Elasticsearch detects the incoming field values and attempts to assign appropriate types.

This is convenient during experimentation.

But there is a risk.

Suppose the first document contains:

```json
{
  "price": 2500
}
```

Elasticsearch may infer a numeric mapping.

Later, another document contains:

```json
{
  "price": "unknown"
}
```

The second value conflicts with the established numeric mapping.

The indexing request can fail.

### Engineering lesson

Dynamic mapping is convenient, but uncontrolled data variation can create mapping problems.

Use explicit mappings when your production data structure is known.

---

# 31. Elasticsearch Field Data Types

Let's understand the important field types.

## 31.1 Text

`text` is used for full-text search.

Example:

```json
{
  "description": "Premium wireless headphones"
}
```

Elasticsearch analyses the text and indexes its terms.

Suitable for:

- Articles.
- Product descriptions.
- Emails.
- Reviews.
- Human-readable content.

## 31.2 Keyword

`keyword` is used for exact-value operations.

Example:

```json
{
  "brand": "SoundMax"
}
```

Suitable for:

- Categories.
- Tags.
- Status.
- Brand names.
- Identifiers.
- Email addresses.

A keyword field is not normally tokenised into individual words like a text field.

## 31.3 Integer

Used for integer numbers.

```json
{
  "quantity": 50
}
```

## 31.4 Long

Used for larger integer values.

```json
{
  "total_views": 9000000000
}
```

## 31.5 Float

Used for floating-point numerical values.

```json
{
  "rating": 4.5
}
```

## 31.6 Double

Used for double-precision floating-point values.

```json
{
  "latitude": 28.6139
}
```

## 31.7 Boolean

Used for true/false values.

```json
{
  "available": true
}
```

## 31.8 Date

Used for dates and timestamps.

```json
{
  "created_at": "2026-12-21T10:30:00Z"
}
```

The `Z` indicates UTC time.

Elasticsearch stores date values internally in a numeric representation suitable for date operations.

## 31.9 Object

Used for nested JSON objects.

```json
{
  "brand": {
    "name": "SoundMax",
    "country": "India"
  }
}
```

## 31.10 Nested

A nested field allows an array of objects to preserve independent object-level relationships during queries.

We will explain the important distinction next.

## 31.11 Other Useful Types

Elasticsearch supports additional field types, including:

- `short`
- `byte`
- `unsigned_long`
- `half_float`
- `scaled_float`
- `ip`
- `geo_point`
- `geo_shape`
- `binary`
- `completion`
- `flattened`
- `dense_vector`
- `sparse_vector`

We will use some of these in Module 02.

Do not choose a type merely because its name sounds suitable.

Check the field's precision, query capabilities, storage characteristics, and supported operations.

---

# 32. Object Fields vs Nested Fields

This is a classic Elasticsearch data-modelling trap.

Imagine a product has two sellers.

```json
{
  "name": "Wireless Headphones",
  "offers": [
    {
      "seller": "Seller A",
      "price": 2500
    },
    {
      "seller": "Seller B",
      "price": 3000
    }
  ]
}
```

We want to find products where:

```text
seller = Seller A
AND
price = 3000
```

But notice:

Seller A's offer costs 2500.

Seller B's offer costs 3000.

There is no single offer satisfying both conditions.

An ordinary object mapping can flatten the fields of object arrays.

This can produce unexpected cross-object matching behaviour.

## 32.1 What Does Nested Solve?

A `nested` mapping indexes each nested object as a separate hidden document associated with the parent.

This preserves the relationship between fields inside each object.

Example mapping:

```http
PUT /products
{
  "mappings": {
    "properties": {
      "name": {
        "type": "text"
      },
      "offers": {
        "type": "nested",
        "properties": {
          "seller": {
            "type": "keyword"
          },
          "price": {
            "type": "float"
          }
        }
      }
    }
  }
}
```

A nested query can then ensure that the seller and price conditions apply to the same offer.

```http
GET /products/_search
{
  "query": {
    "nested": {
      "path": "offers",
      "query": {
        "bool": {
          "must": [
            {
              "term": {
                "offers.seller": "Seller A"
              }
            },
            {
              "term": {
                "offers.price": 3000
              }
            }
          ]
        }
      }
    }
  }
}
```

This query does not match the example product because no single nested offer satisfies both conditions.

### Remember

- Object arrays can be flattened during indexing.
- Nested fields preserve object-level relationships.
- Nested queries have additional costs.
- Do not use nested mapping everywhere without a reason.

---

# 33. What Are Multi-Fields?

Sometimes one field needs more than one search behaviour.

Consider:

```text
Wireless Headphones
```

We want:

1. Full-text search for the phrase.
2. Exact matching for the complete value.
3. Sorting or aggregations on the exact value.

A single `text` field is not ideal for every operation.

Multi-fields allow one source field to be indexed in multiple ways.

Example:

```http
PUT /products
{
  "mappings": {
    "properties": {
      "name": {
        "type": "text",
        "fields": {
          "keyword": {
            "type": "keyword"
          }
        }
      }
    }
  }
}
```

Now:

```text
name
```

is the analysed text field.

And:

```text
name.keyword
```

is the keyword subfield.

### Why is this useful?

Full-text query:

```http
GET /products/_search
{
  "query": {
    "match": {
      "name": "wireless headphones"
    }
  }
}
```

Exact-value query:

```http
GET /products/_search
{
  "query": {
    "term": {
      "name.keyword": "Wireless Headphones"
    }
  }
}
```

One source value supports two different retrieval requirements.

---

# 34. What Are Index Settings?

Mappings describe fields.

Settings control index-level behaviour.

Example:

```http
PUT /products
{
  "settings": {
    "number_of_shards": 1,
    "number_of_replicas": 0,
    "refresh_interval": "1s"
  },
  "mappings": {
    "properties": {
      "name": {
        "type": "text"
      }
    }
  }
}
```

Let's understand the settings.

## 34.1 Number of Primary Shards

```json
"number_of_shards": 1
```

This determines how many primary shards the index has.

The primary shard count is fixed when the index is created.

Changing the shard count later requires an appropriate index migration or reindexing strategy.

## 34.2 Number of Replicas

```json
"number_of_replicas": 0
```

This specifies how many replica copies are configured for each primary shard.

The replica count can be changed dynamically.

For a single-node development environment, zero replicas may avoid a yellow cluster caused by unassignable replicas.

But zero replicas means no replica redundancy.

Do not copy this setting into production without considering availability requirements.

## 34.3 Refresh Interval

```json
"refresh_interval": "1s"
```

This controls the periodic refresh behaviour for the index.

Refresh makes newly indexed changes available to search.

Shorter intervals can reduce search-visibility delay but may increase overhead.

The right value depends on workload requirements.

---

# 35. What Is an Alias?

An alias is an alternative name that points to one or more indices or data streams.

Imagine your application searches:

```text
products
```

But internally, you maintain versioned indices:

```text
products-v1
products-v2
products-v3
```

An alias can hide those physical index names from the application.

Example:

```http
POST /_aliases
{
  "actions": [
    {
      "add": {
        "index": "products-v1",
        "alias": "products"
      }
    }
  ]
}
```

Now search through:

```http
GET /products/_search
```

The application does not need to know the underlying versioned index name.

### Why is this useful?

You can migrate from one index to another and change the alias when the new index is ready.

This helps reduce application disruption during index migrations.

---

# 36. What Is Reindexing?

Reindexing means copying documents from one index into another index.

Why would we need it?

Suppose the original mapping contains:

```text
price: keyword
```

But we need:

```text
price: float
```

Changing an existing field's fundamental type is not generally possible as a simple in-place mapping edit.

We can:

1. Create a new index with the correct mapping.
2. Copy the documents.
3. Validate the new index.
4. Switch the alias.

Example:

```http
POST /_reindex
{
  "source": {
    "index": "products-v1"
  },
  "dest": {
    "index": "products-v2"
  }
}
```

This is a simplified example.

If data transformation is required, a script or ingest pipeline may be needed.

For large datasets, reindexing must account for resource consumption, concurrent writes, validation, and cutover strategy.

---

# 🧠 DOMAIN 05 — TEXT ANALYSIS & INVERTED INDEXING

Now comes one of the most interesting domains.

We already understand that Elasticsearch uses an inverted index.

But how does it decide which words should go into that index?

Consider:

```text
The QUICK brown foxes are jumping!
```

Should Elasticsearch index the entire sentence as one term?

No.

It processes the text using an analysis pipeline.

---

# 37. What Is Text Analysis?

Text analysis is the process of transforming text into searchable terms.

For example:

Input:

```text
The QUICK brown foxes are jumping!
```

Possible output:

```text
quick
brown
foxes
jumping
```

Depending on the analyzer, additional transformations may occur.

Text analysis allows Elasticsearch to search individual terms rather than treating an entire paragraph as one indivisible string.

The process generally involves three components:

1. Character filters.
2. Tokenizer.
3. Token filters.

Let's understand them individually.

---

# 38. Character Filters

A character filter processes raw text before tokenisation.

Imagine we receive:

```text
I ❤️ Elasticsearch
```

A character filter may modify or replace characters before the tokenizer processes the text.

Common uses include:

- Removing HTML tags.
- Replacing special character patterns.
- Normalising particular text patterns.
- Mapping certain characters to other characters.

For example, an HTML-stripping character filter can transform:

```html
<p>Wireless headphones</p>
```

Into:

```text
Wireless headphones
```

The tokenizer then processes the cleaned text.

### Important

Character filters work before tokenisation.

They are not the same as token filters.

---

# 39. Tokenizers

A tokenizer divides text into tokens.

A token is a unit produced during text analysis.

For ordinary English text, tokens are often words.

Example:

```text
Wireless headphones are comfortable
```

Possible tokenisation:

```text
Wireless
headphones
are
comfortable
```

Different tokenizers use different rules.

## 39.1 Standard Tokenizer

The standard tokenizer uses Unicode text segmentation rules to identify tokens.

It is suitable for many general-purpose text-analysis workloads.

## 39.2 Whitespace Tokenizer

The whitespace tokenizer splits text based on whitespace characters.

Example:

```text
Wireless headphones are comfortable
```

Output:

```text
Wireless
headphones
are
comfortable
```

It does not perform all the same boundary handling as the standard tokenizer.

## 39.3 Keyword Tokenizer

The keyword tokenizer treats the entire input as one token.

Input:

```text
Wireless Headphones
```

Output:

```text
Wireless Headphones
```

This is useful when you want the complete input preserved as one analysed token.

## 39.4 Pattern Tokenizer

A pattern tokenizer uses a regular expression to split text.

Useful when the input has a predictable delimiter structure.

## 39.5 Language-Specific Tokenization

Different languages have different writing systems and word-boundary rules.

For example:

English words are often separated by spaces.

Some other languages do not use spaces in the same way.

Language-specific analysis may therefore require specialised tokenization.

---

# 40. Token Filters

After tokenisation, token filters modify the generated tokens.

Let's take:

```text
The QUICK brown foxes
```

A lowercase token filter can produce:

```text
the
quick
brown
foxes
```

A stop filter may remove common words such as `the`.

Possible output:

```text
quick
brown
foxes
```

A stemmer may reduce certain word forms to a common stem.

### Important distinction

A tokenizer creates token boundaries.

A token filter modifies the tokens after they have been created.

---

# 41. What Is an Analyzer?

An analyzer is a complete text-processing pipeline.

It combines:

```text
Character Filters
       |
       ▼
    Tokenizer
       |
       ▼
   Token Filters
       |
       ▼
  Final Terms
```

Example:

Input:

```text
THE QUICK foxes!
```

Potential processing:

### Step 1 — Character filtering

Remove or normalise selected characters.

```text
THE QUICK foxes!
```

### Step 2 — Tokenisation

```text
THE
QUICK
foxes
```

### Step 3 — Lowercase filtering

```text
the
quick
foxes
```

### Step 4 — Stop-word filtering

```text
quick
foxes
```

These final terms are used in the inverted index.

The exact output depends on the analyzer configuration.

---

# 42. Built-in Analyzers

Elasticsearch provides several built-in analyzers.

## 42.1 Standard Analyzer

The standard analyzer is a general-purpose analyzer.

It typically:

- Uses standard tokenisation.
- Converts tokens to lowercase.
- Applies stop-word filtering only when configured.

It is commonly used as the default analyzer for `text` fields.

## 42.2 Simple Analyzer

The simple analyzer divides text at non-letter characters and converts tokens to lowercase.

## 42.3 Whitespace Analyzer

Splits text on whitespace.

## 42.4 Stop Analyzer

Uses standard tokenisation and lowercasing, and removes configured stop words.

## 42.5 Keyword Analyzer

Treats the complete input as one token.

## 42.6 Language Analyzers

Elasticsearch provides language-specific analyzers for various languages.

These can include language-specific stop words and stemming behaviour.

### Important engineering decision

The best analyzer depends on the language and the application's search requirements.

A general-purpose English analyzer may not be suitable for every language or domain.

---

# 43. What Are Stop Words?

Stop words are common words that may provide limited value for certain search tasks.

Examples:

```text
the
is
a
an
and
of
```

Consider:

```text
The best headphones for music
```

A stop-word filter might remove:

```text
the
for
```

Leaving:

```text
best
headphones
music
```

### Why remove them?

Historically, removing very common words could reduce index size and focus matching on more informative terms.

However, modern search systems do not need to remove every common word.

Some phrases depend heavily on these words.

For example:

```text
to be or not to be
```

Removing all stop words would destroy much of the phrase's meaning.

Use stop-word removal carefully.

---

# 44. What Is Stemming?

Stemming attempts to reduce related word forms to a common stem.

Example:

```text
connect
connected
connecting
connection
```

Depending on the stemming algorithm, related forms may be reduced to a common stem.

Why is this useful?

Suppose a user searches:

```text
running shoes
```

A document contains:

```text
run comfortably every day
```

A suitable language-processing strategy may help connect related forms.

But stemming is not perfect.

A stem is not necessarily a valid dictionary word.

Stemming is a linguistic approximation.

---

# 45. What Is Lemmatization?

Lemmatization attempts to reduce a word to its dictionary base form, known as a lemma.

Examples:

```text
running → run
better → good
mice → mouse
```

The exact result depends on the language model and linguistic analysis.

### Stemming vs Lemmatization

| Stemming | Lemmatization |
|---|---|
| Uses algorithmic rules | Uses linguistic analysis |
| Often simpler | Often more sophisticated |
| May produce non-dictionary stems | Aims for dictionary base forms |
| Can be aggressive | Can preserve more linguistic meaning |

Do not assume that a built-in Elasticsearch stemmer automatically performs full linguistic lemmatization.

The actual analysis components and language support must be checked.

---

# 46. What Is Normalisation?

Normalisation transforms different representations into a more consistent form.

Example:

```text
ELASTICSEARCH
Elasticsearch
elasticsearch
```

Lowercasing can make these forms equivalent for a particular search process.

Other normalisation techniques may handle:

- Accents.
- Unicode characters.
- Character variants.
- Case differences.
- Special formatting.

Normalisation improves matching consistency.

But it can also remove distinctions that matter in some domains.

For example, case may matter in certain identifiers or product codes.

---

# 47. Index-Time Analysis vs Search-Time Analysis

This is extremely important.

Text analysis can happen at two stages.

## 47.1 Index-Time Analysis

When a document is indexed, its text field is analysed.

Example document:

```json
{
  "description": "THE QUICK foxes"
}
```

The index analyzer may produce:

```text
quick
foxes
```

These terms are stored in the searchable structures.

## 47.2 Search-Time Analysis

When a user sends a full-text query, the query text is analysed too.

User query:

```text
QUICK foxes
```

The search analyzer may produce:

```text
quick
foxes
```

Now the query terms can match the indexed terms.

### Why should they work together?

Imagine the document analyzer converts:

```text
Wireless
```

into:

```text
wireless
```

But the query analyzer transforms it differently.

The query may fail to match as expected.

Using compatible analysis at indexing and search time is therefore important.

---

# 48. Testing an Analyzer

Elasticsearch provides the Analyze API.

Let's test the standard analyzer.

```http
POST /_analyze
{
  "analyzer": "standard",
  "text": "The QUICK brown foxes jumped!"
}
```

A response contains generated tokens.

Inspect:

- Token text.
- Position.
- Character offsets.
- Token type.

Why is this useful?

Because you can see exactly what Elasticsearch is indexing from your text.

Do not guess what an analyzer does.

Test it.

## 48.1 Custom Analyzer

Suppose we want to define our own analyzer.

Example:

```http
PUT /analysis-demo
{
  "settings": {
    "analysis": {
      "analyzer": {
        "my_analyzer": {
          "type": "custom",
          "tokenizer": "standard",
          "filter": [
            "lowercase"
          ]
        }
      }
    }
  }
}
```

Test it:

```http
POST /analysis-demo/_analyze
{
  "analyzer": "my_analyzer",
  "text": "WIRELESS Headphones"
}
```

Possible tokens:

```text
wireless
headphones
```

We have created a custom analysis pipeline.

---

# 49. What Are Synonyms?

Synonyms are different words or phrases with similar meanings in a particular context.

Example:

```text
mobile
cellphone
smartphone
```

A shopping platform may want these terms to help users discover related products.

Another example:

```text
cheap
affordable
budget-friendly
```

A synonym filter can expand or normalise terms during analysis.

### Important distinction

Synonyms are not the same as stemming.

Stemming handles related word forms.

Synonyms connect different terms that may express similar meanings.

### Search-engine example

User searches:

```text
affordable smartphone
```

The system may use synonym expansion to retrieve documents containing:

```text
budget mobile phone
```

Synonym handling must be designed carefully.

Some words have different meanings in different contexts.

For example, `Java` can mean a programming language or an island.

A global synonym rule cannot understand every context automatically.

---

# 50. From Analyzed Text to an Inverted Index

Now connect everything.

We have a document:

```text
The QUICK foxes are jumping
```

The analyzer produces:

```text
quick
foxes
jumping
```

Elasticsearch uses these terms to build searchable structures.

Conceptually:

```text
DOCUMENT
   |
   ▼
CHARACTER FILTERS
   |
   ▼
TOKENIZER
   |
   ▼
TOKEN FILTERS
   |
   ▼
SEARCHABLE TERMS
   |
   ▼
INVERTED INDEX
   |
   ▼
SEARCH RETRIEVAL
```

This is the complete basic path from raw text to full-text search.

---

# 🔎 DOMAIN 06 — CORE SEARCH & QUERY DSL

Now our index exists.

Our documents are stored.

The inverted index has been created.

The question becomes:

**How do we ask Elasticsearch to find something?**

We use search APIs and Query DSL.

---

# 51. What Is Query DSL?

DSL means Domain-Specific Language.

A domain-specific language is designed to express operations for a particular problem area.

Elasticsearch Query DSL is a JSON-based language used to describe search queries.

Example:

```http
GET /products/_search
{
  "query": {
    "match": {
      "name": "wireless headphones"
    }
  }
}
```

Let's break it down.

`GET` sends an HTTP request.

`/products` identifies the index.

`_search` invokes the search API.

`query` contains the search conditions.

`match` performs full-text matching.

`name` is the field being searched.

`wireless headphones` is the search text.

Query DSL allows us to express complex search logic using JSON.

---

# 52. Understanding a Search Response

Suppose Elasticsearch returns:

```json
{
  "took": 5,
  "timed_out": false,
  "hits": {
    "total": {
      "value": 2,
      "relation": "eq"
    },
    "hits": [
      {
        "_index": "products",
        "_id": "101",
        "_score": 1.82,
        "_source": {
          "name": "Wireless Headphones",
          "price": 2500
        }
      },
      {
        "_index": "products",
        "_id": "103",
        "_score": 1.21,
        "_source": {
          "name": "Bluetooth Headphones",
          "price": 1800
        }
      }
    ]
  }
}
```

Let's understand the important fields.

### `took`

Time spent executing the search request inside Elasticsearch, reported in milliseconds.

It is not necessarily the complete end-to-end time experienced by the user.

### `timed_out`

Indicates whether the request timed out.

### `hits.total`

Information about the total number of matching documents.

### `hits.hits`

The returned search results.

### `_id`

Document identifier.

### `_score`

Relevance score.

Higher scores generally indicate stronger relevance under the selected scoring model.

### `_source`

The document content returned with the search result.

---

# 53. Match Query

The match query is a full-text query.

Example:

```http
GET /products/_search
{
  "query": {
    "match": {
      "name": "wireless headphones"
    }
  }
}
```

The query text is analysed according to the field's search analyzer.

This makes match queries suitable for analysed text fields.

## 53.1 Match Query with AND

By default, a match query generally uses OR semantics for its analysed terms.

If you want all analysed terms to match, you can specify:

```http
GET /products/_search
{
  "query": {
    "match": {
      "name": {
        "query": "wireless headphones",
        "operator": "and"
      }
    }
  }
}
```

This requires both terms to match.

## 53.2 Why Does This Matter?

Consider:

Document A:

```text
Wireless headphones
```

Document B:

```text
Wireless gaming mouse
```

Document C:

```text
Bluetooth headphones
```

An OR-style match may retrieve documents containing either term.

An AND-style match requires both terms.

The correct choice depends on the search experience you want.

---

# 54. Match Phrase Query

A match phrase query searches for terms in a particular positional order, allowing configured phrase slop where applicable.

Example:

```http
GET /products/_search
{
  "query": {
    "match_phrase": {
      "name": "wireless headphones"
    }
  }
}
```

This is stricter than a general match query.

Consider:

```text
Wireless Headphones
Headphones Wireless
Wireless Gaming Headphones
```

A phrase query may distinguish these according to term positions and the configured slop.

---

# 55. Multi-Match Query

What if the product information is distributed across multiple text fields?

Example:

```json
{
  "name": "Wireless Headphones",
  "description": "Premium Bluetooth audio device",
  "category": "Electronics"
}
```

A multi-match query searches across several fields.

```http
GET /products/_search
{
  "query": {
    "multi_match": {
      "query": "wireless headphones",
      "fields": [
        "name",
        "description"
      ]
    }
  }
}
```

This is useful when the user does not know which field contains the information.

---

# 56. Term Query

A term query performs exact-term matching without analysing the query text in the same way as a full-text match query.

Example:

```http
GET /products/_search
{
  "query": {
    "term": {
      "brand": "SoundMax"
    }
  }
}
```

This is appropriate for a keyword field.

### Important warning

Do not normally use a term query against an analysed text field when you expect full-text behaviour.

For example:

```text
Wireless Headphones
```

may be analysed into:

```text
wireless
headphones
```

A term query for the entire original phrase is not equivalent to a full-text match query.

Use the correct query for the field type.

---

# 57. Terms Query

A terms query matches one or more exact values.

Example:

```http
GET /products/_search
{
  "query": {
    "terms": {
      "brand": [
        "SoundMax",
        "AudioPro",
        "TechWave"
      ]
    }
  }
}
```

This retrieves documents whose brand matches one of the supplied values.

Think of it as exact matching against a set of allowed values.

---

# 58. Range Query

A range query selects values within a range.

Example:

```http
GET /products/_search
{
  "query": {
    "range": {
      "price": {
        "gte": 1000,
        "lte": 3000
      }
    }
  }
}
```

Let's understand the operators.

| Operator | Meaning |
|---|---|
| `gt` | Greater than |
| `gte` | Greater than or equal |
| `lt` | Less than |
| `lte` | Less than or equal |

Our example retrieves products with prices from 1,000 to 3,000, including both boundaries.

Range queries are useful for:

- Price.
- Dates.
- Ratings.
- Numeric measurements.

---

# 59. Exists Query

An exists query finds documents where a field has an indexed value.

Example:

```http
GET /products/_search
{
  "query": {
    "exists": {
      "field": "description"
    }
  }
}
```

This retrieves documents where the description field has an indexed value.

Be careful:

A field with a JSON `null` value is generally not considered to have an indexed value.

An empty string, however, can be indexed depending on the field type and configuration.

---

# 60. Prefix Query

A prefix query matches terms beginning with a specified prefix.

Example:

```http
GET /products/_search
{
  "query": {
    "prefix": {
      "brand": {
        "value": "Sound"
      }
    }
  }
}
```

Potential matches include keyword values such as:

```text
SoundMax
SoundWave
SoundPro
```

Prefix queries are useful for some autocomplete and identifier-search use cases.

However, expensive prefix patterns can affect performance, so field type and index design matter.

---

# 61. Wildcard Query

A wildcard query supports pattern matching.

Two important wildcard symbols:

| Symbol | Meaning |
|---|---|
| `*` | Zero or more characters |
| `?` | Exactly one character |

Example:

```http
GET /products/_search
{
  "query": {
    "wildcard": {
      "brand": {
        "value": "Sound*"
      }
    }
  }
}
```

This can match values beginning with `Sound`.

Wildcard queries can be expensive, especially when the pattern begins with a wildcard.

Do not use them casually across huge datasets.

---

# 62. Regexp Query

A regexp query uses regular-expression patterns to match indexed terms.

Example:

```http
GET /products/_search
{
  "query": {
    "regexp": {
      "brand": "Sound.*"
    }
  }
}
```

Regular expressions are useful for structured pattern matching.

But they are not a replacement for normal full-text search.

Complex regular expressions can be expensive.

---

# 63. Boolean Query

Now we combine multiple conditions.

Imagine a user wants:

- Wireless headphones.
- Brand SoundMax.
- Price below 3,000.
- Product available.

We need multiple conditions together.

The bool query combines query clauses.

Example:

```http
GET /products/_search
{
  "query": {
    "bool": {
      "must": [
        {
          "match": {
            "name": "wireless headphones"
          }
        }
      ],
      "filter": [
        {
          "term": {
            "brand": "SoundMax"
          }
        },
        {
          "range": {
            "price": {
              "lte": 3000
            }
          }
        },
        {
          "term": {
            "available": true
          }
        }
      ]
    }
  }
}
```

Let's understand each bool clause.

## 63.1 Must

Documents must satisfy the clause.

The clause participates in relevance scoring when used in query context.

Example:

```json
"must": [
  {
    "match": {
      "name": "wireless headphones"
    }
  }
]
```

## 63.2 Should

Should clauses represent optional or preferred matches.

They can influence relevance scoring.

Depending on the other bool clauses and `minimum_should_match`, they may also be required.

## 63.3 Must Not

Documents matching these clauses are excluded.

Example:

```json
"must_not": [
  {
    "term": {
      "available": false
    }
  }
]
```

## 63.4 Filter

Filter clauses determine whether a document matches without contributing to the relevance score.

This is useful for:

- Exact categories.
- Price ranges.
- Availability.
- Date ranges.
- Status values.

### Visualisation

```text
               BOOL QUERY
                    |
        ┌───────────┼───────────┐
        |           |           |
        ▼           ▼           ▼
       MUST       SHOULD      MUST_NOT
        |           |           |
        ▼           ▼           ▼
    Required     Preferred   Excluded
    matching      matching    matching
        |
        ▼
      FILTER
        |
        ▼
  Exact conditions
  without scoring
```

### Query Context vs Filter Context

This is another important distinction.

**Query context** asks:

> How well does this document match?

It can produce a relevance score.

**Filter context** asks:

> Does this document satisfy the condition?

It does not calculate relevance for that condition.

This distinction helps us design efficient and meaningful queries.

---

# 64. Sorting

Search results are commonly ordered by relevance score.

But applications often need custom sorting.

Example:

```http
GET /products/_search
{
  "sort": [
    {
      "price": {
        "order": "asc"
      }
    }
  ]
}
```

This sorts products by price in ascending order.

### Ascending

```text
1000
1500
2000
2500
```

### Descending

```text
2500
2000
1500
1000
```

You can also sort by date, ratings, and other suitable fields.

### Important

Sorting by a field and relevance ranking are different requirements.

If you explicitly sort by price, you are prioritising price ordering rather than ordinary relevance ordering.

---

# 65. Pagination

Pagination divides results into smaller pages.

Imagine a search returns 10,000 products.

We do not want to display all 10,000 at once.

We can request a limited number of results.

Example:

```http
GET /products/_search
{
  "from": 0,
  "size": 10,
  "query": {
    "match": {
      "name": "wireless"
    }
  }
}
```

Here:

- `from` identifies the starting offset.
- `size` specifies how many results to return.

For page two:

```json
{
  "from": 10,
  "size": 10
}
```

### Why can deep pagination be expensive?

Imagine requesting results starting at position 100,000.

The system may need to gather and process many preceding results to determine which documents belong in that page.

For deeper pagination, Elasticsearch provides alternatives such as:

- `search_after`.
- Point in Time (PIT) combined with `search_after`.

We will study these in Module 02.

---

# 66. Source Filtering

Sometimes an application needs only a few fields.

Instead of returning the entire document:

```http
GET /products/_search
{
  "_source": [
    "name",
    "price"
  ],
  "query": {
    "match_all": {}
  }
}
```

This requests only selected fields from `_source`.

This can reduce response size and unnecessary data transfer.

---

# 67. Highlighting

Highlighting identifies matching text in returned results.

Example:

```http
GET /products/_search
{
  "query": {
    "match": {
      "description": "wireless headphones"
    }
  },
  "highlight": {
    "fields": {
      "description": {}
    }
  }
}
```

The response can include a `highlight` section containing fragments with matching terms marked.

This is useful for search interfaces.

Imagine Google-style snippets where matching words appear highlighted.

---

# 68. Match All Query

A match-all query retrieves all documents that satisfy the other request constraints.

Example:

```http
GET /products/_search
{
  "query": {
    "match_all": {}
  }
}
```

Useful for:

- Inspecting sample data.
- Basic testing.
- Retrieving documents without search conditions.

Use pagination when dealing with large datasets.

---

# 69. Match None Query

A match-none query matches no documents.

Example:

```http
GET /products/_search
{
  "query": {
    "match_none": {}
  }
}
```

This can be useful when constructing queries dynamically and no condition should return results.

---

# 70. Explain API

Suppose a document appears at the top of search results.

Why?

Elasticsearch can calculate a relevance score, but we need to investigate how that score was produced.

The Explain API helps explain why a particular document matched and how its score was calculated.

Example:

```http
GET /products/_explain/101
{
  "query": {
    "match": {
      "name": "wireless headphones"
    }
  }
}
```

The response includes a detailed explanation of the scoring process.

This is useful when tuning search relevance.

---

# 🏆 DOMAIN 07 — SEARCH RELEVANCE & RANKING

Now let's answer a very important question.

Suppose a search returns 100 matching documents.

Which document should appear first?

A search engine needs a ranking mechanism.

---

# 71. What Is Relevance Ranking?

Relevance ranking determines the order of documents based on how well they satisfy a search request.

Example:

User searches:

```text
wireless headphones
```

Possible documents:

| Document | Description |
|---|---|
| A | Wireless headphones with active noise cancellation |
| B | Wireless gaming mouse |
| C | Bluetooth headphones |
| D | Wired headphones |

All documents may contain some related terms.

But their usefulness differs.

A good search engine should rank them intelligently.

---

# 72. What Is a Relevance Score?

Elasticsearch uses a score called:

```text
_score
```

The score indicates how well a document matches the query under the configured similarity and query logic.

Example:

```json
{
  "_id": "101",
  "_score": 3.45
}
```

Another result:

```json
{
  "_id": "102",
  "_score": 1.20
}
```

The first document has the higher relevance score for that query.

### Important

A score of 3.45 is not a universal percentage of relevance.

It is a ranking value.

Do not interpret:

```text
_score = 3.45
```

as:

```text
The document is 345% relevant.
```

😂

Scores are meaningful in the context of the query and scoring model.

---

# 73. Term Frequency (TF)

Term frequency measures how often a term appears in a document.

Consider:

Document A:

```text
Wireless headphones with wireless connectivity
```

Document B:

```text
Wired headphones
```

The term `wireless` appears twice in Document A and zero times in Document B.

More occurrences can increase a document's relevance score, although the contribution is not unlimited.

---

# 74. Document Frequency (DF)

Document frequency counts the number of documents containing a term.

Suppose:

```text
headphones → 10,000 documents
SoundMax → 50 documents
```

The term `SoundMax` is more distinctive within this collection.

A rare term can provide stronger evidence that a document is relevant.

---

# 75. Inverse Document Frequency (IDF)

Inverse Document Frequency measures how informative a term is across the document collection.

A simplified idea:

```text
Common terms → Less distinguishing power
Rare terms   → More distinguishing power
```

For example:

```text
product
```

may occur in many documents.

But:

```text
electrostatic
```

may occur in relatively few.

The rare term can be more useful for distinguishing a particular document.

Traditional TF-IDF scoring combines term frequency and inverse document frequency.

Elasticsearch's default similarity uses BM25 rather than plain TF-IDF.

---

# 76. What Is BM25?

BM25 means Best Matching 25.

It is a probabilistic information-retrieval ranking function.

It is used by Elasticsearch as the default similarity for many standard text-search use cases.

BM25 considers factors including:

1. Term frequency.
2. Inverse document frequency.
3. Document length.
4. Term-frequency saturation.
5. Field-length normalisation.

Let's understand these concepts.

## 76.1 Term Frequency Saturation

Suppose the word `headphones` appears once in a document.

Then it appears ten times.

Then one hundred times.

Should the score increase proportionally forever?

No.

A document mentioning a word 100 times is not necessarily 100 times more relevant than a document mentioning it once.

BM25 reduces the additional benefit of repeated occurrences through term-frequency saturation.

## 76.2 Document Length Normalisation

Consider:

Document A:

```text
Wireless headphones
```

Document B:

```text
Wireless headphones are excellent devices
for music, travelling, gaming, office work,
calls, entertainment, and daily listening...
```

The same term appearing in a short document may be more significant than appearing in a very long document.

BM25 incorporates document-length normalisation.

## 76.3 IDF Contribution

Rare terms can provide more distinguishing information than extremely common terms.

BM25 accounts for this through inverse document frequency.

### Conceptual BM25 formula

A common form of BM25 is:

\[
BM25(D,Q)=
\sum_{q_i \in Q}
IDF(q_i)
\cdot
\frac{f(q_i,D)(k_1+1)}
{f(q_i,D)+k_1\left(1-b+b\frac{|D|}{avgdl}\right)}
\]

Where:

| Symbol | Meaning |
|---|---|
| \(D\) | Document |
| \(Q\) | Query |
| \(q_i\) | Query term |
| \(f(q_i,D)\) | Frequency of query term in the document |
| \(IDF(q_i)\) | Inverse document frequency |
| \(|D|\) | Document length |
| \(avgdl\) | Average document length |
| \(k_1\) | Term-frequency saturation parameter |
| \(b\) | Document-length normalisation parameter |

Do not panic at the equation. 😭

Let's translate it.

BM25 asks:

- Does the document contain the query terms?
- How frequently do they appear?
- How rare are they in the collection?
- How long is the document compared with the average?

It combines these factors into a relevance score.

## 76.4 Why BM25 Is Useful

It provides a strong general-purpose ranking model for full-text search.

But it does not understand every aspect of human meaning.

For example:

```text
affordable headphones
```

and:

```text
cheap audio devices
```

may express similar intent without sharing the same terms.

BM25 alone does not automatically understand all such semantic relationships.

This is why synonyms, query expansion, embeddings, hybrid search, and other techniques are useful.

---

# 77. What Is Boosting?

Boosting means increasing the importance of a particular query condition or field.

Suppose users should prefer matching product names over matching product descriptions.

We can assign different boosts.

Example:

```http
GET /products/_search
{
  "query": {
    "multi_match": {
      "query": "wireless headphones",
      "fields": [
        "name^3",
        "description"
      ]
    }
  }
}
```

Here:

```text
name^3
```

gives the name field a higher boost than the description field.

This does not mean the final score is guaranteed to be exactly three times larger.

It influences scoring.

### Real-world example

A user searches:

```text
Samsung Galaxy
```

The product title should generally matter more than a random mention in a long product description.

Boosting helps express that preference.

---

# 78. Search Precision and Recall

These are important information-retrieval evaluation concepts.

## 78.1 Precision

Precision measures the proportion of retrieved documents that are relevant.

Formula:

\[
Precision = \frac{Relevant\ Retrieved}{Total\ Retrieved}
\]

Example:

A search returns 10 documents.

Only 8 are relevant.

\[
Precision = \frac{8}{10}=0.8
\]

Precision = 80%.

High precision means fewer irrelevant results.

## 78.2 Recall

Recall measures the proportion of all relevant documents that the search engine successfully retrieves.

Formula:

\[
Recall = \frac{Relevant\ Retrieved}{Total\ Relevant\ Documents}
\]

Suppose there are 20 relevant products.

The search returns 15 of them.

\[
Recall = \frac{15}{20}=0.75
\]

Recall = 75%.

High recall means fewer relevant documents are missed.

## 78.3 Precision vs Recall

| Precision | Recall |
|---|---|
| How many retrieved results are relevant? | How many relevant results were found? |
| Reduces irrelevant results | Reduces missed results |
| Focuses on result quality | Focuses on result coverage |

A search system often needs a balance.

For example:

A medical literature search may prioritise high recall so that important studies are not missed.

A product autocomplete system may prioritise high precision so that displayed suggestions are useful.

---

# 79. Search Result Evaluation

We need to measure search quality rather than relying on our personal feelings.

Suppose we create a test set:

| Query | Expected relevant documents |
|---|---|
| wireless headphones | 101, 105, 108 |
| gaming mouse | 110, 112 |
| laptop under 50000 | 115, 119, 120 |

We execute the queries and compare the returned documents with the expected relevant documents.

This helps evaluate:

- Precision.
- Recall.
- Ranking quality.
- Query changes.
- Analyzer changes.
- Synonym rules.
- Boosting strategies.

Module 02 will introduce additional ranking metrics such as MRR and NDCG.

---

# 🧪 PART XIV — COMPLETE PRACTICAL LABORATORY

# 80. Build Your First Mini Product Search Engine

Now let's put everything together.

We will create a small product-search index.

## Step 1 — Create the Index

```http
PUT /products
{
  "settings": {
    "number_of_shards": 1,
    "number_of_replicas": 0
  },
  "mappings": {
    "properties": {
      "product_id": {
        "type": "integer"
      },
      "name": {
        "type": "text",
        "fields": {
          "keyword": {
            "type": "keyword"
          }
        }
      },
      "description": {
        "type": "text"
      },
      "brand": {
        "type": "keyword"
      },
      "category": {
        "type": "keyword"
      },
      "price": {
        "type": "float"
      },
      "rating": {
        "type": "float"
      },
      "available": {
        "type": "boolean"
      },
      "created_at": {
        "type": "date"
      }
    }
  }
}
```

### Why did we choose these types?

- `product_id`: numeric identifier.
- `name`: full-text search.
- `name.keyword`: exact matching and sorting.
- `description`: full-text search.
- `brand`: exact matching.
- `category`: exact filtering.
- `price`: numeric range queries.
- `rating`: numeric filtering and sorting.
- `available`: Boolean filtering.
- `created_at`: date filtering.

## Step 2 — Insert Products

```http
POST /products/_bulk
{"index":{"_id":"101"}}
{"product_id":101,"name":"Wireless Headphones","description":"Premium Bluetooth headphones with active noise cancellation","brand":"SoundMax","category":"Audio","price":2500,"rating":4.5,"available":true,"created_at":"2026-12-01T10:00:00Z"}
{"index":{"_id":"102"}}
{"product_id":102,"name":"Gaming Mouse","description":"Wireless gaming mouse with RGB lighting and adjustable DPI","brand":"TechWave","category":"Accessories","price":1200,"rating":4.2,"available":true,"created_at":"2026-12-02T10:00:00Z"}
{"index":{"_id":"103"}}
{"product_id":103,"name":"Bluetooth Earbuds","description":"Compact wireless earbuds with long battery life","brand":"SoundMax","category":"Audio","price":1800,"rating":4.3,"available":true,"created_at":"2026-12-03T10:00:00Z"}
{"index":{"_id":"104"}}
{"product_id":104,"name":"Wired Headphones","description":"Comfortable over-ear headphones for everyday listening","brand":"AudioPro","category":"Audio","price":900,"rating":3.9,"available":false,"created_at":"2026-12-04T10:00:00Z"}
{"index":{"_id":"105"}}
{"product_id":105,"name":"Noise Cancelling Headset","description":"Premium headset for travel and office work","brand":"TechWave","category":"Audio","price":3200,"rating":4.7,"available":true,"created_at":"2026-12-05T10:00:00Z"}
```

### Important bulk API detail

Bulk requests use newline-delimited JSON.

Each action line is followed by its corresponding document line.

The request body must end with a newline.

Kibana Dev Tools can execute the request.

The Bulk API response contains individual operation results.

A successful HTTP response does not automatically mean every individual operation succeeded. Always inspect the response for item-level failures.

## Step 3 — Retrieve All Products

```http
GET /products/_search
{
  "query": {
    "match_all": {}
  }
}
```

## Step 4 — Full-Text Search

```http
GET /products/_search
{
  "query": {
    "match": {
      "name": "wireless headphones"
    }
  }
}
```

## Step 5 — Exact Brand Search

```http
GET /products/_search
{
  "query": {
    "term": {
      "brand": "SoundMax"
    }
  }
}
```

## Step 6 — Price Filter

```http
GET /products/_search
{
  "query": {
    "range": {
      "price": {
        "gte": 1000,
        "lte": 3000
      }
    }
  }
}
```

## Step 7 — Combined Search

```http
GET /products/_search
{
  "query": {
    "bool": {
      "must": [
        {
          "match": {
            "name": "headphones"
          }
        }
      ],
      "filter": [
        {
          "term": {
            "available": true
          }
        },
        {
          "range": {
            "price": {
              "lte": 3000
            }
          }
        }
      ]
    }
  }
}
```

## Step 8 — Sort by Price

```http
GET /products/_search
{
  "query": {
    "match_all": {}
  },
  "sort": [
    {
      "price": {
        "order": "asc"
      }
    }
  ]
}
```

## Step 9 — Highlight Matching Terms

```http
GET /products/_search
{
  "query": {
    "match": {
      "description": "wireless headphones"
    }
  },
  "highlight": {
    "fields": {
      "description": {}
    }
  }
}
```

## Step 10 — Inspect the Index

```http
GET /products/_mapping
```

```http
GET /products/_settings
```

```http
GET /_cat/indices?v
```

Congratulations! 🎉

You have created a small Elasticsearch product-search system.

But remember: this is a learning environment, not a production architecture.

---

# 🛠️ PART XV — DEBUGGING & ENGINEERING THINKING

# 81. Common Elasticsearch Problems

A real engineer must know how to investigate problems.

Let's examine common mistakes.

## Problem 1 — Mapping Conflict

Suppose the mapping says:

```json
{
  "price": {
    "type": "float"
  }
}
```

But incoming data contains:

```json
{
  "price": "not available"
}
```

The document may fail to index.

### Why?

The incoming value cannot be parsed as the expected numeric type.

### Solution

Validate data before indexing.

Do not send arbitrary strings into numeric fields.

## Problem 2 — Wrong Query Type

You execute:

```http
GET /products/_search
{
  "query": {
    "term": {
      "name": "Wireless Headphones"
    }
  }
}
```

But the field is a `text` field.

The term query does not analyse the complete input like a match query.

### Solution

Use:

```http
GET /products/_search
{
  "query": {
    "match": {
      "name": "Wireless Headphones"
    }
  }
}
```

For exact full-value matching, use the keyword subfield where available.

## Problem 3 — Newly Indexed Document Not Searchable

You index a document and immediately search for it.

It does not appear.

### Why?

The document may not yet be visible through a refresh.

### Solution

Understand the refresh lifecycle.

For a controlled test, you can request a refresh during indexing:

```http
PUT /products/_doc/200?refresh=wait_for
{
  "name": "Test Headphones",
  "price": 1500
}
```

`refresh=wait_for` waits until a refresh makes the operation visible to search.

Do not use forced refreshes indiscriminately in high-throughput production ingestion.

## Problem 4 — Yellow Cluster

You have one node and one replica per primary.

The primary is allocated, but the replica cannot be placed on the same node.

### Solution

For local development, you may set replicas to zero:

```http
PUT /products/_settings
{
  "number_of_replicas": 0
}
```

This removes replica redundancy.

For production, investigate cluster topology and provide appropriate nodes.

## Problem 5 — Search Returns Unexpected Results

Possible causes:

- Incorrect field mapping.
- Unexpected analyzer output.
- Wrong query type.
- Query operator behaviour.
- Incorrect filter conditions.
- Unexpected data.
- Relevance scoring.

### Solution

Use the Analyze API, inspect mappings, and examine the query response.

Do not randomly modify the query until it appears to work.

---

# 🎓 PART XVI — KNOWLEDGE ASSESSMENT

# 82. Conceptual Questions

Try answering these without looking at the explanations.

### Search Fundamentals

1. What is a search engine?
2. What is information retrieval?
3. What is the difference between indexing and retrieval?
4. What is a document in information retrieval?
5. What is the difference between structured and unstructured data?
6. What is full-text search?
7. What is exact-match search?
8. Why is Elasticsearch not a universal replacement for PostgreSQL?
9. What is search relevance?
10. What is search latency?

### Inverted Indexing

11. What is an inverted index?
12. Why is it called inverted?
13. What is a term dictionary?
14. What is a posting list?
15. What is term frequency?
16. What is document frequency?
17. Why can an inverted index make full-text search efficient?
18. Does an inverted index automatically understand synonyms?

### Architecture

19. What is Elasticsearch?
20. What is Apache Lucene?
21. What is a cluster?
22. What is a node?
23. What is a master-eligible node?
24. What is a data node?
25. What is an ingest node?
26. What is a coordinating node?
27. What is cluster state?
28. What is a shard?
29. What is a primary shard?
30. What is a replica shard?
31. What is shard routing?
32. What is shard allocation?
33. What is the difference between green, yellow, and red cluster health?
34. What is scatter-gather search?

### Environment

35. What is the JVM?
36. What is Java heap memory?
37. What is garbage collection?
38. What is a REST API?
39. What is HTTP?
40. Why does Elasticsearch use authentication and TLS?
41. What is Kibana Dev Tools?
42. What is the purpose of the cluster-health API?

### Data Modelling

43. What is a JSON document?
44. What is an index?
45. What is a mapping?
46. What is dynamic mapping?
47. What is explicit mapping?
48. What is a keyword field?
49. What is a text field?
50. What is a nested field?
51. Why do nested objects require special handling?
52. What is a multi-field?
53. What is an index alias?
54. What is reindexing?
55. What is the difference between index settings and mappings?

### Text Analysis

56. What is text analysis?
57. What is an analyzer?
58. What is a character filter?
59. What is a tokenizer?
60. What is a token filter?
61. What is a stop word?
62. What is stemming?
63. What is lemmatization?
64. What is normalisation?
65. What is the difference between index-time and search-time analysis?
66. What are synonyms?
67. Why should analyzers be tested?

### Query DSL

68. What is Query DSL?
69. What is a match query?
70. What is a term query?
71. What is a match phrase query?
72. What is a multi-match query?
73. What is a range query?
74. What is a terms query?
75. What is an exists query?
76. What is a prefix query?
77. What is a wildcard query?
78. What is a Boolean query?
79. What is the difference between must and filter?
80. What is the difference between query context and filter context?
81. What is pagination?
82. What is highlighting?
83. What is source filtering?
84. What is the Explain API?

### Relevance

85. What is a relevance score?
86. What is BM25?
87. What is inverse document frequency?
88. Why does document length matter?
89. What is term-frequency saturation?
90. What is boosting?
91. What is precision?
92. What is recall?
93. Why can high recall produce many irrelevant results?
94. Why is an evaluation dataset useful?

---

# 83. Practical Exercises

Complete these in order.

## Exercise 1 — Environment

- Install or start Elasticsearch.
- Connect securely.
- Inspect cluster health.
- Inspect node information.
- List available indices.

## Exercise 2 — Documents

- Create a products index.
- Insert ten products.
- Retrieve documents by ID.
- Update a product.
- Delete one product.

## Exercise 3 — Mapping

- Create explicit mappings.
- Use text and keyword fields.
- Use numeric fields.
- Use date fields.
- Create a multi-field.
- Investigate a mapping conflict.

## Exercise 4 — Analysis

- Test the standard analyzer.
- Test the whitespace analyzer.
- Compare lowercase filtering.
- Test stop-word removal.
- Create a custom analyzer.
- Investigate token positions.

## Exercise 5 — Query DSL

Write queries for:

- Product name.
- Exact brand.
- Price range.
- Available products.
- Multiple categories.
- Products with a description.
- Phrase matching.
- Multi-field search.
- Sorting.
- Highlighting.

## Exercise 6 — Relevance

- Create ten products.
- Prepare five search queries.
- Record the expected relevant documents.
- Execute the searches.
- Compare ranking.
- Experiment with field boosting.
- Explain the changes.

## Exercise 7 — Cluster Investigation

- Inspect cluster health.
- Inspect shard allocation.
- Change replica count.
- Observe cluster health.
- Explain why a single-node cluster may become yellow.
- Restore your original development configuration.

---

# 🚀 PART XVII — MINI CAPSTONE PROJECT

# 84. Build a Product Discovery Search Engine

Now let's combine everything into one practical application.

## Project Objective

Build a search backend that allows users to discover products using natural-language queries and structured filters.

## Required features

### 1. Product indexing

Store:

- Product ID.
- Name.
- Description.
- Brand.
- Category.
- Price.
- Rating.
- Availability.
- Creation date.

### 2. Search

Support:

- Full-text search.
- Exact matching.
- Phrase matching.
- Multi-field search.

### 3. Filtering

Support:

- Brand.
- Category.
- Price.
- Availability.
- Rating.

### 4. Sorting

Support:

- Price ascending.
- Price descending.
- Rating descending.
- Newest products.

### 5. Search interface

Display:

- Product name.
- Description.
- Price.
- Brand.
- Rating.
- Highlighted matching text.

### 6. Search quality

Evaluate:

- Precision.
- Recall.
- Ranking.
- Search relevance.

## Suggested technology stack

| Layer | Technology |
|---|---|
| Frontend | React + TypeScript |
| Backend | FastAPI |
| Search Engine | Elasticsearch |
| Client | Official Python Elasticsearch client |
| Testing | Pytest |
| Version Control | Git + GitHub |

## Suggested project structure

```text
product-discovery/
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   ├── routes/
│   │   ├── services/
│   │   └── schemas/
│   │
│   └── tests/
│
├── frontend/
│   └── src/
│
├── elasticsearch/
│   ├── mappings.json
│   ├── settings.json
│   ├── queries/
│   └── sample-data.json
│
├── evaluation/
│   ├── test-queries.json
│   ├── relevance-judgements.json
│   └── results.md
│
├── docs/
│   ├── architecture.md
│   ├── search-design.md
│   └── api-documentation.md
│
└── README.md
```

### Final deliverables

- Working Elasticsearch index.
- Explicit mapping definitions.
- Sample product dataset.
- Search API.
- Query test suite.
- Relevance evaluation.
- Frontend search interface.
- Architecture documentation.

---

# 🏆 85. MODULE 01 COMPLETION CHECKLIST

Do not tick a box merely because you read a paragraph.

Tick it when you can explain the concept independently.

## Search Fundamentals

- [ ] I understand what a search engine does.
- [ ] I understand indexing and retrieval.
- [ ] I understand information retrieval.
- [ ] I understand structured and unstructured data.
- [ ] I understand full-text and exact-match search.
- [ ] I understand inverted indexes.
- [ ] I understand terms and posting lists.
- [ ] I understand search latency.

## Architecture

- [ ] I understand Elasticsearch and Lucene.
- [ ] I understand clusters and nodes.
- [ ] I understand node roles.
- [ ] I understand cluster state.
- [ ] I understand shards.
- [ ] I understand primary and replica shards.
- [ ] I understand routing and allocation.
- [ ] I understand distributed search.
- [ ] I understand cluster health.

## Environment

- [ ] I can run Elasticsearch locally.
- [ ] I can connect using secure HTTP.
- [ ] I understand REST APIs.
- [ ] I can use Kibana Dev Tools.
- [ ] I can inspect nodes and cluster health.
- [ ] I understand JVM and heap fundamentals.

## Data Modelling

- [ ] I understand JSON documents.
- [ ] I can create indices.
- [ ] I can index and retrieve documents.
- [ ] I can update and delete documents.
- [ ] I understand mappings.
- [ ] I understand dynamic and explicit mappings.
- [ ] I understand field types.
- [ ] I understand object and nested fields.
- [ ] I understand multi-fields.
- [ ] I understand aliases and reindexing.

## Text Analysis

- [ ] I understand analyzers.
- [ ] I understand character filters.
- [ ] I understand tokenizers.
- [ ] I understand token filters.
- [ ] I understand stop words.
- [ ] I understand stemming.
- [ ] I understand normalisation.
- [ ] I understand synonyms.
- [ ] I can test analyzers.

## Query DSL

- [ ] I can write match queries.
- [ ] I can write match phrase queries.
- [ ] I can write term queries.
- [ ] I can write range queries.
- [ ] I can write Boolean queries.
- [ ] I understand query and filter contexts.
- [ ] I can implement sorting and pagination.
- [ ] I can use highlighting.
- [ ] I can inspect search results.

## Relevance

- [ ] I understand relevance scoring.
- [ ] I understand BM25 conceptually.
- [ ] I understand TF and IDF.
- [ ] I understand boosting.
- [ ] I understand precision and recall.
- [ ] I can evaluate basic search quality.

## Practical Work

- [ ] I completed the environment lab.
- [ ] I created a product index.
- [ ] I inserted sample documents.
- [ ] I created explicit mappings.
- [ ] I tested analyzers.
- [ ] I implemented different query types.
- [ ] I investigated an indexing or query error.
- [ ] I completed the Product Discovery mini-project.

---

# 🌻 86. FINAL UNDERSTANDING — WHAT HAVE WE ACTUALLY LEARNED?

Let's connect the entire module in one picture.

```text
                   USER DATA
                       |
                       ▼
                 JSON DOCUMENTS
                       |
                       ▼
                 INDEX DEFINITION
                       |
                       ▼
                    MAPPING
                       |
                       ▼
                 TEXT ANALYSIS
                       |
             ┌─────────┴─────────┐
             |                   |
             ▼                   ▼
        TOKENIZATION         FIELD TYPES
             |                   |
             ▼                   |
        TOKEN FILTERS             |
             |                   |
             ▼                   |
       SEARCHABLE TERMS           |
             |                   |
             ▼                   |
        INVERTED INDEX             |
             |                   |
             └─────────┬─────────┘
                       |
                       ▼
                 SEARCH QUERY
                       |
                       ▼
                 QUERY DSL
                       |
                       ▼
               QUERY EXECUTION
                       |
                       ▼
                MATCHING DOCS
                       |
                       ▼
                RELEVANCE SCORE
                       |
                       ▼
                RANKED RESULTS
                       |
                       ▼
                  USER RESPONSE
```

Now look at what happened.

We started with a simple question:

**How can a computer find a useful product among millions of products?**

We learned that:

1. Documents contain information.
2. Mappings define how fields are interpreted.
3. Analyzers transform text into searchable terms.
4. Inverted indexes connect terms to documents.
5. Queries describe what we want to retrieve.
6. Search execution identifies matching documents.
7. Relevance scoring helps rank those documents.
8. Distributed architecture allows the workload to be spread across shards and nodes.

That is the foundation of Elasticsearch.

---

# 🦚 A FINAL NOTE FROM YOUR LEARNING COMPANION

My friend, remember something.

You do not need to understand every internal algorithm perfectly on your first reading.

But you should never be satisfied with memorising a word without knowing what it means.

When you see:

```text
Inverted Index
```

you should picture:

```text
WORD → DOCUMENTS
```

When you see:

```text
Shard
```

you should picture a portion of an index.

When you see:

```text
Analyzer
```

you should picture:

```text
TEXT → TOKENS → SEARCHABLE TERMS
```

When you see:

```text
BM25
```

you should think about how search engines estimate the relevance of a document.

And when something breaks, don't panic.

We investigate.

We reproduce.

We understand.

We fix.

That is how engineers grow. 💙

**Module 01 teaches you how Elasticsearch represents, indexes, and retrieves information. Module 02 will build on this foundation to develop advanced search applications, analytics, ingestion systems, and AI retrieval.**

---

# 🏁 ELASTICSEARCH — MODULE 01 STATUS

| Milestone | Status |
|---|---|
| Search Engine Fundamentals | ✅ Explained |
| Elasticsearch Architecture | ✅ Explained |
| Installation & Environment | ✅ Explained |
| Documents & Data Modelling | ✅ Explained |
| Text Analysis & Inverted Indexing | ✅ Explained |
| Core Search & Query DSL | ✅ Explained |
| Search Relevance | ✅ Explained |
| Practical Laboratory | ✅ Included |
| Mini Capstone | ✅ Defined |
| Completion Assessment | ✅ Included |

**NEXT MILESTONE: MODULE 02 — ADVANCED SEARCH & INDUSTRY ENGINEERING.**

But first, make sure you can explain why an inverted index is useful without looking at this README. That's your first test. 😂💙
