# 🔍 Elasticsearch — Module 02
## Data Engineering, Processing, Analytics & Lifecycle Management

> 🪷 **Our learning philosophy:** Don't just memorise an API. Understand the problem it solves, how Elasticsearch solves it, why the solution works, and when an engineer should use it.
>
> Imagine we're building the search and analytics engine for a massive online shopping platform. Thousands of products, millions of customers, orders arriving every second, dashboards updating continuously, and old data accumulating every day.
>
> That's our playground today. 😎

---

# 📚 Module Roadmap

By the end of this module, you'll understand how to:

| # | Topic | What you'll learn |
|---|---|---|
| 01 | Advanced Data Modelling | Design mappings and fields for real applications |
| 02 | Bulk Data Engineering | Insert, update, delete and migrate large datasets |
| 03 | Data Transformation | Clean and transform incoming documents |
| 04 | Ingest Pipelines | Automate document processing before indexing |
| 05 | Data Enrichment | Add useful information from other datasets |
| 06 | Advanced Search Operations | Pagination, sorting, runtime fields and scripts |
| 07 | Aggregations | Calculate statistics and analyse large datasets |
| 08 | Advanced Analytics | Combine aggregations and discover patterns |
| 09 | ES\|QL Fundamentals | Analyse Elasticsearch data using a piped query language |
| 10 | Index Templates | Automatically configure newly created indices |
| 11 | Aliases and Reindexing | Change index structures without application downtime |
| 12 | Data Streams | Manage continuously arriving time-series data |
| 13 | Index Lifecycle Management | Automate rollover, storage phases and deletion |
| 14 | Snapshots and Recovery | Back up and restore Elasticsearch data |
| 15 | Production Engineering | Performance, monitoring, reliability and security |
| 16 | Industry Project | Build a complete product analytics system |

**Our final destination:**

```text
                 REAL-WORLD DATA
                       │
                       ▼
              INGESTION & VALIDATION
                       │
                       ▼
              TRANSFORMATION PIPELINE
                       │
                       ▼
                DATA ENRICHMENT
                       │
                       ▼
                 ELASTICSEARCH
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
        SEARCH      ANALYTICS     REPORTS
          │            │            │
          └────────────┼────────────┘
                       ▼
                APPLICATION / UI
                       │
                       ▼
              MONITORING & LIFECYCLE
```

---

# 🧩 PART 01 — Advanced Data Modelling

## 1.1 Why do we need advanced data modelling?

In Module 01, we learned that Elasticsearch stores information as JSON documents.

Let's imagine an online shopping application.

A product document might look like this:

```json
{
  "product_id": "P101",
  "name": "Wireless Headphones",
  "category": "Electronics",
  "price": 2499,
  "brand": "SoundWave",
  "available": true
}
```

Looks simple, right?

But real applications have more complicated requirements.

For example:

- Search products by their name.
- Filter products by brand.
- Calculate average prices.
- Sort products by price.
- Search products by multiple attributes.
- Find products with particular technical specifications.

The way we design our fields determines how effectively Elasticsearch can perform these operations.

This is called **data modelling**.

Think of it like designing rooms in a house. 🏠

If you put the kitchen, bathroom and bedroom randomly in the same location, the house becomes difficult to use.

Similarly, poorly designed mappings make searching and analytics unnecessarily difficult.

## 1.2 Understanding advanced field parameters

A mapping defines how Elasticsearch stores and indexes a field.

But a field can have additional configuration parameters.

These parameters control how Elasticsearch handles the field.

Let's explore the important ones.

### A. `index`

The `index` parameter determines whether a field should be indexed for searching.

Example:

```json
PUT products
{
  "mappings": {
    "properties": {
      "name": {
        "type": "text",
        "index": true
      },
      "internal_note": {
        "type": "text",
        "index": false
      }
    }
  }
}
```

Here:

- `name` can be searched.
- `internal_note` is stored in `_source`, but isn't available for ordinary indexed-field searching.

Why use `index: false`?

Imagine you have a document containing a large internal description that users never search.

Indexing unnecessary fields consumes resources.

Disabling indexing can reduce indexing and storage overhead, depending on the field and document structure.

Important: `index: false` does not mean the field is automatically removed from the document.

### B. `doc_values`

Imagine you have 10 million products.

You want to sort them by price or calculate the average price.

Elasticsearch needs an efficient way to access field values for operations such as sorting and aggregations.

That's where `doc_values` comes in.

**Doc values are an on-disk data structure organised by document rather than by term.**

Remember our inverted index?

```text
Inverted Index:

"phone"  → Document 1, Document 5
"laptop" → Document 2, Document 7
```

Doc values organise values in a different direction:

```text
Document Values:

Document 1 → price: 1000
Document 2 → price: 2000
Document 3 → price: 1500
```

This makes doc values useful for:

- Sorting.
- Aggregations.
- Certain scripting operations.

Example:

```json
PUT products
{
  "mappings": {
    "properties": {
      "price": {
        "type": "double",
        "doc_values": true
      }
    }
  }
}
```

For most supported field types, doc values are enabled by default.

They are generally not supported for analyzed `text` fields.

### C. `fields` — Multi-fields

Suppose our product name is:

```text
"Premium Wireless Headphones"
```

We want two behaviours:

1. Search for words inside the name.
2. Match the entire name exactly or sort/group by its exact value.

A `text` field is designed for full-text search.

A `keyword` field is designed for exact-value operations.

Instead of choosing one and losing the other, we can create a multi-field.

```json
PUT products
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

Now Elasticsearch understands:

```text
name
 │
 ├── text
 │    └── Full-text searching
 │
 └── name.keyword
      └── Exact matching, sorting and aggregation
```

Example full-text search:

```json
GET products/_search
{
  "query": {
    "match": {
      "name": "wireless headphones"
    }
  }
}
```

Example exact search:

```json
GET products/_search
{
  "query": {
    "term": {
      "name.keyword": "Premium Wireless Headphones"
    }
  }
}
```

The distinction is important:

- `name` is analyzed.
- `name.keyword` preserves the complete value as a keyword.

### D. `copy_to`

Suppose a product contains:

```json
{
  "name": "Gaming Laptop",
  "brand": "TechPro",
  "description": "High performance laptop"
}
```

You want users to search all three fields through one field.

You could use `multi_match`, but another option is `copy_to`.

`copy_to` copies field values into a separate target field for indexing.

Example:

```json
PUT products
{
  "mappings": {
    "properties": {
      "name": {
        "type": "text",
        "copy_to": "all_searchable"
      },
      "brand": {
        "type": "text",
        "copy_to": "all_searchable"
      },
      "description": {
        "type": "text",
        "copy_to": "all_searchable"
      },
      "all_searchable": {
        "type": "text"
      }
    }
  }
}
```

Search:

```json
GET products/_search
{
  "query": {
    "match": {
      "all_searchable": "Gaming TechPro"
    }
  }
}
```

Think of `all_searchable` as a combined search box. 🔎

Important:

`copy_to` is an indexing-time operation. It doesn't necessarily create a combined property inside the original `_source` JSON.

### E. `null_value`

Normally, Elasticsearch does not index `null` as an ordinary field value.

But sometimes we want missing or null values to behave like a defined replacement value.

Example:

```json
PUT products
{
  "mappings": {
    "properties": {
      "rating": {
        "type": "integer",
        "null_value": -1
      }
    }
  }
}
```

Document:

```json
{
  "name": "Keyboard",
  "rating": null
}
```

The mapping treats the null value as `-1` for indexing purposes.

However, the original `_source` still contains `null`.

This is useful when a specific sentinel value has a meaningful application-level interpretation.

Do not confuse a missing field with a null field. They are not always equivalent.

### F. `ignore_above`

Imagine someone inserts a keyword containing 100,000 characters.

That might be unnecessary or harmful for your indexing requirements.

`ignore_above` prevents keyword values longer than a specified number of characters from being indexed.

```json
PUT products
{
  "mappings": {
    "properties": {
      "product_code": {
        "type": "keyword",
        "ignore_above": 256
      }
    }
  }
}
```

A value longer than the configured limit can remain in `_source`, but it won't be indexed in that keyword field.

### G. `coerce`

Suppose your mapping expects an integer:

```json
{
  "price": 2500
}
```

But your application sends:

```json
{
  "price": "2500"
}
```

Coercion controls whether Elasticsearch attempts to convert compatible input values into the mapped type.

```json
PUT products
{
  "mappings": {
    "properties": {
      "price": {
        "type": "integer",
        "coerce": true
      }
    }
  }
}
```

This can make ingestion more flexible.

But beware: accepting inconsistent data formats can hide application bugs.

For production systems, validate data at the application boundary.

---

## 1.3 Mapping strategies

Now let's discuss an important architectural decision.

Should we create every mapping ourselves or allow Elasticsearch to detect fields automatically?

### Dynamic mapping

Elasticsearch can automatically detect new fields when documents arrive.

Example:

```json
PUT products/_doc/1
{
  "name": "Laptop",
  "price": 50000,
  "available": true
}
```

Elasticsearch can dynamically create mappings for these fields.

This is called dynamic mapping.

### Explicit mapping

We define field types before inserting documents.

```json
PUT products
{
  "mappings": {
    "properties": {
      "name": {
        "type": "text"
      },
      "price": {
        "type": "double"
      },
      "available": {
        "type": "boolean"
      }
    }
  }
}
```

### Why explicit mappings matter

Suppose your first document contains:

```json
{
  "price": 2500
}
```

Elasticsearch might infer an integer type.

Later your application sends:

```json
{
  "price": "2500.50"
}
```

The mapping may not accept the new value.

This is a classic data consistency problem.

**Production recommendation:** Use explicit mappings for important fields, particularly identifiers, dates, prices, categories and fields used in aggregations.

### Dynamic templates

What if you have thousands of fields following predictable naming rules?

Creating every field manually becomes painful.

Dynamic templates allow you to apply mapping rules to fields that match particular conditions.

Example:

```json
PUT products
{
  "mappings": {
    "dynamic_templates": [
      {
        "strings_as_keywords": {
          "match_mapping_type": "string",
          "mapping": {
            "type": "keyword"
          }
        }
      }
    ]
  }
}
```

This tells Elasticsearch to map matching dynamically detected strings as keywords.

Be careful: mapping every string as `keyword` may break full-text search expectations.

A good mapping strategy is based on how the application actually uses its data.

---

# 🚚 PART 02 — Bulk Data Engineering

## 2.1 The problem with individual requests

Imagine importing 1 million products.

A simple approach would be:

```text
Request 1 → Insert product 1
Request 2 → Insert product 2
Request 3 → Insert product 3
...
Request 1,000,000 → Insert product 1,000,000
```

That's a lot of individual HTTP requests.

Each request has network overhead, request processing overhead and coordination costs.

A better approach is to send multiple operations together.

This is called **bulk indexing**.

## 2.2 Bulk API

The Bulk API lets you execute multiple indexing, creation, update and deletion operations through one request.

Endpoint:

```http
POST products/_bulk
```

Example:

```text
{ "index": { "_id": "1" } }
{ "name": "Laptop", "price": 50000 }
{ "index": { "_id": "2" } }
{ "name": "Keyboard", "price": 1500 }
{ "index": { "_id": "3" } }
{ "name": "Mouse", "price": 800 }
```

Notice something unusual.

This is not a normal JSON array.

It is called **NDJSON — Newline Delimited JSON**.

Every line is a separate JSON object.

The action line tells Elasticsearch what to do.

The following line contains the document or update payload.

### Bulk operation types

| Operation | Meaning |
|---|---|
| `index` | Insert or replace a document |
| `create` | Create a new document only if the ID does not already exist |
| `update` | Modify an existing document |
| `delete` | Delete an existing document |

Let's understand each.

### A. Index operation

```text
{ "index": { "_id": "1" } }
{ "name": "Laptop", "price": 50000 }
```

If the document ID already exists, its document content is replaced by the new indexed document.

### B. Create operation

```text
{ "create": { "_id": "2" } }
{ "name": "Keyboard", "price": 1500 }
```

If document ID `2` already exists, Elasticsearch returns a conflict instead of replacing it.

Use this when duplicate creation must be prevented.

### C. Update operation

```text
{ "update": { "_id": "1" } }
{ "doc": { "price": 45000 } }
```

This changes the specified field without replacing the entire document.

### D. Delete operation

```text
{ "delete": { "_id": "3" } }
```

Delete operations do not require a following document line.

## 2.3 Understanding Bulk API responses

Very important! ⚠️

A successful HTTP response does not guarantee that every operation succeeded.

For example:

```json
{
  "errors": true,
  "items": [
    {
      "index": {
        "_id": "1",
        "status": 201
      }
    },
    {
      "create": {
        "_id": "2",
        "status": 409,
        "error": {
          "type": "version_conflict_engine_exception"
        }
      }
    }
  ]
}
```

Here:

- First operation succeeded.
- Second operation failed because the document already existed.

Always inspect:

```text
errors
items
status
error
```

A production bulk-ingestion system should:

1. Detect failed items.
2. Record their IDs.
3. Retry only retryable failures.
4. Avoid endlessly retrying permanent mapping errors.
5. Use exponential backoff for temporary overload conditions.

**Exponential backoff** means waiting progressively longer before retrying:

```text
Retry 1 → Wait 1 second
Retry 2 → Wait 2 seconds
Retry 3 → Wait 4 seconds
Retry 4 → Wait 8 seconds
```

This prevents a struggling cluster from being flooded with even more requests.

## 2.4 Choosing bulk batch sizes

Should we insert 1 million documents in one bulk request?

Usually, no.

Huge requests can create:

- High memory consumption.
- Long processing times.
- Large network payloads.
- Expensive retries.
- Increased pressure on coordinating nodes.

Instead, divide documents into batches.

```text
1,000,000 documents
        │
        ▼
   Split into batches
        │
   ┌────┼────┐
   ▼    ▼    ▼
 Batch Batch Batch
   1    2    3
