# 🕒 TIMESCALEDB — MODULE 02
# 🚀 APPLIED & INDUSTRY-LEVEL ENGINEERING

**Tier:** B — Applied Engineering  
**Technology:** TimescaleDB  
**Module:** 02 of 03  
**Level:** Intermediate → Advanced → Production Engineering  
**Database Foundation:** PostgreSQL  
**Primary Languages:** SQL, Python  
**Application Framework:** FastAPI  
**Supporting Technologies:** Kafka, MQTT, Docker, Grafana

> 🦚 **Our mission:** Transform our TimescaleDB knowledge into practical engineering ability. We will learn how to design, build, integrate, optimise, secure and operate real-world time-series applications.

---

# 🪷 BEFORE WE BEGIN — A NEW ENGINEERING RESPONSIBILITY

In Module 01, we created a sensor database.

It contained:

- A devices table.
- A sensor readings hypertable.
- Timestamps.
- Temperature and humidity.
- Time-based queries.
- Indexes.
- Aggregations.
- Continuous aggregates.

That was our laboratory.

Now imagine a company purchases our application.

The company installs 20,000 sensors across factories in different cities.

Every sensor sends readings continuously.

The management team opens dashboards.

The backend processes incoming events.

The database stores historical information.

The operations team monitors the infrastructure.

Suddenly, our little laboratory becomes a production system. 😂

```text
                20,000 SENSORS
                       │
                       ▼
                DATA INGESTION
                       │
                       ▼
                TIMESCALEDB
                       │
             ┌─────────┴─────────┐
             │                   │
             ▼                   ▼
       HISTORICAL DATA       ANALYTICS
             │                   │
             └─────────┬─────────┘
                       │
                       ▼
                 FASTAPI BACKEND
                       │
                       ▼
                 REACT DASHBOARD
                       │
                       ▼
                BUSINESS USERS
```

Now our responsibilities include:

1. Correctness of incoming data.
2. High-volume ingestion.
3. Efficient storage.
4. Reliable analytical results.
5. Fast application responses.
6. Security.
7. Monitoring.
8. Recovery.
9. Deployment.
10. Performance under realistic workloads.

This is applied database engineering.

---

# PART 01 — ADVANCED TIME-SERIES DATA ENGINEERING

# 1. Understanding Data Ingestion Architecture

Let's begin with a simple question.

How does information travel from a physical sensor into a database?

Imagine a temperature sensor.

```text
Temperature Sensor
        │
        ▼
   Temperature: 28.5°C
        │
        ▼
   Network Request
        │
        ▼
   Backend Service
        │
        ▼
    Validation
        │
        ▼
   TimescaleDB
```

This process is called data ingestion.

**Data ingestion** is the process of collecting data from one or more sources and delivering it into a system where it can be stored and processed.

Sources may include:

- IoT devices.
- Applications.
- Mobile phones.
- Industrial equipment.
- Financial systems.
- Server monitoring agents.
- External APIs.
- Message brokers.

The ingestion system must answer several questions:

- Is the data valid?
- Is the timestamp correct?
- Is the device authorised?
- Is this a duplicate?
- Should we insert immediately?
- Should we batch multiple records?
- What happens if the database is unavailable?

These are engineering questions, not merely SQL questions.

## 1.1 Direct ingestion

The simplest architecture sends data directly to the database through an application backend.

```text
SENSOR
   │
   ▼
FASTAPI
   │
   ▼
TIMESCALEDB
```

Example:

A sensor sends:

```json
{
  "device_id": 101,
  "temperature": 28.5,
  "humidity": 60.2,
  "timestamp": "2026-12-21T10:00:00Z"
}
```

FastAPI receives the request, validates it and inserts the record.

### Advantages

- Simple architecture.
- Easy to understand.
- Fewer infrastructure components.
- Suitable for small and medium workloads.

### Disadvantages

- Database availability directly affects ingestion.
- Large bursts can overwhelm the backend or database.
- Request processing can become slow.
- Temporary database failures require careful retry handling.

Direct ingestion is not bad. It is simply one architectural choice.

## 1.2 Buffered ingestion

Now imagine 10,000 sensors send readings simultaneously.

If every request independently performs an expensive database operation, we may create unnecessary connection and transaction overhead.

A buffer can collect records before insertion.

```text
SENSORS
   │
   ▼
FASTAPI
   │
   ▼
INGESTION BUFFER
   │
   ▼
BATCH WRITER
   │
   ▼
TIMESCALEDB
```

A buffer can help:

- Absorb traffic bursts.
- Group records.
- Control insertion rates.
- Decouple request handling from database writes.

But buffers introduce additional responsibilities:

- How long can data remain buffered?
- What happens when the process crashes?
- Is buffered data durable?
- How are retries performed?
- How is backpressure handled?

An in-memory queue can lose data if the process crashes.

A durable message broker provides stronger persistence and replay capabilities.

## 1.3 Batch ingestion

Batch ingestion means inserting multiple records in one operation or transaction rather than issuing an individual database transaction for every measurement.

Imagine inserting 10,000 records.

### Individual insertion

```text
INSERT 1
INSERT 2
INSERT 3
...
INSERT 10000
```

### Batch insertion

```text
BATCH INSERT
    ├── Record 1
    ├── Record 2
    ├── Record 3
    └── Record 10000
```

Batching can reduce:

- Network round trips.
- Transaction overhead.
- Repeated statement execution.
- Application-to-database communication costs.

Example:

```sql
INSERT INTO sensor_readings
(time, device_id, temperature, humidity)
VALUES
    ('2026-12-21 10:00:00+00', 101, 28.5, 60.2),
    ('2026-12-21 10:00:01+00', 101, 28.6, 60.3),
    ('2026-12-21 10:00:02+00', 102, 30.1, 55.4);
```

For larger workloads, PostgreSQL's `COPY` protocol is often worth evaluating.

It is designed for efficient bulk data loading.

### Choosing a batch size

A batch of 10 records may not provide enough overhead reduction.

A batch of 10 million records may consume excessive memory and create large transactions.

A practical batch size depends on:

- Average record size.
- Network latency.
- Database capacity.
- Insert rate.
- Transaction duration.
- Memory available.
- Latency requirements.

Measure different batch sizes rather than blindly choosing a number.

---

# 2. Streaming Ingestion

Batch ingestion collects records into groups.

Streaming ingestion continuously processes incoming events as they arrive.

Imagine a live cricket scoreboard.

Every time something happens, the system receives an event:

```text
Ball delivered
        │
        ▼
Runs scored
        │
        ▼
Score updated
        │
        ▼
Dashboard refreshed
```

A streaming pipeline follows a similar idea.

## 2.1 What is a stream?

A stream is a continuously arriving sequence of events.

Example:

```text
Event 1 → 10:00:01 → Temperature 28°C
Event 2 → 10:00:02 → Temperature 29°C
Event 3 → 10:00:03 → Temperature 30°C
Event 4 → 10:00:04 → Temperature 31°C
```

Unlike a static file, a stream does not necessarily have a known final record.

New events keep arriving.

## 2.2 Event time versus processing time

This distinction is extremely important.

Suppose a sensor measures temperature at 10:00 AM.

But due to a network problem, the backend receives it at 10:05 AM.

There are two times:

**Event time:** When the measurement actually happened.

**Processing time:** When the system processed the measurement.

```text
SENSOR MEASURES
10:00 AM
    │
    │ Network delay
    ▼
BACKEND RECEIVES
10:05 AM
```

If we store only processing time, historical analysis may become incorrect.

For example, the measurement may appear five minutes later than it actually happened.

Therefore, time-series systems often need both:

```sql
CREATE TABLE sensor_readings (
    time TIMESTAMPTZ NOT NULL,
    received_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    device_id BIGINT NOT NULL,
    temperature DOUBLE PRECISION
);
```

Here:

- `time` represents the event timestamp.
- `received_at` represents ingestion time.

This makes it possible to investigate network delays and late-arriving data.

## 2.3 Event ordering

Distributed systems do not always deliver events in the same order in which they were generated.

Example:

```text
Generated:

Event A → 10:00:01
Event B → 10:00:02
Event C → 10:00:03

Received:

Event B → 10:00:02
Event A → 10:00:01
Event C → 10:00:03
```

Why?

- Network delays.
- Retries.
- Multiple producers.
- Message broker partitioning.
- Application scheduling.

Do not assume arrival order always equals event order.

Store meaningful event timestamps and, when necessary, sequence identifiers.

## 2.4 Late-arriving events

A late-arriving event is an event that reaches the database after its actual event time.

Example:

Today is December 21.

A sensor uploads a reading from December 18.

This can happen because:

- The device was offline.
- The network failed.
- The device buffered measurements.
- The application retried an earlier upload.

The database must still accept valid historical information.

But late data introduces additional work:

- It may affect historical aggregates.
- It may target older chunks.
- It may require corrections to reports.
- It may trigger continuous aggregate invalidations.

A good ingestion system distinguishes late events from invalid events.

Old does not automatically mean wrong.

## 2.5 Idempotent ingestion

This is one of the most important concepts in production engineering.

Imagine a sensor sends the same measurement twice.

```text
Event 101 → 28.5°C
Event 101 → 28.5°C
```

If both are inserted independently, we may count the same measurement twice.

An operation is idempotent when repeating it with the same logical input does not create additional unintended effects.

### Event identifier approach

Give each event a unique identifier.

```sql
CREATE TABLE sensor_events (
    time TIMESTAMPTZ NOT NULL,
    event_id UUID NOT NULL,
    device_id BIGINT NOT NULL,
    temperature DOUBLE PRECISION,
    PRIMARY KEY (time, event_id)
);
```

Then use:

```sql
INSERT INTO sensor_events
(time, event_id, device_id, temperature)
VALUES
(
    '2026-12-21 10:00:00+00',
    '11111111-1111-4111-8111-111111111111',
    101,
    28.5
)
ON CONFLICT (time, event_id)
DO NOTHING;
```

If the same event is delivered again with the same key, the database ignores the duplicate.

### Why not rely only on device ID?

Because one device produces many legitimate readings.

A device identifier alone does not uniquely identify a measurement.

A good idempotency key identifies the logical event.

### Important limitation

Hypertable unique constraints must follow TimescaleDB's partitioning requirements.

The partitioning columns generally need to participate in unique constraints.

Also, a unique constraint on `(time, event_id)` does not prevent the same event ID from being inserted with a different timestamp.

Your application and data model must define what constitutes the identity of an event.

---

# 3. Data Validation and Normalisation

Never assume incoming sensor data is correct.

A device may send:

```json
{
  "device_id": 101,
  "temperature": 9000,
  "humidity": -50
}
```

Technically, these are numbers.

But are they valid measurements?

Probably not.

## 3.1 Validation

Validation checks whether incoming information satisfies defined rules.

Examples:

- Device ID must exist.
- Temperature must be within an acceptable range.
- Humidity must be between 0 and 100.
- Timestamp must be valid.
- Required fields must be present.
- Event ID must have a valid format.

Python example using Pydantic:

```python
from datetime import datetime
from pydantic import BaseModel, Field

class SensorReading(BaseModel):
    device_id: int
    timestamp: datetime
    temperature: float = Field(
        ge=-80,
        le=100
    )
    humidity: float = Field(
        ge=0,
        le=100
    )
```

Now the application validates the input before inserting it.

## 3.2 Normalisation

Normalisation means transforming incoming data into a consistent representation.

Imagine three devices send temperature values:

```text
Device A → 28.5 Celsius
Device B → 82.4 Fahrenheit
Device C → 301.65 Kelvin
```

These values represent different units.

If we store them without normalisation, analytical results become incorrect.

Convert everything into a standard unit.

For example:

```python
def fahrenheit_to_celsius(value):
    return (value - 32) * 5 / 9

def kelvin_to_celsius(value):
    return value - 273.15
```

Now all values can be stored in Celsius.

### Engineering rule

Validation asks:

"Is this value acceptable?"

Normalisation asks:

"Is this value represented consistently?"

Both are necessary.

## 3.3 Enrichment

Sometimes the incoming event does not contain all the information required for analytics.

Example:

```json
{
  "device_id": 101,
  "temperature": 28.5
}
```

The backend can enrich the event with device metadata:

- Location.
- Device model.
- Customer ID.
- Factory ID.
- Sensor category.

Enrichment should be designed carefully.

Frequently changing metadata may require historical versioning. Otherwise, a report about yesterday's reading might incorrectly display today's device location.

---

# 4. Backfilling Historical Data

Backfilling means loading older data into a system.

Imagine a company previously stored readings in CSV files.

Now it wants to migrate five years of history into TimescaleDB.

That is a backfill.

```text
OLD CSV FILES
      │
      ▼
VALIDATION
      │
      ▼
TRANSFORMATION
      │
      ▼
BATCH IMPORT
      │
      ▼
TIMESCALEDB
```

