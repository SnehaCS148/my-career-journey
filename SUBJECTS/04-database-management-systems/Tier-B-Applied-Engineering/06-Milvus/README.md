# 🐦 Milvus — Complete Technology Guide
## Vector Databases, Similarity Search & AI Retrieval Engineering

> 🪷 **Our mission:** Understand how Milvus stores, indexes, searches, and manages vector data—and learn how to use it to build real AI applications, semantic search systems, RAG pipelines, and intelligent memory systems.

---

# 🧭 00. Technology Overview

## What is Milvus?

**Milvus is an open-source, cloud-native vector database designed to store, index, and search high-dimensional vector data efficiently.**

Let's unpack every important word.

### Vector

A vector is an ordered collection of numerical values.

Example:

```python
vector = [
    0.21,
    0.84,
    -0.17,
    0.63,
    0.45
]
```

This vector contains five numerical dimensions.

In machine learning, vectors can represent information such as:

- Text.
- Images.
- Audio.
- Video frames.
- Products.
- Documents.
- User preferences.

### Database

A database is an organized system for storing and retrieving information.

Milvus stores vectors along with associated information, such as:

- Document IDs.
- Text.
- Categories.
- Timestamps.
- User IDs.
- Permissions.
- Other metadata.

### Similarity Search

Similarity search means finding items that are most similar to a given query according to a mathematical similarity or distance measure.

Example:

```text
Query:
"How does a computer protect its network?"

Possible results:

1. Network Security Fundamentals
2. Firewall Configuration Guide
3. Preventing Unauthorized Access
4. Computer Hardware Components
```

The first three may be semantically related to the question, even though they use different words.

### Cloud-native

Cloud-native means a system is designed to work with modern infrastructure patterns such as:

- Containers.
- Kubernetes.
- Distributed components.
- Horizontal scaling.
- Independently managed resources.
- Automated deployment.

Milvus supports lightweight local usage as well as standalone and distributed deployments.

### In simple language

Think of Milvus as a highly organized library.

A traditional library search may look for exact words in a book title.

Milvus can help find books whose meaning is similar to your question—even when the wording is different.

And no, it does not magically understand human language by itself. It works with numerical representations called embeddings. We'll understand those properly. 😄

---

# 🗺️ 01. Complete Learning Map

This is the complete Milvus technology syllabus.

| No. | Domain | What You Will Understand |
|---|---|---|
| 01 | Vector Database Fundamentals | Why vector databases exist |
| 02 | Mathematical Foundations | Vectors, dimensions, distance and similarity |
| 03 | Embeddings | How text, images and other information become vectors |
| 04 | Vector Database Architecture | How Milvus is structured |
| 05 | Milvus Components | Proxies, coordinators, nodes and storage |
| 06 | Data Modeling | Collections, entities, fields and schemas |
| 07 | Data Types | Dense, sparse, binary and scalar fields |
| 08 | Collection Management | Creating and managing collections |
| 09 | Data Operations | Insert, upsert, delete and query |
| 10 | Similarity Metrics | COSINE, L2, IP, HAMMING and JACCARD |
| 11 | Vector Indexing | FLAT, IVF, HNSW, DiskANN and other indexes |
| 12 | Approximate Nearest Neighbour Search | Fast vector retrieval |
| 13 | Search Optimization | Search parameters, recall and latency |
| 14 | Metadata Filtering | Combining vector search with structured conditions |
| 15 | Partitioning and Sharding | Organizing data for scale |
| 16 | Hybrid Search | Combining semantic and keyword retrieval |
| 17 | Full-Text Search | BM25 and sparse retrieval |
| 18 | Reranking | Improving the order of search results |
| 19 | Multi-Vector Search | Searching multiple vector representations |
| 20 | Consistency | Understanding data visibility |
| 21 | Transactions and Data Processing | How Milvus handles writes and updates |
| 22 | Storage Architecture | Segments, object storage and WAL |
| 23 | Compaction | Organizing and cleaning stored data |
| 24 | Memory Management | Loading, releasing and memory mapping |
| 25 | Distributed Architecture | Scaling Milvus across machines |
| 26 | Deployment | Lite, Standalone and Distributed |
| 27 | Security | Authentication, authorization and TLS |
| 28 | Performance Engineering | Capacity planning and benchmarking |
| 29 | Monitoring | Metrics, logs and health |
| 30 | Reliability | Backups, recovery and failure handling |
| 31 | Python Integration | Building applications using PyMilvus |
| 32 | RAG Integration | Retrieval-Augmented Generation |
| 33 | AI Agent Memory | Long-term semantic memory |
| 34 | Multimodal Search | Text, image, audio and other modalities |
| 35 | Production Engineering | Deploying and operating real systems |
| 36 | Industry System Design | Designing complete vector-search platforms |
| 37 | Capstone Project | Building an intelligent knowledge retrieval system |

We will build these concepts progressively. But first, let's understand why this technology exists.

---

# 02. Why Do We Need Vector Databases?

## 2.1 The traditional database problem

Suppose we have this table:

| ID | Document |
|---|---|
| 1 | How to secure a computer |
| 2 | Introduction to network protection |
| 3 | Database indexing fundamentals |
| 4 | Preventing unauthorized system access |

A traditional SQL database can efficiently store and retrieve these records.

For example:

```sql
SELECT *
FROM documents
WHERE document LIKE '%security%';
```

This searches for the specified text pattern.

But what happens when the user searches:

```text
How can I stop hackers from accessing my laptop?
```

The first and second documents may be relevant even though they don't contain the exact word `hackers`.

A keyword search does not automatically understand that:

```text
secure a computer
```

and:

```text
prevent hackers from accessing a laptop
```

are related ideas.

This is a limitation of relying exclusively on literal keyword matching.

## 2.2 What is semantic similarity?

Semantic means related to meaning.

Semantic similarity measures how closely two pieces of information relate in meaning.

Example:

```text
Sentence A:
I love programming.

Sentence B:
Writing software is my favourite activity.
```

The wording is different.

But the underlying meaning is similar.

A semantic retrieval system attempts to recognize this relationship through numerical representations.

## 2.3 Traditional database vs vector database

| Feature | Traditional Relational DB | Vector Database |
|---|---|---|
| Primary purpose | Structured data management | Vector similarity retrieval |
| Data organization | Tables and rows | Collections and entities |
| Main search | SQL conditions | Vector similarity |
| Search example | `WHERE price > 100` | Find semantically similar vectors |
| Data representation | Structured values | Vectors plus metadata |
| Typical use | Transactions and business records | Semantic search and AI retrieval |
| Examples | PostgreSQL, MySQL | Milvus, Qdrant, Weaviate |

Important: These technologies are not enemies.

A real application may use PostgreSQL for user accounts and transactions, while Milvus handles semantic retrieval.

Different jobs, different tools. 😎

---

# 03. Mathematical Foundations

Before using Milvus, we need to understand what it actually searches.

Don't worry. We are not opening a university mathematics torture chamber. 😂

## 3.1 What is a vector?

A vector is an ordered list of numbers.

Example:

```python
A = [2, 4]
```

This is a two-dimensional vector.

It contains:

- First dimension: 2
- Second dimension: 4

We can imagine it as a point in a two-dimensional coordinate system.

```text
       Y
       |
     5 |
     4 |        A(2,4)
     3 |
     2 |
     1 |
     0 +---------------- X
       0  1  2  3  4  5
```

A vector with three dimensions has three numerical coordinates:

```python
B = [2, 4, 3]
```

In machine learning, embeddings may have hundreds or thousands of dimensions.

For example:

```python
embedding = [
    0.12,
    -0.45,
    0.78,
    0.22,
    ...
]
```

The exact values are generated by an embedding model.

## 3.2 What is dimensionality?

Dimensionality is the number of numerical components in a vector.

Examples:

```text
[0.2, 0.5]                  → 2 dimensions

[0.2, 0.5, 0.8]            → 3 dimensions

[0.2, 0.5, ..., 0.9]       → 768 dimensions
```

Why does dimensionality matter?

Because it affects:

- Memory consumption.
- Storage requirements.
- Index-building cost.
- Search performance.
- Model compatibility.

A vector with 768 dimensions cannot be directly compared with a vector from an incompatible 1,024-dimensional representation.

Their dimensions and embedding spaces must be compatible.

## 3.3 What is a vector space?

A vector space is a mathematical structure in which vectors can be combined using operations such as addition and scalar multiplication.

For our purposes, imagine it as the mathematical environment where embedding vectors exist.

An embedding model maps information into this space.

Information with related meanings may be represented by vectors that are close under an appropriate similarity measure.

Important: Semantic similarity is not guaranteed by mathematics alone. It depends on how the embedding model was trained and what it learned.

---

# 04. What Are Embeddings?

## 4.1 Definition

An embedding is a numerical representation of information produced by a machine-learning model.

The model converts information into a vector.

Example:

```text
Original Text:
"Python is a programming language."
             |
             ▼
      Embedding Model
             |
             ▼
[0.12, 0.78, -0.31, 0.44, ...]
```

This numerical output is an embedding.

## 4.2 Why convert information into numbers?

Computers perform mathematical operations on numerical values.

By representing text, images, and other data as vectors, machine-learning systems can compare their representations mathematically.

This allows similarity-based retrieval.

## 4.3 How are text embeddings generated?

Consider:

```text
Text:
"Artificial intelligence helps computers perform intelligent tasks."
```

An embedding pipeline may perform:

1. Text normalization.
2. Tokenization.
3. Token embedding lookup.
4. Contextual processing.
5. Pooling or another representation step.
6. Output vector generation.

Let's understand these terms.

### Tokenization

Tokenization breaks text into smaller units called tokens.

For example:

```text
"Learning Milvus is interesting"
```

Might be split into:

```text
["Learning", "Milvus", "is", "interesting"]
```