```

There is no universal perfect batch size.

Test different sizes while monitoring:

- Request latency.
- Throughput.
- Rejection counts.
- Heap usage.
- CPU usage.
- Indexing pressure.

A common starting point is a modest batch measured in hundreds or thousands of documents, then benchmarking against your actual document size and cluster.

## 2.5 Refresh and bulk ingestion

Remember Module 01?

Elasticsearch is near-real-time.

A document can be accepted for indexing without immediately becoming visible to search.

A refresh makes newly indexed data searchable.

During large imports, unnecessary frequent refreshes can reduce indexing efficiency.

Useful refresh choices include:

- Default refresh behaviour.
- `refresh=wait_for` when a request must wait until changes become searchable.
- Explicit refresh when deliberately controlling visibility.

Avoid forcing a refresh after every individual document.

---

# 🔄 PART 03 — Updating, Deleting and Migrating Data

## 3.1 Update API

Suppose we have:

```json
{
  "name": "Laptop",
  "price": 50000,
  "stock": 20
}
```

We only want to change the stock.

```json
POST products/_update/1
{
  "doc": {
    "stock": 25
  }
}
```

Elasticsearch updates the specified part of the document.

### Partial update

A partial update changes only the provided fields.

```json
{
  "doc": {
    "price": 48000
  }
}
```

Other fields remain unchanged.

### Scripted update

Sometimes you need logic instead of a fixed value.

For example, reduce inventory by 1.

```json
POST products/_update/1
{
  "script": {
    "source": "ctx._source.stock -= params.amount",
    "params": {
      "amount": 1
    }
  }
}
```

Let's decode this.

- `script` contains the update logic.
- `source` is the script.
- `ctx` provides access to the current update context.
- `ctx._source` refers to the document's source.
- `params` contains external values supplied to the script.

This scripting language is called **Painless**.

It is Elasticsearch's purpose-built scripting language.

Why use parameters?

Because they separate the script logic from the input values, improve reusability and help avoid unsafe string construction.

Important: concurrent updates and inventory correctness require careful design. A simple decrement script is not a complete inventory reservation system.

## 3.2 Delete by Query

Suppose we want to remove all discontinued products.

Deleting documents one by one is inefficient.

We can use:

```json
POST products/_delete_by_query
{
  "query": {
    "term": {
      "status": "discontinued"
    }
  }
}
```

Elasticsearch finds documents matching the query and deletes them.

Important:

This operation can be expensive on large datasets.

It works through batches and can encounter version conflicts or other failures.

Always test the query first:

```json
GET products/_search
{
  "query": {
    "term": {
      "status": "discontinued"
    }
  }
}
```

Don't accidentally delete half your production catalogue because of a poorly written filter. 😭

## 3.3 Update by Query

Suppose we want to change the status of every product in a particular category.

```json
POST products/_update_by_query
{
  "query": {
    "term": {
      "category": "accessories"
    }
  },
  "script": {
    "source": "ctx._source.status = params.status",
    "params": {
      "status": "active"
    }
  }
}
```

This updates every matching document.

Use cases:

- Correcting old values.
- Adding a new field to existing documents.
- Normalising data.
- Updating category names.
- Applying business-rule changes.

### What is a version conflict?

Imagine two operations modify the same document around the same time.

Operation A reads version 5.

Operation B modifies the document, producing version 6.

Operation A then tries to modify the old version.

Elasticsearch may detect that the document changed and report a version conflict.

This prevents silently overwriting newer data.

## 3.4 Reindex API

This is one of the most important Elasticsearch operations.

Imagine you created an index:

```text
products_v1
```

Later you realise:

- A field has the wrong type.
- Your mapping is poorly designed.
- You need a different analyzer.
- You need a new field structure.

Can you simply change every existing field mapping?

Not generally.

Many mapping changes are not permitted in place.

So what do we do?

Create a new index with the correct mapping and copy the documents.

This is called **reindexing**.

### Step 1: Create the new index

```json
PUT products_v2
{
  "mappings": {
    "properties": {
      "name": {
        "type": "text"
      },
      "price": {
        "type": "double"
      },
      "category": {
        "type": "keyword"
      }
    }
  }
}
```

### Step 2: Copy the documents

```json
POST _reindex
{
  "source": {
    "index": "products_v1"
  },
  "dest": {
    "index": "products_v2"
  }
}
```

### Step 3: Verify the result

```http
GET products_v2/_count
```

Compare document counts and verify important fields.

### Step 4: Switch application access

We'll learn aliases in Part 10.

For now, understand that we can redirect an application-facing name from the old index to the new one.

### Reindexing diagram

```text
              OLD INDEX
             products_v1
                  │
                  │ Reindex API
                  ▼
              NEW INDEX
             products_v2
                  │
                  │ Verify
                  ▼
          Application switches
                  │
                  ▼
             products_v2
```

### Important reindexing considerations

- Reindex does not automatically copy index settings and mappings.
- The destination index must be configured appropriately.
- Document IDs are normally preserved when copied.
- Transformations can be applied during reindexing.
- Reindexing across clusters requires additional remote-cluster configuration.
- Large reindex jobs should be monitored.
- Writes occurring during migration need a deliberate consistency strategy.

A simple copy is not automatically a zero-downtime migration.

We'll build a safer migration pattern later.

---

# 🏭 PART 04 — Data Transformation and Ingest Pipelines

## 4.1 Why transform data?

Imagine your application receives this document:

```json
{
  "customer": "AMAN SINGH",
  "price": "2500",
  "purchase_date": "21/12/2026",
  "city": "varanasi"
}
```

Problems:

- Customer name uses inconsistent uppercase formatting.
- Price is a string instead of a number.
- Date uses a format that may not match your intended mapping.
- City name is not normalised.

We want to transform it into:

```json
{
  "customer": "Aman Singh",
  "price": 2500,
  "purchase_date": "2026-12-21",
  "city": "Varanasi"
}
```

This process is called **data transformation**.

Transformation means changing incoming data into a more useful, consistent or structured format.

## 4.2 What is an ingest pipeline?

An ingest pipeline is a sequence of processors that transform documents before Elasticsearch indexes them.

Think of it like an airport security checkpoint. ✈️

```text
Incoming Document
       │
       ▼
   Processor 1
       │
       ▼
   Processor 2
       │
       ▼
   Processor 3
       │
       ▼
   Final Document
       │
       ▼
   Elasticsearch Index