## 4.1 Why backfill is difficult

Historical data may contain:

- Duplicate records.
- Missing timestamps.
- Different time zones.
- Incorrect units.
- Invalid values.
- Old schema formats.
- Late-arriving measurements.

Simply importing the CSV files is not enough.

## 4.2 Safe backfill strategy

A practical strategy:

1. Inspect source data.
2. Define the target schema.
3. Validate historical records.
4. Convert timestamps and units.
5. Load a small sample.
6. Verify record counts.
7. Compare aggregates.
8. Load the remaining data in batches.
9. Check for duplicates.
10. Verify query results.

## 4.3 Backfill and continuous aggregates

Suppose daily aggregates already exist.

Now you import historical readings for last month.

Those records may affect previously materialized daily summaries.

The continuous aggregate must refresh the affected time ranges.

This is why backfills and aggregate refresh policies must be coordinated.

---

# PART 02 — ADVANCED HYPERTABLE ENGINEERING

# 5. Chunk Interval Engineering

In Module 01, we learned that a hypertable divides data into chunks.

Now we must learn how to choose appropriate chunk intervals.

Imagine a warehouse.

If each room is too small, you need too many rooms.

If each room is enormous, finding and managing things becomes difficult.

Chunk sizing has a similar trade-off.

## 5.1 Why chunk intervals matter

Chunk intervals influence:

- Number of chunks.
- Index size.
- Memory locality.
- Query planning.
- Insert performance.
- Maintenance overhead.
- Retention efficiency.

Suppose a system ingests 100 GB of data daily.

A seven-day chunk interval may produce approximately 700 GB of raw data per chunk before considering indexes and storage overhead.

That may be too large for the intended working set.

Another system may ingest only 10 MB daily.

The same seven-day interval produces a much smaller chunk.

Therefore, one interval cannot be correct for every workload.

## 5.2 Estimate chunk size

A simplified estimate:

```text
Chunk data size
≈
Daily ingestion volume
×
Number of days in interval
```

Example:

```text
Daily data = 20 GB
Chunk interval = 3 days

Estimated data per chunk:

20 × 3 = 60 GB
```

But this is only an estimate.

You must also consider:

- Index sizes.
- Tuple overhead.
- Compression.
- Actual row widths.
- Ingestion patterns.

## 5.3 Active chunk working set

A major concern is the active chunk's indexes.

Imagine continuous inserts into a chunk whose indexes are too large to remain effectively cached.

The database may need frequent disk reads and writes while maintaining index structures.

This can hurt ingestion performance.

A useful design objective is to keep the active chunk and its important indexes within a manageable working set.

Do not treat "must fit into exactly 25% of RAM" or any other fixed percentage as a universal rule.

Benchmark the actual workload.

## 5.4 Changing chunk intervals

Example:

```sql
SELECT set_chunk_time_interval(
    'sensor_readings',
    INTERVAL '1 day'
);
```

This changes the interval used for future chunk creation.

It does not automatically repartition all existing chunks.

If existing chunks are poorly sized, migration or reorganisation may require a separate plan.

## 5.5 Small chunks versus large chunks

| Small Chunks | Large Chunks |
|---|---|
| More chunks | Fewer chunks |
| Smaller indexes per chunk | Larger indexes per chunk |
| More metadata and planning overhead | Less chunk metadata |
| Fine-grained retention | Coarser retention |
| Potentially better working-set locality | Potentially larger working set |

Neither is universally superior.

The correct interval depends on workload characteristics.

---

# 6. Partitioning Strategy

Partitioning means dividing data into separate physical storage units according to selected rules.

TimescaleDB hypertables primarily use time partitioning and can additionally use a space-partitioning dimension.

## 6.1 Time partitioning

Example:

```text
January → Chunk A
February → Chunk B
March → Chunk C
```

Useful when queries frequently filter by time.

## 6.2 Space partitioning

Imagine multiple factories.

```text
Factory A
Factory B
Factory C
```

A partitioning key can distribute data across additional partitions.

A device ID is one possible key.

However, partitioning by a high-cardinality field can produce excessive chunks.

## 6.3 Hash partitioning

Hash partitioning maps values to partition regions using a hash function.

Conceptually:

```text
device_id
    │
    ▼
HASH FUNCTION
    │
    ▼
PARTITION NUMBER
```

This can spread data from many devices across partition regions.

It does not necessarily mean each device gets its own chunk.

That distinction is important.

## 6.4 Partitioning versus indexing

| Partitioning | Indexing |
|---|---|
| Divides data into physical units | Organises lookup information |
| Helps exclude irrelevant partitions | Helps locate matching rows |
| Changes data organisation | Adds access structures |
| Affects chunk management | Affects storage and write overhead |

A partitioned database can still need indexes.

An indexed database can still benefit from partitioning.

They solve different problems.

---

# 7. Advanced Chunk Pruning

Suppose we have 1,000 chunks.

A query requests data from one day.

Ideally, the database should avoid scanning unrelated chunks.

This is chunk pruning.

## 7.1 Good query

```sql
SELECT AVG(temperature)
FROM sensor_readings
WHERE time >= TIMESTAMPTZ '2026-12-20 00:00:00+00'
  AND time <  TIMESTAMPTZ '2026-12-21 00:00:00+00';
```

The explicit time range makes it easier for the planner to identify relevant chunks.

## 7.2 Potentially problematic query

```sql
SELECT AVG(temperature)
FROM sensor_readings
WHERE DATE(time) = DATE '2026-12-20';
```

Applying a function to the partitioning column can make pruning or index use less straightforward, depending on the expression and planner support.

Prefer clear range predicates when possible.

## 7.3 Verify pruning

Use:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT AVG(temperature)
FROM sensor_readings
WHERE time >= NOW() - INTERVAL '1 day';
```

Look for:

- Relevant chunks.
- Excluded chunks.
- Actual rows.
- Buffer reads.
- Execution time.

Do not judge query performance from SQL appearance alone.

Inspect the actual plan.

---

# PART 03 — HYPERCORE AND ADVANCED STORAGE ENGINEERING

# 8. Understanding the Rowstore-to-Columnstore Lifecycle

Let's revisit our sensor network.

New data arrives continuously.

Historical data is usually queried analytically.

The system can organise storage according to the age and workload of the data.

```text
            NEW SENSOR DATA
                   │
                   ▼
                ROWSTORE
                   │
          Recent, write-heavy data
                   │
                   ▼
            ELIGIBILITY POLICY
                   │
                   ▼
              COLUMNSTORE
                   │
          Historical analytics
```

This is the central idea behind Hypercore.

Hypercore is not simply a compression switch.

It is a hybrid storage architecture.

It combines row-oriented and column-oriented storage within a hypertable.

## 8.1 Why use rowstore for recent data?

Recent data may receive:

- Inserts.
- Corrections.
- Updates.
- Individual-row lookups.

Row-oriented storage is generally convenient for these operations.

## 8.2 Why use columnstore for historical data?

Historical data often receives:

- Large scans.
- Aggregations.
- Trend analysis.
- Reporting.

Columnar organisation can reduce unnecessary column reads and improve compression.

## 8.3 Writethrough behaviour

Modern Hypercore supports data modification workflows involving columnstore data.

New writes and updates can be handled through rowstore mechanisms associated with the hybrid architecture.

The system maintains a consistent logical SQL interface.

Do not assume that every historical modification is free.

Updates to columnar data can involve additional work and should be benchmarked.

---

# 9. Configuring Hypercore

The exact SQL configuration and policy APIs depend on the installed TimescaleDB release.

A modern Hypercore workflow generally involves:

1. Enabling columnstore for the hypertable.
2. Choosing segmenting and ordering columns.
3. Defining an age-based conversion policy.
4. Monitoring policy execution.
5. Checking storage and query performance.

A typical modern configuration pattern is:

```sql
ALTER TABLE sensor_readings
SET (
    timescaledb.enable_columnstore = true
);
```

A segmenting and ordering configuration can be specified using the supported columnstore options for the installed release.

Conceptually:

```text
SEGMENT BY device_id
ORDER BY time
```

Why?

Because a common query might be:

```sql
SELECT AVG(temperature)
FROM sensor_readings
WHERE device_id = 101
  AND time >= NOW() - INTERVAL '30 days';
```

Grouping historical data by device and ordering it by time can help this access pattern.

### Important

Do not copy a policy command from an older compression tutorial without checking its version.

Older APIs such as `compress_chunk` and `add_compression_policy` belong to the earlier native-compression interface.

They remain relevant for understanding legacy installations, but new implementations should follow the current Hypercore documentation and API for their release.

---

# 10. Segmenting and Ordering

These are two important columnstore design concepts.

## 10.1 Segmenting

Segmenting groups columnstore data according to selected values.

Example:

```text
device_id = 101
    ├── Historical readings
    └── Historical readings

device_id = 102
    ├── Historical readings
    └── Historical readings
```

If queries frequently filter by device ID, segmenting by device can be useful.

## 10.2 Ordering

Ordering organises values within the columnstore according to selected columns.

Example:

```text
ORDER BY time
```

This can help queries that scan a time range.

## 10.3 Choosing segment keys

Good segmenting candidates depend on:

- Query filters.
- Cardinality.
- Data distribution.
- Number of groups.
- Columnstore organisation.

A very high-cardinality segment key may create too many small groups.

A low-cardinality key may create very large groups.

Benchmark the actual workload.

---

# 11. Columnstore Policies

A policy automatically converts eligible chunks into columnstore based on a schedule and age condition.

Imagine:

- Today's data is still being written.
- Data older than seven days is mostly historical.
- Historical chunks should be converted automatically.

The policy performs this work in the background.

Conceptually:

```text
TODAY
  │
  ▼
ROWSTORE
  │
  ▼
WAIT UNTIL DATA IS OLD ENOUGH
  │
  ▼
BACKGROUND POLICY
  │
  ▼
COLUMNSTORE
```

The conversion threshold is not universally seven days.

Choose it according to:

- Late-arriving data.
- Update frequency.
- Query patterns.
- Storage requirements.
- Operational costs.

## 11.1 Why not convert immediately?

Because recent data may still be changing.

Frequent changes to historical storage can introduce extra processing.

## 11.2 Inspect policy jobs

TimescaleDB provides job information views.

```sql
SELECT *
FROM timescaledb_information.jobs;
```

And:

```sql
SELECT *
FROM timescaledb_information.job_stats;
```

These help inspect scheduled operations and their execution status.

---

# 12. Compression and Encoding Engineering

Compression is the process of representing data using fewer bits or bytes.

Let's understand why time-series data is often compressible.

Imagine a temperature sensor:

```text
28.01
28.02
28.03
28.04
28.05
```

The values are similar.

Another sensor sends:

```text
ACTIVE
ACTIVE
ACTIVE
ACTIVE
ACTIVE
```

The repeated pattern can be represented compactly.

## 12.1 Delta encoding

Instead of storing every full value independently:

```text
1000, 1001, 1002, 1003
```

we can represent:

```text
1000, +1, +1, +1
```

## 12.2 Delta-of-delta

For timestamps:

```text
10:00:00
10:00:01
10:00:02
10:00:03
```

Differences:

```text
+1 second
+1 second
+1 second
```

The differences themselves are repeated.

Delta-of-delta encoding can exploit that regularity.

## 12.3 Run-length encoding

Repeated values:

```text
1, 1, 1, 1, 1, 2, 2, 2
```

Can be represented conceptually as:

```text
1 × 5
2 × 3
```

## 12.4 Dictionary encoding

Repeated strings:

```text
Delhi
Mumbai
Delhi
Delhi
Mumbai
```

A dictionary stores unique values and compact references to them.

## 12.5 Compression trade-offs

Compression can reduce disk usage, but compressed data must still be processed.

Potential costs include:

- CPU consumption.
- Encoding and decoding work.
- More complex updates.
- Additional background processing.

Compression ratio alone does not tell us whether a configuration is good.

Measure both storage reduction and query performance.

---

# 13. Data Mutations and Historical Corrections

A mutation changes existing data.

Examples:

- Updating an incorrect temperature.
- Deleting invalid readings.
- Correcting a device identifier.
- Backfilling historical information.

In production systems, historical data is not always immutable.

Suppose a sensor reports:

```text
10:00 → 280°C
```

The actual value was:

```text
10:00 → 28°C
```

We need to correct it.

```sql
UPDATE sensor_readings
SET temperature = 28
WHERE device_id = 101
  AND time = TIMESTAMPTZ '2026-12-21 10:00:00+00';
