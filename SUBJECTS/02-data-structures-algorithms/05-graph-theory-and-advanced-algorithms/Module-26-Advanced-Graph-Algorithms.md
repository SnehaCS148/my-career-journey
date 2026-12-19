# Module 26 — Advanced Graph Algorithms ⚡

> **Stage:** V — Graph Theory & Advanced Algorithms 🌐  
> **Primary Language:** C++20 💻  
> **Secondary Language:** Python 🐍  
> **Learning Level:** Beginner → Intermediate → Advanced 🧠  
> **Prerequisites:** Graph Fundamentals, BFS, DFS, Queues, Priority Queues, Sorting, Recursion, Dynamic Programming and Disjoint Set Union.

---

# 🌟 0. Welcome to Advanced Graph Algorithms

Imagine you are building a navigation application. 🚗

You have thousands of cities, millions of roads and different travel costs.

Your application needs to answer:

- What is the shortest route between two cities?
- What if some roads have negative costs or credits?
- What if a road becomes unavailable?
- How can we connect every city with minimum infrastructure cost?
- Which network connections are critical?
- How can we detect circular software dependencies?
- How can we distribute resources through a network without exceeding capacity?

These are not simple traversal questions anymore.

They are **advanced graph optimisation problems**. 🧠

Module 25 taught us how to explore a graph.

Module 26 teaches us how to analyse, optimise and solve complex problems involving graphs.

## 0.1 The Big Picture

Imagine this weighted network:

```text
                 4
          A ------------ B
          |              |
        2 |              | 3
          |              |
          C ------------ D
                 5
```

Suppose we want to travel from A to D.

Possible routes:

```text
Route 1:

A → B → D

Cost = 4 + 3 = 7
```

```text
Route 2:

A → C → D

Cost = 2 + 5 = 7
```

Both routes have equal total cost.

But what if we have 10,000 vertices and 100,000 edges?

We cannot manually inspect every possible route.

We need algorithms.

That's exactly what we are going to learn. 🚀

---

# 🗺️ 1. Complete Module Roadmap

| Chapter | Topic | Primary Objective |
|---|---|---|
| 01 | Advanced Graph Concepts | Understand weighted graph optimisation |
| 02 | Topological Sorting | Understand dependency ordering |
| 03 | DAG Applications | Solve scheduling and dependency problems |
| 04 | Shortest Path Fundamentals | Understand shortest-path mathematics |
| 05 | Dijkstra's Algorithm | Solve non-negative weighted shortest paths |
| 06 | Bellman-Ford Algorithm | Handle negative edges and detect negative cycles |
| 07 | Floyd-Warshall Algorithm | Find shortest paths between all pairs |
| 08 | Minimum Spanning Trees | Understand minimum-cost network construction |
| 09 | Strongly Connected Components | Find strongly connected regions |
| 10 | Bridges and Articulation Points | Identify critical network components |
| 11 | Advanced DSU Applications | Apply Union-Find in graph problems |
| 12 | Network Flow Fundamentals | Understand capacity-constrained networks |
| 13 | Ford-Fulkerson and Edmonds-Karp | Solve maximum-flow problems |
| 14 | Advanced Flow Applications | Understand matching and resource allocation |
| 15 | Advanced Graph Problem-Solving | Combine graph techniques |
| 16 | Systems Engineering Applications | Apply algorithms to real systems |
| 17 | Correctness and Debugging | Build reliable graph implementations |
| 18 | Advanced Graph Laboratory | Build a Network Analysis Engine |

## 1.1 The Learning Architecture

```text
                  ADVANCED GRAPHS
                         |
       +-----------------+-----------------+
       |                 |                 |
   ORDERING          SHORTEST PATHS      CONNECTIVITY
       |                 |                 |
 Topological          Dijkstra              SCC
   Sorting           Bellman-Ford          Bridges
       |              Floyd-Warshall       Articulation
       |                 |                 Points
       +-----------------+-----------------+
                         |
                  NETWORK OPTIMISATION
                         |
                    MST / DSU
                         |
                     NETWORK FLOW
                         |
                  ENGINEERING SYSTEMS
```

---

# 📖 CHAPTER 01 — Advanced Graph Concepts

## 1.1 Weighted Graphs: The Foundation

In Module 25, we learned that an edge represents a connection.

Now we attach a numerical value to each edge.

That value is called its **weight**.

Example:

```text
             10
       A -------- B
       |          |
     5 |          | 3
       |          |
       C -------- D
             8
```

Here:

\[
w(A,B)=10
\]

\[
w(A,C)=5
\]

\[
w(B,D)=3
\]

\[
w(C,D)=8
\]

Weights can represent:

- Distance.
- Cost.
- Time.
- Network latency.
- Energy consumption.
- Financial cost.
- Resource consumption.

## 1.2 What Is a Path Cost?

Suppose we travel:

```text
A → B → D
```

The total cost is the sum of edge weights.

\[
Cost(A\rightarrow B\rightarrow D)
\]

\[
= w(A,B)+w(B,D)
\]

\[
=10+3
\]

\[
\boxed{13}
\]

A shortest path is a path with minimum total cost.

Important: **Shortest does not necessarily mean fewer edges.**

Consider:

```text
A -------- B -------- D
     10         10

A -------- C -------- D
      3          4
```

The first route uses two edges with total cost 20.

The second route also uses two edges but costs only 7.

Now consider a direct route costing 15.

The direct route uses fewer edges, but it is not the cheapest route.

This distinction is essential.

## 1.3 Edge Relaxation

Relaxation is one of the most important operations in shortest-path algorithms.

Imagine we currently know:

\[
dist[u]=10
\]

There is an edge from u to v with weight 4.

Our current known distance to v is:

\[
dist[v]=20
\]

Travelling through u gives:

\[
dist[u]+w(u,v)=10+4=14
\]

Since 14 is smaller than 20, we improve our known distance.

The relaxation rule is:

\[
\boxed{
dist[v]=\min(dist[v],dist[u]+w(u,v))
}
\]

Visualise it:

```text
Before:

Source ---- U ---- V

dist[U] = 10
weight  = 4
dist[V] = 20


New route:

10 + 4 = 14


After:

dist[V] = min(20, 14)

dist[V] = 14
```

In C++:

```cpp
if (dist[u] != INF &&
    dist[u] + weight < dist[v]) {

    dist[v] = dist[u] + weight;
}
```

For robust implementations, also ensure the addition cannot overflow.

## 1.4 Shortest-Path Categories

| Category | Meaning |
|---|---|
| Single-Source Shortest Path | Shortest paths from one source to all reachable vertices |
| Single-Pair Shortest Path | Shortest path between one specified pair |
| All-Pairs Shortest Path | Shortest paths between every pair |
| Single-Destination Shortest Path | Shortest paths from every vertex to one destination |

## 1.5 Negative Edge Weights

An edge can sometimes have a negative weight.

Example:

```text
A -------- B
     -5
```

This may represent:

- A financial credit.
- A rebate.
- A mathematical cost adjustment.
- A transformation that reduces total cost.

Negative weights are not automatically invalid.

However, they change which algorithms are safe.

Dijkstra requires non-negative edge weights.

Bellman-Ford can handle negative edges.

## 1.6 Negative Cycles

Consider:

```text
A → B : -2
B → C : -3
C → A : -4
```

The total cycle cost is:

\[
-2-3-4=-9
\]

If we can repeat this cycle indefinitely, the path cost can decrease without bound.

Therefore, a finite shortest-path value does not exist for vertices reachable from that negative cycle and able to continue from it.

This is called a **negative-weight cycle**.

---

# 📖 CHAPTER 02 — Topological Sorting

## 2.1 The Real-World Problem

Imagine you want to build a software project.

Before compiling the application, certain libraries must be built.

Before building Library A, Library B must be available.

Before building Library B, Library C must be available.

This creates dependencies.

```text
Application
     |
     v
 Library A
     |
     v
 Library B
     |
     v
 Library C
```

You cannot build everything in an arbitrary order.

You need a valid sequence.

This is where Topological Sorting becomes useful.

## 2.2 What Is Topological Sorting?

Topological sorting is a linear ordering of vertices in a Directed Acyclic Graph (DAG) such that every directed edge:

\[
u\rightarrow v
\]

places u before v.

In simple words:

**A prerequisite must appear before the task that depends on it.**

## 2.3 What Is a DAG?

DAG stands for:

**Directed Acyclic Graph.**

It has two properties:

1. Edges have directions.
2. It contains no directed cycle.

Example:

```text
A → B → D
 \      ↑
  → C ──
```

A possible ordering is:

```text
A, B, C, D
```

Another valid ordering may be:

```text
A, C, B, D
```

Topological ordering is not necessarily unique.

## 2.4 Why Must the Graph Be Acyclic?

Consider:

```text
A → B
B → C
C → A
```

This means:

- A requires B.
- B requires C.
- C requires A.

Every task depends on another task in the cycle.

No valid starting order exists.

Therefore, a directed graph has a topological ordering if and only if it is acyclic.

## 2.5 Method 1 — Kahn's Algorithm

Kahn's Algorithm uses:

- Indegree.
- Queue.
- Repeated removal of zero-indegree vertices.