Actual tokenization depends on the model's tokenizer.

A token may be a complete word, part of a word, punctuation, or another text unit.

### Token embeddings

A token embedding is a numerical representation associated with a token.

A language model processes these representations to capture contextual relationships.

### Contextual processing

A word can have different meanings depending on the sentence.

Example:

```text
Bank of a river
```

and:

```text
Bank account
```

The surrounding context helps the model represent the intended meaning.

### Pooling

Pooling combines token-level representations into a representation suitable for the complete text.

Different embedding models use different approaches.

The resulting vector represents the input according to the model's learned behavior.

## 4.4 Dense embeddings

A dense vector contains numerical values across most or all of its dimensions.

Example:

```python
dense_vector = [
    0.21,
    0.87,
    -0.11,
    0.45,
    0.32
]
```

Dense embeddings are commonly used for semantic retrieval.

## 4.5 Sparse embeddings

A sparse vector has relatively few non-zero values compared with its possible dimensions.

Example:

```text
Dimension:  0  1  2  3  4  5  6  7

Value:      0  0  3  0  0  2  0  5
```

Sparse vectors are useful for representing lexical or term-based relationships.

They are especially useful in full-text retrieval.

## 4.6 Dense vs sparse embeddings

| Feature | Dense | Sparse |
|---|---|---|
| Representation | Many populated dimensions | Few populated dimensions |
| Common purpose | Semantic similarity | Lexical relevance |
| Typical retrieval | Meaning-based | Term-based |
| Example | Related paraphrases | Exact terminology |
| Typical model | Dense embedding model | Sparse encoder or BM25 pipeline |

## 4.7 Embedding models are not Milvus

This distinction is essential.

Milvus stores and searches vectors.

An embedding model generates those vectors.

```text
             TEXT
              |
              ▼
       EMBEDDING MODEL
              |
              ▼
           VECTOR
              |
              ▼
            MILVUS
              |
              ▼
        SIMILARITY SEARCH
```

Milvus does not automatically know what your sentence means.

It relies on the vector representation supplied to it, or on explicitly configured functions such as supported full-text processing.

## 4.8 Embedding model consistency

Suppose your document vectors were generated using Model A.

You later generate query vectors using Model B.

Even if both produce 768 dimensions, their vector spaces may not be compatible.

Same dimensions do not guarantee equivalent semantics.

Therefore:

- Use compatible embedding models.
- Preserve model names and versions.
- Record dimensions.
- Re-embed data when changing models where necessary.
- Evaluate retrieval quality after model changes.

---

# 05. What Exactly Does Milvus Store?

Milvus does not need to store only vectors.

It stores entities containing vector fields and associated scalar or structured fields.

Consider:

```text
Document:
"Introduction to Computer Networks"
```

We might store:

```python
{
    "id": 101,
    "title": "Introduction to Computer Networks",
    "category": "CSE",
    "page": 25,
    "embedding": [0.21, 0.84, -0.17, ...]
}
```

The entity contains:

- Primary identifier.
- Text metadata.
- Category.
- Page number.
- Vector representation.

This combination is important.

A vector search can identify semantically related documents, while metadata filtering can restrict results to a particular category or user.

---

# 06. Milvus Architecture

Now let's open the engine room. 🛠️

## 6.1 High-level architecture

Milvus uses a cloud-native, distributed architecture.

Its major responsibilities include:

- Accepting requests.
- Managing metadata.
- Processing data ingestion.
- Building indexes.
- Executing vector searches.
- Storing durable data.

The architecture separates control-plane responsibilities, data processing, and storage.

A simplified conceptual view:

```text
                    APPLICATIONS
                         |
                         ▼
                   CLIENT / SDK
                         |
                         ▼
                       PROXY
                         |
             ┌───────────┴───────────┐
             ▼                       ▼
       CONTROL PLANE             DATA PLANE
             |                       |
      Coordinators             Streaming Nodes
             |                       |
             |                   Query Nodes
             |                       |
             |                    Data Nodes
             |                       |
             └───────────┬───────────┘
                         |
                         ▼
                  STORAGE LAYER
                         |
              ┌──────────┼──────────┐
              ▼          ▼          ▼
           Object     Metadata     WAL /
           Storage     Store       Message Log
```

This is a conceptual map. Exact component names and responsibilities vary across Milvus releases and deployment modes.

## 6.2 What is a control plane?

A control plane manages the system's coordination and desired state.

It answers questions such as:

- Which collection exists?
- Which node should handle a task?
- Where should a segment be loaded?
- How should resources be assigned?
- Which component owns a particular responsibility?

Think of it as the management team.

It coordinates the system rather than performing every data operation itself.

## 6.3 What is a data plane?

A data plane performs the actual data operations.

Examples:

- Processing incoming records.
- Searching vectors.
- Reading stored segments.
- Filtering metadata.
- Returning search results.

Think of it as the workers performing the actual tasks.

## 6.4 Proxy

A proxy is an entry point through which client requests enter the Milvus server.

It handles responsibilities such as:

- Receiving requests.
- Validating request information.
- Routing requests.
- Managing client-facing communication.
- Coordinating access to the appropriate internal components.

The proxy is not the vector index itself.

It helps direct work to the components responsible for executing it.

## 6.5 Coordinator

A coordinator manages specific control-plane responsibilities.

Milvus uses specialized coordination components for different tasks.

Conceptually, coordination includes:

- Resource assignment.
- Query coordination.
- Data management.
- Streaming coordination.

A coordinator decides or coordinates what needs to happen.

The actual data-processing work is performed by the appropriate worker components.

## 6.6 Streaming Node

A Streaming Node participates in ingestion and streaming data processing.

It handles incoming write messages and maintains the relevant streaming state.

A simplified write flow:

```text
Client Insert
     |
     ▼
   Proxy
     |
     ▼
Streaming Node
     |
     ▼
 Write-Ahead Log
     |
     ▼
 Growing Segment
```

A growing segment contains recently ingested data that is still being actively written.

It can participate in search before it becomes a sealed, persisted segment.

## 6.7 Query Node

A Query Node executes search and query operations against loaded data.

It works with:

- Vector indexes.
- Scalar indexes.
- Segment data.
- Search requests.
- Filtering conditions.

Example:

```text
Query Vector
     |
     ▼
Query Node
     |
     ▼
Loaded Segments
     |
     ▼
Nearest Neighbour Search
     |
     ▼
Top-K Results
```

## 6.8 Data Node

A Data Node handles background data-management work.

Examples:

- Building indexes.
- Processing data segments.
- Compaction.
- Managing data-related operations.

Index construction can be computationally expensive, so separating it from query execution helps the system manage resources independently.

## 6.9 Object storage

Object storage holds durable data objects.

Examples include:

- Amazon S3.
- MinIO.
- Compatible object-storage systems.

Milvus uses object storage for persistent data such as segment files and index artifacts.

This is different from keeping every vector permanently inside the RAM of a query node.

## 6.10 Metadata store

A metadata store keeps information needed to describe and coordinate the database.

Examples:

- Collection definitions.
- Schema information.
- Resource state.
- Segment metadata.
- System configuration information.

etcd is used as a metadata coordination component in relevant Milvus deployments.

Do not confuse metadata with the actual vector contents.

## 6.11 WAL — Write-Ahead Log

WAL stands for Write-Ahead Log.

A WAL records changes in an ordered, durable form before they are fully reflected in the system's longer-term storage representation.

Why?

Because the system needs a recoverable record of incoming operations.

Conceptually:

```text
Incoming Write
      |
      ▼
      WAL
      |
      ▼
Streaming Processing
      |
      ▼
Growing Segment
      |
      ▼
Sealed Segment
      |
      ▼
Object Storage
```

Milvus 3.x architecture introduces Woodpecker as a zero-disk WAL layer in its newer shared-storage architecture.

The exact message-queue configuration depends on the deployed version and installation mode.

## 6.12 Storage-compute separation

Storage-compute separation means durable data storage and query-processing resources are managed independently.

For example:

```text
             OBJECT STORAGE
                    |
        ┌───────────┼───────────┐
        ▼           ▼           ▼
     Query A     Query B     Query C
        |           |           |
        └───────────┼───────────┘
                    |
              Search Results
```

You can add query-processing capacity without necessarily moving all durable data to a new storage system.

This is one of the reasons distributed Milvus can scale independently across different workload components.

---

# 07. Milvus Deployment Models

Milvus provides different deployment modes for different workloads.

## 7.1 Milvus Lite

Milvus Lite is a lightweight local implementation intended for development, learning, prototyping, and suitable small-scale applications.

It can run within a Python application.

Install:

```bash
pip install -U "pymilvus[milvus-lite]"
```

Connect:

```python
from pymilvus import MilvusClient

client = MilvusClient("milvus_demo.db")
```

In Milvus Lite 3.x, the path is created as a directory even if its name ends in `.db`.

### Advantages

- Easy installation.
- No separate server required.
- Useful for experiments.
- Good for local development.

### Limitations

- Not equivalent to the full distributed deployment.
- Some server capabilities are unavailable.
- Resource capacity is tied to the local environment.
- Not intended to replace a large distributed production deployment.

## 7.2 Milvus Standalone

Standalone runs Milvus as a server on a single machine.

Its components are packaged for a simpler deployment experience.

Conceptually:

```text
           One Server
               |
        ┌──────┼──────┐
        ▼      ▼      ▼
      Milvus  Metadata Object
      Server   Store  Storage
```

It provides server-style access without requiring a complete Kubernetes cluster.

Use it when:

- You need a shared service.
- A single machine meets capacity requirements.
- You want a server deployment with simpler operations.

## 7.3 Milvus Distributed

Distributed Milvus runs across multiple machines or Kubernetes-managed resources.

Different components can scale independently.