```

## 13.1 Why are historical corrections expensive?

A historical record may be:

- In an older chunk.
- Stored in columnstore.
- Referenced by continuous aggregates.
- Covered by indexes.
- Included in a large analytical workload.

Updating it can require additional work.

## 13.2 Mutation strategies

**Direct update**

Suitable for limited corrections.

**Delete and reinsert**

Useful when replacing a logical record, provided transaction and uniqueness rules are handled correctly.

**Batch correction**

Useful for large sets of known erroneous records.

**Rebuild or reload**

May be preferable for extensive historical transformations.

Always test the effect on continuous aggregates and columnstore policies.

## 13.3 Data correction audit

For important systems, preserve:

- Original value.
- Corrected value.
- Correction reason.
- Correction timestamp.
- Actor or system responsible.

This is useful for financial, industrial and compliance-sensitive applications.

---

# PART 04 — CONTINUOUS AGGREGATE ENGINEERING

# 14. Why Ordinary Aggregation Becomes Expensive

Imagine a monitoring system storing 5 billion readings.

A dashboard repeatedly asks:

"Show average temperature per device for the last year."

Without pre-aggregation, the database may need to scan and aggregate a huge number of records.

The cost includes:

- Reading data.
- Filtering.
- Grouping.
- Calculating aggregates.
- Returning results.

Repeatedly doing this can become expensive.

A continuous aggregate changes the computation pattern.

Instead of calculating everything on every dashboard request, the system maintains reusable aggregate results.

---

# 15. Continuous Aggregate Architecture

A continuous aggregate contains several important components.

```text
              RAW HYPERTABLE
                    │
                    ▼
          MATERIALIZATION ENGINE
                    │
                    ▼
         MATERIALIZATION HYPERTABLE
                    │
                    ▼
              QUERY ENGINE
                    │
                    ▼
             APPLICATION
```

Let's understand them.

## 15.1 Materialization hypertable

The materialized aggregate results are stored in an underlying hypertable.

This means aggregate results benefit from hypertable storage and management capabilities.

## 15.2 Materialization engine

It reads source data and computes aggregate results.

For example:

```sql
SELECT
    time_bucket('1 hour', time),
    device_id,
    AVG(temperature)
FROM sensor_readings
GROUP BY 1, 2;
```

The result is stored.

## 15.3 Invalidation engine

Imagine a historical reading changes.

Previously calculated aggregate results may now be incorrect.

The invalidation mechanism tracks affected time ranges so they can be refreshed.

## 15.4 Query engine

When the application queries the continuous aggregate, the query engine returns the stored aggregate results and, where configured, can combine them with recent raw data.

These components work together to maintain useful summaries.

---

# 16. Refresh Policies and Refresh Windows

A refresh policy determines when and which time ranges should be refreshed.

Example:

```sql
SELECT add_continuous_aggregate_policy(
    'daily_temperature',
    start_offset => INTERVAL '30 days',
    end_offset => INTERVAL '1 day',
    schedule_interval => INTERVAL '1 hour'
);
```

Let's understand the logic.

Suppose the policy runs on December 21.

A 30-day start offset means the refresh window begins approximately 30 days before execution.

A one-day end offset means the window stops approximately one day before execution.

The exact window boundaries are interpreted by TimescaleDB's refresh logic and bucket alignment.

## 16.1 Why exclude the newest data?

The newest data may still be arriving.

If every sensor sends readings continuously, the current bucket may change frequently.

Refreshing it repeatedly can waste resources.

## 16.2 Why refresh historical data?

Because late-arriving events and corrections may change previously calculated results.

A refresh window provides a way to revisit recent history.

## 16.3 Refresh frequency

Suppose:

```text
Refresh every 1 minute
```

This can provide fresher summaries but may create more background work.

Suppose:

```text
Refresh every 6 hours
```

This reduces refresh frequency but increases the time before corrections appear.

The right schedule depends on freshness requirements and database capacity.

---

# 17. Manual Refresh

Sometimes we need to refresh a particular time range manually.

Example:

```sql
CALL refresh_continuous_aggregate(
    'daily_temperature',
    TIMESTAMPTZ '2026-12-01 00:00:00+00',
    TIMESTAMPTZ '2026-12-10 00:00:00+00'
);
```

This requests refresh of the specified range.

Why is manual refresh useful?

- Historical backfills.
- Data correction.
- Recovery after a failed job.
- Testing.
- Controlled maintenance.

---

# 18. Hierarchical Continuous Aggregates

Imagine raw data arrives every second.

You need hourly, daily and monthly summaries.

You could calculate every level directly from raw data.

But another approach is to build aggregates on top of aggregates.

```text
SECOND-LEVEL RAW DATA
          │
          ▼
    HOURLY SUMMARY
          │
          ▼
     DAILY SUMMARY
          │
          ▼
    MONTHLY SUMMARY
```

This is hierarchical aggregation.

Example:

```sql
CREATE MATERIALIZED VIEW hourly_temperature
WITH (timescaledb.continuous) AS
SELECT
    time_bucket('1 hour', time) AS bucket,
    device_id,
    AVG(temperature) AS avg_temperature
FROM sensor_readings
GROUP BY bucket, device_id;
```

Now a daily aggregate can be built using the hourly aggregate, where supported.

### Why is this useful?

- Less repeated raw-data scanning.
- Reusable summaries.
- Faster reporting.
- Efficient long-term analytics.

### Important caution

A daily average cannot always be calculated correctly by taking a simple average of hourly averages.

Suppose:

Hour 1 contains 100 observations with average 10.

Hour 2 contains 10 observations with average 20.

Simple average of hourly averages:

```text
(10 + 20) / 2 = 15
```

But the correct weighted average is:

```text
(100 × 10 + 10 × 20) / 110

= 10.909...
```

Therefore, hierarchical aggregation must preserve sufficient information.

For averages, store both sum and count, then calculate:

```text
Total average = Total sum / Total count
```

This is a crucial engineering lesson.

---

# 19. Real-Time Aggregation

Historical aggregate data may already be materialized.

But what about recent readings that have not yet been refreshed?

Real-time aggregation can combine materialized results with newer raw data.

Conceptually:

```text
MATERIALIZED HISTORY
        │
        ├──────────────┐
        │              │
        ▼              ▼
  RECENT RAW DATA   STORED SUMMARY
        │              │
        └──────┬───────┘
               │
               ▼
          QUERY RESULT
```

This allows a query to include recent observations without waiting for the next scheduled refresh.

However, real-time aggregation behaviour is version- and configuration-dependent.

Do not assume it is enabled automatically.

Verify the configuration of the actual continuous aggregate.

---

# 20. Continuous Aggregate Joins

A common application needs sensor readings together with device metadata.

For example:

```text
Daily temperature
+
Device name
+
Factory location
```

Some TimescaleDB versions support joins in continuous aggregates.

However, supported join types and tracking behaviour have evolved across releases.

A particularly important limitation:

Changes to the hypertable are tracked for refresh purposes.

Changes to ordinary PostgreSQL tables joined into the continuous aggregate are not necessarily tracked as invalidations.

Example:

A device changes its location from Delhi to Mumbai.

Previously materialized results may still contain the old location until the relevant aggregate is refreshed.

Therefore, do not treat a continuous aggregate join as an automatically maintained historical dimension model.

For important historical reporting, consider storing the relevant dimension values with the event or maintaining a deliberate dimensional history.

---

# 21. Continuous Aggregate Performance Engineering

The aggregate query itself matters.

Poor grouping design can produce expensive materialization.

Important considerations:

**Bucket size**

Smaller buckets produce more records.

Larger buckets produce fewer records but less detail.

**Grouping columns**

Every additional grouping dimension can increase result cardinality.

**Refresh window**

Larger windows require more data to be examined.

**Indexes**

Useful indexes can accelerate aggregate queries and downstream access.

**Hierarchical aggregation**

Can reduce repeated computation but requires mathematically correct rollups.

**Late data**

Requires refresh behaviour that covers expected arrival delays.

**Storage**

Materialized aggregate results also consume disk space.

Continuous aggregates are not free storage.

They trade additional stored summaries and background work for faster repeated queries.

---

# PART 05 — ADVANCED TIME-SERIES ANALYTICS

# 22. Advanced Hyperfunctions

Module 01 introduced time-series analytical functions.

Now let's understand how engineers use them.

A normal average answers:

"What is the average value?"

But industrial applications ask more complicated questions:

- How long did the machine remain active?
- What was the time-weighted power consumption?
- How much did a cumulative counter increase?
- What was the P99 response time?
- How many times did a device change state?

TimescaleDB Toolkit provides specialised functions for such analysis.

A hyperfunction is a specialised analytical function or aggregate designed for particular data patterns.

## 22.1 Statistical aggregation

Imagine a server produces millions of response-time measurements.

You want:

- Mean.
- Standard deviation.
- Percentiles.
- Distribution summaries.

Computing each statistic from raw values repeatedly may be expensive.

Some Toolkit aggregates build compact intermediate summaries that can be combined across groups.

This is useful for large-scale analytical processing.

## 22.2 Counter aggregation

Consider a network interface's cumulative byte counter.

```text
10:00 → 1000
10:01 → 1200
10:02 → 1500
10:03 → 1900
```

The counter increases.

But after a restart:

```text
10:04 → 20
```

A counter-aware method must recognise the reset.

Otherwise, naive subtraction produces a negative difference.

## 22.3 Time-weighted aggregation

Consider an electricity meter that reports irregularly.

```text
10:00 → 100 W
10:01 → 200 W
10:10 → 200 W
```

A simple average gives equal weight to every row.

A time-weighted average considers how long each value represents.

This is more appropriate when measurements represent states maintained over time.

## 22.4 Percentile approximation

Suppose a server has one million response-time measurements.

P99 is useful because it describes tail latency.

Approximate percentile algorithms can maintain compact summaries instead of storing every value in an intermediate exact-sort structure.

The trade-off is approximation error.

Choose based on accuracy requirements.

## 22.5 State tracking

Imagine a machine has states:

```text
OFF
STARTING
RUNNING
WARNING
STOPPED
```

You may want to know:

- How long was it running?
- How many times did it enter WARNING?
- When did the state change?
- How long did a warning last?

State-oriented analytics help answer these questions.

## 22.6 Toolkit API discipline

TimescaleDB Toolkit contains multiple specialised aggregate families.

Their SQL signatures and available capabilities depend on the installed Toolkit release.

Do not invent function names from memory.

For implementation, verify the installed extension version and its official API reference.

---

# 23. Time-Series Anomaly Detection

An anomaly is an observation that differs significantly from expected behaviour.

Example:

```text
Normal temperature:
27°C
28°C
28.5°C
29°C

Anomaly:
95°C
```

This could indicate:

- Machine overheating.
- Sensor failure.
- Incorrect calibration.
- Data corruption.

## 23.1 Threshold-based detection

The simplest method uses a fixed threshold.

```sql
SELECT *
FROM sensor_readings
WHERE temperature > 80;
```

This is easy to understand.

But fixed thresholds are not always appropriate.

A machine may normally operate at 90°C.

Another may overheat at 60°C.

## 23.2 Moving-average detection

Calculate the moving average and compare current values with it.

If the current reading differs significantly, flag it for investigation.

## 23.3 Standard deviation

A common statistical method calculates how far a value is from the mean in units of standard deviation.

This is often expressed using a z-score:

```text
z = (value - mean) / standard deviation
```

Large absolute z-scores may indicate unusual observations.

But the method assumes a suitable statistical model.

It can be misleading for non-stationary or highly skewed data.

## 23.4 Time-series anomaly detection in production

A production system may need:

- Seasonal patterns.
- Device-specific baselines.
- Missing-data handling.
- Adaptive thresholds.
- False-positive control.
- Alert suppression.
- Human investigation.

TimescaleDB stores and analyses the measurements.

A dedicated anomaly-detection service may perform more sophisticated modelling.

Do not confuse a database with a complete machine-learning system.

---

# PART 06 — DATA LIFECYCLE MANAGEMENT

# 24. Designing a Data Lifecycle

A time-series system should not treat all data as equally valuable forever.

Imagine an industrial company.

It may need:

- Raw measurements for recent troubleshooting.
- Hourly summaries for operational analysis.
- Daily summaries for long-term reporting.

A lifecycle can look like this:

```text
       NEW DATA
           │
           ▼
        ROWSTORE
           │
           ▼
       COLUMNSTORE
           │
           ▼
    HISTORICAL ANALYTICS
           │
           ▼
      RETENTION / ARCHIVE
```

The exact lifecycle depends on business requirements.

## 24.1 Raw data retention

Raw data contains individual observations.

It is useful for:

- Detailed debugging.
- Sensor investigation.
- Forensic analysis.
- Fine-grained reporting.

But it consumes storage.

## 24.2 Aggregated data retention

Aggregated data contains summaries.

It can preserve long-term trends with less storage than all raw observations.

Example:

```text
Raw:
86,400 readings per day

