# Module 39 — Advanced Graph Optimisation, Network Flow & Matching 🌐

> **Teaching computers how to distribute resources, optimise networks, assign tasks and solve complex connection problems efficiently.** 🧠

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Module | 39 |
| Difficulty | Advanced |
| Primary Language | C++20 |
| Secondary Language | Python |
| Prerequisites | Graph Theory, BFS, DFS, Shortest Paths, Greedy Algorithms, Dynamic Programming, Heaps and Disjoint Set Union |
| Main Focus | Network Flow, Maximum Flow, Minimum Cut, Bipartite Matching, Hungarian Algorithm, Min-Cost Flow, Circulation and Graph Optimisation |

---

# 0. Welcome to the Graph Optimisation Laboratory 🧪

Imagine a company has:

- 5 delivery vehicles. 🚚
- 8 delivery locations. 📍
- Different road capacities. 🛣️
- Different transportation costs. 💰

The company wants to transport as many packages as possible while minimising transportation costs. 📦

How should the vehicles be assigned? 🤔

Which roads should be used? 🛣️

What happens if a road becomes unavailable? 🚧

Can the entire network handle the required transportation volume? 🌐

These questions require more than ordinary graph traversal. 🧠

They require graph optimisation algorithms. ⚡

## 0.1 What Is Graph Optimisation?

Graph optimisation is the process of finding the best possible solution to a problem represented using a graph. 📐

Depending on the problem, the best solution might mean:

- Maximum flow. 🌊
- Minimum cost. 💰
- Maximum matching. 🤝
- Minimum number of resources. 📦
- Maximum network capacity. ⚡
- Minimum transportation cost. 🚚

## 0.2 What Is Network Flow?

Network Flow studies how resources move through a network while respecting the capacity of its connections. 🌊

Think of water moving through pipes. 🚰

Each pipe has a maximum capacity. 📏

Water enters through one location and exits through another. 💧

A network flow algorithm determines how much water can move through the complete system. 🧠

## 0.3 What Is Matching?

Matching is about connecting two groups of objects according to allowed relationships. 🤝

Imagine:

- Students on the left. 🎓
- Projects on the right. 💻
- An edge exists when a student is eligible for a project. 🔗

We want to assign students to projects without assigning the same student or project more than once. 🎯

## 0.4 The Graph Optimisation Universe 🌌

```text
                 GRAPH OPTIMISATION
                         |
           +-------------+-------------+
           |             |             |
           v             v             v
       NETWORK         MATCHING      OPTIMISATION
         FLOW             |             |
           |              |             |
           v              v             v
       MAX FLOW       BIPARTITE       MIN COST
       MIN CUT        MATCHING          FLOW
           |              |             |
           +--------------+-------------+
                          |
                          v
                  ADVANCED TECHNIQUES
                          |
           +--------------+--------------+
           |              |              |
           v              v              v
       CIRCULATION    HUNGARIAN       FLOW WITH
                       ALGORITHM       LOWER BOUNDS
                          |
                          v
                   REAL ENGINEERING
```

---

# 1. Graph Optimisation Fundamentals 🌐

Before learning network flow, we need to understand the graph structures involved. 🧠

## 1.1 What Is a Graph?

A graph consists of:

- Vertices: objects or locations. 📍
- Edges: connections between those objects. 🔗

Mathematically:

\[
G=(V,E)
\]

Where:

- \(V\) represents the set of vertices. 🔢
- \(E\) represents the set of edges. 🔗

Example:

```text
        A -------- B
        |          |
        |          |
        C -------- D
```

Vertices:

\[
V=\{A,B,C,D\}
\]

Edges:

\[
E=\{AB,AC,BD,CD\}
\]

## 1.2 Weighted Graphs

Sometimes connections have costs. 💰

Example:

```text
        A
       / \
     5/   \3
     /     \
    B---2---C
```

The numbers represent edge weights. 📊

Depending on the problem, an edge weight can represent:

- Distance. 📏
- Time. ⏱️
- Transportation cost. 💰
- Energy consumption. ⚡
- Network latency. 🌐

## 1.3 Directed Graphs

In a directed graph, edges have directions. ➡️

```text
A ------> B
^         |
|         v
D <------ C
```

For example, a one-way road may allow movement from A to B but not necessarily from B to A. 🛣️

## 1.4 Capacity-Weighted Directed Graphs

Network flow requires directed edges with capacities. 🌊

Example:

```text
          10
      A ------> B
      |         |
    5 |         | 7
      v         v
      C ------> D
          8
```

Each edge has a maximum allowed flow. 📦

The edge:

\[
A\rightarrow B
\]

has capacity:

\[
c(A,B)=10
\]

Meaning at most 10 units can travel along that edge. 📌

---

# 2. Network Flow — Understanding the Water Pipe Analogy 🚰

Imagine a water supply system. 💧

There is:

- One water source. 🚰
- Several connecting pipes. 🛠️
- One destination tank. 🛢️

Every pipe has a maximum capacity. 📏

The goal is to transport the maximum possible amount of water from the source to the destination. 🌊

This is the Maximum Flow Problem. 🧠

## 2.1 Flow Network Definition

A flow network is a directed graph with:

- Source vertex \(s\). 🔵
- Sink vertex \(t\). 🔴
- Edge capacities \(c(u,v)\). 📦

The flow through an edge is:

\[
f(u,v)
\]

It must satisfy:

\[
\boxed{0\le f(u,v)\le c(u,v)}
\]

This means flow cannot be negative or exceed the edge capacity. 📌

## 2.2 Source and Sink

The source is where the flow begins. 🔵

The sink is where the flow ends. 🔴

```text
      SOURCE                     SINK
         s                         t
         |                         ^
         |                         |
         +------ NETWORK ----------+
```

## 2.3 Flow Conservation

Imagine a pipe junction. 🚰

If 5 litres enter a junction and 5 litres leave it, everything is balanced. ⚖️

The same principle applies to flow networks. 🧠

For every intermediate vertex:

\[
\boxed{
\sum \text{Incoming Flow}
=
\sum \text{Outgoing Flow}
}
\]

The source and sink are exceptions because the source produces net outgoing flow and the sink receives net incoming flow. 📌

## 2.4 Example

```text
             10
       S ---------- A
       |            |
     5 |            | 7
       |            |
       B ---------- T
             8
```

Suppose:

\[
f(S,A)=6
\]

\[
f(A,T)=6
\]

And:

\[
f(S,B)=4
\]

\[
f(B,T)=4
\]

Total flow:

\[
6+4=10
\]

Therefore:

\[
\boxed{\text{Flow Value}=10}
\]

Check capacities:

- \(6\le10\). ✅
- \(6\le7\). ✅
- \(4\le5\). ✅
- \(4\le8\). ✅

The flow is valid. 🎯

---

# 3. Residual Graph — Understanding Remaining Capacity 🔄

This is one of the most important concepts in network flow. 🧠

Imagine a pipe can carry 10 litres. 🚰

You have already sent 6 litres through it. 💧

How much additional flow can it carry? 🤔

\[
10-6=4
\]

This remaining capacity is called residual capacity. 📦

## 3.1 Residual Capacity

For a directed edge:

\[
u\rightarrow v
\]

Residual capacity is:

\[
\boxed{
c_f(u,v)=c(u,v)-f(u,v)
}
\]

Where:

- \(c(u,v)\) is original capacity. 📦
- \(f(u,v)\) is current flow. 🌊

## 3.2 Why Do We Need Reverse Edges?

Suppose we initially send flow through a particular path. 🔄

Later, we discover that changing some previous flow would allow a better overall solution. 🤔

A residual graph allows the algorithm to cancel or redirect previously assigned flow. 🧠

For an ordinary directed edge with flow \(f(u,v)\), the residual reverse capacity is:

\[
\boxed{c_f(v,u)=f(u,v)}
\]

This means previously sent flow can be reduced. 🔙

## 3.3 Visualisation

Original edge:

```text
A --------10--------> B
```

After sending 6 units:

```text
A ----4----> B
A <---6----- B
```