```text
             CLIENTS
                |
                ▼
              PROXY
                |
      ┌─────────┼─────────┐
      ▼         ▼         ▼
   Query     Streaming   Data
   Nodes       Nodes     Nodes
      |         |         |
      └─────────┼─────────┘
                |
                ▼
          Shared Storage
```

Advantages:

- Horizontal scalability.
- Independent resource allocation.
- Component-level redundancy.
- Support for large workloads.

Limitations:

- More infrastructure.
- More operational complexity.
- More resource-planning requirements.
- Requires monitoring and careful deployment management.

## 7.4 Deployment comparison

| Characteristic | Lite | Standalone | Distributed |
|---|---|---|---|
| Main purpose | Local development | Single-machine service | Large-scale deployment |
| Server required | No separate server | Yes | Yes |
| Kubernetes | No | Not required | Commonly used |
| Multiple components | Lightweight local execution | Packed deployment | Distributed components |
| Scaling | Local resources | Vertical | Horizontal |
| Operational complexity | Low | Moderate | High |
| Typical use | Prototype | Shared smaller service | Large production system |

### Engineering decision

Do not start with distributed Milvus simply because your project involves AI.

Start with the smallest deployment that satisfies your measured requirements.

---

# 08. Data Modeling

## 8.1 What is a collection?

A collection is Milvus's main data-management structure.

You can think of it as a table in a relational database.

Example:

```text
Collection: documents

id | title | category | embedding
```

A collection contains entities.

## 8.2 What is an entity?

An entity is one stored record in a collection.

Example:

```python
{
    "id": 101,
    "title": "Introduction to Python",
    "category": "Programming",
    "embedding": [0.2, 0.4, 0.7]
}
```

This is one entity.

## 8.3 What is a field?

A field is an individual attribute in a collection.

Examples:

- `id`
- `title`
- `category`
- `embedding`
- `created_at`

Every field has a data type.

## 8.4 What is a schema?

A schema defines the structure and rules of a collection.

For example:

```text
Collection: documents

Fields:

id          → INT64
title       → VARCHAR
category    → VARCHAR
embedding   → FLOAT_VECTOR
```

The schema tells Milvus what kind of data each field can contain.

A good schema is important because it affects:

- Data correctness.
- Search capabilities.
- Index design.
- Storage organization.
- Filtering.

## 8.5 Primary key

A primary key uniquely identifies an entity.

Example:

```text
id = 101
```

Another entity must not use the same identifier as an independent primary-key record.

Milvus collections require a primary field.

Supported primary-key types include:

- INT64.
- VARCHAR.

## 8.6 AutoID

AutoID allows Milvus to generate primary-key values automatically.

Without AutoID:

```python
{
    "id": 101,
    "title": "Learning Python"
}
```

With AutoID enabled, the client does not need to supply the primary key.

The system generates it.

Choose carefully: applications that need stable external identifiers may prefer explicit IDs.

## 8.7 Scalar fields

Scalar fields contain individual values rather than vector representations.

Examples:

```text
age = 20
price = 999
category = "Electronics"
active = True
```

Common scalar types include:

- Boolean.
- Integer.
- Floating-point.
- String.
- Timestamp-related types.
- JSON.
- Array.

Scalar fields are useful for filtering and metadata retrieval.

## 8.8 Vector fields

Vector fields store numerical vector representations.

Examples:

- FLOAT_VECTOR.
- FLOAT16_VECTOR.
- BFLOAT16_VECTOR.
- INT8_VECTOR.
- SPARSE_FLOAT_VECTOR.
- BINARY_VECTOR.

Different vector types have different storage and search characteristics.

## 8.9 JSON fields

JSON is a structured data format representing objects, arrays, strings, numbers, booleans, and null values.

Example:

```json
{
  "author": "Aman",
  "language": "English",
  "tags": [
    "python",
    "database",
    "AI"
  ]
}
```

Milvus supports JSON fields for flexible structured metadata.

## 8.10 Dynamic fields

Sometimes incoming entities contain additional fields that are not explicitly defined in the schema.

Milvus supports a dynamic-field mechanism.

The reserved dynamic field is named `$meta`.

Example:

```python
{
    "id": 101,
    "title": "Learning Milvus",
    "category": "Database",
    "difficulty": "Intermediate"
}
```

If `difficulty` is not a declared field and dynamic fields are enabled, it can be stored in the dynamic JSON field.

### Should we enable dynamic fields everywhere?

No.

Dynamic fields are useful when data structures evolve frequently.

But explicit schemas provide stronger control and clearer expectations.

---

# 09. Data Types and Vector Representations

Let's distinguish the major vector types.

| Type | Explanation | Typical Purpose |
|---|---|---|
| FLOAT_VECTOR | Standard floating-point vector | Dense embeddings |
| FLOAT16_VECTOR | Half-precision floating-point vector | Reduced storage |
| BFLOAT16_VECTOR | Brain floating-point representation | ML-oriented numerical storage |
| INT8_VECTOR | 8-bit integer vector | Compact numerical representation |
| SPARSE_FLOAT_VECTOR | Sparse numerical representation | Sparse retrieval |
| BINARY_VECTOR | Bit-based vector | Binary similarity search |

## 9.1 Float32

A float32 is a 32-bit floating-point number.

It can represent decimal-like numerical values over a wide range.

A float32 vector with 768 dimensions requires:

```text
768 × 4 bytes = 3072 bytes
```

This is approximately 3 KB for raw vector values.

For one million vectors:

```text
3 KB × 1,000,000
≈ 3 GB
```

This excludes indexes, metadata, replicas, storage overhead, and other system memory.

## 9.2 Float16

Float16 uses 16 bits per value.

It requires less memory than float32.

But it has less numerical precision and a smaller representable range.

## 9.3 BFLOAT16

BFLOAT16 uses 16 bits and preserves a wider exponent range than conventional float16, with reduced precision.

It is useful in many machine-learning workloads.

## 9.4 Binary vectors

Binary vectors represent information using bits.

Example:

```text
101101001010
```

They are useful for suitable binary similarity representations.

Their comparison commonly uses Hamming distance or Jaccard similarity.

---

# 10. Creating a Milvus Collection

Now let's create our first actual collection.

We will use the current `MilvusClient` Python API.

Install:

```bash
pip install -U pymilvus
```

For local Lite usage:

```bash
pip install -U "pymilvus[milvus-lite]"
```

## 10.1 Connect to Milvus Lite

```python
from pymilvus import MilvusClient

client = MilvusClient("milvus_demo.db")
```

This creates or opens the local Milvus Lite database.

## 10.2 Create a collection

```python
client.create_collection(
    collection_name="documents",
    dimension=768
)
```

The simplified collection-creation interface creates a collection with a default primary field and vector field.

The vector dimension must match the embeddings you intend to store.

## 10.3 Check collection existence

```python
exists = client.has_collection(
    collection_name="documents"
)

print(exists)
```

## 10.4 List collections

```python
collections = client.list_collections()

print(collections)
```

## 10.5 Drop a collection

```python
client.drop_collection(
    collection_name="documents"
)
```

Warning: dropping a collection deletes its data.

Never run destructive commands against important data without confirming the target environment and backup status.

---

# 11. Insert, Upsert, Delete and Query

These are the basic data-management operations.

## 11.1 Insert

Insert creates new entities.

```python
data = [
    {
        "id": 1,
        "vector": [0.1, 0.2, 0.3]
    },
    {
        "id": 2,
        "vector": [0.4, 0.5, 0.6]
    }
]

client.insert(
    collection_name="documents",
    data=data
)
```

The example assumes a collection with a three-dimensional vector field.

## 11.2 Upsert

Upsert means insert or update.

Conceptually:

```text
If identifier exists:
    Update the entity.

Otherwise:
    Insert the entity.
```

Example:

```python
client.upsert(
    collection_name="documents",
    data=[
        {
            "id": 1,
            "vector": [0.2, 0.3, 0.4]
        }
    ]
)
```

Upsert is useful when synchronizing external records.

## 11.3 Delete

Delete removes entities matching specified conditions.

Example:

```python
client.delete(
    collection_name="documents",
    ids=[1, 2]
)
```

Deletion by filter is also supported.

## 11.4 Query

A query retrieves entities using primary-key or scalar filtering conditions.

Example:

```python
result = client.query(
    collection_name="documents",
    filter="id == 1",
    output_fields=["id"]
)
```

## 11.5 Query versus Search

This distinction matters.

**Query:** Retrieve records based on identifiers or filtering conditions.

**Search:** Retrieve records based on vector similarity.

Example:

```text
Query:
Find document where id = 101.

Search:
Find documents whose embeddings are closest
to this query embedding.
```

---

# 12. Similarity Metrics

How does Milvus decide whether two vectors are similar?

It uses mathematical metrics.

The correct metric depends on the vector type and the embedding model.

## 12.1 Euclidean Distance — L2

Euclidean distance measures the straight-line distance between two points.

For two-dimensional vectors:

```text
A = (1, 2)
B = (4, 6)
```

Formula:

```text
d(A, B) = √((4 - 1)² + (6 - 2)²)

         = √(9 + 16)

         = √25

         = 5
```

Smaller distance means closer vectors.

## 12.2 Inner Product — IP

Inner product measures the sum of the products of corresponding vector components.

Formula:

```text
A · B = a1b1 + a2b2 + ... + anbn
```

Example:

```text
A = [1, 2]
B = [3, 4]

IP = (1 × 3) + (2 × 4)

   = 3 + 8

   = 11
```

For the supported similarity-search interpretation, higher inner-product scores generally indicate stronger similarity.

The vector normalization strategy matters.

## 12.3 Cosine Similarity

Cosine similarity measures the angle between two vectors.

Formula:

```text
                  A · B
Cosine(A, B) = -------------
                ||A|| ||B||
```

Where:

- `A · B` is the inner product.
- `||A||` is the magnitude of A.
- `||B||` is the magnitude of B.

Interpretation:

```text
 1   → Same direction
 0   → Orthogonal directions
-1   → Opposite directions
```

For many normalized text embeddings, cosine similarity is a common choice.

## 12.4 Hamming Distance

Hamming distance counts how many corresponding bit positions differ.

Example:

```text
A = 101101

B = 100001

Different positions: 2

Hamming Distance = 2
```

Smaller distance means greater similarity.

## 12.5 Jaccard Similarity

Jaccard similarity measures overlap between sets.

Formula:

```text
J(A, B) = |A ∩ B| / |A ∪ B|
```

Example:

```text
A = {Python, SQL, C++}

B = {Python, SQL, Java}

Intersection = {Python, SQL}

Union = {Python, SQL, C++, Java}

Jaccard = 2 / 4 = 0.5
```

## 12.6 Metric comparison

| Metric | What It Measures | Better Result |
|---|---|---|
| COSINE | Directional similarity | Higher |
| IP | Inner product | Higher |
| L2 | Euclidean distance | Lower |
| HAMMING | Different bits | Lower |
| JACCARD | Set overlap distance/similarity depending on configured operation | Metric-specific interpretation |
| BM25 | Lexical relevance score | Higher relevance score |

Important: Metric support depends on the vector field type. Do not choose a metric without checking compatibility.

---

# 13. Vector Indexing

## 13.1 What is an index?

An index is an additional data structure that helps retrieve records more efficiently.

Imagine a book containing 1,000 pages.

Without an index, finding a topic may require checking many pages.

With an index, you can jump toward the relevant location.

A vector index performs a similar role for similarity search.

## 13.2 Why do vector indexes matter?

Suppose a collection contains:

```text
10 million vectors
```

A naive search might compare the query against every vector.

That is expensive.

Vector indexes reduce the amount of search work.

But they introduce trade-offs:

- Index-building time.
- Additional storage.
- Memory consumption.
- Search accuracy.
- Search latency.

## 13.3 FLAT index

FLAT performs exhaustive comparison against the indexed vectors.

It is useful when:

- Dataset size is small.
- Exact search matters.
- You need a baseline for evaluating other indexes.

Its search cost generally grows with the number of vectors.

## 13.4 IVF — Inverted File Index

IVF divides vectors into groups called clusters.

Each cluster has a representative center called a centroid.

Example:

```text
                ALL VECTORS
                     |
            ┌────────┼────────┐
            ▼        ▼        ▼
         Cluster A Cluster B Cluster C
            |        |        |
           1000     1000     1000
          vectors  vectors  vectors
```

At search time, the query is compared with cluster centers.

Only selected clusters are searched.

This reduces the amount of work.

### nlist

`nlist` controls the number of clusters created during IVF index construction.

### nprobe

`nprobe` controls how many clusters are examined during search.

Increasing `nprobe` generally improves recall but increases search work.

## 13.5 HNSW

HNSW stands for Hierarchical Navigable Small World.

It is a graph-based approximate nearest-neighbour index.

Let's understand that.

A graph consists of:

- Nodes.
- Edges.

A node represents a vector.

An edge connects one vector to another.

Conceptually:

```text
        A
       / \
      B   C
     / \   \
    D   E   F
       /
      G
```

HNSW creates multiple graph layers.

Upper layers are relatively sparse.

Lower layers contain more detailed connections.

Search starts in an upper layer and navigates toward increasingly close candidates.

### Important parameters

**M:** Controls graph connectivity.

**efConstruction:** Controls the candidate-search effort during index construction.

**ef:** Controls search effort at query time.

Increasing search effort can improve recall but generally increases latency.

## 13.6 DiskANN

DiskANN is designed for large-scale vector search where storing the entire search structure in RAM may be impractical.

It uses disk-oriented graph search techniques.

It can be useful when:

- Dataset size exceeds comfortable RAM capacity.
- Fast SSD storage is available.
- Memory efficiency is important.

Disk-based search involves storage-latency trade-offs.

## 13.7 Product Quantization

Product Quantization (PQ) compresses vectors by dividing them into smaller subspaces and representing those subspaces using learned codebooks.

Instead of storing every original numerical value directly in the compressed representation, the system stores compact codes.

This reduces memory usage.

But compression can introduce approximation error.

## 13.8 Scalar Quantization

Scalar Quantization maps higher-precision numerical values into a lower-precision representation.

Example:

```text
Original:
0.123456

Compressed representation:
Approximate lower-precision value
```

This saves storage at the cost of some numerical precision.

## 13.9 AutoIndex

AutoIndex lets Milvus choose an appropriate index configuration according to its supported automatic-indexing behavior.

It simplifies initial configuration.

However, experienced engineers should still benchmark actual workload performance rather than assuming automatic selection is always optimal.

## 13.10 Index comparison

| Index | Main Idea | Typical Use |
|---|---|---|
| FLAT | Exhaustive comparison | Small datasets and exact baseline |
| IVF_FLAT | Cluster-based search | Larger datasets with controllable recall |
| IVF_PQ | Cluster search plus compression | Memory-constrained workloads |
| HNSW | Multi-layer graph | Fast in-memory ANN search |
| DISKANN | Disk-oriented graph search | Large-than-memory workloads |
| AUTOINDEX | Automatic index selection | Simplified configuration |
| SPARSE_INVERTED_INDEX | Sparse-vector retrieval | Sparse search |

The best index depends on:

- Dataset size.
- Vector dimensions.
- Memory.
- Storage.
- Search latency.
- Recall target.
- Ingestion rate.

---

# 14. Approximate Nearest Neighbour Search

## 14.1 What is nearest-neighbour search?

Nearest-neighbour search finds the vectors closest to a query vector.

Example:

```text
Query Vector:
Q

Stored Vectors:
A
B
C
D
E
```

Milvus calculates similarity or distance and returns the closest results.

## 14.2 What is ANN?

ANN stands for Approximate Nearest Neighbour.

Instead of guaranteeing that every query examines every vector and returns the mathematically exact nearest neighbours, ANN algorithms use indexes and search strategies to find very close candidates efficiently.

Why accept approximation?

Because searching billions of vectors exhaustively may be too expensive for interactive applications.

## 14.3 What is recall?

Recall measures how many of the true relevant nearest neighbours were found.

A simplified formula:

```text
Recall@K =
Correct retrieved neighbours
----------------------------
True nearest neighbours in top K
```

Example:

The exact top 10 results contain ten records.

Your ANN search finds eight of those records.

```text
Recall@10 = 8 / 10 = 0.8
```

Recall is 80%.

## 14.4 Latency

Latency is the time taken to complete an operation.

Example:

```text
Search request:
45 milliseconds
```

Lower latency generally means a faster response.

## 14.5 Throughput

Throughput measures how many operations a system completes in a period of time.

Example:

```text
5,000 searches per second
```

## 14.6 Recall versus latency

This is a central engineering trade-off.

```text
Higher Search Effort
       |
       ▼
More Candidates Examined
       |
       ▼
Potentially Better Recall
       |
       ▼
More Computation
       |
       ▼
Potentially Higher Latency
```

The goal is not simply the fastest possible query.

It is the best acceptable balance for the application.

---

# 15. Metadata Filtering

Vector similarity alone is not always enough.

Suppose we have documents from multiple departments.

A user from the CSE department searches for programming material.

We want results that are:

1. Semantically similar.
2. Restricted to the CSE department.
3. Accessible to that user.

This is where metadata filtering becomes important.

Example filter:

```python
filter = 'department == "CSE"'
```

A search request can include the filter:

```python
results = client.search(
    collection_name="documents",
    data=[query_vector],
    filter='department == "CSE"',
    limit=5,
    output_fields=["title", "department"]
)
```

## 15.1 What is pre-filtering?

Pre-filtering applies the metadata condition as part of candidate selection before or during vector retrieval, depending on the execution plan.

## 15.2 What is post-filtering?

Post-filtering applies conditions to already retrieved candidates.

This can result in fewer final records if many candidates fail the filter.

The precise execution behavior depends on the system and search configuration.

## 15.3 Why filters matter

Useful metadata fields include:

- Tenant ID.
- User ID.
- Department.
- Document type.
- Creation date.
- Language.
- Visibility.
- Product category.

## 15.4 Security warning

A metadata filter is not automatically a complete authorization system.

If a user must only access their own records, the application must enforce access-control rules reliably.

Do not let users supply unrestricted filter expressions that can bypass tenant boundaries.

---

# 16. Collections, Partitions and Sharding

These three concepts are related but not identical.

## 16.1 Collection

A collection is the logical container for entities.

Example:

```text
documents
```

## 16.2 Partition

A partition is a logical subdivision within a collection.

Example:

```text
Collection: documents

Partitions:
├── programming
├── databases
└── networking
```

Partitions can help organize data and restrict the search scope.

However, creating too many partitions can increase management complexity.

## 16.3 Partition key

A partition key is a field used by Milvus to route data into partitions based on its value.

Example:

```text
tenant_id
```

A partition-key design can help organize multi-tenant workloads.

A scalar index on the partition-key field can improve filtering performance.

## 16.4 Sharding

Sharding divides a collection's write stream across multiple logical shards.

A shard is a logical distribution unit used for write routing and processing.

A shard is not the same thing as a partition.

- Partitioning organizes logical data.
- Sharding distributes write workload.

## 16.5 Replication

Replication means maintaining additional copies of data or loaded data for availability or query capacity.

In Milvus, query replicas can provide additional search-serving capacity.

Do not confuse query replicas with independent backups.

A replica does not replace a historical recovery backup.

---

# 17. Hybrid Search

Now we reach one of Milvus's most important AI retrieval capabilities. 🧠

## 17.1 What is hybrid search?

Hybrid search combines different retrieval methods to improve result relevance.