Hourly:
24 summaries per day

Daily:
1 summary per day
```

The amount of information is reduced.

But so is detail.

You cannot reconstruct every original observation from a daily average.

## 24.3 Retention policies

A retention policy automatically removes eligible historical chunks.

Example:

```sql
SELECT add_retention_policy(
    'sensor_readings',
    INTERVAL '30 days'
);
```

This is destructive.

Before enabling it, confirm:

- Legal requirements.
- Business retention.
- Backup policy.
- Aggregate dependencies.
- Historical reporting needs.

## 24.4 Retention with continuous aggregates

Suppose:

Raw data retention = 30 days.

Daily aggregate retention = 5 years.

This can be a reasonable design.

But the continuous aggregate refresh window must not repeatedly recalculate periods whose source data has already been removed if the intention is to preserve the old summaries.

Coordinate the two policies.

## 24.5 Data archival

Archiving means preserving older information in a separate storage system.

Possible destinations include:

- Object storage.
- Parquet files.
- Data lakes.
- Long-term backup storage.

An archive is not necessarily directly queryable through the original hypertable.

The application must understand how archived data is retrieved.

---

# 25. Storage Cost Engineering

Suppose a company stores 100 TB of raw time-series data.

Storage cost can become substantial.

Engineers can reduce cost through:

- Appropriate data types.
- Removing unnecessary columns.
- Efficient indexes.
- Columnstore conversion.
- Compression.
- Retention.
- Aggregation.
- Archiving.

## 25.1 Cost model

A simplified storage model:

```text
Total storage
=
Raw data
+
Indexes
+
Materialized aggregates
+
WAL and operational overhead
+
Backups
```

A common mistake is calculating storage based only on row count.

Real database storage includes much more.

## 25.2 Compression ratio

Suppose:

Raw data = 1 TB.

Compressed data = 200 GB.

Compression ratio:

```text
1 TB / 200 GB ≈ 5
```

This is approximately 5:1.

Percentage reduction:

```text
(1 - 200/1000) × 100

= 80%
```

This is an illustrative calculation, not a guaranteed TimescaleDB compression ratio.

Actual results depend on data patterns, schema and storage configuration.

---

# PART 07 — APPLICATION AND BACKEND INTEGRATION

# 26. Why Do We Need a Backend?

A browser should not connect directly to a production database using privileged credentials.

That would expose database access to users.

Instead:

```text
REACT FRONTEND
      │
      ▼
FASTAPI BACKEND
      │
      ▼
TIMESCALEDB
```

The frontend sends HTTP requests.

FastAPI validates them, applies business logic and communicates with TimescaleDB.

The database credentials remain on the server.

## 26.1 REST API

REST is an architectural style commonly used for HTTP-based application interfaces.

Example endpoints:

```text
GET    /devices
GET    /devices/{device_id}/readings
POST   /readings
GET    /analytics/hourly
GET    /analytics/daily
```

Each endpoint performs a defined operation.

## 26.2 FastAPI example

Install:

```bash
pip install fastapi uvicorn psycopg[binary]
```

A simple application:

```python
from fastapi import FastAPI
from psycopg import connect
from datetime import datetime

app = FastAPI()

DATABASE_URL = (
    "postgresql://postgres:password@localhost:5432/telemetry"
)

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/devices/{device_id}/readings")
def get_readings(device_id: int):

    with connect(DATABASE_URL) as conn:
        with conn.cursor() as cur:

            cur.execute(
                """
                SELECT time, temperature, humidity
                FROM sensor_readings
                WHERE device_id = %s
                ORDER BY time DESC
                LIMIT 100
                """,
                (device_id,)
            )

            rows = cur.fetchall()

    return [
        {
            "time": row[0].isoformat(),
            "temperature": row[1],
            "humidity": row[2]
        }
        for row in rows
    ]
```

Notice:

```python
WHERE device_id = %s
```

The query uses parameter binding.

It does not directly insert user input into SQL text.

This helps prevent SQL injection.

This example is educational. A production service needs dependency management, pooling, authentication, validation, error handling and observability.

---

# 27. Psycopg

Psycopg is a PostgreSQL adapter for Python.

It allows Python applications to communicate with PostgreSQL-compatible servers.

Typical responsibilities:

- Opening connections.
- Executing SQL.
- Binding parameters.
- Managing transactions.
- Retrieving results.
- Handling database errors.

Example:

```python
import psycopg

with psycopg.connect(
    "postgresql://postgres:password@localhost/telemetry"
) as conn:

    with conn.cursor() as cur:

        cur.execute(
            "SELECT COUNT(*) FROM sensor_readings"
        )

        count = cur.fetchone()[0]

        print(count)
```

A connection context manager helps manage transaction completion and cleanup.

For a long-running web service, do not create a brand-new database connection for every tiny operation without considering pooling.

---

# 28. SQLAlchemy

SQLAlchemy is a Python SQL toolkit and Object Relational Mapper.

An ORM maps database tables to Python objects.

Example:

```python
from sqlalchemy import (
    create_engine,
    Column,
    BigInteger,
    Float,
    DateTime
)

from sqlalchemy.orm import declarative_base

Base = declarative_base()

class SensorReading(Base):
    __tablename__ = "sensor_readings"

    time = Column(DateTime(timezone=True), primary_key=True)
    device_id = Column(BigInteger, primary_key=True)
    temperature = Column(Float)
    humidity = Column(Float)
```

This represents a database table using a Python class.

### Why use SQLAlchemy?

- Structured database access.
- Connection pooling.
- Transaction management.
- Reusable query construction.
- ORM relationships.
- Application integration.

### ORM versus raw SQL

| ORM | Raw SQL |
|---|---|
| Uses application objects | Uses SQL statements |
| Convenient for common operations | Offers direct SQL control |
| Helps organise application code | Useful for specialised queries |
| Can hide SQL complexity | Requires SQL knowledge |

For time-series analytics, complex queries often benefit from explicit SQL.

An ORM is not a replacement for understanding the database.

---

# 29. Connection Pooling

Imagine 1,000 users access an application.

If every request creates a new database connection, connection overhead can become substantial.

PostgreSQL uses backend processes and has practical connection limits.

A connection pool maintains a limited collection of reusable database connections.

```text
             1,000 USERS
                  │
                  ▼
              FASTAPI
                  │
                  ▼
            CONNECTION POOL
             │   │   │
             ▼   ▼   ▼
            DB  DB  DB
             CONNECTIONS
```

The pool controls how many connections can be active or available for reuse.

### Benefits

- Reduced connection establishment overhead.
- Controlled database concurrency.
- Better resource management.
- More predictable connection usage.

### Important terms

**Pool size:** Number of connections maintained by the pool.

**Maximum overflow:** Additional connections allowed beyond the normal pool size, where supported.

**Connection timeout:** How long an application waits to obtain a connection.

**Idle timeout:** How long an unused connection may remain in the pool.

## 29.1 Too many connections

Suppose:

```text
20 application workers
×
50 connections per worker
=
1,000 possible database connections
```

That may overload the database.

Connection pools must be sized across the entire application fleet, not one process in isolation.

A pooler such as PgBouncer can provide an additional pooling layer.

Transaction pooling changes connection semantics and requires care with session-dependent features.

---

# 30. Async Database Access

An asynchronous application can perform other work while waiting for network or database operations.

This is especially useful for I/O-heavy web services.

Example using an asynchronous PostgreSQL driver:

```python
import asyncio
import asyncpg

async def main():

    conn = await asyncpg.connect(
        user="postgres",
        password="password",
        database="telemetry",
        host="localhost"
    )

    rows = await conn.fetch(
        "SELECT COUNT(*) FROM sensor_readings"
    )

    print(rows)

    await conn.close()

asyncio.run(main())
```

### Important distinction

Async does not automatically make a SQL query faster.

It improves how an application manages waiting and concurrent I/O.

If the database query itself is slow, asynchronous code does not fix the underlying query plan.

---

# 31. Bulk Ingestion from Python

For larger datasets, batch insertion is important.

Example with Psycopg:

```python
import psycopg

records = [
    (
        "2026-12-21 10:00:00+00",
        101,
        28.5,
        60.2
    ),
    (
        "2026-12-21 10:00:01+00",
        101,
        28.6,
        60.3
    )
]

with psycopg.connect(
    "postgresql://postgres:password@localhost/telemetry"
) as conn:

    with conn.cursor() as cur:

        cur.executemany(
            """
            INSERT INTO sensor_readings
            (time, device_id, temperature, humidity)
            VALUES (%s, %s, %s, %s)
            """,
            records
        )
```

For very large imports, evaluate PostgreSQL `COPY` and Psycopg's COPY interface.

The best approach depends on record size, transaction requirements and ingestion throughput.

---

# PART 08 — STREAMING AND EVENT INTEGRATION

# 32. Apache Kafka Fundamentals

Let's imagine 50,000 sensors continuously sending events.

We want to receive these events reliably and deliver them to TimescaleDB.

Kafka can act as a distributed event streaming platform.

It stores events in topics and allows consumers to process them.

```text
SENSORS
   │
   ▼
KAFKA PRODUCERS
   │
   ▼
KAFKA TOPIC
   │
   ▼
KAFKA CONSUMERS
   │
   ▼
TIMESCALEDB
```

## 32.1 Producer

A producer publishes events to Kafka.

Example:

```json
{
  "event_id": "sensor-101-0001",
  "device_id": 101,
  "timestamp": "2026-12-21T10:00:00Z",
  "temperature": 28.5
}
```

## 32.2 Topic

A topic is a named stream of events.

Example:

```text
sensor-readings
```

Multiple producers can publish to it.

## 32.3 Partition

A topic can be divided into partitions.

Partitions allow Kafka to distribute storage and processing across brokers.

A partition is an ordered log.

Ordering is guaranteed within a partition, not globally across every partition in a topic.

## 32.4 Consumer

A consumer reads events from Kafka.

It processes them and writes them into TimescaleDB.

## 32.5 Consumer group

A consumer group allows multiple consumers to cooperate in processing topic partitions.

Within one consumer group, a partition is assigned to one consumer at a time under normal group operation.

This helps scale processing.

---

# 33. Kafka-to-TimescaleDB Pipeline

A simple architecture:

```text
        IOT DEVICES
             │
             ▼
       KAFKA PRODUCERS
             │
             ▼
       KAFKA TOPIC
             │
             ▼
       CONSUMER GROUP
             │
             ▼
      VALIDATION LAYER
             │
             ▼
       BATCH WRITER
             │
             ▼
        TIMESCALEDB
```

The consumer performs:

1. Read messages.
2. Decode events.
3. Validate fields.
4. Normalise timestamps.
5. Detect invalid records.
6. Batch valid records.
7. Insert into TimescaleDB.
8. Commit offsets according to the delivery strategy.

## 33.1 Why not commit immediately?

Imagine a consumer:

1. Reads a Kafka event.
2. Commits the offset.
3. Crashes before inserting into TimescaleDB.

The event may be considered consumed even though the database never received it.

That can cause data loss.

A safer design generally commits progress only after the database write has succeeded.

But this introduces another situation.

## 33.2 Database write succeeds, offset commit fails

Suppose:

1. Consumer reads an event.
2. Database insert succeeds.
3. Consumer crashes before committing the Kafka offset.

After restarting, the consumer may read the same event again.

This can produce duplicates.

Therefore, the database ingestion layer should be idempotent.

## 33.3 At-least-once delivery

At-least-once means an event may be delivered more than once, but the system attempts not to lose successfully produced messages under its configured guarantees.

Duplicates must be handled.

## 33.4 At-most-once delivery

At-most-once means events are not intentionally redelivered after acknowledgement, but some may be lost if failure occurs at the wrong moment.

## 33.5 Exactly-once semantics

Exactly-once is often misunderstood.

Kafka transactions can provide exactly-once processing within supported Kafka workflows.

But combining Kafka and an external PostgreSQL database requires additional coordination.

A successful Kafka transaction does not automatically create an atomic transaction spanning Kafka and TimescaleDB.

A practical design often uses:

- At-least-once delivery.
- Idempotent database writes.
- Stable event identifiers.
- Correct offset management.
- Reconciliation where necessary.

That is much safer than promising magical exactly-once behaviour. 😄

---

# 34. MQTT and IoT Integration

MQTT is a lightweight publish/subscribe messaging protocol commonly used in IoT.

Imagine hundreds of sensors.

Instead of each sensor knowing the database address, sensors publish messages to an MQTT broker.

```text
SENSORS
   │
   ▼
MQTT BROKER
   │
   ▼
MQTT CONSUMER
   │
   ▼
BACKEND
   │
   ▼