Interpretation:

- Forward residual capacity = 4. ➡️
- Reverse residual capacity = 6. ⬅️

The reverse edge does not mean the original network suddenly has a physical reverse pipe. 📌

It represents the ability to undo some previously assigned flow in the algorithm. 🧠

---

# 4. Augmenting Paths — Finding More Flow 🛤️

An augmenting path is a path from the source to the sink in the residual graph where every edge has positive residual capacity. 🌊

Imagine looking for a route through pipes that still have room. 🚰

If a valid route exists, we can send additional flow. 🚀

## 4.1 Example

```text
S ----5----> A ----3----> T
```

The maximum additional flow along this path is:

\[
\min(5,3)=3
\]

Why? 🤔

Because the path's bottleneck is its smallest residual capacity. 🧠

## 4.2 Bottleneck Capacity

For path \(P\):

\[
\boxed{
b(P)=\min_{e\in P}c_f(e)
}
\]

The amount added to the flow is:

\[
b(P)
\]

## 4.3 Flow Update

For every forward edge on the augmenting path:

\[
f(u,v)\leftarrow f(u,v)+b(P)
\]

For its reverse residual edge:

\[
f(v,u)\leftarrow f(v,u)-b(P)
\]

In a residual-capacity implementation, this is commonly represented by:

```text
forward residual -= bottleneck
reverse residual += bottleneck
```

---

# 5. Ford-Fulkerson Algorithm — Increasing Flow Until No Path Remains 🌊

Ford-Fulkerson is a method for solving the Maximum Flow Problem. 🚀

Its central strategy is simple:

1. Start with zero flow. 0️⃣
2. Find an augmenting path. 🔍
3. Calculate its bottleneck. 📏
4. Increase flow along the path. ➕
5. Update residual capacities. 🔄
6. Repeat until no augmenting path exists. 🛑

## 5.1 Algorithm Visualisation

```text
              Start
                |
                v
           Flow = 0
                |
                v
       Find Augmenting Path
                |
          +-----+-----+
          |           |
          v           v
        Found       Not Found
          |           |
          v           v
      Find Bottleneck  STOP
          |
          v
      Update Residual
          |
          v
       Increase Flow
          |
          +-------> Repeat
```

## 5.2 C++20 Implementation Using DFS

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
#include <limits>

using namespace std;

class FordFulkerson {
private:
    int n;

    vector<vector<long long>> capacity;
    vector<vector<int>> adj;

    long long dfs(
        int u,
        int t,
        long long pushed,
        vector<bool>& visited
    ) {
        if (u == t) {
            return pushed;
        }

        visited[u] = true;

        for (int v : adj[u]) {
            if (visited[v] || capacity[u][v] <= 0) {
                continue;
            }

            long long flow = dfs(
                v,
                t,
                min(pushed, capacity[u][v]),
                visited
            );

            if (flow > 0) {
                capacity[u][v] -= flow;
                capacity[v][u] += flow;

                return flow;
            }
        }

        return 0;
    }

public:
    explicit FordFulkerson(int vertices)
        : n(vertices),
          capacity(vertices, vector<long long>(vertices, 0)),
          adj(vertices) {}

    void addEdge(int u, int v, long long cap) {
        adj[u].push_back(v);
        adj[v].push_back(u);

        capacity[u][v] += cap;
    }

    long long maxFlow(int source, int sink) {
        long long totalFlow = 0;

        while (true) {
            vector<bool> visited(n, false);

            long long pushed = dfs(
                source,
                sink,
                numeric_limits<long long>::max(),
                visited
            );

            if (pushed == 0) {
                break;
            }

            totalFlow += pushed;
        }

        return totalFlow;
    }
};

int main() {
    FordFulkerson graph(4);

    graph.addEdge(0, 1, 10);
    graph.addEdge(0, 2, 5);
    graph.addEdge(1, 3, 7);
    graph.addEdge(2, 3, 8);

    cout << graph.maxFlow(0, 3);
}
```

Output:

```text
12
```

## 5.3 Important Implementation Notes

This educational implementation uses a capacity matrix. 📦

It is suitable for small graphs and assumes a simple flow-network representation without separately identified parallel-edge records. 📌

The adjacency list stores both forward and reverse traversal possibilities. 🔄

For parallel edges, capacity aggregation is valid for this basic maximum-flow model, but more complex edge-specific requirements may need explicit edge records. 🧠

## 5.4 Complexity

The Ford-Fulkerson method's complexity depends on how augmenting paths are selected and on the capacity model. 📊

For integer capacities, the basic method can be bounded by:

\[
\boxed{O(E\cdot F)}
\]

where \(F\) is the maximum flow value, when each augmentation increases flow by at least one unit. 📌

This is pseudo-polynomial because it depends on the numerical flow value, not only the graph's input size. ⚠️

With arbitrary real capacities, the basic path-selection method may not have the same termination guarantee. 🛡️

---

# 6. Edmonds-Karp Algorithm — Ford-Fulkerson with BFS 🚀

Ford-Fulkerson can select augmenting paths using DFS. 🔍

But DFS does not guarantee that we choose paths in a particularly efficient order. ⚠️

Edmonds-Karp improves this by always selecting a shortest augmenting path in terms of the number of edges. 🧠

It uses BFS. 🚶

## 6.1 Why BFS?

BFS explores vertices level by level. 📶

This guarantees that the discovered augmenting path has the minimum number of edges in the residual graph. 🎯

## 6.2 Algorithm

1. Start with zero flow. 0️⃣
2. Run BFS from source to sink. 🔍
3. Ignore edges with zero residual capacity. 🚫
4. If the sink is unreachable, stop. 🛑
5. Reconstruct the path. 🛤️
6. Find bottleneck capacity. 📏
7. Update forward and reverse residual capacities. 🔄
8. Repeat. 🔁

## 6.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
#include <algorithm>
#include <limits>

using namespace std;

class EdmondsKarp {
private:
    struct Edge {
        int to;
        int reverseIndex;
        long long residual;
    };

    int n;
    vector<vector<Edge>> graph;

public:
    explicit EdmondsKarp(int vertices)
        : n(vertices), graph(vertices) {}

    void addEdge(int u, int v, long long cap) {
        Edge forward{
            v,
            static_cast<int>(graph[v].size()),
            cap
        };

        Edge reverse{
            u,
            static_cast<int>(graph[u].size()),
            0
        };

        graph[u].push_back(forward);
        graph[v].push_back(reverse);
    }

    long long maxFlow(int source, int sink) {
        long long totalFlow = 0;

        while (true) {
            vector<int> parentVertex(n, -1);
            vector<int> parentEdge(n, -1);

            queue<int> q;

            q.push(source);
            parentVertex[source] = source;

            while (!q.empty() && parentVertex[sink] == -1) {
                int u = q.front();
                q.pop();

                for (int i = 0;
                     i < static_cast<int>(graph[u].size());
                     ++i) {

                    const Edge& e = graph[u][i];

                    if (e.residual <= 0 ||
                        parentVertex[e.to] != -1) {
                        continue;
                    }

                    parentVertex[e.to] = u;
                    parentEdge[e.to] = i;

                    q.push(e.to);
                }
            }

            if (parentVertex[sink] == -1) {
                break;
            }

            long long pushed =
                numeric_limits<long long>::max();

            for (int v = sink; v != source;
                 v = parentVertex[v]) {

                int u = parentVertex[v];
                int i = parentEdge[v];

                pushed = min(
                    pushed,
                    graph[u][i].residual
                );
            }

            for (int v = sink; v != source;
                 v = parentVertex[v]) {

                int u = parentVertex[v];
                int i = parentEdge[v];

                int rev = graph[u][i].reverseIndex;

                graph[u][i].residual -= pushed;
                graph[v][rev].residual += pushed;
            }

            totalFlow += pushed;
        }

        return totalFlow;
    }
};

int main() {
    EdmondsKarp network(4);

    network.addEdge(0, 1, 10);
    network.addEdge(0, 2, 5);
    network.addEdge(1, 3, 7);
    network.addEdge(2, 3, 8);

    cout << network.maxFlow(0, 3);
}
```