### What Is Indegree?

The indegree of a vertex is the number of incoming edges.

Example:

```text
A → C
B → C
C → D
```

Indegrees:

```text
A = 0
B = 0
C = 2
D = 1
```

A and B have no prerequisites.

Therefore, they can be processed first.

## 2.6 Kahn's Algorithm — Visualisation

Initial graph:

```text
A → C → D
B → C
```

Indegrees:

```text
A = 0
B = 0
C = 2
D = 1
```

### Step 1

Queue:

```text
[A, B]
```

Remove A.

Reduce indegree of C:

```text
C = 1
```

### Step 2

Remove B.

Reduce indegree of C:

```text
C = 0
```

Add C to the queue.

### Step 3

Remove C.

Reduce indegree of D:

```text
D = 0
```

Add D.

### Step 4

Remove D.

Final ordering:

```text
A → B → C → D
```

## 2.7 Kahn's Algorithm Pseudocode

```text
1. Calculate indegree of every vertex.

2. Insert every vertex with indegree 0 into queue.

3. While queue is not empty:

       a. Remove front vertex u.

       b. Add u to topological order.

       c. For every neighbour v of u:

              Reduce indegree[v] by 1.

              If indegree[v] becomes 0:

                  Push v into queue.

4. If processed vertex count equals V:

       Topological ordering exists.

   Otherwise:

       Graph contains a directed cycle.
```

## 2.8 Complete C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
using namespace std;

vector<int> topologicalSort(
    int V,
    const vector<vector<int>>& adj
) {

    vector<int> indegree(V, 0);

    for (int u = 0; u < V; u++) {

        for (int v : adj[u]) {

            indegree[v]++;
        }
    }

    queue<int> q;

    for (int i = 0; i < V; i++) {

        if (indegree[i] == 0) {

            q.push(i);
        }
    }

    vector<int> order;

    while (!q.empty()) {

        int u = q.front();

        q.pop();

        order.push_back(u);

        for (int v : adj[u]) {

            indegree[v]--;

            if (indegree[v] == 0) {

                q.push(v);
            }
        }
    }

    if (static_cast<int>(order.size()) != V) {

        return {};
    }

    return order;
}

int main() {

    int V = 4;

    vector<vector<int>> adj(V);

    adj[0].push_back(2);

    adj[1].push_back(2);

    adj[2].push_back(3);

    vector<int> order = topologicalSort(V, adj);

    if (order.empty()) {

        cout << "Cycle detected\n";

    } else {

        for (int node : order) {

            cout << node << " ";
        }
    }

    return 0;
}
```

Possible output:

```text
0 1 2 3
```

An empty ordering is used here to indicate failure; for a zero-vertex graph, a separate success indicator would be needed to distinguish an empty valid ordering.

## 2.9 Method 2 — DFS-Based Topological Sorting

DFS-based topological sorting uses the idea of finishing times.

A vertex is placed into a result stack after all its outgoing neighbours have been processed.

Example:

```text
DFS(A)
  DFS(B)
    DFS(D)
      Finish D
    Finish B
  Finish A
```

Reversing finishing order produces a topological ordering.

### C++ Implementation

```cpp
#include <vector>
#include <stack>
using namespace std;

void dfsTopo(
    int node,
    const vector<vector<int>>& adj,
    vector<bool>& visited,
    stack<int>& st
) {

    visited[node] = true;

    for (int neighbour : adj[node]) {

        if (!visited[neighbour]) {

            dfsTopo(
                neighbour,
                adj,
                visited,
                st
            );
        }
    }

    st.push(node);
}

vector<int> topoDFS(
    int V,
    const vector<vector<int>>& adj
) {

    vector<bool> visited(V, false);

    stack<int> st;

    for (int i = 0; i < V; i++) {

        if (!visited[i]) {

            dfsTopo(i, adj, visited, st);
        }
    }

    vector<int> result;

    while (!st.empty()) {

        result.push_back(st.top());

        st.pop();
    }

    return result;
}
```

This implementation assumes the graph is already known to be a DAG.

For general input, add three-state DFS cycle detection before accepting the result.

## 2.10 Complexity

Both Kahn's algorithm and DFS-based topological sorting run in:

\[
\boxed{O(V+E)}
\]

Auxiliary space:

\[
O(V)
\]

excluding the graph storage.

## 2.11 Important Applications

- Software build systems.
- Package dependency resolution.
- Course prerequisite ordering.
- Task scheduling.
- Compiler dependency analysis.
- Data pipeline execution.

---

# 📖 CHAPTER 03 — Directed Acyclic Graph Applications

## 3.1 Dependency Resolution

Consider:

```text
        A
       / \
      B   C
       \ /
        D
        |
        E
```

If D depends on B and C, and E depends on D, we need to complete:

```text
A → B → C → D → E
```

The exact order of B and C can vary.

A DAG represents these relationships.

Topological sorting generates a valid processing order.

## 3.2 Task Scheduling

Imagine a project with tasks:

| Task | Duration | Prerequisite |
|---|---:|---|
| A | 2 | None |
| B | 3 | A |
| C | 4 | A |
| D | 2 | B and C |

Dependencies:

```text
A → B
A → C
B → D
C → D
```

Task A must finish before B and C.

D must wait for both B and C.

The project duration, assuming unlimited parallel workers and no additional constraints, is:

\[
2+\max(3,4)+2
\]

\[
\boxed{8}
\]

This is a simple example of critical-path reasoning.

A more complete critical-path method will use earliest and latest start/finish times.

## 3.3 DAG Shortest Paths

DAGs allow a particularly useful shortest-path algorithm.

We can:

1. Compute a topological order.
2. Initialise source distance to zero.
3. Process vertices in topological order.
4. Relax outgoing edges.

Why does this work?

Because when a vertex is processed, all its predecessors have already been processed.

Unlike Dijkstra, this method can handle negative edge weights because a DAG contains no directed cycles.

### Complexity

\[
O(V+E)
\]

This is extremely useful for weighted DAGs.

## 3.4 C++ Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
#include <limits>
using namespace std;

struct Edge {
    int to;
    long long weight;
};

vector<long long> dagShortestPath(
    int V,
    int source,
    const vector<vector<Edge>>& adj
) {

    vector<int> indegree(V, 0);

    for (int u = 0; u < V; u++) {

        for (const auto& edge : adj[u]) {

            indegree[edge.to]++;
        }
    }

    queue<int> q;

    for (int i = 0; i < V; i++) {

        if (indegree[i] == 0) {

            q.push(i);
        }
    }

    vector<int> order;

    while (!q.empty()) {

        int u = q.front();

        q.pop();

        order.push_back(u);

        for (const auto& edge : adj[u]) {

            if (--indegree[edge.to] == 0) {

                q.push(edge.to);
            }
        }
    }

    if (static_cast<int>(order.size()) != V) {

        throw invalid_argument("Graph is not a DAG");
    }

    const long long INF =
        numeric_limits<long long>::max() / 4;

    vector<long long> dist(V, INF);

    dist[source] = 0;

    for (int u : order) {

        if (dist[u] == INF) {
            continue;
        }

        for (const auto& edge : adj[u]) {

            long long candidate =
                dist[u] + edge.weight;

            if (candidate < dist[edge.to]) {

                dist[edge.to] = candidate;
            }
        }
    }

    return dist;
}
```

The implementation uses `long long` and a conservative infinity value to reduce overflow risk.

---

# 📖 CHAPTER 04 — Shortest Path Fundamentals

## 4.1 What Is the Shortest-Path Problem?

Given a weighted graph and a source vertex, find the minimum-cost route to other vertices.

Example:

```text
             4
        A -------- B
        |           \
      2 |            \ 3
        |             \
        C ------------ D
              5
```

We want the shortest distance from A to every other vertex.

## 4.2 Path Weight

For a path:

\[
P=(v_0,v_1,\ldots,v_k)
\]

Its weight is:

\[
w(P)=
\sum_{i=0}^{k-1}w(v_i,v_{i+1})
\]

The shortest-path distance is:

\[
\delta(s,v)=
\min_{P:s\leadsto v}w(P)
\]

If no path exists:

\[
\delta(s,v)=\infty
\]

## 4.3 Relaxation Revisited

The central operation is:

\[
dist[v]=\min(dist[v],dist[u]+w(u,v))
\]

This does not mean every algorithm processes edges in the same order.

Different algorithms use different strategies to decide when to relax edges.

## 4.4 Algorithm Selection

| Graph Property | Suitable Algorithm |
|---|---|
| Unweighted Graph | BFS |
| Weighted Graph with Non-negative Edges | Dijkstra |
| Negative Edges Allowed | Bellman-Ford |
| DAG, Even with Negative Edges | Topological-Order DAG Shortest Path |
| All-Pairs Shortest Paths | Floyd-Warshall |
| Very Large Sparse Graph | Dijkstra with suitable priority queue, if weights are non-negative |

## 4.5 Why One Algorithm Cannot Solve Everything

Dijkstra makes a greedy decision: it finalises the currently closest unsettled vertex.

This is safe only when edge weights are non-negative.

Negative edges can invalidate that decision.