```

Each processor performs a specific task.

The processors run in order.

The output of one processor becomes the input for the next.

## 4.3 Creating an ingest pipeline

Let's create a pipeline for product data.

```json
PUT _ingest/pipeline/product-cleanup
{
  "description": "Clean and prepare product documents",
  "processors": [
    {
      "uppercase": {
        "field": "brand"
      }
    },
    {
      "convert": {
        "field": "price",
        "type": "double"
      }
    },
    {
      "trim": {
        "field": "name"
      }
    }
  ]
}
```

Let's understand each processor.

### A. Uppercase processor

```json
{
  "uppercase": {
    "field": "brand"
  }
}
```

Changes text to uppercase.

Example:

```text
soundwave → SOUNDWAVE
```

### B. Convert processor

```json
{
  "convert": {
    "field": "price",
    "type": "double"
  }
}
```

Converts a compatible value to a specified type.

Example:

```text
"2500" → 2500.0
```

### C. Trim processor

```json
{
  "trim": {
    "field": "name"
  }
}
```

Removes leading and trailing whitespace.

Example:

```text
"   Laptop   " → "Laptop"
```

## 4.4 Using an ingest pipeline

Now index a document through the pipeline:

```http
POST products/_doc/1?pipeline=product-cleanup
```

```json
{
  "name": "   Wireless Headphones   ",
  "brand": "soundwave",
  "price": "2499"
}
```

The pipeline transforms the document before indexing.

## 4.5 Testing a pipeline with simulation

Never blindly deploy a pipeline.

First test it.

```json
POST _ingest/pipeline/product-cleanup/_simulate
{
  "docs": [
    {
      "_source": {
        "name": "   Wireless Headphones   ",
        "brand": "soundwave",
        "price": "2499"
      }
    }
  ]
}
```

The simulation API shows the transformed document without requiring you to insert it into your production index.

This is useful for debugging processors and verifying transformation logic.

## 4.6 Important ingest processors

Let's understand the processors commonly used in real systems.

| Processor | Purpose |
|---|---|
| `set` | Add or overwrite a field |
| `remove` | Remove a field |
| `rename` | Rename a field |
| `convert` | Convert field types |
| `uppercase` | Convert text to uppercase |
| `lowercase` | Convert text to lowercase |
| `trim` | Remove surrounding whitespace |
| `date` | Parse dates into Elasticsearch date values |
| `grok` | Extract structured fields from unstructured text |
| `dissect` | Extract fields using a defined delimiter pattern |
| `split` | Split a string into an array |
| `join` | Join array values into a string |
| `json` | Parse a JSON string into structured data |
| `script` | Execute custom transformation logic |
| `append` | Append a value to a field |
| `foreach` | Apply processing to array elements |
| `fail` | Stop processing with an error |
| `drop` | Discard the document |

### A. Set processor

Add a new field:

```json
{
  "set": {
    "field": "source",
    "value": "web-store"
  }
}
```

### B. Remove processor

Remove unwanted information:

```json
{
  "remove": {
    "field": "temporary_field"
  }
}
```

### C. Rename processor

```json
{
  "rename": {
    "field": "customer_name",
    "target_field": "customer.name"
  }
}
```

This changes the field's name and can create a nested object structure.

### D. Date processor

Suppose a log arrives with:

```text
21/12/2026 14:30:00
```

We want Elasticsearch to understand it as a date.

```json
{
  "date": {
    "field": "event_time",
    "formats": [
      "dd/MM/yyyy HH:mm:ss"
    ],
    "target_field": "@timestamp"
  }
}
```

Dates are important because Elasticsearch can use them for:

- Time-based filtering.
- Sorting.
- Date histogram aggregations.
- Time-series analytics.

### E. Grok processor

Logs often arrive as unstructured text.

Example:

```text
2026-12-21 14:30:00 ERROR Payment service failed
```

We want:

```json
{
  "timestamp": "2026-12-21 14:30:00",
  "level": "ERROR",
  "message": "Payment service failed"
}
```

Grok extracts structured fields from text using patterns.

Example:

```json
{
  "grok": {
    "field": "message",
    "patterns": [
      "%{TIMESTAMP_ISO8601:timestamp} %{LOGLEVEL:level} %{GREEDYDATA:description}"
    ]
  }
}
```

What are those strange names?

They are predefined Grok patterns.

- `TIMESTAMP_ISO8601` matches a common timestamp structure.
- `LOGLEVEL` matches common logging levels.
- `GREEDYDATA` captures the remaining text.

A custom Grok pattern can also be created when the built-in patterns don't match your log format.

### F. Dissect processor

Grok uses pattern matching.

Dissect uses known delimiters and positional extraction.

Suppose a log always follows:

```text
INFO|2026-12-21|Payment successful
```

A Dissect pattern can split it using the pipe delimiter.

```json
{
  "dissect": {
    "field": "message",
    "pattern": "%{level}|%{date}|%{description}"
  }
}
```

When should you choose which?

- Use Grok when the structure varies and pattern matching is required.
- Use Dissect when the structure is consistent and delimiter-based.

## 4.7 Pipeline error handling

What happens if a processor fails?

Elasticsearch can stop processing that document and return an ingestion error.

You can configure failure handling using:

- `on_failure` at pipeline or processor level.
- `ignore_failure` where appropriate.
- Failure processors such as `set` or `drop`.

Example:

```json
PUT _ingest/pipeline/safe-products
{
  "processors": [
    {
      "convert": {
        "field": "price",
        "type": "double",
        "on_failure": [
          {
            "set": {
              "field": "processing_error",
              "value": "Invalid price"
            }
          }
        ]
      }
    }
  ]
}
```

A failure strategy should be deliberate.

For example, silently discarding a payment event because its date is malformed may be unacceptable.

In financial or audit systems, preserve failed records in a controlled error-handling process.

## 4.8 Default and final pipelines

Elasticsearch supports different pipeline application strategies.

### Default pipeline

A default pipeline runs when a document is indexed without an explicitly specified pipeline.

### Final pipeline

A final pipeline runs after the request pipeline and cannot be bypassed by selecting another request pipeline.

This is useful when certain transformations or validation steps must always run.

Example index setting:

```json
PUT products
{
  "settings": {
    "index.default_pipeline": "product-cleanup",
    "index.final_pipeline": "mandatory-validation"
  }
}
```

The referenced pipelines must already exist.

Remember:

- Default pipeline: a default processing choice.
- Final pipeline: an additional final processing stage.

---

# 🧠 PART 05 — Data Enrichment

## 5.1 What is data enrichment?

Suppose a delivery company sends this event:

```json
{
  "order_id": "ORD101",
  "postal_code": "221001",
  "amount": 2500
}
```

We want to know the city and state.

But the incoming document doesn't contain that information.

We have another dataset:

```json
{
  "postal_code": "221001",
  "city": "Varanasi",
  "state": "Uttar Pradesh"
}
```

Can Elasticsearch add this information automatically?

Yes.

This is called **data enrichment**.

Data enrichment means adding useful information to incoming documents using another dataset.

## 5.2 Enrich policies

An enrich policy defines:

1. Which source index contains reference information.
2. Which field should be matched.
3. Which fields should be copied into incoming documents.

Let's create a lookup index.

```json
PUT postal-codes
{
  "mappings": {
    "properties": {
      "postal_code": {
        "type": "keyword"
      },
      "city": {
        "type": "keyword"
      },
      "state": {
        "type": "keyword"
      }
    }
  }
}
```

Insert reference data:

```json
PUT postal-codes/_doc/1
{
  "postal_code": "221001",
  "city": "Varanasi",
  "state": "Uttar Pradesh"
}
```

Create an enrich policy:

```json
PUT _enrich/policy/postal-lookup
{
  "match": {
    "indices": [
      "postal-codes"
    ],
    "match_field": "postal_code",
    "enrich_fields": [
      "city",
      "state"
    ]
  }
}
```

What does this mean?

- Search in `postal-codes`.
- Match the incoming document's postal code.
- Copy the city and state into the incoming document.

## 5.3 Execute the enrich policy

Creating the policy does not immediately prepare it for use.

We must execute it.

```http
POST _enrich/policy/postal-lookup/_execute
```

Execution builds the internal lookup structure used by the enrich processor.

If your source reference data changes, execute the policy again to refresh the prepared enrich data.

## 5.4 Use enrich processor

Create an ingest pipeline:

```json
PUT _ingest/pipeline/order-enrichment
{
  "processors": [
    {
      "enrich": {
        "policy_name": "postal-lookup",
        "field": "postal_code",
        "target_field": "location"
      }
    }
  ]
}
```

Now send an order:

```http
POST orders/_doc/1?pipeline=order-enrichment
```

```json
{
  "order_id": "ORD101",
  "postal_code": "221001",
  "amount": 2500
}
```

The resulting document can include:

```json
{
  "order_id": "ORD101",
  "postal_code": "221001",
  "amount": 2500,
  "location": {
    "postal_code": "221001",
    "city": "Varanasi",
    "state": "Uttar Pradesh"
  }
}
```

### Real-world applications

- Add product details to orders.
- Identify a service from an IP address.
- Add customer segments to transactions.
- Add geographical information to events.
- Attach vendor information to network logs.

### Enrichment versus database joins

A traditional relational database can perform joins at query time.

Elasticsearch enrichment commonly adds information during ingestion.

This means the resulting document contains a copy of the enriched information.

Advantages:

- Fast searches.
- Less need for runtime joins.
- Easier analytics over a single document.

Disadvantages:

- Enriched information can become outdated.
- Source changes may require policy re-execution and reprocessing.
- Duplicated information consumes storage.

Use enrichment when the benefit of search-ready documents outweighs the cost of maintaining duplicated data.

---

# 🔎 PART 06 — Advanced Search Operations

Module 01 introduced Query DSL.

Now we'll learn how to retrieve large result sets and perform more advanced calculations.

## 6.1 Sorting

Suppose a user searches for laptops and wants the cheapest first.

```json
GET products/_search
{
  "query": {
    "match": {
      "category": "laptop"
    }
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

`asc` means ascending.

`desc` means descending.

For keyword fields:

```json
"sort": [
  {
    "brand.keyword": {
      "order": "asc"
    }
  }
]
```

For numeric and date fields, sorting uses their mapped values.

Sorting by a `text` field is generally not appropriate; use a suitable keyword or numeric field.

## 6.2 Pagination

Imagine a search returns 1,000 products.

Showing all 1,000 on one screen would be unpleasant.

So we divide them into pages.

This is called pagination.

### A. From and size

```json
GET products/_search
{
  "from": 0,
  "size": 10
}
```

- `from`: Number of results to skip.
- `size`: Number of results to return.

Page 1:

```json
{
  "from": 0,
  "size": 10
}
```

Page 2:

```json
{
  "from": 10,
  "size": 10
}
```

Page 3:

```json
{
  "from": 20,
  "size": 10
}
```

Simple, right?

But deep pagination can become expensive.

By default, the normal result window is limited to 10,000 hits.

Why?

Because each shard must gather enough results for the requested offset and page size.

Large offsets increase memory and computation costs.

### B. Search after

For deep pagination, Elasticsearch supports `search_after`.

Instead of saying:

"Skip the first 50,000 results."

We say:

"Continue after the last result I received."

First request:

```json
GET products/_search
{
  "size": 2,
  "query": {
    "match_all": {}
  },
  "sort": [
    {
      "price": "asc"
    },
    {
      "product_id": "asc"
    }
  ]
}
```

The response includes sort values for each hit.

Example:

```json
{
  "sort": [
    1500,
    "P101"
  ]
}
```

For the next page, use the last hit's sort values:

```json
GET products/_search
{
  "size": 2,
  "query": {
    "match_all": {}
  },
  "search_after": [
    1500,
    "P101"
  ],
  "sort": [
    {
      "price": "asc"
    },
    {
      "product_id": "asc"
    }
  ]
}
```

The query and sort order must remain consistent.

The second sort field acts as a tie-breaker when prices are equal.

### C. Point in Time — PIT

What if documents are inserted or updated while we're retrieving page after page?

The result order may change.

A document might appear twice or be missed during pagination.

A **Point in Time** preserves a consistent view of the index for a period.

Create a PIT:

```http
POST products/_pit?keep_alive=1m
```

Elasticsearch returns a PIT ID.

Use it in searches:

```json
GET _search
{
  "size": 2,
  "pit": {
    "id": "YOUR_PIT_ID",
    "keep_alive": "1m"
  },
  "sort": [
    {
      "price": "asc"
    }
  ],
  "query": {
    "match_all": {}
  }
}
```

For subsequent pages, use:

- The same query.
- The same sort.
- The previous response's sort values.
- The latest PIT ID returned by Elasticsearch.

When finished, close the PIT:

```json
DELETE _pit
{
  "id": "YOUR_PIT_ID"
}
```

**Remember this decision:**

| Requirement | Approach |
|---|---|
| Small result sets | `from` + `size` |
| Deep pagination | `search_after` |
| Consistent deep pagination | PIT + `search_after` |
| Bulk extraction | Consider a suitable export or scroll-based workflow |

## 6.3 Source filtering

Sometimes we need only a few fields.

Returning an entire document wastes bandwidth.

Use `_source` filtering:

```json
GET products/_search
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

Now Elasticsearch returns only the selected source fields.

This is useful when building APIs that return small response objects.

## 6.4 Highlighting

Suppose a user searches:

```text
wireless headphones
```

We want the search results to visually highlight matching words.

Example:

```json
GET products/_search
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

The response may contain highlighted fragments:

```json
{
  "highlight": {
    "description": [
      "Premium <em>wireless</em> <em>headphones</em>"
    ]
  }
}
```

Your frontend can use the highlighted fragments to emphasise matching text.

Important security note:

Do not blindly render arbitrary highlighted HTML. Escape or safely sanitise output according to your frontend's rendering strategy.

## 6.5 Runtime fields

Imagine your existing documents contain:

```json
{
  "price": 2000,
  "discount": 200
}
```

You want to calculate the final price.

One option is to store a separate `final_price` field.

Another option is to calculate it at query time using a runtime field.

Example:

```json
GET products/_search
{
  "runtime_mappings": {
    "final_price": {
      "type": "double",
      "script": {
        "source": "emit(doc['price'].value - doc['discount'].value)"
      }
    }
  },
  "fields": [
    "final_price"
  ],
  "query": {
    "match_all": {}
  }
}
```

Runtime fields are fields evaluated at search time rather than necessarily being stored as ordinary indexed values.

### Why use runtime fields?

- Add a calculated field without immediately reindexing.
- Experiment with new data logic.
- Support temporary reporting requirements.
- Derive values from existing fields.

### What is the disadvantage?

The calculation may need to run during queries.

That can increase search cost.

For frequently used and performance-sensitive calculations, consider computing and indexing the value during ingestion.

## 6.6 Painless scripting

We already saw Painless in update operations.

Now let's understand where it is used.

Painless is Elasticsearch's scripting language.

It can be used in:

- Scripted updates.
- Runtime fields.
- Script queries.
- Script fields.
- Certain scoring operations.
- Ingest pipeline script processors.

Example calculated field:

```json
GET products/_search
{
  "script_fields": {
    "price_with_tax": {
      "script": {
        "source": "doc['price'].value * 1.18"
      }
    }
  }
}
```

This calculates a result for each returned document.

The result is not automatically saved back into `_source`.

### Script performance

Scripts can be useful, but don't write expensive scripts for every search without measuring their cost.

Prefer:

- Built-in queries.
- Indexed fields.
- Precomputed values.
- Doc values where appropriate.

Use scripts when the additional flexibility is worth the computational cost.

---

# 📊 PART 07 — Aggregations: The Analytics Engine

Now we're entering one of the most powerful parts of Elasticsearch.

Imagine our shopping platform has 10 million orders.

The business team asks:

- What is the total revenue?
- Which category sells the most?
- What is the average order value?
- How many orders happen every day?
- Which products have the highest sales?
- What percentage of customers return?

Searching individual documents is not enough.

We need analytics.

That's what **aggregations** are for.

## 7.1 What is an aggregation?

An aggregation summarises documents or calculates statistics over their values.

Think of a classroom.

There are 100 students.

The teacher asks:

- What is the average age?
- How many students are in each section?
- What is the highest score?
- How many students scored above 80?

Instead of reading every student's record manually, we calculate summaries.

Elasticsearch aggregations work in a similar way.

There are three major aggregation families:

```text
              AGGREGATIONS
                   │
       ┌───────────┼───────────┐
       ▼           ▼           ▼
     METRIC      BUCKET      PIPELINE
       │           │           │
   Calculate     Group       Analyse
   statistics   documents    results
```

## 7.2 Metric aggregations

Metric aggregations calculate numerical information from documents.

Let's use this dataset:

| Product | Category | Price |
|---|---|---:|
| Laptop | Electronics | 50000 |
| Phone | Electronics | 20000 |
| Keyboard | Accessories | 1500 |
| Mouse | Accessories | 800 |
| Monitor | Electronics | 12000 |

### A. Average aggregation

Calculate average price:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "average_price": {
      "avg": {
        "field": "price"
      }
    }
  }
}
```

Mathematics:

```text
Average = Sum of all values / Number of values

        = (50000 + 20000 + 1500 + 800 + 12000) / 5

        = 16860