A common combination is:

- Dense vector search.
- Sparse vector search.

Dense retrieval focuses on semantic relationships.

Sparse retrieval focuses more strongly on lexical terms.

## 17.2 Why combine them?

Imagine the user searches:

```text
What is the error code E_CONN_RESET?
```

Dense semantic retrieval may find documents discussing network interruptions.

Sparse retrieval can strongly match the exact error code.

Both are useful.

## 17.3 Hybrid architecture

```text
              USER QUERY
                   |
          ┌────────┴────────┐
          ▼                 ▼
    Dense Embedding     Sparse Retrieval
          |                 |
          ▼                 ▼
    Dense Search       Sparse Search
          |                 |
          └────────┬────────┘
                   |
                   ▼
               RERANKING
                   |
                   ▼
             FINAL RESULTS
```

## 17.4 What is reranking?

Reranking means taking candidate results from one or more retrieval methods and calculating a better final order.

Milvus supports strategies such as:

- WeightedRanker.
- RRFRanker.

## 17.5 WeightedRanker

WeightedRanker combines retrieval scores using configured weights.

Example concept:

```text
Final Score =
0.7 × Dense Score
+
0.3 × Sparse Score
```

This is a conceptual illustration.

Actual scoring behavior depends on the ranker and score normalization.

## 17.6 Reciprocal Rank Fusion

RRF stands for Reciprocal Rank Fusion.

It combines ranked lists based on the positions of results.

A simplified formula:

```text
RRF Score(d) =
Σ 1 / (k + rank(d))
```

Where:

- `d` is a document.
- `rank(d)` is its position in a result list.
- `k` is a smoothing constant.

The benefit is that RRF can combine rankings without requiring the raw scores from different retrieval systems to have identical scales.

---

# 18. Full-Text Search and BM25

## 18.1 What is full-text search?

Full-text search finds documents based on their textual content.

It usually involves:

- Tokenization.
- Text analysis.
- Inverted indexes.
- Relevance scoring.

Example:

```text
Query:
"database indexing"
```

Documents containing relevant terms are retrieved.

## 18.2 What is BM25?

BM25 stands for Best Matching 25.

It is a probabilistic information-retrieval ranking algorithm.

It evaluates the relevance of a document to a query using signals such as:

- Term frequency.
- Inverse document frequency.
- Document length.

### Term frequency

How frequently a query term appears in a document.

### Inverse document frequency

How informative a term is across the document collection.

A common term appearing in every document is less discriminative than a rare term.

### Document length

BM25 accounts for document length so that long documents do not automatically dominate simply because they contain more words.

## 18.3 BM25 in Milvus

Milvus supports a full-text retrieval workflow in which:

1. Text is supplied.
2. An analyzer processes it.
3. A built-in BM25 function creates sparse representations.
4. Sparse indexes support retrieval.
5. BM25 scores rank matching documents.

This allows applications to perform keyword-oriented retrieval without generating dense embeddings for every full-text search path.

---

# 19. Multi-Vector Search

One object can have multiple representations.

Example:

```text
Product:
Wireless Headphones

Representations:
├── Title Embedding
├── Description Embedding
├── Image Embedding
└── Sparse Text Representation
```

Why?

Because a user may search using:

- A product name.
- A description.
- An image.
- A specific keyword.

Each representation captures different information.

Milvus supports multiple vector fields and hybrid searches across them.

A system can retrieve candidates from multiple fields and merge them through reranking.

This is especially useful in multimodal applications.

---

# 20. Consistency Levels

## 20.1 What is consistency?

Consistency describes what data version a read operation is allowed to observe relative to writes.

Suppose you insert a document.

Immediately afterward, you search for it.

Should the search always return it?

The answer depends on the configured consistency behavior and deployment.

Milvus supports four consistency levels.

## 20.2 Strong consistency

Strong consistency aims to ensure that reads observe the latest committed data according to the system's consistency guarantees.

Use it when immediate visibility is important.

It may increase read latency.

## 20.3 Bounded staleness

Bounded staleness allows reads to observe a slightly older view of data within an acceptable time boundary.

This is the default consistency level in the documented Milvus configuration.

It can balance freshness and latency.

## 20.4 Session consistency

Session consistency provides read-your-own-writes behavior for the relevant client session.

If you insert a record and then read within the same session, the consistency guarantee is designed to make your own write visible.

## 20.5 Eventually consistent

Eventual consistency allows a read to observe older data.

The system is expected to converge when writes stop and processing completes.

It can be useful when immediate visibility is less important than low-latency reads.

## 20.6 Comparison

| Level | Main Guarantee | Typical Use |
|---|---|---|
| Strong | Latest data visibility | Strict freshness |
| Bounded | Controlled staleness | General applications |
| Session | Read-your-own-writes | User-facing updates |
| Eventually | Weaker freshness guarantee | Latency-sensitive retrieval |

Important: Consistency settings affect the freshness of search and query results. They do not replace data durability or backup guarantees.

---

# 21. Data Processing and Segment Lifecycle

Milvus organizes stored entities into segments.

A segment is a storage and processing unit containing a group of entities.

## 21.1 Growing segment

A growing segment accepts new data.

It represents actively ingested data.

## 21.2 Sealed segment

A sealed segment is no longer accepting new writes as a growing segment.

It can be processed for indexing and persistent storage.

## 21.3 Segment lifecycle

Conceptually:

```text
Incoming Records
       |
       ▼
Growing Segment
       |
       ▼
Sealed Segment
       |
       ▼
Index Building
       |
       ▼
Persistent Storage
       |
       ▼
Loaded for Search
```

The exact internal transitions are more sophisticated than this simplified diagram.

## 21.4 Why segments?

Segments help Milvus manage:

- Ingestion.
- Index construction.
- Search execution.
- Storage.
- Compaction.

## 21.5 Insert versus Upsert

Insert adds entities.

Upsert performs insert-or-update behavior.

In production, understand how the selected operation interacts with primary keys and existing data.

Do not assume that an application-level retry is automatically harmless.

Use stable identifiers and well-defined update semantics.

## 21.6 Delete operations

Deletes are logically recorded and processed through Milvus's data-management mechanisms.

A delete does not necessarily mean the physical bytes disappear immediately.

Background processing and compaction may be needed.

---

# 22. Compaction

## 22.1 What is compaction?

Compaction is the process of reorganizing stored data to improve efficiency and clean up obsolete data representations.

Why is it needed?

Because ongoing operations can produce multiple segments and deletion records.

Over time, these structures may become inefficient.

Compaction can:

- Merge segments.
- Remove obsolete data.
- Improve storage organization.
- Reduce unnecessary overhead.

## 22.2 Simple example

Before compaction:

```text
Segment A:
1000 records

Segment B:
500 records

Segment C:
700 records
```

After compaction, the system may reorganize the records into fewer, more efficient segments.

The exact result depends on compaction policy and system conditions.

Compaction is a background maintenance operation, not something users should casually trigger without understanding its workload impact.

---

# 23. Loading, Releasing and Memory Management

## 23.1 What does loading mean?

Loading a collection makes its required search data available to the query-serving layer.

Depending on configuration, this involves indexes and data structures needed for retrieval.

Example:

```python
client.load_collection(
    collection_name="documents"
)
```

## 23.2 What does releasing mean?

Releasing removes loaded collection resources from query-serving memory.

Example:

```python
client.release_collection(
    collection_name="documents"
)
```

The collection's durable stored data is not deleted merely because it is released.

## 23.3 Why does loading matter?

Search needs data and index structures to be available.

But loading everything into memory may be expensive.

A production system must balance:

- Dataset size.
- RAM.
- Search latency.
- Concurrency.
- Number of loaded collections.

## 23.4 Memory mapping

Memory mapping (mmap) is an operating-system technique that maps file contents into a process's virtual address space.

It can reduce the need to load all raw data into application-managed memory at once.

However, memory mapping does not make disk access free.

Accessing data that is not already cached can still involve storage I/O.

---

# 24. Storage Architecture

Milvus storage involves multiple categories of information.

## 24.1 Metadata storage

Contains information describing collections, schemas, and system state.

## 24.2 Object storage

Stores durable data objects such as segments and index artifacts.

## 24.3 WAL or message-log storage

Stores the ordered write information needed for ingestion and recovery.

## 24.4 Why separate storage systems?

Different workloads have different needs.

| Storage Category | Main Requirement |
|---|---|
| Metadata | Reliable coordination and metadata access |
| Object Storage | Durable, scalable data storage |
| WAL | Ordered ingestion and recoverable write history |

Milvus separates these responsibilities to support scalable deployments.

---

# 25. Distributed Architecture and Scaling

## 25.1 What is distributed computing?

Distributed computing means multiple computers or processes work together to perform a task.

Instead of relying on one machine, the system divides responsibilities across multiple nodes.

A node is an individual participating machine or service instance.

## 25.2 Horizontal scaling

Horizontal scaling means adding more machines or service instances.

Example:

```text
Before:

Query Node A

After:

Query Node A
Query Node B
Query Node C
```

More query capacity can improve throughput when the workload can be distributed effectively.

## 25.3 Vertical scaling

Vertical scaling means increasing the resources of an existing machine.

Examples:

- More RAM.
- More CPU.
- Faster storage.

## 25.4 Independent scaling

Milvus's distributed architecture allows different component groups to scale independently.

For example:

- More Query Nodes for search load.
- More Streaming capacity for ingestion.
- More Data Node capacity for background data work.

This is more flexible than scaling every component together.

## 25.5 Replicas

Replicas are additional copies of loaded search data used to increase query-serving capacity and availability.

They consume resources.

Replication should be configured according to actual query load and failure requirements.

## 25.6 Capacity planning

Before deploying Milvus, estimate:

- Number of entities.
- Vector dimensions.
- Vector data type.
- Index overhead.
- Metadata size.
- Replica count.
- Expected QPS.
- Search latency target.
- Ingestion rate.
- Growth over time.

### Raw vector memory estimate

For float32 vectors:

```text
Raw bytes =
Number of vectors
× Dimensions
× 4
```

Example:

```text
10,000,000 vectors
768 dimensions
4 bytes per float32

= 30,720,000,000 bytes
≈ 30.72 GB
```

This is only the raw vector data estimate.

It does not include:

- Index structures.
- Metadata.
- Loaded replicas.
- Operating-system memory.
- Query buffers.
- Temporary allocations.

Never size production infrastructure using raw vector memory alone.

---

# 26. Security Engineering

Security must be part of the architecture, not an afterthought.

## 26.1 Authentication

Authentication verifies identity.

Example:

```text
Who is connecting?
```

Milvus supports user authentication.

## 26.2 Authorization

Authorization decides what an authenticated user is permitted to do.

Example:

```text
Can this user access this collection?
```

Milvus provides role-based access-control capabilities in supported deployments.

## 26.3 RBAC

RBAC stands for Role-Based Access Control.

Instead of assigning every permission individually to every user, permissions are associated with roles.

Example:

```text
Admin:
- Manage collections
- Manage users
- Perform administrative operations

Reader:
- Search
- Query

Ingestion Worker:
- Insert
- Upsert
```

The exact privileges must be configured according to the deployed Milvus version.

## 26.4 TLS

TLS encrypts communication between clients and servers.

It protects data from being easily read or modified by network intermediaries.

## 26.5 Credentials

Never commit production passwords or tokens into GitHub.

Use:

- Environment variables for appropriate deployment contexts.
- Secret-management systems.
- Credential rotation.
- Restricted permissions.

## 26.6 Multi-tenancy security

A multi-tenant application serves multiple customers using shared infrastructure.

Example:

```text
Tenant A
Tenant B
Tenant C
```

A search for Tenant A must not expose Tenant B's private documents.

Use:

- Proper authentication.
- Server-side authorization.
- Tenant-aware filtering.
- Carefully designed collection and partition strategies.
- Tests for cross-tenant data leakage.

A user-controlled filter is not a substitute for server-side authorization.

---

# 27. Performance Engineering

A fast vector database is not achieved simply by choosing HNSW and hoping for miracles. 😂

Performance depends on the complete workload.

## 27.1 Main performance dimensions

| Dimension | Meaning |
|---|---|
| QPS | Queries per second |
| Latency | Time taken for one operation |
| Recall | Accuracy of approximate retrieval |
| Throughput | Total completed work per unit time |
| Ingestion Rate | Data accepted per unit time |
| Index Build Time | Time required to construct indexes |
| Memory Usage | RAM consumed |
| Storage Usage | Durable disk/object storage consumed |

## 27.2 Benchmarking

Benchmarking measures system performance under controlled conditions.

A useful benchmark records:

- Dataset size.
- Vector dimensions.
- Index type.
- Search parameters.
- Number of concurrent clients.
- Query distribution.
- Recall.
- P50 latency.
- P95 latency.
- P99 latency.
- CPU and memory.

## 27.3 Percentile latency

P50 is the median latency.

P95 is the latency below which 95% of requests complete.

P99 is the latency below which 99% of requests complete.

Why do we care?

An average of 20 ms can hide a situation where some users wait 2 seconds.

Tail latency matters in user-facing systems.

## 27.4 Search optimization workflow

1. Measure the baseline.
2. Verify result correctness.
3. Inspect index configuration.
4. Tune search parameters.
5. Measure recall.
6. Measure latency.
7. Test concurrent load.
8. Evaluate resource usage.
9. Repeat.

Do not optimize only one metric.

A 1 ms search that returns irrelevant documents is not a successful search system.

---

# 28. Monitoring and Observability

## 28.1 What is observability?

Observability is the ability to understand what is happening inside a running system through the information it exposes.

Three important categories:

### Logs

Recorded events.

Example:

```text
Collection created
Index building started
Search request failed
```

### Metrics

Numerical measurements.

Example:

```text
Query latency = 30 ms
Memory usage = 72%
Insert rate = 10,000 records/minute
```

### Traces

Records of how an individual request travels through multiple components.

## 28.2 Prometheus

Prometheus is a monitoring system that collects numerical metrics from applications and services.

## 28.3 Grafana

Grafana is a visualization and dashboard platform.

A common monitoring architecture:

```text
              MILVUS
                |
                ▼
          METRICS ENDPOINT
                |
                ▼
            PROMETHEUS
                |
                ▼
             GRAFANA
                |
                ▼
          OPERATIONS TEAM
```

## 28.4 Useful Milvus monitoring areas

Monitor:

- Query latency.
- Search throughput.
- Insert throughput.
- Query-node resource usage.
- Streaming-node health.
- Data-node activity.
- Index-building duration.
- Collection load state.
- Memory pressure.
- Object-storage operations.
- Failed requests.
- Compaction activity.

## 28.5 Alerting

An alert notifies an operator when a metric crosses a defined condition.

Example:

```text
P99 search latency > 500 ms
for 5 consecutive minutes
```

This is an illustrative rule.

Real thresholds must be based on application requirements and baseline measurements.

---

# 29. Reliability, Backup and Recovery

## 29.1 What is reliability?

Reliability is the ability of a system to perform correctly over time.

A production Milvus deployment should consider:

- Node failure.
- Network interruption.
- Storage failure.
- Metadata-store failure.
- WAL problems.
- Failed index building.
- Interrupted upgrades.
- Accidental deletion.

## 29.2 Backup

A backup is a recoverable copy of important data and system information.

A complete Milvus backup strategy must account for the supported backup mechanisms and the data dependencies of the deployment.

Do not assume that copying only the Milvus server container is a complete backup.

## 29.3 Recovery

Recovery means restoring service and data after a failure.

A recovery process should verify:

- Metadata.
- Collections.
- Entities.
- Index availability.
- Search correctness.
- Authentication.
- Client connectivity.

## 29.4 Recovery Point Objective

RPO defines how much recent data loss is acceptable, measured in time.

Example:

```text
RPO = 15 minutes
```

## 29.5 Recovery Time Objective

RTO defines how long restoration may take.

Example:

```text
RTO = 2 hours
```

These are business requirements, not automatic Milvus guarantees.

## 29.6 Disaster-recovery testing

A backup is not proven merely because a file exists.

Perform restore drills.

A practical drill:

1. Provision a recovery environment.
2. Restore supported backup data.
3. Verify collection metadata.
4. Check record counts.
5. Load required collections.
6. Execute representative searches.
7. Validate expected results.
8. Measure recovery duration.

---

# 30. Python Integration — Building an Actual Application

Now let's connect the concepts.

We will build a small semantic document-search application.

## 30.1 Install dependencies

```bash
pip install -U "pymilvus[milvus-lite]"
```

For this example, we will use the current PyMilvus client and a small sample dataset.

A real application needs a compatible embedding model.

## 30.2 Connect to Milvus

```python
from pymilvus import MilvusClient

client = MilvusClient("knowledge_base.db")
```

## 30.3 Create collection

```python
if client.has_collection("knowledge_base"):
    client.drop_collection("knowledge_base")

client.create_collection(
    collection_name="knowledge_base",
    dimension=4
)
```

We use four dimensions only to keep the example understandable.

A real embedding model will usually produce a larger vector.

## 30.4 Insert sample data

```python
documents = [
    {
        "id": 1,
        "vector": [0.9, 0.1, 0.2, 0.3],
        "text": "Python is a programming language."
    },
    {
        "id": 2,
        "vector": [0.8, 0.2, 0.1, 0.4],
        "text": "Programming involves writing instructions."
    },
    {
        "id": 3,
        "vector": [0.1, 0.9, 0.8, 0.2],
        "text": "Computer networks connect devices."
    }
]

client.insert(
    collection_name="knowledge_base",
    data=documents
)
```

These are illustrative vectors, not embeddings generated by a real model.

## 30.5 Search

```python
query_vector = [
    0.85,
    0.15,
    0.15,
    0.35
]

results = client.search(
    collection_name="knowledge_base",
    data=[query_vector],
    limit=2,
    output_fields=["text"]
)

for result in results[0]:
    print(result)
```

Milvus compares the query vector with the stored vectors and returns the closest results according to the collection's configured metric.

## 30.6 Close the client

```python
client.close()
```

Connection lifecycle should be managed appropriately in long-running applications.

---

# 31. RAG — Retrieval-Augmented Generation

This is where Milvus becomes especially valuable for AI applications.

## 31.1 What is RAG?

RAG stands for Retrieval-Augmented Generation.

It is an architecture in which an AI model retrieves relevant external information before generating an answer.

Instead of relying only on the model's internal learned parameters, the application supplies relevant retrieved context.

## 31.2 Why do we need RAG?

Imagine an AI assistant that must answer questions about your private university notes.

The model may not know those notes.

We need a retrieval system that can find relevant passages.

## 31.3 RAG architecture

```text
                  USER QUESTION
                        |
                        ▼
                QUERY EMBEDDING
                        |
                        ▼
                      MILVUS
                        |
                        ▼
                 RETRIEVED CHUNKS
                        |
                        ▼
                  CONTEXT BUILDER
                        |
                        ▼
                    LLM PROMPT
                        |
                        ▼
                   LLM GENERATION
                        |
                        ▼
                    FINAL ANSWER
```

## 31.4 Document ingestion

Before retrieval, documents must be prepared.

```text
PDF / DOCX / HTML / TXT
          |
          ▼
      Extraction
          |
          ▼
      Normalization
          |
          ▼
        Chunking
          |
          ▼
       Embeddings
          |
          ▼
         Milvus
```

## 31.5 Chunking

Chunking divides a large document into smaller pieces.