Bellman-Ford does not rely on the same greedy finalisation rule.

Floyd-Warshall uses a different dynamic-programming approach.

Algorithm selection depends on the mathematical properties of the graph.

---

# 📖 CHAPTER 05 — Dijkstra's Algorithm

## 5.1 The Real-World Analogy

Imagine you are standing in Delhi.

You want to find the cheapest travel cost to every other city.

You begin with:

```text
Delhi = 0

Every other city = Infinity
```

Now you repeatedly select the currently cheapest unprocessed city.

You use that city to improve the known costs of its neighbours.

This is Dijkstra's Algorithm.

## 5.2 Core Idea

Dijkstra uses a greedy strategy.

At every step:

1. Select the vertex with the smallest known tentative distance.
2. Finalise that vertex's shortest distance.
3. Relax its outgoing edges.
4. Repeat.

The greedy choice is correct because all edge weights are non-negative.

## 5.3 Why Non-Negative Weights Matter

Suppose:

```text
S → A = 5

S → B = 10

B → A = -10
```

Dijkstra may process A before B because A currently has distance 5.

But the route:

```text
S → B → A
```

has total cost:

\[
10-10=0
\]

The earlier distance of 5 was not final.

A negative edge can invalidate the greedy assumption.

Therefore:

\[
\boxed{\text{Dijkstra requires non-negative edge weights}}
\]

## 5.4 Visual Dry Run

Graph:

```text
              4
         A -------- B
         |          |
       2 |          | 3
         |          |
         C -------- D
              5
```

Start at A.

Initial distances:

```text
A = 0

B = ∞

C = ∞

D = ∞
```

### Step 1 — Process A

Relax:

```text
A → B = 4

A → C = 2
```

Distances:

```text
A = 0
B = 4
C = 2
D = ∞
```

### Step 2 — Process C

C has the smallest unsettled distance.

Relax:

```text
C → D = 5
```

Candidate distance:

\[
2+5=7
\]

Update D:

```text
D = 7
```

### Step 3 — Process B

B has distance 4.

Relax:

```text
B → D = 3
```

Candidate:

\[
4+3=7
\]

D already has 7.

No improvement.

### Step 4 — Process D

No better route exists.

Final distances:

```text
A = 0

B = 4

C = 2

D = 7
```

## 5.5 Why Use a Priority Queue?

Without a priority queue, we may repeatedly scan every vertex to find the smallest unsettled distance.

That can cost:

\[
O(V^2+E)
\]

With a binary heap, we can efficiently retrieve the smallest tentative distance.

C++ provides:

```cpp
priority_queue
```

By default, it is a max-heap.

For Dijkstra, we need a min-heap.

Use:

```cpp
priority_queue<
    pair<long long, int>,
    vector<pair<long long, int>>,
    greater<pair<long long, int>>
> pq;
```

Each pair stores:

```text
(distance, vertex)
```

## 5.6 Dijkstra's Algorithm

```text
1. Initialise every distance to infinity.

2. Set source distance to zero.

3. Insert (0, source) into min-heap.

4. While heap is not empty:

       a. Extract minimum-distance entry.

       b. Ignore it if it is stale.

       c. Examine every outgoing edge.

       d. Calculate candidate distance.

       e. If candidate is smaller:

              Update distance.

              Update parent if required.

              Insert new pair into heap.

5. Return distances.
```

## 5.7 Complete C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
#include <limits>
using namespace std;

using ll = long long;

using Edge = pair<int, ll>;

vector<ll> dijkstra(
    int V,
    int source,
    const vector<vector<Edge>>& adj
) {

    const ll INF =
        numeric_limits<ll>::max() / 4;

    vector<ll> dist(V, INF);

    priority_queue<
        pair<ll, int>,
        vector<pair<ll, int>>,
        greater<pair<ll, int>>
    > pq;

    dist[source] = 0;

    pq.push({0, source});

    while (!pq.empty()) {

        auto [currentDist, u] = pq.top();

        pq.pop();

        // Ignore outdated heap entries.

        if (currentDist != dist[u]) {
            continue;
        }

        for (auto [v, weight] : adj[u]) {

            if (weight < 0) {

                throw invalid_argument(
                    "Dijkstra requires non-negative weights"
                );
            }

            if (currentDist > INF - weight) {
                continue;
            }

            ll newDist = currentDist + weight;

            if (newDist < dist[v]) {

                dist[v] = newDist;

                pq.push({newDist, v});
            }
        }
    }

    return dist;
}

int main() {

    int V = 4;

    vector<vector<Edge>> adj(V);

    auto addEdge = [&](int u, int v, ll w) {

        adj[u].push_back({v, w});

        adj[v].push_back({u, w});
    };

    addEdge(0, 1, 4);

    addEdge(0, 2, 2);

    addEdge(1, 3, 3);

    addEdge(2, 3, 5);

    vector<ll> dist = dijkstra(4, 0, adj);

    for (int i = 0; i < V; i++) {

        cout << "Distance to "
             << i << " = "
             << dist[i] << '\n';
    }

    return 0;
}
```

## 5.8 Understanding Stale Priority-Queue Entries

Suppose the queue contains:

```text
(10, A)
```

Later, we discover a better route:

```text
(5, A)
```

We push the new entry.

The queue may now contain both:

```text
(5, A)

(10, A)
```

When `(10, A)` is eventually removed, it is outdated.

This check:

```cpp
if (currentDist != dist[u]) {
    continue;
}
```

prevents unnecessary processing.

This is a common and important implementation pattern.

## 5.9 Complexity

Using adjacency lists and a binary heap with lazy duplicate entries:

\[
O((V+E)\log V)
\]

For a connected simple graph, E is at least V−1, so this is often written as:

\[
O(E\log V)
\]

Auxiliary space:

\[
O(V+E)
\]

including the graph's adjacency representation.

## 5.10 Dijkstra with Parent Tracking

To reconstruct paths, maintain:

```cpp
vector<int> parent(V, -1);
```

Whenever a distance improves:

```cpp
parent[v] = u;
```

Then follow parent pointers backwards from the destination.

## 5.11 When Should We Use Dijkstra?

- Road navigation.
- Network routing.
- Non-negative transportation costs.
- Minimum-latency routing.
- Weighted state-space graphs.

---

# 📖 CHAPTER 06 — Bellman-Ford Algorithm

## 6.1 Why Do We Need Bellman-Ford?

Dijkstra cannot safely handle negative edge weights.

So what if our graph contains negative edges?

We need another algorithm.

Meet Bellman-Ford.

## 6.2 Core Idea

Bellman-Ford repeatedly relaxes every edge.

Its key mathematical observation is:

**A shortest simple path in a graph with no relevant negative cycle contains at most V−1 edges.**

Why?

A simple path cannot repeat a vertex.

With V vertices, it can contain at most V−1 edges.

Therefore, after V−1 full passes over all edges, shortest distances must have been discovered.

## 6.3 Visual Example

```text
A → B : 4

A → C : 5

B → C : -3

C → D : 2
```

Start at A.

Initial distances:

```text
A = 0

B = ∞

C = ∞

D = ∞
```

After relaxing edges:

```text
A → B:

B = 4
```

```text
A → C:

C = 5
```

```text
B → C:

C = min(5, 4 - 3)

C = 1
```

```text
C → D:

D = 1 + 2

D = 3
```

Final distances:

```text
A = 0
B = 4
C = 1
D = 3
```

## 6.4 Bellman-Ford Algorithm

```text
1. Initialise distances.

2. Set source distance to zero.

3. Repeat V-1 times:

       For every edge (u, v, weight):

           If u is reachable:

               Relax the edge.

4. Perform one additional pass.

5. If any distance can still improve:

       A reachable negative cycle exists.
```

## 6.5 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <limits>
using namespace std;

using ll = long long;

struct Edge {

    int u;

    int v;

    ll weight;
};

struct BellmanFordResult {

    vector<ll> dist;

    bool hasReachableNegativeCycle;
};

BellmanFordResult bellmanFord(
    int V,
    int source,
    const vector<Edge>& edges
) {

    const ll INF =
        numeric_limits<ll>::max() / 4;

    vector<ll> dist(V, INF);

    dist[source] = 0;

    for (int i = 0; i < V - 1; i++) {

        bool changed = false;

        for (const Edge& edge : edges) {

            int u = edge.u;

            int v = edge.v;

            ll w = edge.weight;

            if (dist[u] == INF) {
                continue;
            }

            if (dist[u] > INF - w ||
                dist[u] < -INF - w) {

                continue;
            }

            ll candidate = dist[u] + w;

            if (candidate < dist[v]) {

                dist[v] = candidate;

                changed = true;
            }
        }

        if (!changed) {
            break;
        }
    }

    bool negativeCycle = false;

    for (const Edge& edge : edges) {

        int u = edge.u;

        int v = edge.v;

        ll w = edge.weight;

        if (dist[u] == INF) {
            continue;
        }

        if (dist[u] > INF - w ||
            dist[u] < -INF - w) {

            continue;
        }

        if (dist[u] + w < dist[v]) {

            negativeCycle = true;

            break;
        }
    }

    return {dist, negativeCycle};
}
```