```

Elasticsearch calculates this for us.

Why `"size": 0`?

Because we only need aggregation results, not individual search documents.

### B. Sum aggregation

Calculate total product value:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "total_price": {
      "sum": {
        "field": "price"
      }
    }
  }
}
```

### C. Min aggregation

Find the lowest price:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "minimum_price": {
      "min": {
        "field": "price"
      }
    }
  }
}
```

### D. Max aggregation

Find the highest price:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "maximum_price": {
      "max": {
        "field": "price"
      }
    }
  }
}
```

### E. Value Count

Count the number of indexed values:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "price_count": {
      "value_count": {
        "field": "price"
      }
    }
  }
}
```

Important:

`value_count` counts values, not necessarily unique documents.

A multi-valued field can contribute more than one value per document.

### F. Cardinality aggregation

Suppose you want to count unique brands.

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "unique_brands": {
      "cardinality": {
        "field": "brand.keyword"
      }
    }
  }
}
```

Cardinality means the number of distinct values.

For example:

```text
Brand values:

Apple
Samsung
Apple
Sony
Samsung
```

Unique brands:

```text
Apple
Samsung
Sony
```

Answer = 3.

Important: cardinality aggregation uses an approximate algorithm by default.

It is designed to estimate distinct counts efficiently, not necessarily produce an exact count.

### G. Stats aggregation

Instead of writing separate average, minimum, maximum and sum aggregations, we can use `stats`.

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "price_statistics": {
      "stats": {
        "field": "price"
      }
    }
  }
}
```

It returns:

- Count.
- Minimum.
- Maximum.
- Average.
- Sum.

### H. Extended Stats

Extended stats provide additional statistical measures, including variance and standard deviation.

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "price_extended_stats": {
      "extended_stats": {
        "field": "price"
      }
    }
  }
}
```

What is standard deviation?

It measures how spread out values are around their average.

Imagine two classrooms:

```text
Class A scores:
49, 50, 51

Class B scores:
10, 50, 90
```

Both have an average of 50.

But Class B has much greater variation.

Standard deviation helps describe that variation.

### I. Percentiles

Suppose you want to know the response time below which 95% of requests fall.

This is the 95th percentile, commonly called P95.

```json
GET server-logs/_search
{
  "size": 0,
  "aggs": {
    "response_percentiles": {
      "percentiles": {
        "field": "response_time",
        "percents": [
          50,
          90,
          95,
          99
        ]
      }
    }
  }
}
```

Why is P95 important?

Imagine your API response times:

```text
Most requests → 100 ms
Some requests → 300 ms
Few requests → 3000 ms
```

Average latency might look acceptable while a small group of users experiences very slow responses.

P95 helps expose this problem.

Common metrics:

- P50: Median.
- P90: 90th percentile.
- P95: 95th percentile.
- P99: 99th percentile.

### J. Percentile Ranks

Percentile ranks answer the opposite question.

Instead of asking:

"What is the P95 response time?"

We ask:

"What percentage of requests completed within 500 ms?"

```json
GET server-logs/_search
{
  "size": 0,
  "aggs": {
    "response_rank": {
      "percentile_ranks": {
        "field": "response_time",
        "values": [
          100,
          500,
          1000
        ]
      }
    }
  }
}
```

### K. Top Metrics

The `top_metrics` aggregation retrieves selected metric values from the document or documents ranked first by a specified sort.

Example:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "latest_product_price": {
      "top_metrics": {
        "metrics": {
          "field": "price"
        },
        "sort": {
          "updated_at": "desc"
        }
      }
    }
  }
}
```

This is useful when you want a field value from the most recently updated document in a group or aggregation context.

---

## 7.3 Bucket aggregations

Metric aggregations calculate values.

Bucket aggregations group documents.

Imagine a classroom:

```text
Students
   │
   ├── Section A
   ├── Section B
   └── Section C
```

Each section is a bucket.

Similarly, Elasticsearch creates buckets based on field values or conditions.

### A. Terms aggregation

Count products by category:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "products_by_category": {
      "terms": {
        "field": "category.keyword"
      }
    }
  }
}
```

Possible output:

```text
Electronics → 3
Accessories → 2
```

The number represents the document count in each bucket.

Important:

Terms aggregation returns only a limited number of buckets by default.

Use `size` to request more buckets.

For high-cardinality data, understand the cost of creating many buckets.

### B. Range aggregation

Group prices into ranges.

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "price_ranges": {
      "range": {
        "field": "price",
        "ranges": [
          {
            "to": 1000
          },
          {
            "from": 1000,
            "to": 10000
          },
          {
            "from": 10000
          }
        ]
      }
    }
  }
}
```

Conceptually:

```text
Price < 1000       → Budget
1000 to 10000      → Mid-range
Price >= 10000     → Premium
```

Range boundaries are important:

- `from` is inclusive.
- `to` is exclusive.

### C. Histogram aggregation

A histogram groups numeric values into regular intervals.

Example:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "price_histogram": {
      "histogram": {
        "field": "price",
        "interval": 5000
      }
    }
  }
}
```

It groups prices into buckets such as:

```text
0–5000
5000–10000
10000–15000
...
```

This is useful for price distribution charts.

### D. Date Histogram aggregation

A date histogram groups documents by time intervals.

Example:

```json
GET orders/_search
{
  "size": 0,
  "aggs": {
    "orders_per_day": {
      "date_histogram": {
        "field": "@timestamp",
        "calendar_interval": "day"
      }
    }
  }
}
```

Possible intervals:

- Minute.
- Hour.
- Day.
- Week.
- Month.
- Quarter.
- Year.

There are two important interval concepts:

**Calendar intervals** follow calendar boundaries.

For example, a calendar month may contain 28, 29, 30 or 31 days.

**Fixed intervals** represent fixed durations.

For example:

```json
"fixed_interval": "24h"
```

A fixed 24-hour duration is not always equivalent to a local calendar day when daylight-saving transitions matter.

Use a `time_zone` when bucket boundaries should follow a particular timezone.

### E. Filters aggregation

Sometimes we want to group documents using a specific query condition.

Example:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "available_products": {
      "filter": {
        "term": {
          "available": true
        }
      }
    }
  }
}
```

This creates a bucket containing matching documents.

### F. Filters aggregation with multiple buckets

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "product_status": {
      "filters": {
        "filters": {
          "available": {
            "term": {
              "available": true
            }
          },
          "unavailable": {
            "term": {
              "available": false
            }
          }
        }
      }
    }
  }
}
```

Now we get separate buckets for available and unavailable products.

### G. Nested aggregation

Remember nested mappings from Module 01?

Suppose a product has several resellers:

```json
{
  "product": "Laptop",
  "resellers": [
    {
      "name": "Store A",
      "price": 50000
    },
    {
      "name": "Store B",
      "price": 48000
    }
  ]
}
```

If `resellers` uses the `nested` mapping type, a nested aggregation allows us to analyse those nested documents correctly.

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "reseller_data": {
      "nested": {
        "path": "resellers"
      },
      "aggs": {
        "average_reseller_price": {
          "avg": {
            "field": "resellers.price"
          }
        }
      }
    }
  }
}
```

A nested aggregation changes the aggregation context to nested documents.

This is necessary to preserve the relationship between fields inside nested objects.

### H. Missing aggregation

Find documents where a field has no indexed value:

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "products_without_brand": {
      "missing": {
        "field": "brand.keyword"
      }
    }
  }
}
```

This is useful for data-quality analysis.

---

## 7.4 Combining aggregations

Now the fun begins. 😄

We don't have to run one aggregation at a time.

We can combine them.

Suppose we want:

- Product count per category.
- Average price per category.
- Maximum price per category.

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "categories": {
      "terms": {
        "field": "category.keyword"
      },
      "aggs": {
        "average_price": {
          "avg": {
            "field": "price"
          }
        },
        "maximum_price": {
          "max": {
            "field": "price"
          }
        }
      }
    }
  }
}
```

What's happening?

```text
              PRODUCTS
                  │
                  ▼
          GROUP BY CATEGORY
                  │
          ┌───────┴───────┐
          ▼               ▼
      ELECTRONICS      ACCESSORIES
          │               │
      ┌───┴───┐       ┌───┴───┐
      ▼       ▼       ▼       ▼
    AVG     MAX     AVG     MAX
```

This is called a **sub-aggregation**.

A sub-aggregation is an aggregation performed inside the context of another bucket aggregation.

### Multi-level aggregations

We can go even deeper.

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "categories": {
      "terms": {
        "field": "category.keyword"
      },
      "aggs": {
        "brands": {
          "terms": {
            "field": "brand.keyword"
          },
          "aggs": {
            "average_price": {
              "avg": {
                "field": "price"
              }
            }
          }
        }
      }
    }
  }
}
```

Conceptually:

```text
Category
   │
   ├── Electronics
   │       │
   │       ├── Apple
   │       │      └── Average Price
   │       │
   │       └── Samsung
   │              └── Average Price
   │
   └── Accessories
           │
           └── Logitech
                  └── Average Price
```

This is the foundation of multi-dimensional analytics.

---

## 7.5 Pipeline aggregations

Now imagine we've already calculated daily revenue.

We want to calculate the difference between consecutive days.

Should we retrieve every document again?

No.

Pipeline aggregations work on the output of other aggregations.

They process aggregation results rather than directly aggregating document fields.

### A. Derivative aggregation

Calculate the difference between consecutive bucket values.

```json
GET orders/_search
{
  "size": 0,
  "aggs": {
    "daily_revenue": {
      "date_histogram": {
        "field": "@timestamp",
        "calendar_interval": "day"
      },
      "aggs": {
        "revenue": {
          "sum": {
            "field": "amount"
          }
        },
        "revenue_change": {
          "derivative": {
            "buckets_path": "revenue"
          }
        }
      }
    }
  }
}
```

Suppose daily revenue is:

```text
Monday    → 1000
Tuesday   → 1500
Wednesday → 1200
```

Derivative:

```text
Monday    → No previous bucket
Tuesday   → +500
Wednesday → -300
```

This helps identify increasing or decreasing trends.

### B. Moving Average

A moving average calculates an average across a sliding window of bucket values.

Imagine daily revenue:

```text
Day 1 → 100
Day 2 → 200
Day 3 → 300
Day 4 → 400
```

A window of 2 produces averages over consecutive pairs:

```text
Day 2 → (100 + 200) / 2 = 150
Day 3 → (200 + 300) / 2 = 250
Day 4 → (300 + 400) / 2 = 350
```

This helps smooth short-term fluctuations.

### C. Cumulative Sum

Calculate a running total.

```text
Day 1 → 100
Day 2 → 200
Day 3 → 300
```

Cumulative sum:

```text
Day 1 → 100
Day 2 → 300
Day 3 → 600
```

Example:

```json
GET orders/_search
{
  "size": 0,
  "aggs": {
    "daily_sales": {
      "date_histogram": {
        "field": "@timestamp",
        "calendar_interval": "day"
      },
      "aggs": {
        "revenue": {
          "sum": {
            "field": "amount"
          }
        },
        "running_revenue": {
          "cumulative_sum": {
            "buckets_path": "revenue"
          }
        }
      }
    }
  }
}
```

### D. Bucket Script

A bucket script performs a calculation using metrics from the current bucket.

Example: calculate profit margin.

```text
Profit Margin = (Profit / Revenue) × 100
```

A simplified aggregation:

```json
GET orders/_search
{
  "size": 0,
  "aggs": {
    "category_sales": {
      "terms": {
        "field": "category.keyword"
      },
      "aggs": {
        "revenue": {
          "sum": {
            "field": "revenue"
          }
        },
        "profit": {
          "sum": {
            "field": "profit"
          }
        },
        "profit_margin": {
          "bucket_script": {
            "buckets_path": {
              "p": "profit",
              "r": "revenue"
            },
            "script": "params.r > 0 ? (params.p / params.r) * 100 : 0"
          }
        }
      }
    }
  }
}
```

### E. Bucket Selector

A bucket selector filters aggregation buckets based on a script condition.

Example:

Only show categories whose revenue is greater than 100,000.

```json
"high_revenue_categories": {
  "bucket_selector": {
    "buckets_path": {
      "revenue": "revenue"
    },
    "script": "params.revenue > 100000"
  }
}
```

It works on buckets already produced by another aggregation.

---

## 7.6 Query filtering versus aggregation filtering

This distinction is important.

Suppose we want to calculate average price only for available products.

### Method 1: Query-level filtering

```json
GET products/_search
{
  "size": 0,
  "query": {
    "term": {
      "available": true
    }
  },
  "aggs": {
    "average_price": {
      "avg": {
        "field": "price"
      }
    }
  }
}
```

All aggregations operate on the matching documents.

### Method 2: Filter aggregation

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "available_products": {
      "filter": {
        "term": {
          "available": true
        }
      },
      "aggs": {
        "average_price": {
          "avg": {
            "field": "price"
          }
        }
      }
    }
  }
}
```

This creates a filtered aggregation bucket.

Use query-level filtering when the entire aggregation request should use the same filtered dataset.

Use filter aggregations when you need multiple different filtered summaries in one request.

## 7.7 Aggregation performance and accuracy

Aggregations are powerful, but they can be expensive.

Understand these important concepts:

**Fielddata:** An in-memory structure that can be used for sorting and aggregations on text fields, but enabling it on high-cardinality text fields can consume significant memory. Prefer keyword multi-fields for ordinary term aggregations.

**Cardinality:** Counts distinct values approximately by default.

**Shard-level execution:** Aggregations are distributed across shards, and some bucket aggregations merge shard-level results. This can affect accuracy for certain distributed terms aggregations.

**Bucket explosion:** Creating too many nested buckets can consume substantial memory and hit the `search.max_buckets` limit.

**High cardinality:** A field with millions of unique values can create expensive grouping operations.

Good engineering practices:

- Aggregate on suitable field types.
- Filter documents before aggregation when possible.
- Limit bucket counts.
- Avoid unnecessary nested aggregation levels.
- Test against realistic data volumes.
- Monitor query latency and memory consumption.

---

# 🧮 PART 08 — Advanced Analytics Concepts

## 8.1 Transforms

Suppose you have millions of raw order documents.

Your dashboard repeatedly needs:

- Total sales per customer.
- Average order value.
- Number of orders per customer.

You could calculate these repeatedly at query time.

But what if you want a separate summarised dataset?

That's where Elasticsearch transforms come in.

A **transform** creates a destination index containing summarised or pivoted data from a source index.

Imagine:

```text
RAW ORDERS
    │
    ├── Customer A → 1000
    ├── Customer A → 2000
    ├── Customer B → 1500
    └── Customer A → 500
          │
          ▼
       TRANSFORM
          │
          ▼
CUSTOMER SUMMARY
    │
    ├── Customer A
    │      Total = 3500
    │      Orders = 3
    │
    └── Customer B
           Total = 1500
           Orders = 1
```

### Pivot transform

A pivot transform groups source documents by selected fields and calculates aggregations.

Example:

```json
PUT _transform/customer-sales
{
  "source": {
    "index": "orders"
  },
  "dest": {
    "index": "customer-sales-summary"
  },
  "pivot": {
    "group_by": {
      "customer_id": {
        "terms": {
          "field": "customer_id"
        }
      }
    },
    "aggregations": {
      "total_sales": {
        "sum": {
          "field": "amount"
        }
      },
      "order_count": {
        "value_count": {
          "field": "order_id"
        }
      }
    }
  }
}
```

Start it:

```http
POST _transform/customer-sales/_start
```

A transform can run continuously or in a batch-oriented manner, depending on its configuration.

### Pivot versus latest transform

**Pivot transform:** Groups documents and calculates summaries.

**Latest transform:** Keeps the most recent document for each unique key or combination of keys.

For example, you may want the latest device status for each device ID.

### When should we use transforms?

- Customer analytics.
- Device summaries.
- Sales reporting.
- Daily or monthly summaries.
- Preparing data for dashboards.

A transform creates another index, so remember to manage its storage and lifecycle.

## 8.2 Continuous aggregates versus transforms

Don't confuse Elasticsearch transforms with a database's continuous aggregate feature.

They solve related but different problems.

Transforms create a destination index containing grouped or latest-document results.

Elasticsearch aggregations calculate summaries during searches.

A transform is useful when a repeatedly used summary deserves its own maintained dataset.

## 8.3 ES|QL Fundamentals

Elasticsearch also provides a query language called **ES|QL**.

Instead of writing a JSON Query DSL request, you can express data analysis through a pipeline of commands.

Think of it like an assembly line:

```text
SOURCE
  │
  ▼
FILTER
  │
  ▼
CALCULATE
  │
  ▼
GROUP
  │
  ▼
SORT
  │
  ▼
RESULT
```

Each command receives the output of the previous command.

### A. FROM

Select a data source:

```text
FROM products
```

### B. WHERE

Filter documents:

```text
FROM products
| WHERE price > 1000
```

This is similar to a SQL `WHERE` clause.

### C. KEEP

Keep selected columns:

```text
FROM products
| KEEP name, price, category
```

### D. DROP

Remove selected columns:

```text
FROM products
| DROP internal_note
```

### E. SORT

Sort results:

```text
FROM products
| SORT price DESC
```

### F. LIMIT

Limit the number of returned rows:

```text
FROM products
| LIMIT 10
```

### G. EVAL

Create calculated columns:

```text
FROM products
| EVAL final_price = price - discount
```

This creates a calculated column in the query result.

It does not automatically update the original indexed documents.

### H. STATS

Calculate aggregations:

```text
FROM products
| STATS average_price = AVG(price)
```

Group by category:

```text
FROM products
| STATS average_price = AVG(price) BY category
```

### I. Complete ES|QL example

```text
FROM products
| WHERE available == true
| EVAL final_price = price - discount
| STATS
    average_price = AVG(final_price),
    product_count = COUNT(*)
  BY category