TIMESCALEDB
```

## 34.1 Publisher

The sensor publishes a message.

## 34.2 Broker

The broker receives and distributes messages.

## 34.3 Subscriber

The backend subscribes to the relevant topic.

Example topic:

```text
factory/plant-1/device-101/temperature
```

The backend receives the message and writes it to TimescaleDB.

## 34.4 MQTT quality of service

MQTT commonly provides three QoS levels.

**QoS 0 — At most once**

No acknowledgement-based delivery guarantee.

**QoS 1 — At least once**

The message may be delivered more than once.

**QoS 2 — Exactly once at the MQTT protocol exchange level**

Uses a more involved handshake to avoid duplicate delivery within the protocol's defined scope.

Do not assume MQTT QoS 2 guarantees exactly-once database insertion across your entire application.

Your database ingestion still needs idempotency.

---

# 35. Change Data Capture

CDC means Change Data Capture.

It is a technique for identifying and publishing database changes.

Imagine a PostgreSQL application changes a device's configuration.

A CDC system captures that change and sends it to another service.

```text
SOURCE DATABASE
       │
       ▼
    WAL / LOG
       │
       ▼
   CDC CONNECTOR
       │
       ▼
  MESSAGE BROKER
       │
       ▼
   DOWNSTREAM SYSTEM
```

CDC can be used to:

- Synchronise databases.
- Update search indexes.
- Feed analytics systems.
- Build event-driven architectures.
- Maintain data pipelines.

PostgreSQL logical replication and its WAL-based change mechanisms are important foundations.

A CDC pipeline requires careful handling of:

- Replication slots.
- WAL retention.
- Schema changes.
- Duplicate events.
- Ordering.
- Consumer lag.
- Recovery.

CDC is not the same thing as a periodic SQL export.

It captures changes continuously or incrementally through a change stream.

---

# 36. Backpressure and Retry Handling

Imagine sensors produce 100,000 events per second.

But the database can safely process only 60,000 events per second under the current workload.

What happens?

The backlog grows.

This is a backpressure problem.

## 36.1 What is backpressure?

Backpressure is a mechanism or system response that prevents a fast producer from overwhelming a slower consumer.

Possible strategies:

- Limit producer rate.
- Pause message consumption.
- Increase consumer capacity.
- Batch writes.
- Scale database resources.
- Reduce unnecessary processing.
- Apply load shedding where appropriate.

## 36.2 Retry handling

Suppose the database is temporarily unavailable.

The application retries failed writes.

But what if it retries too aggressively?

Thousands of retries can make the outage worse.

This is called a retry storm.

A better strategy uses:

**Exponential backoff**

Wait progressively longer between retries.

Example:

```text
Attempt 1 → Wait 1 second
Attempt 2 → Wait 2 seconds
Attempt 3 → Wait 4 seconds
Attempt 4 → Wait 8 seconds
```

**Jitter**

Add randomness to retry delays.

This prevents many clients from retrying simultaneously.

**Maximum retry limit**

Avoid retrying forever without a recovery strategy.

## 36.3 Dead-letter queues

A dead-letter queue stores messages that cannot be processed successfully after the configured retry policy.

Example:

```text
KAFKA MESSAGE
      │
      ▼
PROCESSING
      │
      ▼
FAILED
      │
      ▼
RETRIES EXHAUSTED
      │
      ▼
DEAD-LETTER QUEUE
```

This allows engineers to inspect problematic events without blocking the entire pipeline.

---

# PART 09 — PERFORMANCE ENGINEERING

# 37. Understanding Database Performance

A database query can be slow for many different reasons.

Possible causes:

- Poor SQL.
- Missing or unsuitable indexes.
- Too many chunks.
- Large scans.
- Inefficient joins.
- Insufficient memory.
- Slow storage.
- Lock contention.
- Excessive connections.
- Network latency.
- Background maintenance.

The first task is not to optimise.

It is to identify the bottleneck.

## 37.1 Latency

Latency is the time taken to complete an operation.

Example:

```text
Query starts: 10:00:00.000
Query ends:   10:00:00.250

Latency = 250 ms
```

## 37.2 Throughput

Throughput measures how much work the system completes per unit time.

Example:

```text
Database inserts 50,000 readings per second.
```

That is an ingestion throughput measurement.

## 37.3 P50, P95 and P99

Average latency can hide bad user experiences.

Imagine:

```text
P50 = 20 ms
P95 = 150 ms
P99 = 900 ms
```

This means most requests are fast, but the slowest tail is significantly slower.

P95 and P99 are important for production systems.

## 37.4 Throughput versus latency

Increasing concurrency may increase throughput until resources become saturated.

But after saturation, latency can rise sharply.

The objective is not maximum concurrency at any cost.

It is sustainable throughput at acceptable latency.

---

# 38. Query Optimisation

Let's examine a query.

```sql
SELECT *
FROM sensor_readings
WHERE device_id = 101
ORDER BY time DESC
LIMIT 100;
```

Questions:

- Is the time range constrained?
- Is the device ID indexed?
- Does the query need every column?
- How many chunks are examined?
- How many rows are returned?
- Does the plan use an efficient index?

## 38.1 Avoid SELECT *

If you only need two columns:

```sql
SELECT time, temperature
FROM sensor_readings
WHERE device_id = 101;
```

Do not retrieve every column unnecessarily.

This can reduce:

- Data transfer.
- Memory use.
- Processing.
- Unneeded column access.

## 38.2 Use suitable time filters

Prefer:

```sql
WHERE time >= NOW() - INTERVAL '1 day'
```

over an unnecessarily broad scan.

A query should retrieve only the data required.

## 38.3 Use LIMIT appropriately

```sql
SELECT *
FROM sensor_readings
ORDER BY time DESC
LIMIT 100;
```

This restricts the result size.

But `LIMIT` alone does not guarantee a cheap query.

The database may still need to sort a large set if no suitable access path exists.

## 38.4 Avoid unnecessary function wrapping

A query like:

```sql
WHERE DATE(time) = CURRENT_DATE
```

may make index usage or partition pruning less straightforward.

A range predicate is often clearer:

```sql
WHERE time >= CURRENT_DATE
  AND time < CURRENT_DATE + INTERVAL '1 day'
```

Time-zone semantics must still be correct for the application.

---

# 39. Index Optimisation

Indexes help query access but cost storage and maintenance.

Imagine an index on:

```text
device_id
```

A query filters by device.

Now another query filters by device and orders by time.

A composite index may help.

```sql
CREATE INDEX idx_device_time
ON sensor_readings(device_id, time DESC);
```

## 39.1 Column order

An index:

```text
(device_id, time)
```

organises keys differently from:

```text
(time, device_id)
```

The leading column matters.

For B-tree indexes, leading-column conditions are especially important for many access patterns.

## 39.2 Covering indexes

A covering index contains the columns needed by a query, potentially allowing an index-only scan when visibility information and other conditions permit.

Example:

```sql
CREATE INDEX idx_device_time_temp
ON sensor_readings(device_id, time DESC)
INCLUDE (temperature);
```

This may help queries that filter by device and time while returning temperature.

But the index becomes larger and more expensive to maintain.

## 39.3 Partial indexes

A partial index contains only rows matching a condition.

Example:

```sql
CREATE INDEX idx_active_devices
ON devices(device_id)
WHERE is_active = TRUE;
```

This is useful when queries repeatedly target a small subset of records.

For hypertables, index design must also consider chunk structure and supported index rules.

---

# 40. Batch Size Optimisation

Suppose the application inserts 1 million readings.

We test:

| Batch Size | Batches |
|---:|---:|
| 100 | 10,000 |
| 1,000 | 1,000 |
| 5,000 | 200 |
| 10,000 | 100 |
| 50,000 | 20 |

Larger batches reduce the number of operations.

But they can also:

- Consume more application memory.
- Increase transaction duration.
- Increase rollback cost.
- Increase latency for individual events.
- Create larger bursts of database work.

The correct batch size must be measured.

## 40.1 Benchmark design

Test multiple batch sizes with:

- The same dataset.
- The same hardware.
- The same schema.
- The same indexes.
- Comparable concurrency.
- Warm and cold cache conditions where relevant.

Measure:

- Rows per second.
- Batch latency.
- CPU.
- Memory.
- Disk throughput.
- WAL generation.
- Database errors.

---

# 41. Memory Engineering

PostgreSQL uses several memory areas.

Important settings include:

**shared_buffers**

Memory PostgreSQL uses for shared buffer caching.

**work_mem**

Memory available for individual sort and hash operations, subject to execution and concurrency behaviour.

**maintenance_work_mem**

Memory available for certain maintenance operations.

**effective_cache_size**

A planner estimate of the memory likely available for caching; it does not allocate that amount.

### Why can work_mem be dangerous?

Suppose:

```text
work_mem = 64 MB
```

A query may perform multiple sort and hash operations.

Many concurrent queries may each use memory for multiple operations.

Therefore, memory consumption can exceed a simple one-query calculation.

Do not increase memory settings blindly.

Measure actual workload behaviour.

---

# 42. CPU and Disk I/O Engineering

## 42.1 CPU-bound queries

A query may be CPU-bound when it performs:

- Large aggregations.
- Complex expressions.
- Compression or decompression.
- Expensive sorting.
- Heavy joins.

Potential improvements:

- Reduce unnecessary calculations.
- Pre-aggregate data.
- Optimise query plans.
- Use appropriate storage layouts.
- Reduce repeated scans.

## 42.2 I/O-bound queries

A query may be I/O-bound when it reads large amounts of data from storage.

Potential improvements:

- Reduce scanned data.
- Improve indexing.
- Use chunk pruning.
- Improve data locality.
- Consider columnstore.
- Use continuous aggregates.

## 42.3 Linux monitoring

Useful commands:

```bash
top
```

Shows process and CPU activity.

```bash
free -h
```

Shows memory usage.

```bash
iostat -xz 1
```

Shows disk I/O statistics when the appropriate sysstat tools are installed.

```bash
vmstat 1
```

Shows system memory, process and I/O-related statistics.

```bash
df -h
```

Shows filesystem capacity.

Database engineering requires understanding the machine beneath the database.

---

# 43. WAL and Checkpoint Engineering

WAL records database changes before corresponding data pages are safely written to their final locations.

It supports recovery and durability.

A checkpoint establishes a recovery point by ensuring relevant dirty pages are written to storage.

Important concepts:

**WAL generation:** How quickly new WAL records are produced.

**Checkpoint:** A process that flushes dirty data pages according to PostgreSQL's checkpoint mechanisms.

**Checkpoint frequency:** How often checkpoints occur.

**Checkpoint pressure:** The I/O and operational impact of checkpoint activity.

High-ingestion workloads can generate significant WAL.

Monitor:

- WAL generation.
- WAL storage.
- Checkpoint frequency.
- Checkpoint write time.
- Replication lag.
- Disk throughput.

Do not disable durability mechanisms to obtain benchmark numbers that cannot be trusted in production.

---

# 44. Autovacuum and Maintenance

PostgreSQL uses MVCC.

Old row versions may become obsolete after transactions no longer need them.

Autovacuum performs automatic cleanup and statistics maintenance.

High-ingestion systems need careful monitoring of:

- Dead tuples.
- Vacuum frequency.
- Analyze frequency.
- Transaction ID age.
- Long-running transactions.
- Table and index bloat.

TimescaleDB does not remove these PostgreSQL responsibilities.

A production engineer must understand them.

---

# 45. Benchmarking and Performance Testing

A benchmark measures system behaviour under a defined workload.

A meaningful benchmark must be repeatable.

## 45.1 What should we measure?

**Ingestion:**

- Rows per second.
- Batch latency.
- WAL volume.
- CPU usage.

**Queries:**

- Execution time.
- P95 latency.
- Rows scanned.
- Buffers read.
- Rows returned.

**Storage:**

- Raw size.
- Index size.
- Columnstore size.
- Compression ratio.

**Reliability:**

- Error rate.
- Recovery time.
- Replication lag.
- Data loss under tested failure conditions.

## 45.2 A simple benchmark calculation

Suppose we insert:

```text
1,000,000 rows
```

Time taken:

```text
20 seconds
```

Throughput:

```text
1,000,000 / 20