The code uses bounded arithmetic for typical constrained inputs; for unrestricted extreme integer values, a dedicated checked-addition routine is preferable.

## 6.6 Why V−1 Iterations?

Consider a path:

```text
A → B → C → D → E
```

It contains four edges.

The shortest distance to E may require information to travel through all four edges.

Therefore, V−1 passes are sufficient for a simple path containing at most V−1 edges.

The order of edges may allow convergence earlier, but V−1 is the general upper bound.

## 6.7 Negative Cycle Detection

After V−1 passes, perform another pass.

If an edge can still be relaxed, a reachable negative cycle exists.

Important:

This detects negative cycles reachable from the chosen source.

A negative cycle in a completely disconnected component will not be detected by a source-specific Bellman-Ford run.

## 6.8 Complexity

\[
\boxed{O(VE)}
\]

Auxiliary space:

\[
O(V)
\]

## 6.9 Dijkstra vs Bellman-Ford

| Property | Dijkstra | Bellman-Ford |
|---|---|---|
| Negative Edges | Not supported | Supported |
| Negative Cycle Detection | No | Yes |
| Strategy | Greedy | Repeated relaxation |
| Typical Time | O((V+E)log V) | O(VE) |
| Best Use | Non-negative weighted graphs | Negative-edge graphs |

---

# 📖 CHAPTER 07 — Floyd-Warshall Algorithm

## 7.1 The Problem

Dijkstra and Bellman-Ford normally solve single-source shortest-path problems.

But what if we want shortest paths between every pair of vertices?

Example:

```text
A → B

A → C

A → D

B → A

B → C

...
```

We need an all-pairs shortest-path algorithm.

That is Floyd-Warshall.

## 7.2 Core Idea

Floyd-Warshall uses Dynamic Programming.

Imagine we are calculating the shortest route from i to j.

We ask:

Should we travel directly using our current known route?

Or should we travel through an intermediate vertex k?

The recurrence is:

\[
\boxed{
dist[i][j]
=
\min(
dist[i][j],
dist[i][k]+dist[k][j]
)
}
\]

This is the heart of Floyd-Warshall.

## 7.3 Understanding the Recurrence

Suppose:

```text
A → B = 4

B → C = 3

A → C = 10
```

Direct route:

\[
A\rightarrow C=10
\]

Route through B:

\[
A\rightarrow B\rightarrow C
\]

\[
=4+3=7
\]

Therefore:

\[
dist[A][C]=\min(10,7)
\]

\[
\boxed{7}
\]

## 7.4 Three-Dimensional Thinking

Conceptually, define:

\[
D^{(k)}[i][j]
\]

as the shortest distance from i to j using only the first k vertices as possible intermediate vertices.

At every stage, we choose:

- Do not use k.
- Use k.

That gives the recurrence.

This is a classic Dynamic Programming pattern.

## 7.5 Floyd-Warshall Algorithm

```text
1. Initialise distance matrix.

2. Set distance[i][i] = 0.

3. Set direct edge weights.

4. For every intermediate vertex k:

       For every source i:

           For every destination j:

               Update dist[i][j].

5. Check diagonal entries for negative cycles.
```

## 7.6 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <limits>
#include <algorithm>
using namespace std;

using ll = long long;

void floydWarshall(
    vector<vector<ll>>& dist
) {

    int V = static_cast<int>(dist.size());

    const ll INF =
        numeric_limits<ll>::max() / 4;

    for (int k = 0; k < V; k++) {

        for (int i = 0; i < V; i++) {

            if (dist[i][k] == INF) {
                continue;
            }

            for (int j = 0; j < V; j++) {

                if (dist[k][j] == INF) {
                    continue;
                }

                ll candidate =
                    dist[i][k] + dist[k][j];

                if (candidate < dist[i][j]) {

                    dist[i][j] = candidate;
                }
            }
        }
    }
}
```

## 7.7 Example Matrix

Initial distances:

|   | A | B | C |
|---|---:|---:|---:|
| A | 0 | 4 | 10 |
| B | ∞ | 0 | 3 |
| C | ∞ | ∞ | 0 |

After considering B as an intermediate vertex:

\[
dist[A][C]=\min(10,4+3)
\]

\[
dist[A][C]=7
\]

Updated matrix:

|   | A | B | C |
|---|---:|---:|---:|
| A | 0 | 4 | 7 |
| B | ∞ | 0 | 3 |
| C | ∞ | ∞ | 0 |

## 7.8 Negative Cycle Detection

After the algorithm:

If:

\[
dist[i][i]<0
\]

for any vertex i, a negative cycle exists that is reachable from i and can return to i.

## 7.9 Complexity

Time:

\[
\boxed{O(V^3)}
\]

Space:

\[
\boxed{O(V^2)}
\]

## 7.10 When Should We Use Floyd-Warshall?

- Small or moderate dense graphs.
- All-pairs shortest paths.
- Matrix-based graph problems.
- Problems where negative edges may exist but negative cycles are absent.

---

# 📖 CHAPTER 08 — Minimum Spanning Trees

## 8.1 A Real-World Problem

Imagine a company wants to connect five cities using communication cables.

Every possible connection has a different construction cost.

The company wants:

- Every city connected.
- Minimum total cable cost.
- No unnecessary cycles.

This is the Minimum Spanning Tree problem.

## 8.2 What Is a Spanning Tree?

A spanning tree of a connected undirected graph:

- Contains every vertex.
- Is connected.
- Contains no cycles.

For V vertices, it has:

\[
\boxed{V-1\text{ edges}}
\]

## 8.3 What Is a Minimum Spanning Tree?

A Minimum Spanning Tree (MST) is a spanning tree with minimum total edge weight.

Example:

```text
          4
      A ------ B
      | \      |
    2 |  \ 5   | 3
      |   \    |
      C ------ D
          6
```

We want to connect all four vertices with minimum total cost.

One possible MST:

```text
A --2-- C

A --4-- B

B --3-- D
```

Total:

\[
2+4+3=9
\]

The MST contains:

\[
V-1=3
\]

edges.

## 8.4 Important MST Properties

- An MST exists for every connected, weighted, undirected graph.
- A disconnected graph has a minimum spanning forest rather than one spanning tree.
- If all edge weights are distinct, the MST is unique.
- With equal weights, multiple MSTs may exist.
- A tree with V vertices contains V−1 edges.

## 8.5 Cut Property

A cut divides graph vertices into two non-empty groups.

A lightest edge crossing a cut is safe for inclusion in some MST.

When the lightest crossing edge is unique, it belongs to every MST.

This property is important for understanding Prim and Kruskal.

## 8.6 Cycle Property

If an edge is uniquely the heaviest edge in a cycle, it cannot belong to any MST.

This gives another way to reason about safe edge selection.

---

# 📖 CHAPTER 09 — Kruskal's Algorithm

## 9.1 Core Idea

Kruskal's algorithm repeatedly selects the globally cheapest edge that does not create a cycle.

It uses:

- Edge sorting.
- Disjoint Set Union.
- Cycle prevention.

Remember Module 24?

Our DSU is back. 😭

## 9.2 Visual Example

Edges:

```text
A-B = 1

B-C = 2

A-C = 3

C-D = 4

B-D = 5
```

Sort:

```text
1, 2, 3, 4, 5
```

Select A-B:

```text
A --1-- B
```

Select B-C:

```text
A --1-- B --2-- C
```

Consider A-C.

It would create a cycle:

```text
A → B → C → A
```

Reject it.

Select C-D.

Final MST:

```text
A --1-- B --2-- C --4-- D
```

Total:

\[
1+2+4=7
\]

## 9.3 Kruskal's Algorithm

```text
1. Sort edges by increasing weight.

2. Initialise DSU.

3. For every edge (u, v, w):

       If u and v belong to different components:

           Select the edge.

           Union their components.

       Otherwise:

           Reject the edge because it creates a cycle.

4. Stop after V-1 selected edges
   if a spanning tree is required.
```

## 9.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

struct Edge {

    int u;

    int v;

    long long weight;
};

class DSU {

private:

    vector<int> parent;

    vector<int> size;

public:

    DSU(int n)
        : parent(n),
          size(n, 1) {

        for (int i = 0; i < n; i++) {

            parent[i] = i;
        }
    }

    int find(int x) {

        if (parent[x] != x) {

            parent[x] = find(parent[x]);
        }

        return parent[x];
    }

    bool unite(int a, int b) {

        a = find(a);

        b = find(b);

        if (a == b) {
            return false;
        }

        if (size[a] < size[b]) {

            swap(a, b);
        }

        parent[b] = a;

        size[a] += size[b];

        return true;
    }
};

pair<long long, vector<Edge>> kruskal(
    int V,
    vector<Edge> edges
) {

    sort(
        edges.begin(),
        edges.end(),
        [](const Edge& a, const Edge& b) {

            return a.weight < b.weight;
        }
    );

    DSU dsu(V);

    long long totalWeight = 0;

    vector<Edge> mst;

    for (const Edge& edge : edges) {

        if (dsu.unite(edge.u, edge.v)) {

            mst.push_back(edge);

            totalWeight += edge.weight;

            if (static_cast<int>(mst.size()) == V - 1) {
                break;
            }
        }
    }

    return {totalWeight, mst};
}
```