| SORT average_price DESC
| LIMIT 10
```

Read it like a sentence:

1. Read products.
2. Keep available products.
3. Calculate final price.
4. Group by category.
5. Calculate average price and product count.
6. Sort by average price.
7. Return the first 10 rows.

### ES|QL versus Query DSL

| Query DSL | ES\|QL |
|---|---|
| JSON-based request structure | Piped query syntax |
| Excellent for application search APIs | Excellent for interactive analysis |
| Supports detailed search configuration | Provides data processing commands |
| Uses query and aggregation structures | Uses commands such as WHERE, EVAL and STATS |

Both are useful.

Do not assume ES|QL replaces every Query DSL capability.

Choose the interface that best fits the task.

---

# 🏗️ PART 09 — Index Templates

## 9.1 The problem

Imagine your application creates a new index every day:

```text
orders-2026-12-19
orders-2026-12-20
orders-2026-12-21
orders-2026-12-22
```

Every index needs:

- Similar mappings.
- Similar settings.
- Similar analyzers.
- Similar shard configuration.

Should we manually configure each index?

Absolutely not.

That would be repetitive and error-prone.

We need automation.

This is where **index templates** come in.

## 9.2 What is an index template?

An index template is a reusable configuration that Elasticsearch applies when a matching index or data stream is created.

Example:

```json
PUT _index_template/orders-template
{
  "index_patterns": [
    "orders-*"
  ],
  "template": {
    "settings": {
      "number_of_shards": 1
    },
    "mappings": {
      "properties": {
        "order_id": {
          "type": "keyword"
        },
        "amount": {
          "type": "double"
        },
        "@timestamp": {
          "type": "date"
        }
      }
    }
  }
}
```

Now create:

```http
PUT orders-2026-12-21
```

Elasticsearch applies the matching template configuration.

## 9.3 Component templates

Imagine several templates share the same mapping.

Instead of repeating the mapping everywhere, we can create reusable components.

These are called **component templates**.

Example:

```json
PUT _component_template/common-order-mappings
{
  "template": {
    "mappings": {
      "properties": {
        "order_id": {
          "type": "keyword"
        },
        "amount": {
          "type": "double"
        },
        "@timestamp": {
          "type": "date"
        }
      }
    }
  }
}
```

Now create an index template that uses it:

```json
PUT _index_template/orders-template
{
  "index_patterns": [
    "orders-*"
  ],
  "composed_of": [
    "common-order-mappings"
  ],
  "template": {
    "settings": {
      "number_of_shards": 1
    }
  }
}
```

### Why component templates?

They encourage reuse.

For example:

```text
                  COMPONENT TEMPLATES
                          │
             ┌────────────┼────────────┐
             ▼            ▼            ▼
         Mappings      Settings     Aliases
             │            │            │
             └────────────┼────────────┘
                          ▼
                   INDEX TEMPLATE
                          │
                          ▼
                    NEW INDEX
```

## 9.4 Template priority

What if multiple index templates match the same index name?

Elasticsearch uses template priority to determine the winning composable index template.

A higher priority takes precedence over a lower-priority matching template.

Component templates are then composed according to the template configuration.

Don't create overlapping templates without understanding their precedence.

## 9.5 Simulating templates

Before relying on a template, test the result.

```http
POST _index_template/_simulate/orders-template
```

You can also simulate the configuration that would apply to a proposed index name using the corresponding simulation API.

This helps identify:

- Incorrect mappings.
- Unexpected settings.
- Template conflicts.
- Missing components.

---

# 🔀 PART 10 — Aliases and Zero-Downtime Migration

## 10.1 What is an alias?

An alias is a logical name that points to one or more indices or data streams.

Think of it like a nickname.

Your real index:

```text
products_v1
```

Application-facing alias:

```text
products
```

Your application communicates with:

```text
products
```

It doesn't need to know the physical index name.

```text
Application
     │
     ▼
  products
   ALIAS
     │
     ▼
products_v1
   INDEX
```

## 10.2 Create an alias

```json
POST _aliases
{
  "actions": [
    {
      "add": {
        "index": "products_v1",
        "alias": "products"
      }
    }
  ]
}
```

Now search:

```http
GET products/_search
```

Elasticsearch resolves the alias to the underlying index.

## 10.3 Switch an alias

Suppose we created:

```text
products_v1
products_v2
```

We want the application to start using version 2.

We can remove and add aliases in one atomic aliases request:

```json
POST _aliases
{
  "actions": [
    {
      "remove": {
        "index": "products_v1",
        "alias": "products"
      }
    },
    {
      "add": {
        "index": "products_v2",
        "alias": "products"
      }
    }
  ]
}
```

The application continues using:

```text
products
```

But the alias now points to the new index.

This avoids changing every application request to use a different physical index name.

## 10.4 Write aliases

An alias can point to multiple indices.

But when writing through an alias, Elasticsearch needs to know which index should receive the write.

A write index solves this.

Example:

```json
POST _aliases
{
  "actions": [
    {
      "add": {
        "index": "products_v2",
        "alias": "products",
        "is_write_index": true
      }
    }
  ]
}
```

Now `products` has an explicit write index.

## 10.5 A realistic migration strategy

Imagine an application that receives continuous product updates.

We want to migrate from `products_v1` to `products_v2` without losing changes.

A robust strategy may look like this:

```text
             OLD INDEX
            products_v1
                 │
                 ▼
          Initial Reindex
                 │
                 ▼
             NEW INDEX
            products_v2
                 │
                 ▼
       Catch up concurrent writes
                 │
                 ▼
          Verify consistency
                 │
                 ▼
        Atomic Alias Switch
                 │
                 ▼
           NEW APPLICATION
              TARGET
```

But how do we catch up concurrent writes?

That depends on the architecture.

Possible approaches include:

- Briefly pause writes during the final migration.
- Dual-write with carefully designed idempotency and consistency handling.
- Replay changes from an event log or change-data-capture system.
- Use an application-specific migration mechanism.

Do not assume a single `_reindex` request automatically captures writes arriving after the reindex process starts.

---

# 📡 PART 11 — Data Streams

## 11.1 The problem with continuously arriving data

Imagine a server generates 10,000 log events every minute.

New data keeps arriving.

We don't want to manually create a new index every time the old one grows.

We need a system designed for continuously generated, time-based data.

That's what **data streams** provide.

A data stream is a logical resource backed by multiple hidden indices.

It is designed primarily for append-only time-series data such as:

- Logs.
- Metrics.
- Events.
- Application telemetry.
- Security events.

## 11.2 Data stream architecture

```text
                 APPLICATION
                      │
                      ▼
                 DATA STREAM
                  logs-app
                      │
          ┌───────────┼───────────┐
          ▼           ▼           ▼
      Backing       Backing     Backing
      Index 1       Index 2     Index 3
          │           │           │
          ▼           ▼           ▼
       Older        Middle       Newest
       Events       Events       Events
                                  │
                                  ▼
                              WRITE INDEX
```

The application writes to the data stream name.

Elasticsearch routes new documents to the current write backing index.

## 11.3 Data stream requirements

A data stream generally requires:

1. An index template matching its name.
2. A template configured for data streams.
3. A timestamp field, normally `@timestamp`.
4. A mapping suitable for the incoming documents.

Example template:

```json
PUT _index_template/logs-app-template
{
  "index_patterns": [
    "logs-app-*"
  ],
  "data_stream": {},
  "template": {
    "mappings": {
      "properties": {
        "@timestamp": {
          "type": "date"
        },
        "level": {
          "type": "keyword"
        },
        "message": {
          "type": "text"
        }
      }
    }
  }
}
```

Create the stream:

```http
PUT _data_stream/logs-app-production
```

The matching template must be available.

## 11.4 Insert data into a data stream

```http
POST logs-app-production/_doc
```

```json
{
  "@timestamp": "2026-12-21T10:30:00Z",
  "level": "ERROR",
  "message": "Payment service unavailable"
}
```

Search:

```http
GET logs-app-production/_search
```

You don't need to manually choose the backing index.

## 11.5 Rollover

Suppose the current backing index becomes too large.

We want Elasticsearch to start writing to a new backing index.

This is called **rollover**.

Conceptually:

```text
Before rollover:

logs-app
    │
    ▼
Backing Index 000001
    │
    ▼
New documents


After rollover:

logs-app
    │
    ├── Backing Index 000001
    │
    └── Backing Index 000002  ← New write index
```

Rollover can be triggered through configured conditions such as age or size.

Example:

```http
POST logs-app-production/_rollover
```

The actual rollover conditions can be managed through lifecycle configuration.

## 11.6 Data stream versus normal index

| Feature | Normal Index | Data Stream |
|---|---|---|
| Main purpose | General document storage | Time-series and append-only data |
| Backing indices | One physical index | Multiple backing indices |
| Writes | Directly to index | Routed to current write index |
| Rollover | Possible with aliases and APIs | Built into data stream workflow |
| Time-series management | Manual or configured separately | Designed for time-series management |
| Typical examples | Products, users | Logs, metrics, events |

### Can we update or delete data stream documents?

Yes, with restrictions and the appropriate backing-index operations.

A data stream is designed for append-only ingestion, not arbitrary in-place updates through the stream abstraction.

For updates and deletes, operations may need to target the relevant backing index.

Use the correct resource and operation for the task.

---

# ⏳ PART 12 — Index Lifecycle Management (ILM)

## 12.1 Why lifecycle management matters

Imagine your application has collected logs for five years.

Do you need every log on your fastest storage forever?

Probably not.

Older data may be accessed less frequently.

Some data may need to be retained for a fixed period.

Some data may eventually need to be deleted.

Manually moving and deleting indices is tedious.

**Index Lifecycle Management (ILM)** automates the lifecycle of indices and data streams in supported Elasticsearch deployments.

## 12.2 ILM lifecycle phases

The traditional ILM lifecycle includes:

```text
          HOT
           │
           ▼
          WARM
           │
           ▼
          COLD
           │
           ▼
         FROZEN
           │
           ▼
         DELETE
```

Let's understand each.

### A. Hot phase

Hot data is actively written and frequently accessed.

Example:

Today's application logs.

Typical requirements:

- High write performance.
- Fast search.
- Suitable CPU and storage.
- Active indexing.

### B. Warm phase

Warm data is older and receives fewer updates.

It may still be searched regularly.

Example:

Logs from last week.

Possible actions include:

- Read-only settings.
- Shrinking indices where appropriate.
- Moving data to suitable nodes.

### C. Cold phase

Cold data is accessed less frequently.

It can use lower-cost storage.

Search may be slower depending on the storage architecture.

### D. Frozen phase

Frozen data is retained for infrequent access at lower storage cost.

Searchable snapshots can support this use case.

This is an advanced storage strategy, not simply a synonym for deleting data.

### E. Delete phase

When the retention period expires, the index is deleted according to the policy.

Important:

Lifecycle phases are not mandatory steps that every policy must use.

A policy can use the phases appropriate for its requirements.

## 12.3 Creating an ILM policy

Example policy:

```json
PUT _ilm/policy/logs-lifecycle
{
  "policy": {
    "phases": {
      "hot": {
        "actions": {
          "rollover": {
            "max_primary_shard_size": "50gb",
            "max_age": "1d"
          }
        }
      },
      "delete": {
        "min_age": "30d",
        "actions": {
          "delete": {}
        }
      }
    }
  }
}
```

Let's understand:

- `hot`: Active storage phase.
- `rollover`: Create a new write index when a condition is reached.
- `max_primary_shard_size`: Rollover condition based on primary shard size.
- `max_age`: Rollover condition based on age.
- `delete`: Retention cleanup phase.
- `min_age`: Minimum age before entering that phase.

The policy must be attached through the relevant index template or index configuration.

## 12.4 ILM policy versus data stream lifecycle

These are related but not identical.

**ILM** provides a flexible index lifecycle mechanism, including phase-based management.

**Data stream lifecycle** provides lifecycle management specifically for data streams through its own supported configuration.

Which one should you use?

It depends on:

- Your deployment type.
- Your Elasticsearch version.
- Storage architecture.
- Retention requirements.
- Whether you need advanced phase-based management.

Do not assume every lifecycle feature is available in every Elasticsearch deployment type.

## 12.5 Monitoring lifecycle progress

Use:

```http
GET logs-app-production/_ilm/explain
```

This helps inspect lifecycle status and identify why an index may not have progressed as expected.

Common problems:

- Incorrect policy configuration.
- Missing rollover alias configuration for a conventional rollover setup.
- Rollover conditions not yet met.
- Incompatible node tiers.
- Allocation problems.
- Lifecycle action failures.

---

# 💾 PART 13 — Snapshots and Recovery

## 13.1 Why backups matter

Imagine your cluster stores 50 million customer activity records.

One day:

- A developer deletes an index.
- A storage system fails.
- An accidental migration damages data.
- A security incident affects the cluster.

What happens?

Without backups, recovery may be impossible or very expensive.

A **snapshot** is a backup of Elasticsearch data and relevant cluster metadata.

## 13.2 Snapshot repositories

A snapshot repository is the location where Elasticsearch stores snapshot data.

Depending on your deployment and configuration, repositories may use supported storage systems such as:

- Shared filesystem.
- Cloud object storage.
- Other supported repository backends.

The repository must be registered and configured correctly.

A repository is not just an ordinary folder that you can freely copy while Elasticsearch is running.

Use Elasticsearch's snapshot APIs.

## 13.3 Snapshot lifecycle

```text
           ELASTICSEARCH
                 │
                 ▼
          CREATE SNAPSHOT
                 │
                 ▼
         SNAPSHOT REPOSITORY
                 │
                 ▼
             BACKUP
                 │
          Disaster occurs
                 │
                 ▼
          RESTORE SNAPSHOT
                 │
                 ▼
          RECOVERED DATA