Output:

```text
12
```

## 6.4 Complexity

Edmonds-Karp has:

\[
\boxed{O(VE^2)}
\]

time complexity. 📊

Space complexity:

\[
\boxed{O(V+E)}
\]

for an adjacency-list residual graph. 📦

## 6.5 Why Is It Better?

The algorithm has a polynomial-time guarantee independent of the numerical magnitude of the capacities. ⚡

It is especially useful for learning residual graphs and maximum-flow theory. 🧠

---

# 7. Dinic's Algorithm — Level Graphs and Blocking Flow ⚡

Edmonds-Karp is important, but some larger networks need faster maximum-flow algorithms. 🚀

Dinic's Algorithm is a powerful method that combines:

- BFS. 🔍
- DFS. 🌳
- Level graphs. 📶
- Blocking flow. 🧱

## 7.1 Level Graph

BFS assigns each reachable vertex a level:

\[
level[v]=\text{shortest distance from source}
\]

Example:

```text
Level 0       Level 1       Level 2

   S ---------- A ---------- T
    \
     \
      B ---------- C
```

Only edges that move from one level to the next are allowed in the level graph. 📌

Formally:

\[
level[v]=level[u]+1
\]

## 7.2 Blocking Flow

A blocking flow is a flow in the level graph such that every source-to-sink path contains at least one saturated edge. 🧱

In simple words, every available path through the current level graph has been blocked by a full edge. 🚧

## 7.3 Algorithm

1. Run BFS to construct levels. 🔍
2. If the sink is unreachable, stop. 🛑
3. Use DFS to send flow through level-respecting edges. 🌳
4. Continue until no more flow can be pushed in the level graph. 🔄
5. Build a new level graph. 📶
6. Repeat. 🔁

## 7.4 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <queue>
#include <algorithm>
#include <limits>

using namespace std;

class Dinic {
private:
    struct Edge {
        int to;
        int rev;
        long long cap;
    };

    int n;

    vector<vector<Edge>> graph;
    vector<int> level;
    vector<int> ptr;

    bool bfs(int source, int sink) {
        fill(level.begin(), level.end(), -1);

        queue<int> q;

        q.push(source);
        level[source] = 0;

        while (!q.empty()) {
            int u = q.front();
            q.pop();

            for (const Edge& e : graph[u]) {
                if (e.cap > 0 && level[e.to] == -1) {
                    level[e.to] = level[u] + 1;
                    q.push(e.to);
                }
            }
        }

        return level[sink] != -1;
    }

    long long dfs(
        int u,
        int sink,
        long long pushed
    ) {
        if (pushed == 0) {
            return 0;
        }

        if (u == sink) {
            return pushed;
        }

        for (int& cid = ptr[u];
             cid < static_cast<int>(graph[u].size());
             ++cid) {

            Edge& e = graph[u][cid];

            if (e.cap <= 0 ||
                level[e.to] != level[u] + 1) {
                continue;
            }

            long long tr = dfs(
                e.to,
                sink,
                min(pushed, e.cap)
            );

            if (tr == 0) {
                continue;
            }

            e.cap -= tr;
            graph[e.to][e.rev].cap += tr;

            return tr;
        }

        return 0;
    }

public:
    explicit Dinic(int vertices)
        : n(vertices),
          graph(vertices),
          level(vertices),
          ptr(vertices) {}

    void addEdge(int u, int v, long long cap) {
        Edge forward{
            v,
            static_cast<int>(graph[v].size()),
            cap
        };

        Edge reverse{
            u,
            static_cast<int>(graph[u].size()),
            0
        };

        graph[u].push_back(forward);
        graph[v].push_back(reverse);
    }

    long long maxFlow(int source, int sink) {
        if (source == sink) {
            return 0;
        }

        long long flow = 0;

        while (bfs(source, sink)) {
            fill(ptr.begin(), ptr.end(), 0);

            while (long long pushed = dfs(
                source,
                sink,
                numeric_limits<long long>::max()
            )) {
                flow += pushed;
            }
        }

        return flow;
    }
};

int main() {
    Dinic network(4);

    network.addEdge(0, 1, 10);
    network.addEdge(0, 2, 5);
    network.addEdge(1, 3, 7);
    network.addEdge(2, 3, 8);

    cout << network.maxFlow(0, 3);
}
```

Output:

```text
12
```

## 7.5 Complexity

For general directed networks, a standard bound is:

\[
\boxed{O(V^2E)}
\]

For unit-capacity networks, stronger bounds are available. 📊

The practical performance is often excellent, but the exact guarantee depends on the graph class. 📌

---

# 8. Maximum Flow — The Mathematical Optimisation Problem 🎯

Let's formally define what we are trying to maximise. 🧠

Given:

- Source \(s\). 🔵
- Sink \(t\). 🔴
- Capacity \(c(u,v)\). 📦

We want to maximise the total flow leaving the source:

\[
\boxed{
\max\sum_{v}f(s,v)
}
\]

Subject to:

### Capacity Constraints

\[
0\le f(u,v)\le c(u,v)
\]

### Flow Conservation

For every intermediate vertex \(u\):

\[
\boxed{
\sum_v f(v,u)=\sum_v f(u,v)
}
\]

The algorithm must satisfy both conditions. 📌

---

# 9. Max-Flow Min-Cut Theorem — A Beautiful Connection 🔗

This theorem is one of the most important results in network flow. 🧠

It states:

\[
\boxed{
\text{Maximum Flow Value}
=
\text{Minimum Cut Capacity}
}
\]

Let's understand what this means. ❤️

## 9.1 What Is a Cut?

A cut divides the vertices into two groups:

- Group S, containing the source. 🔵
- Group T, containing the sink. 🔴

```text
          GROUP S          GROUP T

          A -----> B | C ------> D
          |          |          |
          S          |          T
          |          |          |
          E ---------|---------- F

                     CUT
```

A cut separates the source from the sink. ✂️

## 9.2 Cut Capacity

For a directed network, cut capacity is the sum of capacities of edges going from the source side to the sink side. 📦

\[
\boxed{
c(S,T)=
\sum_{u\in S,\ v\in T}c(u,v)
}
\]

Edges pointing from T to S are not included in this directed cut-capacity sum. 📌

## 9.3 Intuition

Imagine a highway network connecting two cities. 🛣️

Even if the roads inside each city are extremely wide, a narrow bridge connecting the cities limits the total traffic. 🌉

That bridge is a bottleneck. 🧠

The minimum cut identifies the smallest total capacity separating the source and sink. 🎯

## 9.4 Why Is This Useful?

It allows us to understand the maximum throughput of a network through its bottlenecks. 🌐

Applications:

- Network design. 🌍
- Communication systems. 📡
- Transportation. 🚚
- Supply chains. 📦
- Infrastructure planning. 🏗️

---

# 10. Minimum Cut — Finding the Network Bottleneck ✂️

Once a maximum flow has been calculated, we can find a minimum cut using the residual graph. 🔍

## 10.1 Procedure

1. Calculate maximum flow. 🌊
2. Start BFS from the source in the residual graph. 🔍
3. Visit all vertices reachable through positive residual-capacity edges. 🚶
4. Let these vertices form set S. 🔵
5. All remaining vertices form set T. 🔴
6. Original edges from S to T form a minimum cut. ✂️

## 10.2 Visualisation

```text
         Reachable        Unreachable

             S               T

             A ----------- C
             |              |
             B ----------- D

             <--- CUT --->
```

The cut edges represent the bottleneck. 🚧

## 10.3 Applications

- Finding network bottlenecks. 🌐
- Infrastructure planning. 🏗️
- Reliability analysis. 🛡️
- Resource distribution. 📦

---

# 11. Bipartite Graphs — Dividing Objects into Two Groups 🤝

Imagine a college with:

- Students. 🎓
- Projects. 💻

Students can apply only to projects for which they meet certain requirements. 📚

We can represent this as a bipartite graph. 🧠

## 11.1 Definition

A bipartite graph is a graph whose vertices can be divided into two disjoint sets:

\[
U
\]

and:

\[
V
\]

Every edge connects one vertex in U to one vertex in V. 🔗

There are no edges connecting two vertices within the same group. 📌

## 11.2 Example

```text
          STUDENTS           PROJECTS

             A -------------- P1
              \
               \------------- P2

             B -------------- P2

             C -------------- P1
              \
               \------------- P3