If the input graph is disconnected, the returned edge set is a minimum spanning forest.

For a non-empty connected graph, it contains exactly V−1 edges.

## 9.5 Complexity

Sorting:

\[
O(E\log E)
\]

DSU operations:

\[
O(E\alpha(V))
\]

Total:

\[
\boxed{O(E\log E)}
\]

The inverse Ackermann function \(\alpha(V)\) grows extremely slowly.

For practical input sizes, optimised DSU operations are nearly constant time.

---

# 📖 CHAPTER 10 — Prim's Algorithm

## 10.1 Core Idea

Prim's algorithm grows one connected tree.

It starts from any vertex.

Then repeatedly selects the cheapest edge connecting the current tree to a vertex outside it.

Visualise a growing network.

```text
Start:

A

After one step:

A ---- B

After two steps:

A ---- B
|
C

After three steps:

A ---- B
|      |
C ---- D
```

## 10.2 Prim vs Kruskal

Kruskal:

```text
Select cheapest valid edge globally.
```

Prim:

```text
Select cheapest edge leaving the current tree.
```

Both produce an MST for a connected weighted undirected graph.

## 10.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
using namespace std;

using ll = long long;

using Edge = pair<int, ll>;

pair<ll, vector<pair<int, int>>> prim(
    int V,
    const vector<vector<Edge>>& adj
) {

    vector<bool> visited(V, false);

    priority_queue<
        tuple<ll, int, int>,
        vector<tuple<ll, int, int>>,
        greater<tuple<ll, int, int>>
    > pq;

    vector<pair<int, int>> mst;

    ll totalWeight = 0;

    for (int start = 0; start < V; start++) {

        if (visited[start]) {
            continue;
        }

        pq.push({0, start, -1});

        while (!pq.empty()) {

            auto [weight, node, parent] = pq.top();

            pq.pop();

            if (visited[node]) {
                continue;
            }

            visited[node] = true;

            if (parent != -1) {

                totalWeight += weight;

                mst.push_back({parent, node});
            }

            for (auto [neighbour, edgeWeight] : adj[node]) {

                if (!visited[neighbour]) {

                    pq.push({
                        edgeWeight,
                        neighbour,
                        node
                    });
                }
            }
        }
    }

    return {totalWeight, mst};
}
```

This implementation processes every connected component and therefore returns a minimum spanning forest.

For a connected graph, it returns an MST.

## 10.4 Complexity

Using adjacency lists and a binary heap:

\[
\boxed{O((V+E)\log V)}
\]

Auxiliary space:

\[
O(V+E)
\]

including heap storage in the worst case.

---

# 📖 CHAPTER 11 — Strongly Connected Components

## 11.1 The Problem

Consider a directed graph:

```text
A → B → C
↑       ↓
└───────┘

D → E
↑   ↓
└───┘
```

Within the first group, every vertex can reach every other vertex.

The same is true for the second group.

These groups are called Strongly Connected Components.

## 11.2 What Is an SCC?

A Strongly Connected Component is a maximal set of vertices in a directed graph where every vertex can reach every other vertex.

For vertices u and v in the same SCC:

\[
u\leadsto v
\]

and:

\[
v\leadsto u
\]

## 11.3 Why Are SCCs Useful?

They help analyse:

- Mutually dependent software components.
- Directed network relationships.
- Dependency cycles.
- Communication structures.
- State-transition graphs.

## 11.4 Kosaraju's Algorithm

Kosaraju uses two DFS passes.

### Step 1 — First DFS

Perform DFS on the original graph.

Push vertices into a stack after all their descendants finish.

This records finishing order.

### Step 2 — Reverse the Graph

Reverse every edge.

If:

```text
A → B
```

The reversed graph contains:

```text
B → A
```

### Step 3 — Second DFS

Process vertices in decreasing finishing-time order.

Run DFS on the reversed graph.

Each DFS traversal discovers one SCC.

## 11.5 Visual Memory Model

```text
ORIGINAL GRAPH
      |
      v
FIRST DFS
      |
      v
FINISHING ORDER
      |
      v
REVERSE ALL EDGES
      |
      v
SECOND DFS
      |
      v
STRONGLY CONNECTED COMPONENTS
```

## 11.6 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <stack>
using namespace std;

void dfsOrder(
    int node,
    const vector<vector<int>>& adj,
    vector<bool>& visited,
    stack<int>& order
) {

    visited[node] = true;

    for (int neighbour : adj[node]) {

        if (!visited[neighbour]) {

            dfsOrder(
                neighbour,
                adj,
                visited,
                order
            );
        }
    }

    order.push(node);
}

void dfsComponent(
    int node,
    const vector<vector<int>>& reversed,
    vector<bool>& visited,
    vector<int>& component
) {

    visited[node] = true;

    component.push_back(node);

    for (int neighbour : reversed[node]) {

        if (!visited[neighbour]) {

            dfsComponent(
                neighbour,
                reversed,
                visited,
                component
            );
        }
    }
}

vector<vector<int>> kosaraju(
    int V,
    const vector<vector<int>>& adj
) {

    vector<bool> visited(V, false);

    stack<int> order;

    for (int i = 0; i < V; i++) {

        if (!visited[i]) {

            dfsOrder(i, adj, visited, order);
        }
    }

    vector<vector<int>> reversed(V);

    for (int u = 0; u < V; u++) {

        for (int v : adj[u]) {

            reversed[v].push_back(u);
        }
    }

    fill(visited.begin(), visited.end(), false);

    vector<vector<int>> components;

    while (!order.empty()) {

        int node = order.top();

        order.pop();

        if (!visited[node]) {

            vector<int> component;

            dfsComponent(
                node,
                reversed,
                visited,
                component
            );

            components.push_back(component);
        }
    }

    return components;
}
```

## 11.7 Complexity

Both DFS passes process vertices and edges.

Graph reversal also processes every edge.

Therefore:

\[
\boxed{O(V+E)}
\]

Auxiliary space:

\[
O(V+E)
\]

## 11.8 Important Concept — Condensation Graph

If we replace every SCC with one compressed vertex, we obtain the condensation graph.

The condensation graph of a directed graph is always a DAG.

This creates a connection between:

- SCC algorithms.
- Topological sorting.
- Dependency analysis.

---

# 📖 CHAPTER 12 — Bridges and Articulation Points

## 12.1 Critical Infrastructure

Imagine a communication network.

```text
A ---- B ---- C
       |
       D
```

Some connections are more important than others.

If a critical connection fails, part of the network may become disconnected.

We need to identify such edges.

## 12.2 What Is a Bridge?

A bridge is an edge whose removal increases the number of connected components.

Example:

```text
A ---- B ---- C
       |
       D
```

Removing B-C disconnects C.

Therefore, B-C is a bridge.

## 12.3 What Is an Articulation Point?

An articulation point is a vertex whose removal, along with its incident edges, increases the number of connected components.

In the same graph:

```text
A ---- B ---- C
       |
       D
```

Removing B disconnects A, C and D.

Therefore, B is an articulation point.

## 12.4 Discovery Time

During DFS, assign every vertex a discovery time.

```text
disc[u] = time when u is first visited
```

## 12.5 Low-Link Value

The low-link value records the earliest discovery time reachable from a vertex's DFS subtree using:

- DFS tree edges downward.
- At most one back edge upward.

Informally:

\[
low[u]
\]

tells us how far upward the subtree rooted at u can reach.

## 12.6 Bridge Condition

For a DFS tree edge:

\[
u\rightarrow v
\]

where v is a child of u:

\[
\boxed{low[v]>disc[u]}
\]

Then edge (u,v) is a bridge.

Why?

The subtree rooted at v cannot reach u or any ancestor of u through a back edge.

Therefore, removing (u,v) disconnects that subtree.

## 12.7 Articulation Point Condition

For a non-root DFS vertex u:

If there exists a DFS child v such that:

\[
low[v]\ge disc[u]
\]

then u is an articulation point.

For a DFS root, it is an articulation point if it has more than one DFS-tree child.

## 12.8 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

class GraphAnalysis {

private:

    int timer = 0;

    vector<int> disc;

    vector<int> low;

    vector<bool> visited;

    vector<bool> articulation;

    vector<pair<int, int>> bridges;

    void dfs(
        int u,
        int parent,
        const vector<vector<int>>& adj
    ) {

        visited[u] = true;

        disc[u] = low[u] = timer++;

        int children = 0;

        for (int v : adj[u]) {

            if (v == parent) {
                continue;
            }

            if (visited[v]) {

                low[u] = min(low[u], disc[v]);

            } else {

                children++;

                dfs(v, u, adj);

                low[u] = min(low[u], low[v]);

                if (low[v] > disc[u]) {

                    bridges.push_back({u, v});
                }

                if (
                    parent != -1 &&
                    low[v] >= disc[u]
                ) {

                    articulation[u] = true;
                }
            }
        }

        if (parent == -1 && children > 1) {

            articulation[u] = true;
        }
    }

public:

    void analyse(
        int V,
        const vector<vector<int>>& adj
    ) {

        timer = 0;

        disc.assign(V, -1);

        low.assign(V, -1);

        visited.assign(V, false);

        articulation.assign(V, false);

        bridges.clear();

        for (int i = 0; i < V; i++) {

            if (!visited[i]) {

                dfs(i, -1, adj);
            }
        }
    }

    const vector<pair<int, int>>& getBridges() const {

        return bridges;
    }

    const vector<bool>& getArticulationPoints() const {

        return articulation;
    }
};
```

This implementation assumes a simple undirected graph without parallel edges or self-loops. Multigraph implementations must identify the parent edge by edge ID rather than skipping every neighbour equal to the parent vertex.

## 12.9 Complexity

\[
\boxed{O(V+E)}
\]

Auxiliary space:

\[
O(V)
\]

excluding adjacency storage.

---

# 📖 CHAPTER 13 — Advanced Disjoint Set Union Applications

## 13.1 Quick Revision

Disjoint Set Union (DSU), also called Union-Find, maintains a collection of disjoint sets.

Two main operations:

```text
FIND(x)

UNION(a, b)
```

Find identifies the representative of a component.

Union merges two components.

## 13.2 Why Does Kruskal Need DSU?

Suppose:

```text
A --- B --- C
```

A and C already belong to the same connected component.

Adding edge A-C creates a cycle.

DSU quickly detects this because:

```text
find(A) == find(C)
```

Therefore, reject the edge.

## 13.3 Path Compression

During FIND, make nodes point closer to the component representative.

This flattens the tree.

## 13.4 Union by Size

Always attach the smaller component under the larger component.

This limits tree height.

## 13.5 Complexity

With path compression and union by size or rank:

\[
O(\alpha(V))
\]

amortised per operation.

## 13.6 Important DSU Applications

- Kruskal's MST.
- Cycle detection in undirected graphs.
- Incremental connectivity.
- Network grouping.
- Component metadata.
- Offline connectivity queries.

## 13.7 Important Limitation

Ordinary DSU is designed for merging components.

It does not directly support arbitrary edge deletion while maintaining fully dynamic connectivity.

For rollback DSU, a common approach avoids ordinary path compression so that changes can be undone efficiently.

---

# 📖 CHAPTER 14 — Network Flow Fundamentals

## 14.1 Imagine a Water Network

Suppose water moves through pipes.

Each pipe can carry only a limited amount of water.

```text
SOURCE
  |
  | Capacity 10
  v
  A
 / \
5   4
|   |
v   v
B   C
 \ /
  v
SINK
```

We want to send as much water as possible from the source to the sink.

This is the Maximum Flow problem.

## 14.2 What Is a Flow Network?

A flow network is a directed graph with:

- A source.
- A sink.
- Edge capacities.

The source is usually represented by s.

The sink is usually represented by t.

## 14.3 Capacity Constraint

For every edge:

\[
0\le f(u,v)\le c(u,v)
\]

Where:

- \(f(u,v)\) = Current flow.
- \(c(u,v)\) = Edge capacity.

Flow cannot exceed capacity.

## 14.4 Flow Conservation

For every intermediate vertex:

\[
\text{Incoming Flow}=\text{Outgoing Flow}
\]

A vertex cannot create or destroy flow.

The source generates flow.

The sink receives flow.

## 14.5 Residual Graph

A residual graph represents how much additional flow can be sent.

For an edge with capacity 10 and current flow 6:

Forward residual capacity:

\[
10-6=4
\]

A reverse residual edge records the ability to cancel or reroute previously assigned flow.

Its residual capacity is initially 6.

This is essential because a previous flow decision may need to be adjusted to obtain a better overall solution.

## 14.6 Augmenting Path

An augmenting path is a source-to-sink path in the residual graph with positive residual capacity on every edge.

The amount of additional flow we can send is the minimum residual capacity along that path.

This minimum is called the bottleneck capacity.

Example:

```text
S → A : 8

A → B : 5

B → T : 7
```

Bottleneck:

\[
\min(8,5,7)=5
\]

We can send five additional units along this path.

---

# 📖 CHAPTER 15 — Ford-Fulkerson and Edmonds-Karp

## 15.1 Ford-Fulkerson Method

Ford-Fulkerson repeatedly finds augmenting paths.

For every augmenting path:

1. Find bottleneck capacity.
2. Increase flow along forward edges.
3. Decrease residual capacity.
4. Increase reverse residual capacity.
5. Repeat until no augmenting path exists.

## 15.2 Edmonds-Karp Algorithm

Edmonds-Karp is a specific implementation of Ford-Fulkerson.

It uses BFS to find augmenting paths.

This gives a polynomial-time complexity guarantee.

## 15.3 Residual Edge Updates

For an edge u → v:

Forward residual capacity decreases.

Reverse residual capacity increases.

```text
Before:

u ---- 10 ----> v

After sending 4:

u ---- 6 -----> v

v ---- 4 -----> u
```

The reverse edge allows the algorithm to undo previous routing decisions.

## 15.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
#include <limits>
#include <algorithm>
using namespace std;

using ll = long long;

class MaxFlow {

private:

    struct Edge {

        int to;

        ll capacity;

        int reverseIndex;
    };

    int V;

    vector<vector<Edge>> adj;

public:

    MaxFlow(int vertices)
        : V(vertices),
          adj(vertices) {}

    void addEdge(int u, int v, ll capacity) {

        Edge forward = {
            v,
            capacity,
            static_cast<int>(adj[v].size())
        };

        Edge backward = {
            u,
            0,
            static_cast<int>(adj[u].size())
        };

        adj[u].push_back(forward);

        adj[v].push_back(backward);
    }

    ll edmondsKarp(int source, int sink) {

        ll maxFlow = 0;

        while (true) {

            vector<int> parentVertex(V, -1);

            vector<int> parentEdge(V, -1);

            queue<int> q;

            q.push(source);

            parentVertex[source] = source;

            while (!q.empty() &&
                   parentVertex[sink] == -1) {

                int u = q.front();

                q.pop();

                for (int i = 0;
                     i < static_cast<int>(adj[u].size());
                     i++) {

                    const Edge& edge = adj[u][i];

                    if (
                        edge.capacity > 0 &&
                        parentVertex[edge.to] == -1
                    ) {

                        parentVertex[edge.to] = u;

                        parentEdge[edge.to] = i;

                        q.push(edge.to);
                    }
                }
            }

            if (parentVertex[sink] == -1) {

                break;
            }

            ll bottleneck =
                numeric_limits<ll>::max();

            for (int v = sink;
                 v != source;
                 v = parentVertex[v]) {

                int u = parentVertex[v];

                int index = parentEdge[v];

                bottleneck = min(
                    bottleneck,
                    adj[u][index].capacity
                );
            }

            for (int v = sink;
                 v != source;
                 v = parentVertex[v]) {

                int u = parentVertex[v];

                int index = parentEdge[v];

                int reverseIndex =
                    adj[u][index].reverseIndex;

                adj[u][index].capacity -= bottleneck;

                adj[v][reverseIndex].capacity += bottleneck;
            }

            maxFlow += bottleneck;
        }

        return maxFlow;
    }
};
```

The implementation assumes non-negative capacities and a source different from the sink.

It uses residual reverse edges and BFS-based augmenting paths.

## 15.5 Complexity

For a general directed network with integer capacities:

\[
\boxed{O(VE^2)}
\]

This is the Edmonds-Karp complexity bound.

## 15.6 Max-Flow Min-Cut Theorem

This theorem states:

\[
\boxed{
\text{Maximum Flow}=\text{Minimum Cut Capacity}
}
\]

A cut divides vertices into two groups, with the source on one side and sink on the other.

The cut capacity is the sum of capacities of edges crossing from the source side to the sink side.

This is one of the most important results in network optimisation.

---

# 📖 CHAPTER 16 — Advanced Flow Applications

## 16.1 Bipartite Matching

Suppose we have:

- Students.
- Projects.
- Student-project compatibility.

We want to assign as many students as possible to compatible projects.

Each student can receive at most one project.

Each project can accept at most one student.

This is a bipartite matching problem.

## 16.2 Flow-Based Modelling

Construct:

```text
SOURCE
   |
   v
STUDENTS
   |
   v
PROJECTS
   |
   v
SINK
```

Add:

- Source → each student, capacity 1.
- Student → compatible project, capacity 1.
- Each project → sink, capacity 1.

Maximum flow equals maximum matching size.

## 16.3 Applications

- Job assignment.
- Student-project matching.
- Employee scheduling.
- Resource allocation.
- Task assignment.
- Network capacity planning.

## 16.4 Important Distinction

Maximum flow is a general framework.

Bipartite matching is one important application.

Not every resource-allocation problem can be modelled correctly using a simple bipartite graph; capacities, compatibility and constraints must be represented carefully.

---

# 📖 CHAPTER 17 — Advanced Graph Problem-Solving Patterns

Now we connect the algorithms.

## 17.1 Algorithm Selection Matrix