= 50,000 rows/second
```

This number is meaningful only when we also describe:

- Hardware.
- Schema.
- Indexes.
- Batch size.
- Concurrency.
- Durability settings.
- Database version.
- Cache conditions.

A benchmark without its conditions is incomplete.

---

# PART 10 — PRODUCTION RELIABILITY AND SECURITY

# 46. Database Authentication

Authentication answers:

"Who are you?"

PostgreSQL supports several authentication mechanisms.

Examples include:

- Password-based authentication.
- SCRAM authentication.
- Certificate-based authentication.
- Other configured authentication methods.

Applications should use dedicated database accounts.

Do not connect every service as the PostgreSQL superuser.

Example:

```sql
CREATE ROLE sensor_app
WITH LOGIN PASSWORD 'replace-with-secret';
```

In production, use secure secret management rather than hardcoding passwords.

---

# 47. Authorisation and Role-Based Access Control

Authorisation answers:

"What are you allowed to do?"

Example:

```sql
GRANT CONNECT
ON DATABASE telemetry
TO sensor_app;
```

Grant schema usage:

```sql
GRANT USAGE
ON SCHEMA public
TO sensor_app;
```

Grant access to the relevant table:

```sql
GRANT SELECT, INSERT
ON sensor_readings
TO sensor_app;
```

The application may not need:

- DROP TABLE.
- CREATE ROLE.
- ALTER SYSTEM.
- Superuser access.

Follow the principle of least privilege.

Give each account only the permissions it needs.

---

# 48. Row-Level Security

Row-Level Security, or RLS, restricts which rows a user can access.

Imagine a multi-tenant sensor platform.

Customer A must not see Customer B's data.

We can introduce a `tenant_id` column.

```sql
ALTER TABLE sensor_readings
ADD COLUMN tenant_id BIGINT;
```

Enable RLS:

```sql
ALTER TABLE sensor_readings
ENABLE ROW LEVEL SECURITY;
```

Create a policy:

```sql
CREATE POLICY tenant_isolation
ON sensor_readings
USING (
    tenant_id =
    current_setting('app.tenant_id')::BIGINT
);
```

Now queries are restricted according to the session setting.

### Important security warning

The application must set tenant context securely.

Users must not be able to arbitrarily choose another tenant's identifier.

RLS is a database enforcement layer, not a replacement for authentication.

Also verify TimescaleDB and Hypercore version-specific restrictions before applying RLS to columnstore data.

---

# 49. TLS and Network Security

TLS protects information travelling across a network.

Without encrypted transport, sensitive information may be exposed to network interception.

Database connections should use appropriate TLS configuration.

Other important measures:

- Restrict network access.
- Avoid public database exposure.
- Use firewall rules.
- Rotate credentials.
- Store secrets securely.
- Disable unnecessary privileges.
- Monitor suspicious activity.

Do not assume that a database is secure simply because it has a password.

---

# 50. Replication

Replication maintains copies of database information across multiple database instances.

Imagine a primary database and a standby.

```text
          PRIMARY DATABASE
                 │
                 ▼
             WAL STREAM
                 │
                 ▼
          STANDBY DATABASE
```

The standby receives and replays WAL.

This can support:

- High availability.
- Disaster recovery.
- Read-only workloads.
- Maintenance planning.

## 50.1 Physical replication

Physical replication transfers database-level changes through WAL.

The standby maintains a physical copy of the database cluster.

## 50.2 Streaming replication

WAL records are continuously streamed from the primary to a standby.

## 50.3 Synchronous replication

The primary waits for configured standby acknowledgement before considering certain commits complete.

This can reduce the possibility of losing acknowledged transactions during specific failures.

But it can increase transaction latency.

## 50.4 Asynchronous replication

The primary does not wait for standby acknowledgement for each commit.

This generally reduces write latency but can allow some recent committed changes to be absent from the standby after a primary failure.

## 50.5 Replication lag

Replication lag is the delay between changes on the primary and their application or availability on a standby.

Monitor it.

A read replica with significant lag may return stale information.

---

# 51. High Availability and Failover

High availability means designing a system to continue providing service despite certain failures.

Imagine the primary database crashes.

A standby may be promoted to become the new primary.

```text
         PRIMARY DATABASE
                │
                ▼
             FAILURE
                │
                ▼
         FAILOVER PROCESS
                │
                ▼
        PROMOTE STANDBY
                │
                ▼
        NEW PRIMARY DATABASE
```

This process is called failover.

## 51.1 Automatic versus manual failover

Manual failover requires an operator to initiate the change.

Automatic failover uses orchestration and health checks.

Automatic systems require safeguards against:

- False failure detection.
- Split-brain conditions.
- Stale replicas.
- Incorrect promotion.
- Network partitions.

## 51.2 Split brain

Split brain occurs when multiple nodes incorrectly believe they are the authoritative primary.

This can create conflicting writes.

A proper HA architecture requires coordination and fencing mechanisms.

## 51.3 RPO and RTO

**RPO — Recovery Point Objective**

How much data loss, measured in time, can the business tolerate?

**RTO — Recovery Time Objective**

How long can the service remain unavailable?

Example:

```text
RPO = 5 minutes
RTO = 30 minutes
```

This means the recovery design targets no more than five minutes of data loss and restoration of service within thirty minutes.

These are business requirements that drive technical architecture.

---

# 52. Backup and Recovery

Replication is not a backup.

Suppose someone accidentally deletes 30 days of sensor data.

The deletion may replicate to the standby.

Now both copies contain the deletion.

A backup provides an independent recovery path.

## 52.1 Logical backup

PostgreSQL provides `pg_dump`.

Example:

```bash
pg_dump -U postgres -d telemetry -Fc \
  -f telemetry_backup.dump
```

Restore:

```bash
pg_restore -U postgres -d telemetry \
  telemetry_backup.dump
```

Logical backups are useful for database-level export and restoration.

## 52.2 Physical backup

Physical backups preserve database files and the information needed for recovery.

They are commonly used for larger PostgreSQL deployments.

## 52.3 WAL archiving

PostgreSQL can archive WAL files.

Combined with a suitable base backup, this supports point-in-time recovery.

## 52.4 Point-in-time recovery

Imagine the database is accidentally damaged at 10:45 AM.

A backup from midnight exists.

WAL archives are available.

Point-in-time recovery may allow restoration to a time shortly before the incident.

This requires correct backup and WAL archiving configuration.

## 52.5 Backup testing

A backup that has never been restored is an unverified assumption.

Test:

- Backup creation.
- Backup integrity.
- Restore process.
- Recovery time.
- Recovered record counts.
- Application connectivity.

---

# PART 11 — MONITORING AND OBSERVABILITY

# 53. Monitoring versus Observability

Monitoring tells us whether known conditions are healthy.

Observability helps us investigate why an unfamiliar problem occurred.

Example:

Monitoring alert:

```text
Disk usage > 90%
```

Observability investigation:

- Which table grew?
- Which chunks grew?
- Which indexes grew?
- Which ingestion pipeline changed?
- Which background jobs are running?
- Is WAL consuming storage?
- Are backups accumulating?

Monitoring detects.

Observability helps explain.

---

# 54. PostgreSQL System Views

PostgreSQL provides system catalogs and monitoring views.

## 54.1 Active queries

```sql
SELECT
    pid,
    state,
    query,
    query_start
FROM pg_stat_activity;
```

This helps identify currently running queries and connections.

## 54.2 Database statistics

```sql
SELECT *
FROM pg_stat_database;
```

This provides database-level statistics.

## 54.3 Table statistics

```sql
SELECT *
FROM pg_stat_user_tables;
```

This helps inspect table activity.

## 54.4 Index statistics

```sql
SELECT *
FROM pg_stat_user_indexes;
```

This helps investigate index usage.

## 54.5 Locks

```sql
SELECT *
FROM pg_locks;
```

Locks help coordinate concurrent operations.

A large number of waiting queries may indicate contention.

---

# 55. TimescaleDB Monitoring Views

TimescaleDB provides information views for its own structures and jobs.

Examples:

```sql
SELECT *
FROM timescaledb_information.hypertables;
```

```sql
SELECT *
FROM timescaledb_information.chunks;
```

```sql
SELECT *
FROM timescaledb_information.jobs;
```

```sql
SELECT *
FROM timescaledb_information.job_stats;
```

These help investigate:

- Hypertable configuration.
- Chunk organisation.
- Background job definitions.
- Job execution status.

Column availability may vary by version.

Use the installed version's documentation for exact schemas.

---

# 56. Prometheus and Grafana

Prometheus collects and stores monitoring metrics.

Grafana visualises metrics and other data sources.

A common architecture:

```text
DATABASE
    │
    ▼
EXPORTER / METRICS
    │
    ▼
PROMETHEUS
    │
    ▼
GRAFANA
    │
    ▼
DASHBOARDS AND ALERTS
```

## 56.1 What can we monitor?

- Database availability.
- Active connections.
- Query latency.
- CPU utilisation.
- Memory usage.
- Disk capacity.
- WAL generation.
- Replication lag.
- Background job failures.
- Ingestion throughput.
- Error rates.

## 56.2 Why not store every monitoring metric in the same database?

You can, but think carefully.

If your monitoring system depends entirely on the database it is monitoring, a database outage may also affect monitoring.

Independent monitoring infrastructure provides better visibility during failures.

---

# PART 12 — PRODUCTION DEPLOYMENT

# 57. Development versus Production

A database running on a developer laptop is not automatically production-ready.

Production introduces:

- Security requirements.
- Availability requirements.
- Backup requirements.
- Monitoring.
- Capacity planning.
- Upgrade procedures.
- Incident response.

## 57.1 Environment separation

Use separate environments:

```text
DEVELOPMENT
     │
     ▼
TESTING
     │
     ▼
STAGING
     │
     ▼
PRODUCTION
```

Each environment has a different purpose.

**Development:** Build features.

**Testing:** Validate correctness.

**Staging:** Test production-like configuration.

**Production:** Serve real users and business workloads.

## 57.2 Configuration management

Do not hardcode:

- Database passwords.
- Production URLs.
- Secret keys.
- Cloud credentials.

Use environment variables or a proper secret-management solution.

## 57.3 Container deployment

Docker helps package applications and their dependencies.

But a production database container requires careful treatment of:

- Persistent volumes.
- Backups.
- Resource limits.
- Networking.
- Secrets.
- Upgrades.
- Monitoring.

A container is not a backup strategy.

---

# 58. Database Migrations

A database migration changes database structure or data.

Example:

Version 1:

```sql
CREATE TABLE devices (
    device_id BIGINT PRIMARY KEY,
    name TEXT
);
```

Version 2 adds a new column:

```sql
ALTER TABLE devices
ADD COLUMN location TEXT;
```

This is a schema migration.

## 58.1 Why migrations matter

Applications evolve.

New features require:

- New tables.
- New columns.
- Indexes.
- Constraints.
- Data transformations.

A migration system tracks these changes in a controlled sequence.

## 58.2 Alembic

Alembic is a database migration tool commonly used with SQLAlchemy.

It helps manage schema changes over time.

Typical workflow:

```text
APPLICATION CHANGE
       │
       ▼
GENERATE MIGRATION
       │
       ▼
REVIEW SQL CHANGES
       │
       ▼
APPLY TO TEST DATABASE
       │
       ▼
VALIDATE
       │
       ▼
DEPLOY
```

## 58.3 Migration safety

A migration can lock tables or rewrite large amounts of data.

Before applying a production migration, investigate:

- Lock behaviour.
- Data volume.
- Execution time.
- Rollback strategy.
- Application compatibility.
- Index creation strategy.

Some index operations support concurrent creation, reducing blocking, but they have their own restrictions.

---

# 59. Upgrades and Version Management

A database upgrade changes its software version.

This may introduce:

- New features.
- Bug fixes.
- Performance changes.
- Behaviour changes.
- Compatibility issues.

A safe upgrade process includes:

1. Read release notes.
2. Check PostgreSQL compatibility.
3. Check extension compatibility.
4. Test on a copy.
5. Verify backups.
6. Plan downtime or transition strategy.
7. Upgrade.
8. Validate queries.
9. Check background jobs.
10. Monitor performance.

Never upgrade a critical production database simply because a new version exists.

---

# PART 13 — INDUSTRY SYSTEM DESIGN

# 60. Project 01 — Industrial IoT Monitoring

## Problem

A company operates 20,000 industrial machines.

Each machine reports:

- Temperature.
- Pressure.
- Vibration.
- Operating state.

The company needs to identify abnormal behaviour.

## Architecture

```text
20,000 MACHINES
       │
       ▼
     MQTT
       │
       ▼
   INGESTION
       │
       ▼
  TIMESCALEDB
       │
       ├──────────────┐
       │              │
       ▼              ▼
 CONTINUOUS       HYPERCORE
 AGGREGATES       COLUMNSTORE
       │              │
       └──────┬───────┘
              │
              ▼
         FASTAPI
              │
              ▼
         REACT UI
```

## Engineering challenges

- High ingestion throughput.
- Missing sensor readings.
- Duplicate events.
- Late-arriving data.
- Historical corrections.
- Storage growth.
- Dashboard latency.
- Alert accuracy.

## Expected deliverables

- Database schema.
- Ingestion service.
- Sensor simulator.
- Continuous aggregate.
- Retention configuration.
- Monitoring dashboard.
- Performance report.

---

# 61. Project 02 — Server Observability Platform

## Problem

An organisation operates hundreds of servers.

It needs to monitor:

- CPU.
- RAM.
- Disk.
- Network traffic.
- Application latency.

## Architecture

```text
SERVER AGENTS
      │
      ▼