Suppose a document contains 20,000 words.

We might divide it into chunks of approximately 500 words, depending on the application and model.

Why?

Because retrieving a small relevant section is usually more useful than passing an entire book to the language model.

## 31.6 Chunk overlap

Chunk overlap means repeating some content between adjacent chunks.

Example:

```text
Chunk 1:
Words 1–500

Chunk 2:
Words 450–950

Chunk 3:
Words 900–1400
```

Overlap can preserve context around chunk boundaries.

Too much overlap creates redundant data and additional storage.

## 31.7 Retrieval

The application generates a query embedding and searches Milvus.

It retrieves the most relevant chunks.

## 31.8 Context construction

The application prepares a prompt containing:

- User question.
- Retrieved text.
- Source information.
- Instructions for answering.

## 31.9 Generation

The language model generates an answer using the supplied context.

Important:

Milvus retrieves information.

The LLM generates the answer.

They perform different jobs.

---

# 32. AI Agent Memory

An AI agent may need to remember useful information across interactions.

Examples:

- User preferences.
- Previous tasks.
- Project decisions.
- Technical documentation.
- Relevant past conversations.

Milvus can act as a vector retrieval layer for such memory.

## 32.1 Memory architecture

```text
             AGENT
               |
       ┌───────┴────────┐
       ▼                ▼
   Short-Term       Long-Term
    Context           Memory
       |                |
       |                ▼
       |             Embedding
       |                |
       |                ▼
       |              Milvus
       |                |
       └────────┬───────┘
                |
                ▼
         Retrieved Context
                |
                ▼
            Agent Reasoning
```

## 32.2 Short-term memory

Short-term memory contains information needed during the current interaction or task.

It may be stored in application state, conversation context, or a cache.

## 32.3 Long-term memory

Long-term memory preserves information across multiple interactions.

Milvus can retrieve relevant memories based on semantic similarity.

## 32.4 Metadata for memory

A memory record might contain:

```python
{
    "id": 501,
    "user_id": "user_123",
    "memory_type": "project_preference",
    "text": "The project uses FastAPI and React.",
    "created_at": "2026-12-21",
    "embedding": [...]
}
```

The application must enforce access control and retention rules.

Do not store every conversation as permanent memory automatically.

Memory requires selection, privacy controls, and lifecycle management.

---

# 33. Multimodal Retrieval

Multimodal means working with more than one type of data.

Examples:

- Text.
- Images.
- Audio.
- Video.
- Sensor information.

## 33.1 Image retrieval

An image embedding model converts an image into a vector.

```text
Image
  |
  ▼
Vision Embedding Model
  |
  ▼
Vector
  |
  ▼
Milvus
```

A query image can then retrieve visually similar images.

## 33.2 Text-to-image retrieval

A compatible multimodal embedding model can represent text and images in a shared vector space.

This allows searches such as:

```text
"Find images of a red sports car."
```

## 33.3 Audio retrieval

Audio can be represented using:

- Audio embeddings.
- Speech-to-text output.
- Text embeddings of transcripts.

These are different approaches.

The right approach depends on whether the application needs semantic audio similarity, spoken-content search, or both.

## 33.4 Video retrieval

Video can be processed by:

1. Extracting frames.
2. Generating image embeddings.
3. Extracting audio.
4. Generating transcript text.
5. Storing timestamps and metadata.
6. Retrieving relevant frames or segments.

Milvus can store the resulting vectors and associated metadata.

The actual video-processing pipeline is built outside the core vector database.

---

# 34. Production Engineering Checklist

Before deploying a Milvus-powered application, verify the following.

## Data Modeling

- [ ] Collection schemas are documented.
- [ ] Primary keys are stable.
- [ ] Vector dimensions match the embedding model.
- [ ] Scalar fields are defined correctly.
- [ ] Metadata is structured appropriately.
- [ ] Dynamic fields are used deliberately.

## Embeddings

- [ ] Embedding model is documented.
- [ ] Model version is recorded.
- [ ] Query and document embeddings are compatible.
- [ ] Vector dimensions are verified.
- [ ] Embedding quality is evaluated.

## Indexing

- [ ] Index type is selected according to workload.
- [ ] Search parameters are benchmarked.
- [ ] Recall is measured.
- [ ] Index-building resource requirements are understood.
- [ ] Memory consumption is estimated.

## Search

- [ ] Correct similarity metric is selected.
- [ ] Metadata filters are tested.
- [ ] Top-K behavior is validated.
- [ ] Hybrid search is evaluated where useful.
- [ ] Reranking is measured.

## Architecture

- [ ] Deployment model is appropriate.
- [ ] Storage dependencies are understood.
- [ ] Query capacity is planned.
- [ ] Ingestion capacity is planned.
- [ ] Scaling requirements are documented.

## Security

- [ ] Authentication is configured.
- [ ] Authorization is configured.
- [ ] TLS is considered.
- [ ] Credentials are protected.
- [ ] Tenant isolation is tested.
- [ ] User input is validated.

## Reliability

- [ ] Backups are configured.
- [ ] Recovery is tested.
- [ ] Monitoring is enabled.
- [ ] Failure alerts are configured.
- [ ] Upgrade procedures are documented.

---

# 35. Industry Use Cases

## 35.1 Enterprise Knowledge Search

Search internal company documents using natural-language questions.

## 35.2 E-commerce Recommendations

Retrieve products with similar descriptions, features, or visual representations.

## 35.3 Customer Support

Find previous support cases that resemble a new customer issue.

## 35.4 Fraud and Anomaly Investigation

Retrieve records with similar patterns or representations for further analysis.

Vector similarity alone does not prove fraud; domain-specific detection logic is still required.

## 35.5 Healthcare Information Retrieval

Retrieve relevant medical documents or research information.

Such applications require strong privacy, access-control, and validation requirements.

## 35.6 Code Search

Find code snippets that are conceptually similar to a developer's query.

## 35.7 Personal AI Assistants

Retrieve relevant memories, documents, and user-approved information.

## 35.8 Multimodal Search

Search across text, images, and other supported representations.

---

# 36. Technology Comparison

A vector database should be selected based on actual requirements.

| Technology | General Strength |
|---|---|
| Milvus | Scalable vector search and distributed architecture |
| Qdrant | Vector retrieval with filtering and payload management |
| Weaviate | Vector database with integrated data-management capabilities |
| Chroma | Developer-friendly local and application-oriented vector storage |
| FAISS | High-performance similarity-search library |
| Elasticsearch | Search and analytics with vector-search capabilities |

Important distinctions:

- FAISS is a vector-search library, not a complete database platform equivalent to Milvus.
- Elasticsearch is a broader search and analytics engine with vector capabilities.
- Milvus is specifically designed as a vector database system.

There is no universal winner.

Benchmark using your own data, query distribution, hardware, and operational constraints.

---

# 37. Capstone Project
# 🧠 Intelligent Knowledge Retrieval Platform

Let's combine the concepts into a serious engineering project.

## Objective

Build a knowledge platform where users can upload documents and ask natural-language questions.

The platform retrieves relevant passages from Milvus and supplies them to an LLM.

## Architecture

```text
                   FRONTEND
                       |
                       ▼
                    FASTAPI
                       |
          ┌────────────┴────────────┐
          ▼                         ▼
     Upload API                 Chat API
          |                         |
          ▼                         ▼
   Document Pipeline          Query Pipeline
          |                         |
          ▼                         ▼
      Extraction             Query Embedding
          |                         |
          ▼                         ▼
       Chunking                   Milvus
          |                         |
          ▼                         ▼
      Embeddings               Top-K Results
          |                         |
          ▼                         ▼
         Milvus                Reranking
          |                         |
          └────────────┬────────────┘
                       |
                       ▼
                  Context Builder
                       |
                       ▼
                       LLM
                       |
                       ▼
                 Final Response
```

## Suggested project structure

```text
intelligent-knowledge-platform/
│
├── app/
│   ├── main.py
│   │
│   ├── api/
│   │   ├── documents.py
│   │   └── chat.py
│   │
│   ├── core/
│   │   ├── config.py
│   │   └── security.py
│   │
│   ├── database/
│   │   └── milvus_client.py
│   │
│   ├── embeddings/
│   │   └── embedding_service.py
│   │
│   ├── ingestion/
│   │   ├── extract.py
│   │   ├── chunk.py
│   │   └── pipeline.py
│   │
│   ├── retrieval/
│   │   ├── search.py
│   │   └── rerank.py
│   │
│   ├── services/
│   │   ├── document_service.py
│   │   └── chat_service.py
│   │
│   └── schemas/
│       └── document.py
│
├── data/
│   ├── uploads/
│   └── processed/
│
├── tests/
│   ├── test_embeddings.py
│   ├── test_ingestion.py
│   └── test_retrieval.py
│
├── requirements.txt
├── Dockerfile
└── README.md
```

## Project phases

### Phase 1 — Database Setup

- Install Milvus Lite.
- Connect using PyMilvus.
- Create a collection.
- Define the schema.
- Insert sample records.

### Phase 2 — Embedding Pipeline

- Select an embedding model.
- Generate document embeddings.
- Generate query embeddings.
- Validate dimensions.
- Store model metadata.

### Phase 3 — Retrieval

- Implement vector search.
- Configure the metric.
- Implement metadata filtering.
- Evaluate top-K results.

### Phase 4 — Index Optimization

- Compare FLAT and HNSW where appropriate.
- Tune search parameters.
- Measure recall.
- Measure latency.
- Record memory consumption.

### Phase 5 — RAG

- Extract documents.
- Implement chunking.
- Retrieve relevant passages.
- Construct prompts.
- Generate answers.
- Include source references.

### Phase 6 — Production Engineering

- Add authentication.
- Add authorization.
- Add tenant isolation.
- Add logging.
- Add monitoring.
- Configure backups.
- Write automated tests.
- Containerize the application.