```

Example snapshot API pattern:

```http
PUT _snapshot/my_repository/snapshot_2026_12_21
```

A snapshot can include selected indices and relevant metadata, depending on the request.

## 13.4 Restore a snapshot

Example:

```http
POST _snapshot/my_repository/snapshot_2026_12_21/_restore
```

You can restore selected indices or use rename options when appropriate.

Be careful when restoring into a cluster containing existing indices with the same names.

A restore plan should account for:

- Index conflicts.
- Cluster compatibility.
- Required repository access.
- Security permissions.
- Available disk capacity.
- Recovery time.

## 13.5 Snapshot Lifecycle Management

Snapshot Lifecycle Management (SLM) automates snapshot creation and retention.

Instead of manually creating backups every day, you can configure:

- Snapshot schedule.
- Repository.
- Index selection.
- Retention limits.

Example use case:

```text
Every day:
    Create backup

Keep:
    Last 7 daily snapshots

Periodically:
    Verify recovery procedure
```

A backup that has never been restored successfully is not a proven recovery strategy.

**Production rule:** Test restoration regularly.

---

# ⚡ PART 14 — Production Performance Engineering

Now let's move from learning APIs to thinking like a backend engineer.

A system working with 100 documents is not necessarily ready for 100 million documents.

We need to understand performance.

## 14.1 Shard sizing

A shard is a Lucene index hosted as a unit within Elasticsearch.

Remember:

- Primary shards hold the original shard copies.
- Replica shards provide additional copies.
- Elasticsearch distributes shard copies across nodes according to allocation rules.

Too many shards can create overhead.

Too few oversized shards can create other operational challenges.

There is no universal ideal shard size.

Choose based on:

- Data volume.
- Query workload.
- Indexing rate.
- Retention period.
- Node capacity.
- Recovery requirements.

Measure with realistic workloads.

## 14.2 Bulk ingestion optimisation

For large ingestion jobs:

- Use Bulk API.
- Tune batch size.
- Avoid excessive refreshes.
- Monitor indexing pressure.
- Use appropriate concurrency.
- Retry transient failures carefully.

Do not blindly increase concurrent bulk requests.

Too much concurrency can overload coordinating and data nodes.

## 14.3 Search performance

Common techniques:

1. Filter early.
2. Use appropriate mappings.
3. Avoid expensive wildcard patterns when possible.
4. Limit returned fields.
5. Use suitable pagination.
6. Avoid unnecessary scripts.
7. Avoid huge aggregation bucket counts.
8. Use a sensible shard layout.
9. Benchmark realistic queries.

## 14.4 Query cache concepts

Elasticsearch has multiple caching mechanisms.

One important mechanism is the **node query cache**.

It can cache eligible filter-context results for reuse.

It does not simply cache every complete search response.

Cache behaviour depends on query structure, eligibility, segment state and other factors.

Don't assume that repeating a query always makes it free.

## 14.5 Index sorting

Index sorting allows documents within Lucene segments to be sorted according to configured fields at indexing time.

This can help certain search workloads that repeatedly use the same sort order.

However:

- It adds indexing and merge considerations.
- It must be configured before the index is created.
- It doesn't replace ordinary query sorting in every scenario.

Use it only when the workload justifies the trade-off.

## 14.6 Slow logs

How do we identify slow searches?

Elasticsearch supports search slow logs.

Slow logs can record queries or fetch operations that exceed configured thresholds.

They help answer:

- Which query is slow?
- Which index is involved?
- How much time is spent?
- Is the problem consistent or intermittent?

Avoid setting thresholds too aggressively or logging excessive information.

## 14.7 Profile API

The Profile API provides detailed information about query execution.

Example:

```json
GET products/_search
{
  "profile": true,
  "query": {
    "match": {
      "name": "wireless headphones"
    }
  }
}
```

It can reveal execution details for query components.

But profiling itself adds overhead.

Use it for diagnosis, not as a default setting for every production search.

## 14.8 Cluster monitoring

Useful APIs:

```http
GET _cluster/health
```

Overall cluster health.

```http
GET _cat/nodes?v
```

Node information.

```http
GET _cat/shards?v
```

Shard distribution.

```http
GET _nodes/stats
```

Node statistics.

```http
GET _cat/indices?v
```

Index statistics.

```http
GET _cluster/pending_tasks
```

Pending cluster-state tasks.

```http
GET _cat/thread_pool?v
```

Thread-pool information.

Monitoring should include:

- CPU usage.
- Heap usage.
- Garbage collection.
- Disk capacity.
- Search latency.
- Indexing throughput.
- Rejected requests.
- Shard health.
- Recovery activity.

## 14.9 Understanding cluster health

Three common health states:

| State | Meaning |
|---|---|
| Green | All primary and replica shards are allocated |
| Yellow | All primary shards are allocated, but some replicas are not |
| Red | At least one primary shard is not allocated |

A yellow cluster is not necessarily unusable, but it has reduced redundancy.

A red cluster indicates that some data may not be available for search or indexing.

Always investigate the underlying allocation reason.

---

# 🔐 PART 15 — Production Security and Reliability

## 15.1 Authentication

Authentication answers:

**Who are you?**

For example:

- Application service.
- Administrator.
- Monitoring system.
- Human user.

Modern Elasticsearch distributions include security features such as authentication and role-based access control.

## 15.2 Authorization

Authorization answers:

**What are you allowed to do?**

Example:

```text
Analytics User:
    Read analytics indices

Application Service:
    Index order documents

Administrator:
    Manage cluster configuration
```

Use the principle of least privilege.

This means each identity receives only the permissions necessary for its job.

## 15.3 Role-based access control

Elasticsearch supports roles and privileges.

A role can grant permissions over specific indices and operations.

For example, an analytics service may need read access but should not be allowed to delete product data.

Avoid using a superuser account inside normal application code.

## 15.4 TLS encryption

TLS protects network communication.

Without transport encryption, data moving across a network may be exposed to interception.

Use secure connections for:

- Client-to-cluster traffic.
- Node-to-node communication.
- External integrations.

## 15.5 API keys

API keys provide an authentication mechanism for applications and integrations.

They should be:

- Granted only necessary privileges.
- Stored securely.
- Rotated according to operational policy.
- Revoked when no longer needed.

Never commit secrets to GitHub.

## 15.6 Reliability principles

A production Elasticsearch system should consider:

- Replica allocation.
- Backup and restore.
- Node failure.
- Disk pressure.
- Memory pressure.
- Network partitions.
- Recovery procedures.
- Monitoring and alerting.
- Disaster recovery.

Remember:

**High availability is not the same as backup.**

Replicas help with certain node failures.

Snapshots help recover data from a broader range of incidents.

Both serve different purposes.

---

# 🧪 PART 16 — Complete Hands-On Industry Project

# 🛒 Project: Product Search and Sales Analytics Engine

Now we'll combine the concepts.

Imagine we're building the backend data engine for an e-commerce platform.

Our system must:

1. Store product information.
2. Clean incoming documents.
3. Enrich product records.
4. Support product search.
5. Analyse sales.
6. Create summary datasets.
7. Manage old data.
8. Support safe index migrations.

## 16.1 System architecture

```text
                    E-COMMERCE APP
                           │
                           ▼
                    DATA INGESTION
                           │
                           ▼
                    BULK API / EVENTS
                           │
                           ▼
                    INGEST PIPELINES
                           │
                 ┌─────────┴─────────┐
                 ▼                   ▼
            TRANSFORMATION       ENRICHMENT
                 │                   │
                 └─────────┬─────────┘
                           ▼
                     ELASTICSEARCH
                           │
             ┌─────────────┼─────────────┐
             ▼             ▼             ▼
          PRODUCTS        ORDERS        EVENTS
             │             │             │
             ▼             ▼             ▼
          SEARCH       AGGREGATIONS   DATA STREAMS
             │             │             │
             └─────────────┼─────────────┘
                           ▼
                      TRANSFORMS
                           │
                           ▼
                    SUMMARY INDEXES
                           │
                           ▼
                    ANALYTICS DASHBOARD
                           │
                           ▼
                 LIFECYCLE + SNAPSHOTS