```

Left group:

\[
U=\{A,B,C\}
\]

Right group:

\[
V=\{P1,P2,P3\}
\]

## 11.3 Why Is This Important?

Many real-world assignment problems naturally form bipartite graphs. 🌐

Examples:

- Students and projects. 🎓
- Employees and jobs. 💼
- Machines and tasks. ⚙️
- Drivers and delivery routes. 🚚
- Teachers and courses. 📚

---

# 12. Bipartite Matching — Assigning Without Conflicts 🎯

A matching is a set of edges where no two selected edges share a vertex. 🤝

In simple words:

Each student gets at most one project, and each project gets at most one student. 🎓

## 12.1 Example

```text
STUDENTS               PROJECTS

   A ------------------- P1

   B ------------------- P2

   C ------------------- P3
```

All three students have different projects. 🎯

This is a matching of size 3. 🏆

## 12.2 Maximum Matching

A maximum matching is a matching containing the largest possible number of edges. 🧠

The goal is:

\[
\boxed{\max |M|}
\]

Where M is the selected matching. 📐

## 12.3 Important Distinction

A maximum matching has the largest possible size. 🎯

A maximal matching is one to which no additional edge can be added without breaking the matching property. 📌

A maximal matching is not necessarily maximum. ⚠️

---

# 13. Augmenting Paths in Bipartite Matching 🔄

Suppose we initially assign:

```text
A -> P1
B -> P2
```

But student C also wants P1. 🎓

P1 is already occupied. 😭

Can we rearrange assignments? 🤔

Yes! 🧠

We may find an augmenting path. 🚀

## 13.1 Example

```text
A -------- P1
           |
           |
B -------- P2

C -------- P1
```

Suppose:

- A is currently matched with P1. 🔗
- B is currently matched with P2. 🔗
- C can use P1. 🔗
- A can also use P2. 🔗

We can rearrange:

```text
A -------- P2
B -------- P1
```

And assign C through another available project if one exists. 🎯

The general lesson is that matching algorithms may need to rearrange previous assignments to increase the total matching size. 🧠

## 13.2 Alternating Paths

An alternating path contains:

- Unmatched edges. ⚪
- Matched edges. 🔵

They alternate along the path. 🔄

An augmenting path begins and ends at unmatched vertices and can increase matching size by one. 🎯

---

# 14. Kuhn's Algorithm — Basic Maximum Bipartite Matching 💻

Kuhn's Algorithm is a common DFS-based approach for maximum bipartite matching. 🌳

## 14.1 Basic Idea

For each vertex on the left:

1. Try to find an available right-side vertex. 🔍
2. If it is free, assign it. 🎯
3. If it is occupied, try to move its current match elsewhere. 🔄
4. If reassignment succeeds, use the newly available vertex. 🚀

## 14.2 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>

using namespace std;

class KuhnMatching {
private:
    int leftCount;
    int rightCount;

    vector<vector<int>> adj;
    vector<int> matchRight;
    vector<bool> visited;

    bool tryMatch(int u) {
        for (int v : adj[u]) {
            if (visited[v]) {
                continue;
            }

            visited[v] = true;

            if (matchRight[v] == -1 ||
                tryMatch(matchRight[v])) {

                matchRight[v] = u;

                return true;
            }
        }

        return false;
    }

public:
    KuhnMatching(int leftSize, int rightSize)
        : leftCount(leftSize),
          rightCount(rightSize),
          adj(leftSize),
          matchRight(rightSize, -1) {}

    void addEdge(int u, int v) {
        adj[u].push_back(v);
    }

    int maximumMatching() {
        int answer = 0;

        for (int u = 0; u < leftCount; ++u) {
            visited.assign(rightCount, false);

            if (tryMatch(u)) {
                ++answer;
            }
        }

        return answer;
    }

    const vector<int>& getMatching() const {
        return matchRight;
    }
};

int main() {
    KuhnMatching matching(3, 3);

    matching.addEdge(0, 0);
    matching.addEdge(0, 1);

    matching.addEdge(1, 1);
    matching.addEdge(1, 2);

    matching.addEdge(2, 0);

    cout << matching.maximumMatching();
}
```

Output:

```text
3
```

## 14.3 Complexity

For the standard DFS-based implementation:

\[
\boxed{O(VE)}
\]

is a commonly stated upper bound for a bipartite graph with V vertices and E edges. 📊

More precisely, a bound of \(O(V_L E)\) is often used, where \(V_L\) is the number of left-side vertices. 📌

## 14.4 Applications

- Student-project assignment. 🎓
- Employee-job assignment. 💼
- Resource allocation. 📦
- Scheduling. 📅

---

# 15. Hopcroft-Karp Algorithm — Faster Bipartite Matching ⚡

Kuhn's Algorithm is useful, but larger bipartite graphs can require more efficient methods. 🚀

Hopcroft-Karp finds multiple shortest augmenting paths in phases. 🧠

## 15.1 Basic Idea

Instead of finding only one augmenting path per phase, it:

1. Uses BFS to find shortest augmenting-path layers. 🔍
2. Uses DFS to find a maximal collection of vertex-disjoint shortest augmenting paths. 🌳
3. Augments along those paths. 🔄
4. Repeats. 🔁

## 15.2 Complexity

For a bipartite graph:

\[
\boxed{O(E\sqrt V)}
\]

This is a standard complexity bound for Hopcroft-Karp. ⚡

## 15.3 Why Is It Better?

It processes many useful augmenting paths together rather than making only one unit of progress per DFS attempt. 🧠

## 15.4 When to Use It?

- Large bipartite graphs. 🌐
- Large assignment compatibility networks. 📦
- Competitive programming. 🏆
- Scheduling systems. 📅

---

# 16. Hall's Marriage Theorem — When Is a Complete Matching Possible? 💍

This theorem gives a mathematical condition for a matching that covers every vertex on the left side of a bipartite graph. 🧠

Imagine every student must receive a different project. 🎓

When is this possible? 🤔

Hall's Marriage Theorem provides the answer. 📐

## 16.1 The Theorem

A bipartite graph \(G=(U,V,E)\) has a matching covering every vertex of U if and only if:

\[
\boxed{|N(S)|\ge|S|}
\]

for every subset:

\[
S\subseteq U
\]

Where \(N(S)\) is the set of all neighbours of vertices in S. 🔗

## 16.2 Intuition

Suppose three students collectively have access to only two projects. 🎓

Then assigning all three students to different projects is impossible. ❌

Because:

\[
|N(S)|=2
\]

while:

\[
|S|=3
\]

Therefore:

\[
2<3
\]

The condition fails. 🚧

## 16.3 Why Is This Useful?

Hall's theorem helps us reason about whether a complete assignment is possible before constructing it. 🧠

---

# 17. Weighted Matching — When Assignments Have Different Costs 💰

Suppose three employees can perform three different jobs. 💼

But each employee has a different assignment cost. 💰

Example:

| Employee | Job A | Job B | Job C |
|---|---:|---:|---:|
| E1 | 4 | 2 | 7 |
| E2 | 6 | 5 | 3 |
| E3 | 8 | 1 | 4 |

We need to assign each employee to exactly one job and each job to exactly one employee. 🤝

The goal is to minimise total cost. 🎯

This is the Assignment Problem. 🧠

## 17.1 Example

One possible assignment:

```text
E1 -> Job B = 2
E2 -> Job C = 3
E3 -> Job A = 8
```

Total:

\[
2+3+8=13
\]

But is this optimal? 🤔

Try:

```text
E1 -> Job A = 4
E2 -> Job C = 3
E3 -> Job B = 1
```