| Problem | Algorithm |
|---|---|
| Dependency ordering | Topological Sort |
| DAG shortest path | Topological-order relaxation |
| Non-negative weighted shortest path | Dijkstra |
| Negative-edge shortest path | Bellman-Ford |
| All-pairs shortest paths | Floyd-Warshall |
| Minimum network connection cost | Kruskal / Prim |
| Strongly connected groups | Kosaraju / Tarjan |
| Critical edges | Bridge detection |
| Critical vertices | Articulation points |
| Maximum resource flow | Edmonds-Karp / Ford-Fulkerson |
| Incremental connectivity | DSU |

## 17.2 Graph + Greedy

Dijkstra and Prim use greedy strategies.

They repeatedly select the locally best eligible option.

But their correctness arguments are different.

Dijkstra uses non-negative weights to finalise shortest distances.

Prim uses MST cut properties to grow a minimum spanning tree.

## 17.3 Graph + Dynamic Programming

Floyd-Warshall uses dynamic programming.

DAG shortest paths can be solved through topological-order relaxation.

These techniques are closely connected to Module 27.

## 17.4 Graph + DSU

Kruskal uses DSU to determine whether adding an edge joins different components.

This avoids cycle creation.

## 17.5 Graph + BFS

Edmonds-Karp uses BFS to find augmenting paths.

This demonstrates that a traversal algorithm can become a component of a much larger optimisation algorithm.

---

# 📖 CHAPTER 18 — Correctness, Complexity and Debugging

## 18.1 Dijkstra Correctness Idea

When the algorithm selects the unsettled vertex with the smallest tentative distance, no alternative path through another unsettled vertex can improve that distance if all edge weights are non-negative.

That is the key greedy invariant.

## 18.2 Bellman-Ford Correctness Idea

A shortest simple path contains at most V−1 edges.

Each complete relaxation pass propagates information across at least one additional edge along a path.

After V−1 passes, all finite shortest distances are found if no relevant negative cycle exists.

## 18.3 Floyd-Warshall Correctness Idea

At each stage, we allow one more vertex to be used as an intermediate point.

For every pair, the best route either:

- Does not use the newly allowed intermediate vertex.
- Uses it and combines two previously known optimal routes.

## 18.4 Kruskal Correctness Idea

The algorithm repeatedly selects a safe minimum-weight edge that joins two separate components.

The cut property justifies this choice.

## 18.5 Prim Correctness Idea

At every step, Prim selects a minimum-weight edge crossing from the current tree to the remaining vertices.

The cut property guarantees that this edge can be part of an MST.

## 18.6 Common Implementation Errors

- Using Dijkstra with negative edges.
- Forgetting stale priority-queue entries.
- Failing to initialise diagonal distances in Floyd-Warshall.
- Forgetting unreachable-vertex checks.
- Incorrect Bellman-Ford negative-cycle detection.
- Incorrect indegree calculation.
- Accepting a partial topological order as valid.
- Incorrect reverse-edge indexing in max flow.
- Confusing bridges with articulation points.
- Incorrect parent handling in DFS-based graph analysis.
- Using `int` for large distances.
- Ignoring disconnected graphs.
- Forgetting that MST requires an undirected weighted graph.

## 18.7 Testing Requirements

Test:

- Empty graph.
- Single vertex.
- Disconnected graph.
- Multiple shortest paths.
- Zero-weight edges.
- Negative-weight edges.
- Negative cycles.
- Equal edge weights.
- Self-loops.
- Parallel edges.
- Large graph.
- Dense graph.
- Sparse graph.
- Multiple connected components.

---

# 📖 CHAPTER 19 — Graph Algorithms in Systems Engineering

## 19.1 Network Routing

Algorithms:

- Dijkstra.
- Bellman-Ford.

Applications:

- Network path selection.
- Routing cost optimisation.
- Communication latency modelling.

## 19.2 Software Dependency Systems

Algorithms:

- Topological sorting.
- SCC.
- DFS.

Applications:

- Build systems.
- Package managers.
- Dependency resolution.
- Circular dependency analysis.

## 19.3 Network Infrastructure

Algorithms:

- Prim.
- Kruskal.
- DSU.

Applications:

- Cable network planning.
- Infrastructure construction.
- Minimum-cost connectivity.

## 19.4 Network Reliability

Algorithms:

- Bridge detection.
- Articulation point detection.
- SCC.

Applications:

- Identifying critical links.
- Analysing failure-sensitive networks.
- Finding isolated communication regions.

## 19.5 Android and Linux Engineering

Possible engineering applications:

- Android build dependency analysis.
- Linux subsystem dependency modelling.
- Service communication mapping.
- Package dependency resolution.
- System component reachability analysis.

These applications are graph models of system relationships; the actual operating-system implementation may use specialised data structures and algorithms.

---

# 🧪 20. Engineering Laboratory — Network Analysis Engine

Time to build something serious. 😎

## Project Name

**Network Analysis Engine**

## Objective

Develop a reusable C++20 graph toolkit that can analyse weighted networks and solve advanced graph problems.

## Core Features

### Graph Management

- Add vertices.
- Add directed edges.
- Add undirected edges.
- Add weighted edges.
- Display graph.
- Import graph data.

### Shortest-Path Engine

- Dijkstra.
- Bellman-Ford.
- Floyd-Warshall.
- DAG shortest paths.
- Path reconstruction.

### Network Optimisation

- Kruskal.
- Prim.
- Minimum spanning forest.
- Total network cost.

### Connectivity Analysis

- SCC detection.
- Bridge detection.
- Articulation points.
- DSU-based component tracking.

### Flow Engine

- Residual graph.
- Ford-Fulkerson concepts.
- Edmonds-Karp.
- Maximum-flow calculation.

## Suggested Project Structure

```text
NetworkAnalysisEngine/
│
├── include/
│   ├── Graph.hpp
│   ├── ShortestPath.hpp
│   ├── MST.hpp
│   ├── Connectivity.hpp
│   ├── DSU.hpp
│   └── MaxFlow.hpp
│
├── src/
│   ├── Graph.cpp
│   ├── ShortestPath.cpp
│   ├── MST.cpp
│   ├── Connectivity.cpp
│   ├── DSU.cpp
│   ├── MaxFlow.cpp
│   └── main.cpp
│
├── tests/
│   ├── test_shortest_path.cpp
│   ├── test_mst.cpp
│   ├── test_scc.cpp
│   └── test_flow.cpp
│
├── README.md
└── CMakeLists.txt
```

This is a suggested project organisation, not a requirement to create every file before implementing the algorithms.

## Advanced Extensions

- Visualise shortest paths.
- Compare MST algorithms.
- Generate random weighted graphs.
- Benchmark algorithm performance.
- Import network data.
- Export results.
- Add test-case generation.
- Build a dependency analysis interface.

---

# 🧩 21. Coding Problem Bank

## Level 1 — Foundational

1. Implement topological sorting.
2. Detect cycles in a directed graph.
3. Calculate indegrees.
4. Find shortest paths in a DAG.
5. Implement Dijkstra.
6. Implement Bellman-Ford.
7. Implement Floyd-Warshall.
8. Implement Kruskal.
9. Implement Prim.
10. Implement DSU-based cycle detection.

## Level 2 — Standard Problems

11. Course Schedule.
12. Course Schedule II.
13. Network Delay Time.
14. Cheapest Flights Within K Stops.
15. Path With Minimum Effort.
16. Find the City With the Smallest Number of Neighbours at a Threshold Distance.
17. Minimum Cost to Connect All Points.
18. Redundant Connection.
19. Find Critical and Pseudo-Critical Edges in MST.
20. Number of Provinces.

## Level 3 — Advanced Graph Problems

21. Strongly Connected Components.
22. Critical Connections in a Network.
23. Articulation Points.
24. Bridges in a Graph.
25. Negative Cycle Detection.
26. All-Pairs Shortest Paths.
27. Maximum Flow.
28. Bipartite Matching.
29. Network Capacity Optimisation.
30. Dependency Cycle Analysis.

## Level 4 — Engineering Challenges

31. Implement a dependency resolver.
32. Build a shortest-route engine.
33. Create a minimum-cost infrastructure planner.
34. Build a network reliability analyser.
35. Implement a maximum-flow simulator.
36. Build a directed graph SCC explorer.
37. Create a graph algorithm benchmark tool.
38. Develop a network topology analyser.
39. Build an offline connectivity processor.
40. Complete the Network Analysis Engine.

---

# 🎓 22. AKTU Examination Preparation

## Important Theory Questions

1. Define a DAG and explain topological sorting.
2. Explain Kahn's algorithm with an example.
3. Explain Dijkstra's shortest-path algorithm.
4. Explain Bellman-Ford algorithm.
5. Compare Dijkstra and Bellman-Ford.
6. Explain Floyd-Warshall algorithm.
7. Define Minimum Spanning Tree.
8. Explain Kruskal's algorithm.
9. Explain Prim's algorithm.
10. Compare Prim and Kruskal.
11. Explain strongly connected components.
12. Explain Kosaraju's algorithm.
13. Define bridges and articulation points.
14. Explain network flow.
15. Explain Ford-Fulkerson algorithm.
16. State the Max-Flow Min-Cut theorem.

## Important Algorithm Dry Runs

Practise manually:

- Topological sorting using Kahn's algorithm.
- Dijkstra's distance table.
- Bellman-Ford relaxation passes.
- Floyd-Warshall distance matrices.
- Kruskal edge selection.
- Prim's MST construction.
- Kosaraju's two DFS passes.
- Edmonds-Karp augmenting paths.

## Examination Answer Structure

For every major algorithm:

1. Definition.
2. Principle.
3. Diagram.
4. Algorithm or pseudocode.
5. Step-by-step dry run.
6. C++ implementation where required.
7. Time complexity.
8. Space complexity.
9. Applications.

The exact AKTU examination emphasis should be aligned with the applicable syllabus and previous-year papers.

---

# 🧠 23. GATE Preparation

Focus on understanding the reasons behind algorithmic behaviour.

## Important Concepts

- DAG properties.
- Topological sorting.
- Shortest-path algorithms.
- Negative cycles.
- MST properties.
- Cut and cycle properties.
- SCC.
- Bridges.
- Articulation points.
- DSU.
- Network flow.
- Complexity analysis.

## GATE-Style Questions

### Q1. A connected undirected graph has 12 vertices. How many edges does its spanning tree contain?

\[
E=V-1
\]

\[
E=12-1
\]

\[
\boxed{11}
\]

### Q2. Can a DAG contain a negative-weight edge?

Yes.

A DAG can contain negative edges because it has no directed cycles.

### Q3. What is the time complexity of Floyd-Warshall?

\[
\boxed{O(V^3)}
\]

### Q4. Can Dijkstra correctly process negative edges?

No.

Its greedy correctness condition requires non-negative edge weights.

### Q5. What is the time complexity of Edmonds-Karp?

\[
\boxed{O(VE^2)}
\]

### Q6. What does a negative diagonal value in the final Floyd-Warshall matrix indicate?

A negative cycle exists.

---

# 💻 24. Industry and Interview Preparation

## Algorithm Selection Skills

You should be able to identify the appropriate algorithm from problem constraints.

| Problem Clue | Think About |
|---|---|
| Non-negative weighted routes | Dijkstra |
| Negative edge weights | Bellman-Ford |
| All-pairs shortest paths | Floyd-Warshall |
| Prerequisite relationships | Topological Sort |
| Minimum-cost connectivity | MST |
| Critical network links | Bridges |
| Mutual reachability | SCC |
| Capacity-constrained flow | Max Flow |
| Incremental component merging | DSU |

## Engineering Thinking

Before implementing an algorithm, ask:

1. Is the graph directed or undirected?
2. Is it weighted or unweighted?
3. Are negative edges possible?
4. Can negative cycles exist?
5. Is the graph sparse or dense?
6. Do we need one source or all pairs?
7. Does the graph contain disconnected components?
8. What are the input constraints?
9. What memory budget is available?
10. Can we prove the algorithm is correct?

These questions are often more important than memorising code.

---

# 📊 25. Algorithm Complexity Reference

| Algorithm | Time Complexity | Primary Purpose |
|---|---|---|
| Kahn's Topological Sort | O(V+E) | Dependency ordering |
| DFS Topological Sort | O(V+E) | Dependency ordering |
| DAG Shortest Path | O(V+E) | Shortest paths in DAG |
| Dijkstra with Binary Heap | O((V+E)log V) | Non-negative shortest paths |
| Bellman-Ford | O(VE) | Negative-edge shortest paths |
| Floyd-Warshall | O(V³) | All-pairs shortest paths |
| Kruskal | O(E log E) | Minimum Spanning Tree |
| Prim with Binary Heap | O((V+E)log V) | Minimum Spanning Tree |
| Kosaraju | O(V+E) | SCC |
| Tarjan SCC | O(V+E) | SCC |
| Bridge Detection | O(V+E) | Critical edges |
| Articulation Detection | O(V+E) | Critical vertices |
| Edmonds-Karp | O(VE²) | Maximum Flow |

Complexity assumes standard adjacency-list or edge-list implementations as appropriate. 📌

---

# 🧪 26. Assessment Framework

| Assessment | Objective | Status |
|---|---|---|
| A1 — Concept Test | Advanced graph fundamentals | Not Started |
| A2 — Mathematical Test | Shortest paths, MST and flow mathematics | Not Started |
| A3 — Implementation Test | Implement major graph algorithms | Not Started |
| A4 — Problem-Solving Test | Select algorithms independently | Not Started |
| A5 — Engineering Challenge | Network Analysis Engine | Not Started |

## Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

Documentation completion and learner mastery must be tracked independently.

---

# 🏁 27. Module Completion Checklist

## Conceptual Understanding

- [ ] Understand weighted graphs.
- [ ] Understand relaxation.
- [ ] Understand negative edge weights.
- [ ] Understand negative cycles.
- [ ] Understand DAGs.
- [ ] Understand topological sorting.
- [ ] Understand shortest-path categories.
- [ ] Understand Minimum Spanning Trees.
- [ ] Understand SCCs.
- [ ] Understand bridges and articulation points.
- [ ] Understand network flow.

## Mathematical Understanding

- [ ] Derive shortest-path relaxation.
- [ ] Understand V−1 Bellman-Ford passes.
- [ ] Understand Floyd-Warshall recurrence.
- [ ] Understand MST cut property.
- [ ] Understand MST cycle property.
- [ ] Understand low-link values.
- [ ] Understand flow conservation.
- [ ] Understand maximum-flow minimum-cut relationship.

## Implementation

- [ ] Implement Kahn's algorithm.
- [ ] Implement DFS topological sorting with cycle detection.
- [ ] Implement DAG shortest paths.
- [ ] Implement Dijkstra.
- [ ] Implement Bellman-Ford.
- [ ] Implement Floyd-Warshall.
- [ ] Implement Kruskal.
- [ ] Implement Prim.
- [ ] Implement Kosaraju.
- [ ] Implement bridge detection.
- [ ] Implement articulation point detection.
- [ ] Implement Edmonds-Karp.

## Problem-Solving

- [ ] Solve dependency-ordering problems.
- [ ] Solve shortest-path problems.
- [ ] Solve MST problems.
- [ ] Solve SCC problems.
- [ ] Solve network reliability problems.
- [ ] Solve maximum-flow problems.
- [ ] Select algorithms based on constraints.

## Engineering

- [ ] Build Network Analysis Engine.
- [ ] Test disconnected graphs.
- [ ] Test negative-edge cases.
- [ ] Test negative-cycle cases.
- [ ] Test large graph inputs.
- [ ] Compare algorithm performance.
- [ ] Document correctness and complexity.

---

# 🌌 28. Final Mental Map

```text
                   ADVANCED GRAPH THEORY
                            |
       +--------------------+--------------------+
       |                    |                    |
    ORDERING             PATHS              CONNECTIVITY
       |                    |                    |
  Topological           Dijkstra                 SCC
    Sorting             Bellman-Ford             Bridges
                        Floyd-Warshall           Articulation
                        DAG Shortest Path        Points
       |                    |                    |
       +--------------------+--------------------+
                            |
                      OPTIMISATION
                            |
                 +----------+----------+
                 |                     |
                MST                NETWORK FLOW
                 |                     |
              Kruskal              Ford-Fulkerson
              Prim                 Edmonds-Karp
                 |                     |
                DSU                 Matching
                 |                     |
                 +----------+----------+
                            |
                     ENGINEERING
                            |
                  Network Analysis Engine
```

## The Ten Rules to Remember

1. Topological sorting requires a DAG. 🌐
2. Dijkstra requires non-negative edge weights. ⚡
3. Bellman-Ford supports negative edges. 🔍
4. Bellman-Ford can detect source-reachable negative cycles. 🧠
5. Floyd-Warshall solves all-pairs shortest paths. 📊
6. Kruskal selects globally cheapest safe edges. 🌳
7. Prim grows one connected tree using the cheapest outgoing edge. 🌱
8. SCCs represent mutually reachable vertex groups. 🔗
9. Bridges and articulation points identify critical network structures. 🚨
10. Edmonds-Karp uses BFS to find augmenting paths. 💧

---

# 🎉 MODULE 26 — ADVANCED GRAPH ALGORITHMS COMPLETE!

We have now moved beyond simply visiting vertices.

We can:

- Find shortest routes.
- Handle negative edge weights.
- Detect negative cycles.
- Order dependencies.
- Build minimum-cost networks.
- Identify mutually reachable groups.
- Detect critical network connections.
- Model capacity-constrained systems.
- Calculate maximum network flow.

The biggest achievement is not memorising these algorithms.

It is understanding **why each algorithm exists, what problem it solves, which assumptions it needs and when it should be selected**. 🧠

# 🔜 NEXT MODULE — MODULE 27

**Dynamic Programming & Optimisation** 🚀

Coming next:

- Memoization.
- Tabulation.
- One-dimensional DP.
- Two-dimensional DP.
- Knapsack.
- Longest Common Subsequence.
- Longest Increasing Subsequence.
- Interval DP.
- Tree DP.
- Graph DP.
- Bitmask DP.
- Advanced DP Optimisation.

**Module 26 taught us how to optimise networks. Module 27 will teach us how to optimise decisions by solving smaller problems intelligently.** 😎