METRICS COLLECTOR
      │
      ▼
TIMESCALEDB
      │
      ▼
ANALYTICS
      │
      ▼
GRAFANA
```

## Engineering challenges

- High-cardinality labels.
- Large metric volume.
- Time-range filtering.
- Retention.
- Downsampling.
- P95 and P99 latency.
- Alert noise.

---

# 62. Project 03 — Vehicle Telemetry Platform

## Problem

A logistics company tracks 5,000 vehicles.

Every vehicle reports GPS location, speed and engine information.

## Data model

```sql
CREATE TABLE vehicle_readings (
    time TIMESTAMPTZ NOT NULL,
    vehicle_id BIGINT NOT NULL,
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION,
    speed DOUBLE PRECISION,
    fuel_level DOUBLE PRECISION
);
```

## Engineering challenges

- Out-of-order events.
- GPS inaccuracies.
- Vehicle identity.
- Geospatial queries.
- High ingestion.
- Historical route analysis.

PostGIS can complement PostgreSQL and TimescaleDB for advanced geospatial operations.

TimescaleDB handles time-based organisation; PostGIS provides specialised spatial functionality.

---

# 63. Project 04 — Energy Intelligence Platform

## Problem

An energy company wants to understand electricity consumption.

It receives:

- Voltage.
- Current.
- Power.
- Energy usage.
- Battery status.

## Engineering tasks

- Calculate consumption.
- Calculate time-weighted averages.
- Identify peak usage.
- Produce hourly and daily summaries.
- Compare historical periods.
- Detect unusual consumption.

A particularly important distinction:

Power is a rate.

Energy is accumulated usage over time.

Do not confuse watts with watt-hours.

---

# 64. Project 05 — Financial Time-Series Analytics

## Problem

A financial analytics platform stores price and volume observations.

Example:

```text
Timestamp       Symbol    Price    Volume
-----------------------------------------
10:00:01        ABC       100.5    1200
10:00:02        ABC       100.8    900
10:00:03        ABC       100.2    1500
```

## Engineering tasks

- Store price observations.
- Calculate time buckets.
- Calculate moving averages.
- Calculate volume summaries.
- Analyse volatility.
- Maintain historical data.
- Compare time intervals.

Financial data requires careful treatment of:

- Exchange calendars.
- Time zones.
- Market sessions.
- Missing observations.
- Corrections.
- Data provenance.

---

# PART 14 — ADVANCED SYSTEM INTEGRATION

# 65. Multi-Tenant Architecture

A multi-tenant application serves multiple customers using shared infrastructure.

Example:

```text
CUSTOMER A
CUSTOMER B
CUSTOMER C
      │
      ▼
APPLICATION
      │
      ▼
TENANT-AWARE DATA MODEL
      │
      ▼
TIMESCALEDB
```

A tenant identifier associates records with a customer.

Example:

```sql
CREATE TABLE tenant_readings (
    time TIMESTAMPTZ NOT NULL,
    tenant_id BIGINT NOT NULL,
    device_id BIGINT NOT NULL,
    temperature DOUBLE PRECISION
);
```

Important considerations:

- Tenant isolation.
- Query filtering.
- Row-level security.
- Indexing.
- High-cardinality tenant identifiers.
- Noisy-neighbour workloads.
- Data export.
- Tenant deletion.
- Compliance.

Do not assume a tenant ID automatically provides security.

Enforce tenant isolation at the database and application layers.

---

# 66. API Design for Time-Series Data

Time-series APIs must avoid returning enormous datasets accidentally.

Bad API:

```text
GET /all-readings
```

This may return millions of records.

Better:

```text
GET /devices/101/readings?start=...&end=...
```

Use:

- Time-range filtering.
- Pagination.
- Result limits.
- Aggregation endpoints.
- Authentication.
- Rate limiting.

For long historical ranges, return aggregated summaries instead of every raw reading.

## 66.1 API response design

Example:

```json
{
  "device_id": 101,
  "interval": "1 hour",
  "readings": [
    {
      "bucket": "2026-12-21T10:00:00Z",
      "average_temperature": 28.5
    }
  ]
}
```

Good API design reduces unnecessary database work.

---

# 67. Caching

Caching stores reusable results so they do not need to be recalculated or fetched repeatedly.

Imagine 5,000 users open the same dashboard.

The dashboard asks for yesterday's daily summary.

If the result changes rarely, caching may reduce repeated database queries.

```text
USERS
  │
  ▼
API
  │
  ▼
CACHE
  │
  ├── HIT → RETURN RESULT
  │
  └── MISS
        │
        ▼
    TIMESCALEDB
```

Redis is one possible caching technology.

But caching introduces consistency challenges.

What happens when new readings arrive?

The cached summary may become stale.

Strategies include:

- Time-to-live expiration.
- Explicit invalidation.
- Event-based invalidation.
- Versioned cache keys.

Do not cache every query automatically.

Cache results when the performance benefit justifies the consistency complexity.

---

# 68. Rate Limiting

Rate limiting controls how frequently a client can send requests.

Example:

```text
Client A → 100 requests/minute
Client B → 100 requests/minute
```

This protects the backend from uncontrolled request volume.

It can also prevent one tenant from consuming all resources.

Rate limiting is commonly implemented at the API gateway or application layer.

It complements database workload management; it does not replace it.

---

# PART 15 — ADVANCED TROUBLESHOOTING

# 69. Production Incident: Slow Queries

Imagine a dashboard suddenly becomes slow.

Users report:

"Yesterday it was fast. Today it takes 20 seconds."

Don't immediately create indexes.

Follow a structured investigation.

### Step 1: Identify the affected query

Use query logs or `pg_stat_statements` where enabled.

### Step 2: Inspect execution plan

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT ...
```

### Step 3: Check chunk pruning

Is the query scanning too many chunks?

### Step 4: Check indexes

Is the access path suitable?

### Step 5: Check data growth

Has the dataset increased significantly?

### Step 6: Check resources

- CPU.
- RAM.
- Disk.
- I/O.
- Connections.

### Step 7: Check background activity

Could a refresh, vacuum or columnstore conversion be consuming resources?

### Step 8: Compare historical performance

Did a deployment or schema change alter the plan?

The goal is to identify the actual root cause.

---

# 70. Production Incident: Ingestion Failure

Suppose sensors are still publishing data, but the database is not receiving readings.

Investigate:

1. Is the sensor connected?
2. Is the broker receiving events?
3. Is the consumer running?
4. Is the message backlog growing?
5. Are validation failures occurring?
6. Is the database accepting connections?
7. Is the database disk full?
8. Are transactions failing?
9. Are retries working?
10. Are messages accumulating in the dead-letter queue?

A failure in the pipeline does not necessarily mean TimescaleDB itself is broken.

Investigate every stage.

---

# 71. Production Incident: Disk Space Exhaustion

The database disk reaches 95%.

Possible causes:

- Raw data growth.
- Index growth.
- WAL accumulation.
- Backup files.
- Failed retention jobs.
- Replication slots retaining WAL.
- Unexpected data duplication.
- Temporary query files.

Investigation commands:

```bash
df -h
```

Inspect filesystem usage.

```sql
SELECT pg_database_size('telemetry');
```

Check database size.

Inspect table sizes:

```sql
SELECT
    relname,
    pg_size_pretty(
        pg_total_relation_size(relid)
    )
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC;
```

Do not simply delete random database files.

That can destroy database integrity.

Use supported database operations and investigate the cause first.

---

# 72. Production Incident: Connection Exhaustion

Symptoms:

```text
too many connections
```

Possible causes:

- Too many application workers.
- Missing connection pooling.
- Connections not being released.
- Long-running transactions.
- Connection leaks.
- Excessive parallel services.

Investigate:

```sql
SELECT
    state,
    COUNT(*)
FROM pg_stat_activity
GROUP BY state;
```

Then inspect connection ownership and query activity.

Fix the application and pooling architecture rather than blindly increasing `max_connections`.

---

# 73. Production Incident: Replication Lag

A standby is several minutes behind the primary.

Possible causes:

- Network problems.
- Slow standby storage.
- Heavy WAL generation.
- Replay bottlenecks.
- Long-running recovery operations.

Investigate:

- WAL send and replay positions.
- Standby replay delay.
- Network throughput.
- Storage latency.
- Replication slot status.

A lagging replica may return stale data.

Applications must understand this consistency trade-off.

---

# PART 16 — PRODUCTION ARCHITECTURE AND DECISION-MAKING

# 74. Choosing Between Direct PostgreSQL and TimescaleDB

Not every application needs TimescaleDB.

Consider an application storing:

```text
500 users
1,000 products
2,000 orders
```

A normal PostgreSQL schema may be entirely sufficient.

Now consider:

```text
50,000 sensors
1 reading/second/device
Several years of historical analytics
```

TimescaleDB's time-series capabilities may become valuable.

Technology selection should consider:

- Data volume.
- Ingestion rate.
- Query patterns.
- Retention.
- Storage cost.
- Analytical complexity.
- Operational requirements.

---

# 75. Choosing Between Rowstore and Columnstore

| Requirement | Likely Suitable Layout |
|---|---|
| Recent inserts | Rowstore |
| Frequent individual updates | Rowstore |
| Single-record lookup | Often rowstore |
| Large historical scans | Columnstore |
| Repeated analytical aggregations | Often columnstore |
| Compression-focused storage | Columnstore |

These are general tendencies, not universal guarantees.

Benchmark your actual queries.

---

# 76. Choosing Continuous Aggregates or Raw Queries

Use raw queries when:

- Data volume is small.
- Queries need exact individual observations.
- Query patterns are unpredictable.
- Fresh raw data is essential.

Use continuous aggregates when:

- Queries repeatedly calculate similar summaries.
- The dataset is large.
- Aggregate intervals are predictable.
- Some refresh delay is acceptable.

Use both when the application needs detailed recent data and fast historical summaries.

---

# 77. Capacity Planning

Capacity planning estimates the resources needed to support future workloads.

Suppose:

```text
Sensors = 20,000
Readings per second per sensor = 1
```

Total ingestion rate:

```text
20,000 rows/second
```

Daily records:

```text
20,000 × 86,400

= 1,728,000,000 rows/day
```

That is 1.728 billion rows per day.

Now suppose the average stored row and its associated overhead consume an illustrative 100 bytes.

Approximate raw data:

```text
1.728 billion × 100 bytes

= 172.8 GB/day
```

This is only a rough estimate.

Actual storage depends on:

- PostgreSQL tuple overhead.
- Indexes.
- Alignment.
- Metadata.
- WAL.
- Compression.
- Actual data types.

Capacity planning must include growth and safety margins.

---

# PART 17 — PRACTICAL ENGINEERING LABORATORIES

# 78. Laboratory 01 — High-Volume Sensor Ingestion

**Objective:** Understand ingestion throughput.

Tasks:

1. Generate 1 million synthetic readings.
2. Insert them individually.
3. Insert them in batches.
4. Test PostgreSQL COPY.
5. Measure throughput.
6. Compare CPU and WAL usage.
7. Record results.

Expected output:

A benchmark report explaining which method performed best under the tested conditions.

# 79. Laboratory 02 — Late Event Processing

**Objective:** Handle out-of-order data.

Tasks:

1. Generate timestamped events.
2. Delay a portion of them.
3. Insert them later.
4. Inspect historical aggregates.
5. Refresh affected continuous aggregate ranges.
6. Verify correctness.

# 80. Laboratory 03 — Idempotent Ingestion

**Objective:** Prevent duplicate logical events.

Tasks:

1. Generate stable event IDs.
2. Insert records.
3. Replay the same events.
4. Use unique constraints and conflict handling.
5. Verify duplicate behaviour.
6. Test concurrent retries.

# 81. Laboratory 04 — Hypercore Benchmark

**Objective:** Compare storage behaviour.

Tasks:

1. Generate representative time-series data.
2. Measure rowstore size.
3. Configure columnstore.
4. Convert eligible historical chunks.
5. Measure storage changes.
6. Benchmark analytical queries.
7. Compare CPU and latency.

# 82. Laboratory 05 — Continuous Aggregate Engineering

**Objective:** Understand materialisation and refresh behaviour.

Tasks:

1. Create hourly aggregates.
2. Create daily aggregates.
3. Configure refresh policies.
4. Insert new events.
5. Insert late events.
6. Refresh affected intervals.
7. Compare raw queries with aggregate queries.
8. Verify mathematical correctness.

# 83. Laboratory 06 — Kafka Integration

**Objective:** Build a streaming pipeline.

Tasks:

1. Create a Kafka topic.
2. Build a Python producer.
3. Generate sensor events.
4. Build a consumer.
5. Validate incoming messages.
6. Batch database writes.
7. Implement retries.
8. Commit offsets safely.
9. Simulate consumer failure.
10. Verify duplicate handling.

# 84. Laboratory 07 — FastAPI Integration

**Objective:** Build a backend application.

Tasks:

1. Create a FastAPI project.
2. Connect to TimescaleDB.
3. Create reading endpoints.
4. Implement validation.
5. Add authentication.
6. Use connection pooling.
7. Add pagination.
8. Implement analytical endpoints.
9. Add structured error handling.
10. Test with pytest.

# 85. Laboratory 08 — Monitoring

**Objective:** Observe database health.

Tasks:

1. Inspect active queries.
2. Monitor database size.
3. Inspect chunk metadata.
4. Monitor background jobs.
5. Export infrastructure metrics.
6. Create Grafana dashboards.
7. Configure alerts.
8. Simulate failures.

# 86. Laboratory 09 — Backup and Recovery

**Objective:** Prove that data can be recovered.

Tasks:

1. Create a logical backup.
2. Restore into a separate database.
3. Validate record counts.
4. Configure a physical backup strategy.
5. Understand WAL archiving.
6. Perform a recovery exercise.
7. Document RPO and RTO.

# 87. Laboratory 10 — Performance Troubleshooting

**Objective:** Diagnose a deliberately inefficient workload.

Tasks:

1. Create an inefficient query.
2. Capture its execution plan.
3. Identify unnecessary scans.
4. Test index alternatives.
5. Compare chunk pruning.
6. Measure resource consumption.
7. Optimise the query.
8. Document the root cause.

---

# PART 18 — FINAL INDUSTRY CAPSTONE

# 88. Time-Series Intelligence Platform

Now we combine our engineering skills into one complete application.

## Problem statement

Build a platform that collects, stores, analyses and visualises time-series information from multiple sensor networks.

The platform should support:

- Multiple customers.
- Multiple devices.
- Continuous ingestion.
- Historical analytics.
- Real-time dashboards.
- Alerts.
- Data retention.
- Secure APIs.
- Monitoring.

## Proposed architecture

```text
               SENSOR NETWORK
                      │
                      ▼
                 MQTT / HTTP
                      │
                      ▼
               INGESTION SERVICE
                      │
             ┌────────┴────────┐
             │                 │
             ▼                 ▼
          KAFKA            VALIDATION
             │                 │
             └────────┬────────┘
                      │
                      ▼
                BATCH WRITER
                      │
                      ▼
                 TIMESCALEDB
                      │
          ┌───────────┼───────────┐
          │           │           │
          ▼           ▼           ▼
      HYPERTABLE   HYPERCORE   CONTINUOUS
                               AGGREGATES
          │           │           │
          └───────────┼───────────┘
                      │
                      ▼
                  FASTAPI
                      │
              ┌───────┴───────┐
              │               │
              ▼               ▼
          REACT UI         GRAFANA
```

This is a conceptual architecture.

The implementation may use direct ingestion instead of Kafka for smaller workloads.

Not every component is mandatory.

Technology must follow workload requirements.

## Capabilities

### Data ingestion

- Sensor registration.
- Event validation.
- Batch insertion.
- Duplicate protection.
- Late-event handling.
- Failure retries.

### Database engineering

- Hypertable design.
- Chunk interval tuning.
- Index optimisation.
- Hypercore configuration.
- Continuous aggregates.
- Retention policies.

### Application engineering

- FastAPI backend.
- REST endpoints.
- Authentication.
- Tenant isolation.
- Connection pooling.
- Error handling.

### Reliability

- Backup.
- Restore.
- Monitoring.
- Alerting.
- Failure investigation.
- Capacity planning.

### Performance

- Ingestion benchmarks.
- Query benchmarks.
- Storage analysis.
- Latency measurements.
- Resource profiling.

## Final deliverables

- Complete source code.
- Database schema.
- Docker configuration.
- Ingestion service.
- API implementation.
- SQL analytical queries.
- Benchmark reports.
- Grafana dashboards.
- Backup and recovery documentation.
- Architecture diagram.
- Engineering decision records.
- Deployment instructions.

---

# PART 19 — ENGINEERING DECISION FRAMEWORK

# 89. How a Professional Database Engineer Thinks

Whenever a problem appears, follow this sequence.

```text
             PROBLEM
                │
                ▼
         UNDERSTAND WORKLOAD
                │
                ▼
          COLLECT EVIDENCE
                │
                ▼
        IDENTIFY ROOT CAUSE
                │
                ▼
        CONSIDER SOLUTIONS
                │
                ▼
          TEST SOLUTIONS
                │
                ▼
         MEASURE RESULTS
                │
                ▼
        DOCUMENT TRADE-OFFS
                │
                ▼
          DEPLOY SAFELY
```

Never jump directly from symptom to configuration change.

For example:

"Database is slow."

That is not a root cause.

Possible root causes include:

- Missing index.
- Too many connections.
- Disk saturation.
- Poor query plan.
- Inefficient continuous aggregate refresh.
- Large historical scan.
- Network latency.
- Lock contention.

A good engineer collects evidence before changing the system.

---

# PART 20 — MODULE 02 ASSESSMENT

# 90. Conceptual Questions

1. What is data ingestion?
2. Explain direct and buffered ingestion.
3. What is batch ingestion?
4. What is streaming ingestion?
5. Differentiate event time and processing time.
6. What are late-arriving events?
7. Explain idempotent ingestion.
8. What is event enrichment?
9. What is historical backfilling?
10. How should backfills affect continuous aggregates?
11. Why does chunk interval matter?
12. What is an active chunk working set?
13. Differentiate time partitioning and space partitioning.
14. Explain chunk pruning.
15. What is Hypercore?
16. Explain segmenting and ordering.
17. Why use rowstore for recent data?
18. Why use columnstore for historical analytics?
19. Explain delta encoding.
20. What is a columnstore policy?
21. What is an invalidation?
22. Explain continuous aggregate materialisation.
23. What is a refresh window?
24. What is hierarchical aggregation?
25. Why can averaging averages produce incorrect results?
26. Explain real-time aggregation.
27. What are time-weighted aggregates?
28. Explain counter resets.
29. What is backpressure?
30. What is a dead-letter queue?
31. Explain Kafka topics and partitions.
32. What is a consumer group?
33. Explain at-least-once delivery.
34. Why is exactly-once database ingestion difficult?
35. What is MQTT?
36. Explain MQTT QoS levels.
37. What is Change Data Capture?
38. What is connection pooling?
39. What is an ORM?
40. What is async database access?
41. Explain latency and throughput.
42. What is P99 latency?
43. What is WAL generation?
44. Explain autovacuum.
45. What is row-level security?
46. Explain streaming replication.
47. Differentiate synchronous and asynchronous replication.
48. What is split brain?
49. Explain RPO and RTO.
50. Differentiate backup and replication.
51. What is point-in-time recovery?
52. What is database observability?
53. What is a database migration?
54. Explain capacity planning.
55. What is root-cause analysis?

---

# 91. Practical Engineering Challenges

### Challenge 01

Design an ingestion pipeline for 10,000 sensors producing one reading per second.

Calculate the daily record count.

Explain the expected database workload.

### Challenge 02

A sensor sends the same event five times.

Design an idempotent ingestion mechanism.

### Challenge 03

A device uploads three days of historical readings after being offline.

Explain how you will process the late events and refresh affected aggregates.

### Challenge 04

A dashboard takes 15 seconds to display daily averages.

Investigate whether continuous aggregates can help.

### Challenge 05

The database storage grows faster than expected.

Produce a storage investigation plan.

### Challenge 06

Kafka consumers repeatedly process duplicate events.

Design a safe offset and idempotency strategy.

### Challenge 07

Your primary database fails.

Design a recovery strategy using backups and replication.

### Challenge 08

A multi-tenant application accidentally exposes one customer's readings to another customer.

Design database-level and application-level safeguards.

### Challenge 09

Ingestion throughput falls after adding several indexes.

Explain how you would investigate and optimise it.

### Challenge 10

A continuous aggregate produces incorrect daily averages after hierarchical rollup.

Find the mathematical problem and correct the aggregation model.

---

# PART 21 — MODULE 02 COMPLETION STANDARD

# 92. What Must You Actually Be Able to Build?

## Data Engineering

- [ ] Build an ingestion pipeline.
- [ ] Implement batch inserts.
- [ ] Validate incoming records.
- [ ] Handle out-of-order events.
- [ ] Handle late-arriving events.
- [ ] Implement idempotency.
- [ ] Perform historical backfills.

## Storage Engineering

- [ ] Tune chunk intervals.
- [ ] Understand partitioning trade-offs.
- [ ] Configure Hypercore.
- [ ] Evaluate segmenting and ordering.
- [ ] Implement columnstore policies.
- [ ] Analyse compression.
- [ ] Manage historical corrections.

## Analytics Engineering

- [ ] Build continuous aggregates.
- [ ] Configure refresh policies.
- [ ] Implement hierarchical rollups.
- [ ] Understand invalidation behaviour.
- [ ] Handle recent raw data.
- [ ] Implement time-series analytical queries.
- [ ] Validate aggregate correctness.

## Application Engineering

- [ ] Integrate Psycopg.
- [ ] Use SQLAlchemy appropriately.
- [ ] Build FastAPI endpoints.
- [ ] Implement connection pooling.
- [ ] Use asynchronous database access where appropriate.
- [ ] Implement secure parameterised SQL.
- [ ] Build reliable APIs.

## Streaming Engineering

- [ ] Understand Kafka architecture.
- [ ] Build producers and consumers.
- [ ] Integrate Kafka with TimescaleDB.
- [ ] Understand offset commits.
- [ ] Handle duplicate events.
- [ ] Understand MQTT.
- [ ] Understand CDC.
- [ ] Implement retry and backpressure strategies.

## Performance Engineering

- [ ] Measure ingestion throughput.
- [ ] Analyse query latency.
- [ ] Inspect execution plans.
- [ ] Tune indexes.
- [ ] Investigate CPU and memory.
- [ ] Investigate WAL and disk I/O.
- [ ] Benchmark rowstore and columnstore.
- [ ] Investigate production bottlenecks.

## Reliability and Security

- [ ] Configure database roles.
- [ ] Understand RLS.
- [ ] Secure network connections.
- [ ] Understand replication.
- [ ] Design failover.
- [ ] Implement backups.
- [ ] Test restoration.
- [ ] Understand PITR.
- [ ] Monitor database health.
- [ ] Plan capacity and upgrades.

## Industry Projects

- [ ] Industrial IoT Monitoring.
- [ ] Server Observability.
- [ ] Vehicle Telemetry.
- [ ] Energy Intelligence.
- [ ] Financial Time-Series Analytics.
- [ ] Time-Series Intelligence Platform.

---

# 🦚 FINAL MESSAGE — FROM LEARNING TO ENGINEERING

Let's look at our original sensor.

It sends one temperature reading.

At first, the task seems simple:

```text
Sensor → Database
```

But now we understand the real engineering environment.

What if the reading arrives late?

We understand event-time processing.

What if it arrives twice?

We understand idempotency.

What if 50,000 sensors send data together?

We understand batching, buffering and backpressure.

What if the dashboard becomes slow?

We understand query plans, indexes and continuous aggregates.

What if storage becomes enormous?

We understand Hypercore, retention and data lifecycle management.

What if the database crashes?

We understand backups, WAL, replication and recovery.

What if one customer sees another customer's data?

We understand tenant isolation, permissions and security.

And what if the entire system is under pressure?

We know how to investigate the workload rather than randomly changing configuration.

That is the difference between knowing a database and engineering a database-powered system.

```text
                 TIMESCALEDB
                       │
                       ▼
          MODULE 02 — APPLIED ENGINEERING
                       │
        ┌──────────────┼──────────────┐
        │              │              │
        ▼              ▼              ▼
     INGESTION       STORAGE       ANALYTICS
        │              │              │
        └──────────────┼──────────────┘
                       │
             ┌─────────┼─────────┐
             │         │         │
             ▼         ▼         ▼
         BACKEND   PERFORMANCE  RELIABILITY
         INTEGRATION ENGINEERING & SECURITY
             │         │         │
             └─────────┼─────────┘
                       │
                       ▼
                INDUSTRY PROJECTS
                       │
                       ▼
               ENGINEERING CAPABILITY
                       │
                       ▼
                 READY FOR M03 🚀
```

**Our goal is not to build the biggest database system possible. Our goal is to build the right system, understand its behaviour, measure its performance and make it reliable.**

And remember, friend:

A production engineer doesn't panic when a dashboard turns red. First, they investigate. Then they understand. Then they act. 😄