Total:

\[
4+3+1=8
\]

This is better. 🚀

## 17.2 Mathematical Objective

Given a cost matrix:

\[
C[i][j]
\]

We want to minimise:

\[
\boxed{
\sum_{i=1}^{n}C[i][assignment(i)]
}
\]

Subject to every worker and every job being used exactly once in the square assignment formulation. 📌

---

# 18. Hungarian Algorithm — Solving the Assignment Problem 🎯

The Hungarian Algorithm solves the classical square Assignment Problem in polynomial time. 🚀

It finds a minimum-cost perfect matching in a complete bipartite graph with equal-sized sides. 🧠

## 18.1 The Basic Idea

The algorithm transforms the cost matrix while preserving the optimal assignment structure. 🔄

Its traditional presentation uses:

1. Row reduction. ➖
2. Column reduction. ➖
3. Zero-covering operations. 🔍
4. Matrix adjustment. 📊
5. Finding a complete independent-zero assignment. 🎯

## 18.2 Visual Example

Original cost matrix:

```text
       Job A  Job B  Job C

E1       4      2      7

E2       6      5      3

E3       8      1      4
```

Subtract the minimum from every row. 🧠

For E1, minimum = 2:

```text
2  0  5
```

For E2, minimum = 3:

```text
3  2  0
```

For E3, minimum = 1:

```text
7  0  3
```

Reduced matrix:

```text
       Job A  Job B  Job C

E1       2      0      5

E2       3      2      0

E3       7      0      3
```

Now the independent zeros indicate:

```text
E1 -> Job B
E2 -> Job C
E3 -> Job A
```

For this example, the assignment has total original cost:

\[
2+3+8=13
\]

But the minimum assignment found by the complete algorithm is:

```text
E1 -> Job A
E2 -> Job C
E3 -> Job B
```

Total:

\[
\boxed{8}
\]

The reduction process must continue until a complete valid assignment can be extracted. 📌

## 18.3 Complexity

A standard Hungarian Algorithm implementation has:

\[
\boxed{O(N^3)}
\]

time complexity for an \(N\times N\) cost matrix. 📊

## 18.4 Applications

- Employee-job assignment. 💼
- Machine-task allocation. ⚙️
- Delivery assignment. 🚚
- Scheduling. 📅
- Resource allocation. 📦

---

# 19. Minimum-Cost Maximum Flow — Maximum Flow with a Price Tag 💰

Ordinary maximum flow asks:

"How much flow can we send?" 🌊

Minimum-Cost Maximum Flow asks:

"How much flow can we send, and what is the minimum cost of sending that maximum flow?" 💰

Imagine transporting products through a road network. 🚚

Each road has:

- Capacity. 📦
- Transportation cost per unit. 💰

We want to send as much product as possible while paying the least total cost. 🎯

## 19.1 Edge Representation

Each edge has:

\[
(capacity,cost)
\]

Example:

```text
A --------(10, 5)--------> B
```

Meaning:

- Capacity = 10 units. 📦
- Cost = 5 per unit. 💰

## 19.2 Total Cost

If edge \((u,v)\) carries flow \(f(u,v)\) and has unit cost \(w(u,v)\), its contribution is:

\[
f(u,v)\times w(u,v)
\]

Total cost:

\[
\boxed{
Cost=
\sum_{(u,v)\in E}
f(u,v)w(u,v)
}
\]

## 19.3 Residual Reverse Edge Cost

If a forward edge has cost:

\[
w
\]

its reverse residual edge has cost:

\[
\boxed{-w}
\]

Why? 🤔

Because reversing previously assigned flow must undo its earlier cost contribution. 🧠

## 19.4 Algorithmic Approaches

Common approaches include:

- Successive Shortest Augmenting Path. 🛤️
- Bellman-Ford-based shortest paths. 📐
- Potential-based Dijkstra. ⚡
- Cost-scaling algorithms. 🚀

## 19.5 Successive Shortest Augmenting Path

The basic strategy:

1. Find a minimum-cost augmenting path. 🔍
2. Send the maximum possible flow along it. 🌊
3. Update residual capacities. 🔄
4. Repeat until no source-to-sink path remains. 🛑

The reverse edges allow the algorithm to correct previous routing decisions. 🧠

## 19.6 Potentials

When negative residual edges exist, ordinary Dijkstra cannot be used directly. ⚠️

Potentials transform edge costs into reduced costs:

\[
\boxed{
c'(u,v)=c(u,v)+p(u)-p(v)
}
\]

If the potentials are valid, reduced costs on relevant residual edges can be made non-negative, allowing Dijkstra to be used efficiently. ⚡

## 19.7 Applications

- Supply-chain optimisation. 📦
- Transportation planning. 🚚
- Scheduling. 📅
- Resource allocation. ⚙️
- Communication networks. 🌐

---

# 20. Min-Cost Flow vs Maximum Flow vs Assignment 🤔

These problems are related but not identical. 🧠

| Problem | Main Objective |
|---|---|
| Maximum Flow | Maximise total flow. 🌊 |
| Minimum Cut | Find minimum capacity separating source and sink. ✂️ |
| Minimum-Cost Flow | Minimise cost for a required flow or maximise flow with minimum cost. 💰 |
| Maximum Matching | Maximise the number of matched pairs. 🤝 |
| Minimum-Cost Matching | Find a matching of required size with minimum cost. 💸 |
| Assignment Problem | Assign each worker to exactly one job at minimum total cost. 🎯 |

Understanding the objective is essential before choosing an algorithm. 📌

---

# 21. Circulation with Demands — Networks with Multiple Requirements 🔄

Ordinary maximum flow has one source and one sink. 🌊

But real systems may have several supply and demand locations. 🏙️

For example:

- Factory A supplies 20 units. 🏭
- Factory B supplies 15 units. 🏭
- Warehouse C needs 10 units. 📦
- Warehouse D needs 25 units. 📦

This type of problem can be represented using flow circulation with vertex demands or balances. 🧠

## 21.1 Flow Balance

For each vertex, define a required balance.

One common convention is:

\[
b(v)=
\text{required net inflow}
\]

Then:

\[
\boxed{
\sum_u f(u,v)-\sum_w f(v,w)=b(v)
}
\]

Under this convention:

- Positive \(b(v)\) means net inflow is required. 📥
- Negative \(b(v)\) means net outflow is required. 📤
- Zero means flow conservation. ⚖️

Different textbooks use different sign conventions, so always state yours explicitly. 📌

## 21.2 Feasibility

A circulation is feasible if:

- Every edge respects capacity. 📦
- Every vertex satisfies its balance. ⚖️

## 21.3 Super Source and Super Sink

A common reduction introduces:

- Super Source. 🔵
- Super Sink. 🔴

Additional edges encode supply and demand requirements. 🔗

Then a maximum-flow algorithm checks whether all required demand can be satisfied. 🎯

## 21.4 Applications

- Transportation networks. 🚚
- Manufacturing systems. 🏭
- Supply-chain planning. 📦
- Resource distribution. ⚙️

---

# 22. Flow Networks with Lower Bounds 📏

Sometimes an edge must carry at least a minimum amount of flow. ⚠️

Example:

A production pipeline must transport at least 5 units and at most 20 units. 🏭

Therefore:

\[
\boxed{
l(u,v)\le f(u,v)\le c(u,v)
}
\]

Where:

- \(l(u,v)\) is lower bound. 📌
- \(c(u,v)\) is upper capacity. 📦

## 22.1 Why Is This Different?

Ordinary maximum flow allows:

\[
0\le f(u,v)\le c(u,v)
\]

But lower-bound networks require some flow even before optimisation begins. 🧠

## 22.2 Transformation Idea

Start by assigning each edge its lower-bound flow. 📦

Then calculate the remaining capacity:

\[
\boxed{c'(u,v)=c(u,v)-l(u,v)}
\]

The initial lower-bound assignments create vertex imbalances. ⚖️

Introduce a super source and super sink to satisfy those imbalances through a feasibility flow problem. 🔄

## 22.3 Important Detail

Lower-bound circulation is a feasibility problem first. 📌

If the transformed network cannot satisfy all required balances, no feasible original circulation exists. 🚫

---

# 23. Vertex Connectivity and Edge Connectivity 🔗

Network reliability is not just about how much data can travel. 🌐

We also want to understand how easily a network can become disconnected. 🧠

## 23.1 Edge Connectivity

Edge connectivity is the minimum number of edges whose removal disconnects a connected graph, under the standard connected-graph definition. ✂️

A network with high edge connectivity can tolerate more individual edge failures. 🛡️

## 23.2 Vertex Connectivity

Vertex connectivity is the minimum number of vertices whose removal disconnects a connected graph, with standard conventions for small or complete graphs. 📍

It measures how many intermediate nodes must fail to disconnect the network. 🚧

## 23.3 Connection to Cuts

Cuts identify bottlenecks in network structure. ✂️

Maximum-flow/minimum-cut theory provides a way to connect flow values with cut capacities. 🌊

For undirected graphs, edge connectivity can be computed through suitable minimum-cut algorithms. 🧠

---

# 24. Strongly Connected Components and Network Structure 🌐

A directed graph is strongly connected if every vertex can reach every other vertex. 🔄

A Strongly Connected Component (SCC) is a maximal set of vertices with this property. 🧠

## 24.1 Example

```text
A ------> B
^         |
|         v
C <------ D

E ------> F
```

The first group may form a strongly connected component if every vertex in it can reach every other vertex. 🔄

SCC algorithms include:

- Kosaraju's Algorithm. 🌳
- Tarjan's Algorithm. 🔍

These were introduced in the advanced graph algorithms curriculum and are revisited here because they help analyse network structure before optimisation. 📌

## 24.2 Condensation Graph

Compress each SCC into one vertex. 📦

The resulting condensation graph is a Directed Acyclic Graph (DAG). 🌳

This helps simplify dependency and network analysis. ⚡

---

# 25. Network Flow and Matching Connections 🔗

One of the most useful ideas in advanced graph theory is that several apparently different problems can be converted into flow problems. 🧠

## 25.1 Bipartite Matching as Maximum Flow

Consider:

- Source S. 🔵
- Left-side vertices U. 🎓
- Right-side vertices V. 💻
- Sink T. 🔴

Construct edges:

```text
          SOURCE
             |
             v
        LEFT GROUP
             |
             v
       RIGHT GROUP
             |
             v
            SINK
```

Assign capacities:

- Source to each left vertex: 1. 📦
- Each allowed left-to-right edge: 1. 🔗
- Each right vertex to sink: 1. 📦

A maximum flow corresponds to a maximum bipartite matching. 🎯

## 25.2 Why?

Each left vertex can receive at most one unit of flow. 📌

Each right vertex can send at most one unit to the sink. 📌

Therefore, each vertex participates in at most one selected assignment. 🤝

Every unit of flow passing through a left-to-right edge represents one matched pair. 🎯

## 25.3 Important Result

\[
\boxed{
\text{Maximum Bipartite Matching}
=
\text{Maximum Flow in the Constructed Network}
}
\]

This connection is extremely important in algorithm design. 🚀

---

# 26. Graph Optimisation in Real Engineering 🌍

## 26.1 Internet and Communication Networks 🌐

Network flow can model:

- Data throughput. 📡
- Communication capacity. 📦
- Bottleneck identification. 🚧
- Traffic distribution. 🔄

## 26.2 Transportation 🚚

Applications include:

- Road capacity analysis. 🛣️
- Cargo distribution. 📦
- Delivery assignment. 📍
- Railway scheduling. 🚆

## 26.3 Operating Systems and Resource Allocation 💻

Matching and flow models can help with:

- Task assignment. ⚙️
- Machine scheduling. 🖥️
- Resource allocation. 📦
- Dependency planning. 🔗

Actual production schedulers often require additional constraints and specialised optimisation models, so not every scheduling problem is a plain matching problem. 📌

## 26.4 Cloud Computing ☁️

Possible applications include:

- Assigning workloads to machines. 🖥️
- Distributing network traffic. 🌐
- Capacity planning. 📊
- Resource allocation. ⚙️

## 26.5 Logistics and Supply Chains 📦

Flow algorithms can model:

- Warehouses. 🏭
- Delivery routes. 🚚
- Product distribution. 📦
- Transportation cost. 💰

---

# 27. Algorithm Complexity Reference 📊

| Algorithm | Time Complexity | Main Use |
|---|---:|---|
| Ford-Fulkerson with DFS | O(EF) for integer capacities under unit-progress assumptions | Maximum Flow |
| Edmonds-Karp | O(VE²) | Maximum Flow |
| Dinic | O(V²E) general directed-graph bound | Maximum Flow |
| Kuhn's Algorithm | O(VE) | Bipartite Matching |
| Hopcroft-Karp | O(E√V) | Bipartite Matching |
| Hungarian Algorithm | O(N³) | Square Assignment Problem |
| Successive Shortest Augmenting Path | Depends on shortest-path method, capacities and flow amount | Min-Cost Flow |
| SCC via Kosaraju | O(V+E) | Directed Network Structure |
| SCC via Tarjan | O(V+E) | Directed Network Structure |

Here:

- \(V\) is the number of vertices. 🔢
- \(E\) is the number of edges. 🔗
- \(F\) is the maximum flow value for the stated Ford-Fulkerson bound. 🌊
- \(N\) is the assignment matrix dimension. 📐

Complexities assume the standard graph representations and algorithm variants described in each chapter. 📌

---

# 28. AKTU Examination Preparation 🎓

Important theoretical questions:

1. Define a Flow Network. 🌊
2. Explain Source and Sink. 🔵
3. Explain Capacity Constraints. 📦
4. Explain Flow Conservation. ⚖️
5. Define Residual Graph. 🔄
6. Explain Augmenting Paths. 🛤️
7. Explain Ford-Fulkerson Algorithm. 🌊
8. Explain Edmonds-Karp Algorithm. 🚀
9. Explain Dinic's Algorithm. ⚡
10. State Max-Flow Min-Cut Theorem. 📐
11. Define Minimum Cut. ✂️
12. Define Bipartite Graph. 🤝
13. Explain Maximum Bipartite Matching. 🎯
14. Explain Kuhn's Algorithm. 🌳
15. Explain Hopcroft-Karp Algorithm. ⚡
16. State Hall's Marriage Theorem. 💍
17. Explain the Assignment Problem. 💼
18. Explain Hungarian Algorithm. 🎯
19. Explain Minimum-Cost Maximum Flow. 💰
20. Explain Circulation with Demands. 🔄

## Important Numerical Questions

- Calculate flow through a small network. 🌊
- Find residual capacities. 📦
- Identify an augmenting path. 🛤️
- Calculate bottleneck capacity. 📏
- Find maximum flow. 🎯
- Determine a minimum cut. ✂️
- Find maximum bipartite matching. 🤝
- Solve a small assignment problem. 💰
- Calculate total assignment cost. 📊

---

# 29. GATE Preparation 🧠

Focus on mathematical understanding and correctness. 📐

Important topics:

- Directed and weighted graphs. 🌐
- Flow conservation. ⚖️
- Residual networks. 🔄
- Augmenting paths. 🛤️
- Maximum Flow. 🌊
- Minimum Cut. ✂️
- Max-Flow Min-Cut Theorem. 📚
- Bipartite Matching. 🤝
- Hall's Marriage Theorem. 💍
- Assignment Problems. 🎯
- Algorithm complexity. 📊

### Thinking Questions

**Q1.** Can an edge carry more flow than its capacity? 🤔

**Answer:** No, because every edge must satisfy the capacity constraint. 📌

**Q2.** Why are reverse residual edges necessary? 🤔

**Answer:** They allow previously assigned flow to be reduced or rerouted. 🔄

**Q3.** Does a maximal matching always have maximum size? 🤔

**Answer:** No, a maximal matching cannot be extended directly, but another rearrangement may produce a larger matching. 🧠

**Q4.** What is the purpose of a minimum cut? 🤔

**Answer:** It identifies a minimum-capacity separation between the source and sink. ✂️

**Q5.** What does Hopcroft-Karp optimise? 🤔

**Answer:** It efficiently finds maximum matchings in bipartite graphs. ⚡

---

# 30. Competitive Programming and Interview Preparation 🏆

Important problem-solving patterns:

| Pattern | Application |
|---|---|
| BFS | Shortest augmenting paths |
| DFS | Ford-Fulkerson and Kuhn's matching |
| Residual Graph | Flow adjustment |
| Binary Search | Parametric capacity and feasibility problems |
| Greedy | Some matching and scheduling variants |
| Priority Queue | Shortest-path-based min-cost flow |
| Dynamic Programming | Related assignment and optimisation formulations |
| DSU | Connectivity and component processing |

## Professional Problem-Solving Workflow

```text
          Understand the Problem
                   |
                   v
          Identify Graph Structure
                   |
                   v
          Identify Constraints
                   |
                   v
          Determine Objective
                   |
                   v
          Select Flow / Matching
                   |
                   v
           Prove Correctness
                   |
                   v
           Implement in C++20
                   |
                   v
           Test Edge Cases
                   |
                   v
           Analyse Complexity
```

---

# 31. Coding Problem Bank 💻

Suggested practice distribution:

| Category | Suggested Problems |
|---|---:|
| Flow Fundamentals | 10 |
| Residual Graphs | 10 |
| Ford-Fulkerson | 10 |
| Edmonds-Karp | 10 |
| Dinic's Algorithm | 10 |
| Minimum Cut | 10 |
| Bipartite Matching | 15 |
| Hopcroft-Karp | 10 |
| Assignment Problems | 10 |
| Hungarian Algorithm | 10 |
| Min-Cost Flow | 10 |
| Circulation and Lower Bounds | 10 |
| **Total** | **125** |

For every significant problem:

1. Understand the network. 🌐
2. Identify source and sink. 🔵
3. Identify capacities and costs. 📦
4. Draw a small example. ✏️
5. Develop a simple approach. 🐢
6. Select the appropriate optimisation algorithm. ⚡
7. Prove correctness. 📚
8. Implement in C++20. 💻
9. Test edge cases. 🧪
10. Analyse complexity. 📊

---

# 32. Engineering Project — FlowCore 🌊

## Project Name

**FlowCore — Advanced Network Flow and Graph Optimisation Toolkit**

## Objective

Develop a reusable C++20 library for solving network flow, matching and assignment problems. 🚀

## Component 1 — Flow Network Engine

Implement:

- Directed capacity graph. 🌐
- Residual graph. 🔄
- Forward and reverse edges. 🔗
- Capacity validation. 📦
- Flow tracking. 🌊

## Component 2 — Maximum Flow Engine

Implement:

- Ford-Fulkerson. 🌊
- Edmonds-Karp. 🚀
- Dinic's Algorithm. ⚡

## Component 3 — Minimum Cut Engine

Implement:

- Residual reachability. 🔍
- Cut partition. ✂️
- Cut edge extraction. 📦
- Flow-cut verification. 🎯

## Component 4 — Matching Engine

Implement:

- Bipartite graph representation. 🤝
- Kuhn's Algorithm. 🌳
- Hopcroft-Karp. ⚡
- Matching extraction. 📋

## Component 5 — Assignment Engine

Implement:

- Cost matrix. 💰
- Hungarian Algorithm. 🎯
- Assignment extraction. 📦
- Total cost calculation. 🧮

## Component 6 — Minimum-Cost Flow Engine

Implement:

- Capacity-cost edges. 💰
- Residual reverse costs. 🔄
- Shortest augmenting paths. 🛤️
- Potential-based optimisation. ⚡

## Component 7 — Network Visualiser

Visualise:

- Flow through edges. 🌊
- Remaining capacities. 📦
- Residual reverse edges. 🔄
- Augmenting paths. 🛤️
- Minimum cuts. ✂️
- Matching assignments. 🤝

## Evaluation

| Component | Weight |
|---|---:|
| Mathematical Correctness | 25% |
| Algorithm Implementation | 20% |
| Testing | 15% |
| Performance | 15% |
| Architecture | 15% |
| Documentation | 10% |

---

# 33. Testing and Debugging Laboratory 🧪

Network algorithms are sensitive to incorrect edge updates. ⚠️

A single reverse-edge indexing mistake can produce completely incorrect results. 😭

## 33.1 Maximum Flow Tests

Test:

- No source-to-sink path. 🚫
- One direct edge. ➡️
- Multiple parallel paths. 🔀
- Bottleneck edges. 🚧
- Zero-capacity edges. 0️⃣
- Multiple augmenting paths. 🛤️
- Reverse-edge rerouting. 🔄
- Large capacities. 📦

## 33.2 Matching Tests

Test:

- Empty graph. 🕳️
- One possible match. 🤝
- No possible match. 🚫
- Perfect matching. 🎯
- Unequal partition sizes. ⚖️
- Multiple valid matchings. 🔄
- Reassignment through augmenting paths. 🌳

## 33.3 Assignment Tests

Test:

- Square cost matrix. 📊
- Multiple equal costs. ⚖️
- Negative costs, if supported by the implementation. ➖
- Large costs. 💰
- Rectangular matrix after defining the required assignment semantics. 📐
- Infeasible assignments in restricted compatibility variants. 🚧

## 33.4 Flow Conservation Verification

For every intermediate vertex:

\[
\boxed{
\text{Incoming Flow}=\text{Outgoing Flow}
}
\]

Also verify:

\[
\boxed{
0\le f(u,v)\le c(u,v)
}
\]

These checks are extremely useful when debugging. 🛡️

## 33.5 Differential Testing

Compare two implementations on small random networks. 🧪

For example:

```text
Random Network
      |
      +----------+
      |          |
      v          v
Edmonds-Karp   Dinic
      |          |
      +-----+----+
            |
            v
       Compare Results
            |
       +----+----+
       |         |
       v         v
      Pass    Investigate
```

Both algorithms must return the same maximum flow for the same valid network. 🎯

---

# 34. Thinking Skills Laboratory 🧠

## Challenge 1 — Capacity

An edge has capacity 15 and currently carries 9 units. 📦

How much residual forward capacity remains? 🤔

**Solution:**

\[
15-9=6
\]

Answer:

\[
\boxed{6}
\]

## Challenge 2 — Bottleneck

A path contains edges with capacities:

```text
10, 6, 8, 4
```

What is the maximum flow that can be pushed along this path? 🤔

**Solution:**

\[
\min(10,6,8,4)
\]

\[
\boxed{4}
\]

## Challenge 3 — Flow Conservation

A vertex receives:

```text
5 + 7 = 12 units
```

It sends:

```text
8 + 4 = 12 units
```

Is flow conservation satisfied? 🤔

**Answer:** Yes, because incoming and outgoing flow are equal. ⚖️

## Challenge 4 — Matching

There are four students and three projects. 🎓

Can all four students receive distinct projects? 🤔

**Answer:** No, because there are only three projects and every project can be assigned at most once. ❌

## Challenge 5 — Matching Definition

Is every maximum matching maximal? 🤔

**Answer:** Yes, because a maximum matching cannot be extended by adding another edge. 🎯

## Challenge 6 — Reverse Edge

Why does a residual reverse edge have capacity equal to the currently assigned flow? 🤔

**Answer:** It represents how much previously assigned flow can be cancelled. 🔄

## Challenge 7 — Minimum Cut

If a cut has outgoing capacities:

```text
4 + 6 + 3
```

What is its capacity? 🤔

**Solution:**

\[
4+6+3=13
\]

Answer:

\[
\boxed{13}
\]

## Challenge 8 — Algorithm Selection

You have a large bipartite graph and need maximum matching. 🤝

Which algorithm is generally more suitable than the basic Kuhn approach for large instances? 🤔

**Answer:** Hopcroft-Karp. ⚡

## Challenge 9 — Assignment

Three workers must each receive a different job, and total assignment cost must be minimised. 💼

Which algorithm is suitable for the classical square assignment problem? 🤔

**Answer:** Hungarian Algorithm. 🎯

## Challenge 10 — Network Optimisation

You need to maximise transported units while minimising their total transportation cost. 🚚

Which algorithmic problem does this represent? 🤔

**Answer:** Minimum-Cost Maximum Flow. 💰

---

# 35. Mini Assessment 📝

### Q1

What does a capacity represent in a flow network? 📦

A. Minimum distance  
B. Maximum permitted flow  
C. Number of vertices  
D. Number of paths  

### Q2

What is an augmenting path? 🛤️

A. A path in the original graph only  
B. A source-to-sink path with positive residual capacity on every edge  
C. A path containing no vertices  
D. A minimum spanning tree  

### Q3

What does the residual graph represent? 🔄

A. Only original edges  
B. Remaining possibilities for increasing or reversing flow  
C. Only shortest paths  
D. A sorted graph  

### Q4

Which algorithm uses BFS to select shortest augmenting paths? 🔍

A. Edmonds-Karp  
B. Quick Sort  
C. Dijkstra only  
D. Kruskal  

### Q5

What is the general time complexity of Edmonds-Karp? 📊

A. O(VE²)  
B. O(V²)  
C. O(log V)  
D. O(E)  

### Q6

What does a matching ensure? 🤝

A. Every vertex must have degree two  
B. No two selected edges share a vertex  
C. Every vertex is connected to every other vertex  
D. All edges have equal weights  

### Q7

Which algorithm is designed for faster maximum bipartite matching? ⚡

A. Hopcroft-Karp  
B. Bubble Sort  
C. Floyd-Warshall  
D. Binary Search  

### Q8

What does Hall's Marriage Theorem characterise? 💍

A. A matching covering every vertex on one side  
B. A minimum spanning tree  
C. A shortest path  
D. A network cycle  

### Q9

Which algorithm solves the classical square minimum-cost assignment problem? 🎯

A. Hungarian Algorithm  
B. DFS alone  
C. Prim  
D. Sieve  

### Q10

What is the main objective of Minimum-Cost Maximum Flow? 💰

A. Maximise vertices  
B. Maximise flow and minimise the cost of that flow  
C. Minimise graph size  
D. Maximise edge count  

## Answer Key

| Question | Correct Answer |
|---|---|
| Q1 | B |
| Q2 | B |
| Q3 | B |
| Q4 | A |
| Q5 | A |
| Q6 | B |
| Q7 | A |
| Q8 | A |
| Q9 | A |
| Q10 | B |

---

# 36. Module 39 Completion Checklist ✅

## Network Flow Foundations

- [ ] Understand flow networks. 🌊
- [ ] Understand source and sink. 🔵
- [ ] Understand capacities. 📦
- [ ] Understand flow conservation. ⚖️
- [ ] Understand residual graphs. 🔄
- [ ] Understand reverse residual edges. ↩️
- [ ] Understand augmenting paths. 🛤️
- [ ] Calculate bottleneck capacities. 📏

## Maximum Flow

- [ ] Understand Ford-Fulkerson. 🌊
- [ ] Implement DFS-based Ford-Fulkerson. 💻
- [ ] Understand Edmonds-Karp. 🚀
- [ ] Implement Edmonds-Karp. 💻
- [ ] Understand Dinic's Algorithm. ⚡
- [ ] Implement Dinic's Algorithm. 💻
- [ ] Understand Max-Flow Min-Cut Theorem. 📚
- [ ] Extract a minimum cut. ✂️

## Matching

- [ ] Understand bipartite graphs. 🤝
- [ ] Understand maximum matching. 🎯
- [ ] Distinguish maximum and maximal matching. 📌
- [ ] Understand augmenting paths. 🔄
- [ ] Implement Kuhn's Algorithm. 🌳
- [ ] Understand Hopcroft-Karp. ⚡
- [ ] Understand Hall's Marriage Theorem. 💍
- [ ] Convert matching into maximum flow. 🌊

## Advanced Optimisation

- [ ] Understand the Assignment Problem. 💼
- [ ] Understand Hungarian Algorithm. 🎯
- [ ] Understand Minimum-Cost Flow. 💰
- [ ] Understand reduced costs and potentials. ⚡
- [ ] Understand circulation with demands. 🔄
- [ ] Understand lower-bound flows. 📦
- [ ] Understand network cuts and connectivity. ✂️

## Engineering

- [ ] Implement FlowCore. 💻
- [ ] Validate flow conservation. ⚖️
- [ ] Test residual updates. 🧪
- [ ] Perform differential testing. 🔍
- [ ] Benchmark graph algorithms. 📊
- [ ] Document assumptions and complexity. 📚

---

# 37. Final Mental Model — The Network Optimisation Universe 🌌

```text
                  GRAPH OPTIMISATION
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
         NETWORK FLOW    MATCHING     ASSIGNMENT
             |             |             |
             v             v             v
         CAPACITIES     AUGMENTING     COST MATRIX
             |            PATHS           |
             v             |              v
        RESIDUAL GRAPH     v          HUNGARIAN
             |          KUHN             |
             v          HOPCROFT         |
        FORD-FULKERSON    KARP            |
        EDMONDS-KARP       |              |
        DINIC              |              |
             |             |              |
             +-------------+--------------+
                           |
                           v
                  ADVANCED OPTIMISATION
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
         MINIMUM CUT    MIN-COST FLOW  CIRCULATION
             |             |             |
             +-------------+-------------+
                           |
                           v
                    REAL ENGINEERING
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
          NETWORKS      LOGISTICS      SCHEDULING
```

## The Most Important Mental Models ❤️

| Concept | Remember It As |
|---|---|
| Flow Network | A system that transports resources through connections. 🌊 |
| Capacity | Maximum permitted flow through an edge. 📦 |
| Source | Where flow starts. 🔵 |
| Sink | Where flow ends. 🔴 |
| Flow Conservation | Intermediate vertices cannot create or destroy flow. ⚖️ |
| Residual Graph | Remaining possibilities for changing the flow. 🔄 |
| Augmenting Path | A route through which more flow can be sent. 🛤️ |
| Bottleneck | The smallest remaining capacity along a path. 🚧 |
| Ford-Fulkerson | Repeatedly increase flow using augmenting paths. 🌊 |
| Edmonds-Karp | Ford-Fulkerson using BFS. 🔍 |
| Dinic | Repeated level graphs and blocking flows. ⚡ |
| Minimum Cut | A minimum-capacity separation between source and sink. ✂️ |
| Bipartite Graph | A graph with two separate vertex groups. 🤝 |
| Matching | Assigning pairs without reusing vertices. 🎯 |
| Augmenting Matching Path | A path that increases matching size after reassignment. 🔄 |
| Hall's Theorem | A condition for matching every vertex on one side. 💍 |
| Hungarian Algorithm | Minimum-cost assignment. 💰 |
| Minimum-Cost Flow | Send flow while optimising total cost. 💸 |
| Circulation | Flow satisfying balances across a network. 🔄 |

---

# Module 39 — Advanced Graph Optimisation, Network Flow & Matching 🌐

**Stage:** VII — Advanced Concepts  
**Previous Module:** Module 38 — Advanced Computational Geometry & Spatial Algorithms 📐  
**Next Module:** Module 40 — Advanced Data Structures, Persistent Structures & Computational Optimisation 🧠

> **Final Engineering Challenge:** Build FlowCore, a reusable graph optimisation library capable of solving maximum-flow, minimum-cut, bipartite-matching, assignment and minimum-cost-flow problems. 🚀

Remember this mental model:

A normal graph tells us how things are connected. 🔗

A flow network tells us how much can move through those connections. 🌊

A matching tells us how to pair objects without conflicts. 🤝

An optimisation algorithm tells us how to find the best possible arrangement. 🎯

And an engineer combines all four to solve real-world problems. 💻❤️