### Phase 7 — Evaluation

Measure:

- Retrieval Recall@K.
- Precision@K.
- Search latency.
- Answer relevance.
- Context relevance.
- Hallucination rate.
- Resource consumption.

A good retrieval system is not one that merely returns ten results.

It is one that returns the right ten results.

---

# 38. Engineering Challenges

## Beginner Level

1. Explain why vector databases exist.
2. Define an embedding.
3. Explain dense and sparse vectors.
4. Calculate Euclidean distance manually.
5. Explain cosine similarity.
6. Create a Milvus Lite database.
7. Create a collection.
8. Insert five entities.
9. Retrieve an entity by its ID.
10. Perform a basic vector search.

## Intermediate Level

11. Design a collection schema for an e-commerce catalog.
12. Explain primary keys and AutoID.
13. Compare FLAT, IVF and HNSW.
14. Explain recall and latency.
15. Implement metadata filtering.
16. Compare collection and partition.
17. Explain sharding.
18. Configure an appropriate vector index.
19. Implement upsert and delete.
20. Compare consistency levels.

## Advanced Level

21. Design a hybrid-search pipeline.
22. Explain BM25.
23. Implement result reranking.
24. Design multi-vector retrieval.
25. Estimate memory for 10 million vectors.
26. Design a multi-tenant collection strategy.
27. Compare Milvus Lite, Standalone and Distributed.
28. Explain segment lifecycle and compaction.
29. Design a backup and recovery strategy.
30. Create a monitoring dashboard specification.

## Industry Level

31. Design an enterprise knowledge retrieval platform.
32. Design a multimodal product search engine.
33. Design a semantic code-search platform.
34. Design AI agent long-term memory.
35. Design a RAG platform with source attribution.
36. Evaluate embedding-model migration.
37. Design a tenant-isolation strategy.
38. Benchmark search performance under concurrent load.
39. Design a distributed Milvus deployment.
40. Decide when Milvus is not the appropriate technology.

---

# 39. Interview Questions

### Fundamentals

**Q1. What is a vector database?**

A database designed to store and retrieve vector representations using similarity-search techniques.

**Q2. What is an embedding?**

A numerical representation of information generated by a machine-learning model.

**Q3. What is dimensionality?**

The number of numerical components in a vector.

**Q4. What is semantic search?**

Retrieval based on meaning or semantic relationships rather than only literal keyword matching.

### Architecture

**Q5. What is the purpose of a Proxy?**

It provides an entry point for client requests and routes them to the appropriate internal components.

**Q6. What is a Query Node?**

A component responsible for executing search and query operations.

**Q7. What is a Data Node?**

A component responsible for data-management operations such as index building and related background processing.

**Q8. What is a Streaming Node?**

A component involved in ingestion and streaming data processing.

**Q9. What is storage-compute separation?**

Separating durable data storage from the compute resources that process and search it.

### Data Modeling

**Q10. What is a collection?**

The main logical data container in Milvus.

**Q11. What is an entity?**

An individual record stored in a collection.

**Q12. What is a schema?**

The definition of fields, data types, and structural rules.

**Q13. What is a primary field?**

The unique identifier for an entity.

**Q14. What is a dynamic field?**

A reserved JSON field that can store undeclared entity attributes when dynamic-field support is enabled.

### Search

**Q15. What is ANN?**

Approximate Nearest Neighbour search, which uses efficient retrieval strategies to find close vectors without necessarily performing exhaustive exact comparison.

**Q16. What is HNSW?**

A graph-based ANN indexing algorithm using a hierarchical navigation structure.

**Q17. What is IVF?**

An index family that divides vectors into clusters and searches selected clusters.

**Q18. What is recall?**

A measure of how many true relevant results are retrieved.

**Q19. What is hybrid search?**

A retrieval method combining multiple search strategies, such as dense and sparse retrieval.

**Q20. What is RRF?**

Reciprocal Rank Fusion, a technique that combines ranked result lists.

### Distributed Systems

**Q21. What is a segment?**

A storage and processing unit containing entities.

**Q22. What is compaction?**

A background operation that reorganizes stored segments and removes obsolete data representations.

**Q23. What is a partition?**

A logical subdivision of a collection.

**Q24. What is sharding?**

Dividing workload or data streams into logical distribution units.

**Q25. What is consistency?**

A guarantee describing which version of data a read operation can observe relative to writes.

### AI Applications

**Q26. What is RAG?**

Retrieval-Augmented Generation, an architecture that retrieves external context before generating an answer.

**Q27. Why use Milvus in RAG?**

It provides vector and hybrid retrieval over document embeddings and metadata.

**Q28. What is chunking?**

Dividing documents into smaller retrievable units.

**Q29. Why is embedding-model consistency important?**

Because query and document vectors must belong to compatible representation spaces.

**Q30. Does Milvus generate answers?**

No. Milvus retrieves information; a language model generates the answer.

---

# 40. Complete Technical Glossary

| Term | Meaning |
|---|---|
| Vector | Ordered numerical representation |
| Dimension | One component of a vector |
| Vector Space | Mathematical space containing vectors |
| Embedding | Model-generated numerical representation |
| Dense Vector | Vector with values across most dimensions |
| Sparse Vector | Vector with relatively few non-zero values |
| Vector Database | Database designed for vector retrieval |
| Semantic Search | Meaning-oriented retrieval |
| Similarity Search | Finding vectors close to a query |
| Distance Metric | Mathematical measure of vector separation |
| COSINE | Angular similarity measure |
| L2 | Euclidean distance |
| IP | Inner product |
| Hamming | Bit-difference distance |
| Jaccard | Set-overlap measure |
| BM25 | Text relevance-ranking algorithm |
| Collection | Logical data container |
| Entity | Individual record |
| Field | Attribute in an entity |
| Schema | Collection structure definition |
| Primary Key | Unique entity identifier |
| AutoID | Automatic identifier generation |
| Scalar Field | Non-vector attribute |
| Dynamic Field | Flexible undeclared metadata storage |
| JSON | Structured data-interchange format |
| Index | Additional structure for faster retrieval |
| FLAT | Exhaustive vector search index |
| IVF | Cluster-based vector index |
| HNSW | Hierarchical graph-based ANN index |
| DiskANN | Disk-oriented ANN search |
| Quantization | Numerical compression technique |
| PQ | Product Quantization |
| SQ | Scalar Quantization |
| ANN | Approximate Nearest Neighbour |
| Recall | Fraction of true relevant results retrieved |
| Latency | Time required to complete an operation |
| QPS | Queries Per Second |
| Throughput | Work completed per unit time |
| Top-K | First K ranked results |
| Filter | Condition restricting candidate records |
| Partition | Logical subdivision of a collection |
| Partition Key | Field used for partition routing |
| Shard | Logical workload-distribution unit |
| Replica | Additional copy used for serving or redundancy |
| Hybrid Search | Combination of retrieval strategies |
| RRF | Reciprocal Rank Fusion |
| Reranking | Reordering retrieved candidates |
| Full-Text Search | Retrieval based on textual content |
| Tokenization | Splitting text into tokens |
| Segment | Storage and processing unit |
| Growing Segment | Segment accepting new data |
| Sealed Segment | Segment no longer accepting growing writes |
| Compaction | Reorganization of stored segments |
| WAL | Write-Ahead Log |
| Object Storage | Durable storage based on objects |
| Metadata | Information describing other data |
| Control Plane | System coordination layer |
| Data Plane | Layer executing data operations |
| Proxy | Client-facing request-routing component |
| Coordinator | Component coordinating system tasks |
| Query Node | Search and query execution component |
| Data Node | Data-management component |
| Streaming Node | Ingestion and streaming-processing component |
| Standalone | Single-machine server deployment |
| Distributed | Multi-node deployment |
| Milvus Lite | Lightweight local implementation |
| Kubernetes | Container orchestration platform |
| TLS | Transport Layer Security |
| Authentication | Identity verification |
| Authorization | Permission enforcement |
| RBAC | Role-Based Access Control |
| RAG | Retrieval-Augmented Generation |
| Chunking | Dividing documents into retrievable pieces |
| Multimodal | Handling multiple data modalities |
| Mmap | Memory mapping |
| Capacity Planning | Estimating required system resources |
| Observability | Understanding system behavior through telemetry |
| P50 | Median latency |
| P95 | 95th percentile latency |
| P99 | 99th percentile latency |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |

---

# 🏁 Final Learning Roadmap

The Milvus journey follows this sequence:

```text
                 MILVUS
                    |
                    ▼
          VECTOR FUNDAMENTALS
                    |
                    ▼
                EMBEDDINGS
                    |
                    ▼
               ARCHITECTURE
                    |
                    ▼
               DATA MODELING
                    |
                    ▼
              VECTOR SEARCH
                    |
                    ▼
                INDEXING
                    |
                    ▼
             HYBRID RETRIEVAL
                    |
                    ▼
             DISTRIBUTED SYSTEMS
                    |
                    ▼
             PRODUCTION ENGINEERING
                    |
                    ▼
               RAG SYSTEMS
                    |
                    ▼
              AI AGENT MEMORY
                    |
                    ▼
                CAPSTONE
```

## 🪷 One final lesson

Remember this distinction:

**An embedding model converts information into vectors.**

**Milvus stores and retrieves those vectors.**

**A retrieval pipeline selects useful information.**

**An LLM uses that information to generate an answer.**

These are separate responsibilities.

A good AI engineer understands how they connect without confusing one component for another.

And one more thing, my friend: don't chase billions of vectors just because the documentation talks about billions. First learn to retrieve the correct 10 documents from 1,000. Then 10,000. Then a million.

Scale is earned through correct engineering, not through impressive numbers in a README. 😂❤️

**Milvus Technology README — Complete learning map established.**