```

## 16.2 Step 1 — Create product index

```json
PUT products
{
  "mappings": {
    "properties": {
      "product_id": {
        "type": "keyword"
      },
      "name": {
        "type": "text",
        "fields": {
          "keyword": {
            "type": "keyword"
          }
        }
      },
      "brand": {
        "type": "keyword"
      },
      "category": {
        "type": "keyword"
      },
      "price": {
        "type": "double"
      },
      "discount": {
        "type": "double"
      },
      "available": {
        "type": "boolean"
      },
      "updated_at": {
        "type": "date"
      }
    }
  }
}
```

## 16.3 Step 2 — Insert products using Bulk API

```text
{ "index": { "_id": "P101" } }
{ "product_id": "P101", "name": "Wireless Headphones", "brand": "SoundWave", "category": "Electronics", "price": 2499, "discount": 200, "available": true, "updated_at": "2026-12-21T10:00:00Z" }
{ "index": { "_id": "P102" } }
{ "product_id": "P102", "name": "Mechanical Keyboard", "brand": "KeyPro", "category": "Accessories", "price": 3999, "discount": 300, "available": true, "updated_at": "2026-12-21T10:10:00Z" }
{ "index": { "_id": "P103" } }
{ "product_id": "P103", "name": "Gaming Mouse", "brand": "KeyPro", "category": "Accessories", "price": 1499, "discount": 100, "available": false, "updated_at": "2026-12-21T10:20:00Z" }
```

## 16.4 Step 3 — Create a transformation pipeline

```json
PUT _ingest/pipeline/product-pipeline
{
  "processors": [
    {
      "trim": {
        "field": "name"
      }
    },
    {
      "uppercase": {
        "field": "brand"
      }
    },
    {
      "convert": {
        "field": "price",
        "type": "double"
      }
    },
    {
      "set": {
        "field": "ingested_at",
        "value": "{{{_ingest.timestamp}}}"
      }
    }
  ]
}
```

Test it:

```json
POST _ingest/pipeline/product-pipeline/_simulate
{
  "docs": [
    {
      "_source": {
        "name": "   Wireless Headphones   ",
        "brand": "soundwave",
        "price": "2499"
      }
    }
  ]
}
```

## 16.5 Step 4 — Search available products

```json
GET products/_search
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
            "available": true
          }
        },
        {
          "range": {
            "price": {
              "lte": 5000
            }
          }
        }
      ]
    }
  }
}
```

## 16.6 Step 5 — Calculate product analytics

```json
GET products/_search
{
  "size": 0,
  "aggs": {
    "category_analysis": {
      "terms": {
        "field": "category"
      },
      "aggs": {
        "average_price": {
          "avg": {
            "field": "price"
          }
        },
        "maximum_price": {
          "max": {
            "field": "price"
          }
        },
        "total_products": {
          "value_count": {
            "field": "product_id"
          }
        }
      }
    }
  }
}
```

## 16.7 Step 6 — Calculate final prices

Use a runtime field:

```json
GET products/_search
{
  "runtime_mappings": {
    "final_price": {
      "type": "double",
      "script": {
        "source": "emit(doc['price'].value - doc['discount'].value)"
      }
    }
  },
  "fields": [
    "final_price"
  ],
  "query": {
    "match_all": {}
  }
}
```

## 16.8 Step 7 — Create an analytics summary

Use a transform to group products by category and calculate useful statistics.

Your destination index might contain:

```json
{
  "category": "Electronics",
  "average_price": 2499,
  "product_count": 20
}
```

The actual output structure depends on the transform configuration.

## 16.9 Step 8 — Create an application alias

```json
POST _aliases
{
  "actions": [
    {
      "add": {
        "index": "products",
        "alias": "product-catalog"
      }
    }
  ]
}
```

Your application now uses:

```http
GET product-catalog/_search
```

## 16.10 Step 9 — Add time-series events

Create a matching data stream template, then use a data stream for continuously generated application events.

Example event:

```json
{
  "@timestamp": "2026-12-21T12:00:00Z",
  "event_type": "product_view",
  "product_id": "P101",
  "user_id": "U501"
}
```

## 16.11 Step 10 — Apply lifecycle management

Configure a suitable lifecycle policy for the time-series data.

Decide:

- How frequently to roll over.
- How long to retain active data.
- When to move older data to lower-cost storage.
- When to delete expired data.

The exact policy should be based on the application's retention and recovery requirements.

---

# 🧠 PART 17 — Engineering Exercises

Now let's see whether your brain has actually absorbed the concepts. 😄

## Level 1 — Conceptual understanding

1. What is the difference between `index` and `doc_values`?
2. Why are multi-fields useful?
3. What is the difference between dynamic and explicit mapping?
4. Why does the Bulk API use NDJSON?
5. Why should you inspect individual bulk operation results?
6. What is an ingest pipeline?
7. What is the difference between Grok and Dissect?
8. What is data enrichment?
9. What is the purpose of `search_after`?
10. Why is PIT useful for pagination?
11. What is a runtime field?
12. What is a metric aggregation?
13. What is a bucket aggregation?
14. What is a pipeline aggregation?
15. What is a transform?
16. What is ES|QL?
17. What is an index template?
18. What is a component template?
19. What is an alias?
20. What is a data stream?
21. What is rollover?
22. What is ILM?
23. What is a snapshot?
24. Why are replicas and backups different?
25. Why can high-cardinality aggregations be expensive?

## Level 2 — Practical API challenges

### Challenge 1: Product mapping

Create a product index with:

- Product ID.
- Product name.
- Brand.
- Category.
- Price.
- Discount.
- Availability.
- Creation date.

Requirements:

- Use appropriate field types.
- Support full-text search on product name.
- Support exact matching on product name.
- Support price aggregations.

### Challenge 2: Bulk ingestion

Insert 100 products using the Bulk API.

Then:

- Check the indexing response.
- Identify failed items.
- Correct the errors.
- Verify the document count.

### Challenge 3: Pipeline

Create an ingest pipeline that:

- Trims product names.
- Converts price to a number.
- Adds an ingestion timestamp.
- Removes a temporary field.

### Challenge 4: Enrichment

Create a reference index containing brand information.

Use an enrich policy to add the brand's country to incoming product documents.

### Challenge 5: Aggregations

Calculate:

- Total products.
- Average price.
- Minimum price.
- Maximum price.
- Number of unique brands.
- Product count by category.
- Average price by brand.

### Challenge 6: Pagination

Create a search request using:

- Sorting.
- `search_after`.
- A stable tie-breaker.

Then repeat the request using a PIT.

### Challenge 7: Index migration

Create:

```text
products_v1
products_v2
```

Reindex data from version 1 to version 2.

Verify the destination, then switch an application-facing alias.

### Challenge 8: Data stream

Create a log data stream.

Insert events and inspect its backing indices.

### Challenge 9: Lifecycle

Create a lifecycle policy and attach it through the appropriate configuration.

Inspect its status.

### Challenge 10: Analytics

Create a transform that summarises sales by customer.

---

# 🏆 PART 18 — Final Capstone

## Build: Real-Time Application Observability Platform

This project takes our learning beyond e-commerce.

Imagine a software company operating several backend services.

We want a platform that can:

- Receive application logs.
- Parse unstructured log messages.
- Extract timestamps and severity.
- Enrich events with service information.
- Store events in data streams.
- Search errors.
- Calculate request latency percentiles.
- Analyse error rates over time.
- Create service-level summaries.
- Manage retention.
- Back up important data.

### Architecture

```text
               MICROSERVICES
                     │
                     ▼
               LOG PRODUCERS
                     │
                     ▼
              DATA INGESTION
                     │
                     ▼
              INGEST PIPELINES
                     │
              ┌──────┴──────┐
              ▼             ▼
           GROK          ENRICH
              │             │
              └──────┬──────┘
                     ▼
               DATA STREAMS
                     │
            ┌────────┼────────┐
            ▼        ▼        ▼
          SEARCH  ANALYTICS  EXPORT
            │        │
            │        ▼
            │     TRANSFORMS
            │        │
            └────┬───┘
                 ▼
             DASHBOARD
                 │
                 ▼
          ALERTING & MONITORING
                 │
                 ▼
         RETENTION & SNAPSHOTS
```

### Required analytics

Your system should calculate:

| Metric | Meaning |
|---|---|
| Total requests | Number of recorded requests |
| Error count | Number of failed requests |
| Error rate | Percentage of requests that failed |
| P50 latency | Median request latency |
| P95 latency | 95th percentile latency |
| P99 latency | 99th percentile latency |
| Requests per service | Traffic distribution |
| Errors per service | Service reliability |
| Daily request volume | Traffic trends |

### Engineering requirements

- Explicit mappings.
- Bulk ingestion where appropriate.
- Validated ingest pipelines.
- Data enrichment.
- Data streams.
- Metric and bucket aggregations.
- Pipeline aggregations where useful.
- ES|QL exploration.
- Transform-based summaries.
- Index lifecycle configuration.
- Snapshot and recovery plan.
- Performance monitoring.
- Role-based access control.

### Final deliverables

```text
elasticsearch-observability/
│
├── README.md
│
├── mappings/
│   ├── logs.json
│   └── services.json
│
├── pipelines/
│   ├── log-parser.json
│   └── log-enrichment.json
│
├── templates/
│   └── logs-template.json
│
├── queries/
│   ├── error-search.json
│   ├── latency-analysis.json
│   └── service-analytics.json
│
├── transforms/
│   └── service-summary.json
│
├── lifecycle/
│   └── logs-policy.json
│
└── docs/
    ├── architecture.md
    ├── deployment.md
    └── recovery.md
```

---

# ✅ Module 02 Completion Checklist

You should be able to explain and practically use:

### Data Modelling
- [ ] Explicit and dynamic mappings.
- [ ] Dynamic templates.
- [ ] `index`.
- [ ] `doc_values`.
- [ ] Multi-fields.
- [ ] `copy_to`.
- [ ] `null_value`.
- [ ] `ignore_above`.
- [ ] `coerce`.

### Data Engineering
- [ ] Bulk API.
- [ ] NDJSON.
- [ ] Index, create, update and delete operations.
- [ ] Update API.
- [ ] Delete by Query.
- [ ] Update by Query.
- [ ] Reindex API.
- [ ] Version conflicts.
- [ ] Retry and backoff strategies.

### Data Processing
- [ ] Ingest pipelines.
- [ ] Processors.
- [ ] Grok.
- [ ] Dissect.
- [ ] Date processing.
- [ ] Pipeline simulation.
- [ ] Default and final pipelines.
- [ ] Failure handling.
- [ ] Data enrichment.
- [ ] Enrich policies.

### Advanced Search
- [ ] Sorting.
- [ ] Pagination.
- [ ] Search after.
- [ ] Point in Time.
- [ ] Source filtering.
- [ ] Highlighting.
- [ ] Runtime fields.
- [ ] Painless scripting.

### Analytics
- [ ] Metric aggregations.
- [ ] Bucket aggregations.
- [ ] Pipeline aggregations.
- [ ] Cardinality.
- [ ] Percentiles.
- [ ] Histogram.
- [ ] Date histogram.
- [ ] Nested aggregations.
- [ ] Sub-aggregations.
- [ ] Transforms.
- [ ] ES|QL.

### Data Management
- [ ] Index templates.
- [ ] Component templates.
- [ ] Template simulation.
- [ ] Aliases.
- [ ] Write aliases.
- [ ] Reindex migrations.
- [ ] Data streams.
- [ ] Rollover.
- [ ] ILM.
- [ ] Data stream lifecycle.
- [ ] Snapshots.
- [ ] Snapshot restoration.
- [ ] SLM.

### Production Engineering
- [ ] Shard sizing.
- [ ] Bulk performance.
- [ ] Search optimisation.
- [ ] Query caching concepts.
- [ ] Index sorting.
- [ ] Slow logs.
- [ ] Profile API.
- [ ] Cluster monitoring.
- [ ] Authentication.
- [ ] Authorization.
- [ ] TLS.
- [ ] API keys.
- [ ] Disaster recovery.

---

# 🪷 Final Words — Think Like an Engineer

Let's pause for a moment.

In Module 01, you learned how Elasticsearch stores and searches information.

In Module 02, you learned how engineers manage the entire data journey:

```text
RAW DATA
   │
   ▼
VALIDATION
   │
   ▼
TRANSFORMATION
   │
   ▼
ENRICHMENT
   │
   ▼
INDEXING
   │
   ▼
SEARCH
   │
   ▼
ANALYTICS
   │
   ▼
SUMMARISATION
   │
   ▼
LIFECYCLE MANAGEMENT
   │
   ▼
BACKUP & RECOVERY
```

But the most important lesson is not the API syntax.

It is the engineering mindset:

- Don't index everything blindly.
- Design mappings around real application requirements.
- Validate data before trusting it.
- Don't mistake a successful HTTP response for successful processing of every bulk item.
- Don't use expensive queries without understanding their cost.
- Don't keep unlimited historical data on expensive storage.
- Don't assume replicas replace backups.
- Don't perform migrations without a consistency strategy.
- Don't deploy pipelines without testing them.
- Don't expose production data without proper access control.

And one final thought:

**A good developer knows how to insert documents. A good backend engineer knows how to design, process, search, analyse, migrate, protect and operate the data system as a whole.** ❤️

Keep that distinction in your mind. That's where the real engineering begins. 🚀
