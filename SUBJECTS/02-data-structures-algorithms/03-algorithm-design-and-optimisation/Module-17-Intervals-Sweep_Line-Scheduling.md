# 📘 Module 17 — Intervals, Sweep Line & Scheduling

> **Stage III — Algorithm Design & Optimisation** ⚙️  
> **Module Number:** 17  
> **Primary Language:** C++20  
> **Secondary Language:** Python  
> **Difficulty:** Beginner → Intermediate → Advanced  
> **Learning Objective:** Understand intervals, interval relationships, sorting-based interval algorithms, sweep-line techniques, event processing, scheduling and resource optimisation.

---

# 🧠 1. Welcome to the World of Intervals and Scheduling

Imagine you have three meetings scheduled during the day. 📅

```text
Meeting A:  09:00 ───── 11:00

Meeting B:        10:00 ───── 12:00

Meeting C:                     12:00 ───── 14:00
```

Look carefully. 👀

- Meeting A overlaps with Meeting B.
- Meeting B starts before Meeting A finishes.
- Meeting C starts exactly when Meeting B finishes.

Now imagine managing 10,000 meetings.

You need to answer questions such as:

- Which meetings overlap?
- What is the maximum number of simultaneous meetings?
- How many conference rooms are required?
- What is the maximum number of meetings one person can attend?
- Which jobs should be scheduled first?
- How can we minimise resource usage?

Checking every possible pair manually would be inefficient. 😭

We need algorithms that understand and process intervals intelligently.

That's where this module begins. 🚀

## 1.1 What Is an Interval?

An interval represents a continuous range between two boundaries.

For example:

\[
[3,8]
\]

This interval contains:

\[
3,4,5,6,7,8
\]

In a scheduling problem, an interval might represent:

```text
Start Time = 09:00

End Time = 11:00
```

In programming, an interval might represent:

```text
Array indices from 3 to 8.
```

In real-world systems, intervals can represent:

- Meeting durations.
- Train arrival and departure periods.
- Employee working hours.
- Memory-address ranges.
- Network activity periods.
- Database reservation periods.
- CPU execution windows.

## 1.2 What Is Scheduling?

Scheduling means deciding when activities, tasks or jobs should execute.

Examples:

| Situation | Scheduling Objective |
|---|---|
| College timetable 🎓 | Avoid classroom conflicts |
| CPU scheduling ⚙️ | Allocate processor time |
| Railway operations 🚆 | Coordinate train movements |
| Cloud computing ☁️ | Allocate computing resources |
| Manufacturing 🏭 | Organise production tasks |
| Project management 📋 | Arrange tasks and deadlines |

Scheduling problems often involve intervals because activities occupy specific periods.

## 1.3 What Is a Sweep Line?

Imagine a vertical line moving from left to right across a timeline.

As the line moves, it encounters important events such as:

- An interval starting.
- An interval ending.
- Two intervals becoming active simultaneously.
- A resource becoming available.

Instead of comparing every interval against every other interval, we process events in chronological order.

This technique is called the **Sweep Line Algorithm**.

Think of it as scanning a timeline with a smart detector. 🔍

---

# 🎯 2. Complete Chapter Roadmap

This module contains 18 chapters.

## 📖 Chapter 01 — Introduction to Intervals and Scheduling

**Objective:** Understand interval-based problems and scheduling fundamentals.

Topics:

1. Introduction to intervals.
2. Interval representation.
3. Start and end boundaries.
4. Continuous ranges.
5. Closed intervals.
6. Open intervals.
7. Half-open intervals.
8. Integer intervals.
9. Time intervals.
10. Interval overlap.
11. Interval containment.
12. Disjoint intervals.
13. Scheduling fundamentals.
14. Real-world applications.
15. Interval problem identification.

**Conceptual milestone:** Recognise interval-based problems and correctly interpret their boundaries.

## 📖 Chapter 02 — Mathematical Foundations of Intervals

**Objective:** Develop the mathematical understanding needed to compare intervals.

Topics:

1. Interval notation.
2. Closed intervals.
3. Open intervals.
4. Half-open intervals.
5. Boundary equality.
6. Intersection of intervals.
7. Union of intervals.
8. Disjoint intervals.
9. Interval containment.
10. Overlap conditions.
11. Continuous versus discrete intervals.
12. Mathematical inequalities.
13. Endpoint comparisons.
14. Correctness reasoning.
15. Boundary-case analysis.

Important overlap condition for two closed intervals:

For:

\[
A=[a_1,a_2]
\]

\[
B=[b_1,b_2]
\]

They overlap if:

\[
\boxed{\max(a_1,b_1)\leq\min(a_2,b_2)}
\]

For non-empty half-open intervals, such as \([a_1,a_2)\) and \([b_1,b_2)\), overlap requires:

\[
\boxed{\max(a_1,b_1)<\min(a_2,b_2)}
\]

**Conceptual milestone:** Determine whether any two intervals overlap without relying on visual guessing.

## 📖 Chapter 03 — Interval Representation and Comparison

**Objective:** Learn how intervals are represented and compared in programs.

Topics:

1. Interval as a mathematical object.
2. Start-end representation.
3. Pair-based representation.
4. Structure-based representation.
5. Vector of intervals.
6. Sorting by start.
7. Sorting by end.
8. Sorting by multiple keys.
9. Custom comparators.
10. Lexicographical ordering.
11. Stable sorting considerations.
12. Equal endpoints.
13. Duplicate intervals.
14. C++20 implementation.
15. Python reference.

**Conceptual milestone:** Represent and sort intervals correctly using C++20.

## 📖 Chapter 04 — Interval Overlap and Intersection Problems

**Objective:** Understand interval relationships and overlap detection.

Topics:

1. Detecting interval overlap.
2. Pairwise comparison.
3. Interval intersection.
4. Interval containment.
5. Identical intervals.
6. Nested intervals.
7. Adjacent intervals.
8. Disjoint intervals.
9. Multiple overlapping intervals.
10. Counting overlapping pairs.
11. Maximum overlap.
12. Boundary handling.
13. Brute-force solutions.
14. Optimised solutions.
15. Complexity analysis.

**Conceptual milestone:** Solve interval-overlap problems using mathematical conditions and efficient algorithms.

## 📖 Chapter 05 — Interval Merging Algorithms

**Objective:** Combine overlapping intervals into a compact representation.

Example:

```text
Input:

[1, 3]
[2, 6]
[8, 10]
[9, 12]
```

The first two intervals overlap.

The last two intervals overlap.

Output:

```text
[1, 6]
[8, 12]
```

Topics:

1. What is interval merging?
2. Why sorting is required.
3. Sorting by start boundary.
4. Merging overlapping intervals.
5. Updating the current endpoint.
6. Handling nested intervals.
7. Handling duplicate intervals.
8. Handling adjacent intervals.
9. Closed versus half-open merging.
10. Brute-force approach.
11. Optimised approach.
12. C++20 implementation.
13. Complexity analysis.
14. Common mistakes.

**Conceptual milestone:** Merge a collection of intervals into a minimal sorted collection of non-overlapping intervals under a clearly defined adjacency policy.

## 📖 Chapter 06 — Interval Insertion and Removal

**Objective:** Understand how to modify interval collections.

Topics:

1. Inserting an interval.
2. Insertion into sorted intervals.
3. Overlap detection during insertion.
4. Merging after insertion.
5. Removing intervals.
6. Interval subtraction.
7. Splitting intervals.
8. Maintaining sorted order.
9. Handling empty intervals.
10. Boundary conditions.
11. Efficient insertion.
12. C++20 implementation.
13. Complexity analysis.

**Conceptual milestone:** Insert or remove intervals while maintaining a valid interval representation.

## 📖 Chapter 07 — Interval Scheduling and Activity Selection

**Objective:** Select the maximum number of compatible activities.

Imagine:

```text
Activity A:  1 ───── 4

Activity B:        3 ───── 5

Activity C:              5 ───── 7

Activity D:  6 ──────────── 10
```

You want to attend as many activities as possible without overlapping them.

A useful greedy strategy is to sort activities by finishing time.

Topics:

1. Activity-selection problem.
2. Compatible activities.
3. Conflicting activities.
4. Sorting by finishing time.
5. Earliest-finish-time strategy.
6. Greedy selection.
7. Correctness intuition.
8. Exchange argument.
9. Brute-force solution.
10. Greedy implementation.
11. Complexity analysis.
12. Variations of activity selection.

**Conceptual milestone:** Understand why selecting the activity that finishes earliest leads to an optimal solution for the standard unweighted activity-selection problem.

## 📖 Chapter 08 — Minimum Meeting Rooms and Resource Allocation

**Objective:** Calculate the minimum number of resources required for overlapping intervals.

Imagine a college has meetings:

```text
Meeting A:  09:00 ───── 11:00

Meeting B:  10:00 ───── 12:00

Meeting C:  10:30 ───── 11:30

Meeting D:  12:00 ───── 13:00
```

How many rooms are required?

At one point, three meetings are active simultaneously.

Therefore, three rooms are needed.

Topics:

1. Resource allocation.
2. Meeting-room problem.
3. Maximum simultaneous intervals.
4. Sorting start times.
5. Sorting end times.
6. Two-pointer technique.
7. Min Heap approach.
8. Room reuse.
9. Resource assignment.
10. Closed versus half-open scheduling.
11. Complexity analysis.
12. C++20 implementation.

**Conceptual milestone:** Determine the minimum number of resources required for interval-based activities.

## 📖 Chapter 09 — Sweep Line Algorithm Fundamentals

**Objective:** Understand event-based processing over a sorted coordinate or timeline.

Topics:

1. Introduction to Sweep Line.
2. Timeline representation.
3. Event generation.
4. Start events.
5. End events.
6. Event sorting.
7. Event processing.
8. Active intervals.
9. Active sets.
10. Event ordering.
11. Coordinate compression introduction.
12. Sweep-line invariants.
13. Complexity analysis.
14. C++20 implementation.

**Conceptual milestone:** Convert interval problems into sorted event-processing problems.

## 📖 Chapter 10 — Maximum Overlap and Event Counting

**Objective:** Find the maximum number of simultaneously active intervals.

Topics:

1. Maximum overlap.
2. Start-end events.
3. Event sorting.
4. Active interval counting.
5. Event ordering.
6. Difference-array interpretation.
7. Timeline scanning.
8. Maximum concurrent activities.
9. Peak resource demand.
10. Brute-force versus event-based approaches.
11. Complexity analysis.
12. Applications.

**Conceptual milestone:** Calculate maximum simultaneous activity using event processing.

## 📖 Chapter 11 — Advanced Sweep Line Applications

**Objective:** Apply sweep-line techniques to more complex problems.

Topics:

1. Geometric sweep lines.
2. Horizontal and vertical coordinates.
3. Line-segment intersections.
4. Rectangle intersection.
5. Rectangle union concepts.
6. Active interval structures.
7. Ordered sets.
8. Event processing.
9. Coordinate compression.
10. Range-query integration.
11. Complexity analysis.
12. Practical limitations.

**Conceptual milestone:** Recognise how sweep-line processing extends beyond scheduling into computational geometry.

## 📖 Chapter 12 — Job Scheduling and Deadline-Based Problems

**Objective:** Understand scheduling problems involving jobs, deadlines and rewards.

Topics:

1. Job scheduling.
2. Job duration.
3. Deadlines.
4. Rewards and profits.
5. Feasibility.
6. Job sequencing with deadlines.
7. Greedy scheduling.
8. Sorting by profit.
9. Sorting by deadlines.
10. Brute-force approaches.
11. Optimisation.
12. Priority queues.
13. Disjoint Set Union applications.
14. Complexity analysis.

**Conceptual milestone:** Design scheduling strategies based on job deadlines and objective functions.

## 📖 Chapter 13 — Weighted Interval Scheduling

**Objective:** Solve scheduling problems where activities have different values.

Consider:

```text
Job A: [1, 3]  Profit = 20

Job B: [2, 5]  Profit = 50

Job C: [4, 6]  Profit = 30
```

You want to maximise total profit without selecting overlapping activities.

Selecting the earliest-finishing activity is not always optimal when activities have different profits.

Dynamic Programming becomes useful.

Topics:

1. Weighted interval scheduling.
2. Profit-based scheduling.
3. Compatible intervals.
4. Sorting by finishing time.
5. Previous compatible interval.
6. Binary search for compatibility.
7. Dynamic programming state.
8. DP recurrence.
9. Reconstruction of selected jobs.
10. Complexity analysis.
11. C++20 implementation.
12. Greedy versus Dynamic Programming.

**Conceptual milestone:** Understand why weighted interval scheduling generally requires a different strategy from ordinary activity selection.

## 📖 Chapter 14 — Interval Partitioning and Advanced Scheduling

**Objective:** Understand how to distribute activities among multiple resources.

Topics:

1. Interval partitioning.
2. Resource assignment.
3. Minimum resource count.
4. Classroom allocation.
5. Processor allocation.
6. Priority Queue applications.
7. Greedy allocation.
8. Resource reuse.
9. Interval graph introduction.
10. Graph colouring connections.
11. Scheduling feasibility.
12. Complexity analysis.

**Conceptual milestone:** Allocate intervals to resources without conflicts while minimising the number of resources.

## 📖 Chapter 15 — Calendar, Timeline and Reservation Problems

**Objective:** Apply interval algorithms to practical reservation systems.

Topics:

1. Calendar scheduling.
2. Event reservation.
3. Booking conflicts.
4. Available time slots.
5. Interval insertion.
6. Interval deletion.
7. Free-time calculation.
8. Employee availability.
9. Shared calendars.
10. Meeting scheduling.
11. Reservation validation.
12. Real-world constraints.

**Conceptual milestone:** Build a basic reservation engine using interval operations.

## 📖 Chapter 16 — Interval Algorithms in Systems Engineering

**Objective:** Connect interval algorithms with computer systems.

Topics:

1. CPU execution intervals.
2. Process scheduling windows.
3. Memory-address intervals.
4. Memory allocation regions.
5. File-system extents.
6. Network transmission windows.
7. Storage reservations.
8. Database time ranges.
9. Event-log processing.
10. Resource monitoring.
11. Operating-system scheduling connections.
12. Open-source systems applications.

**Conceptual milestone:** Recognise interval processing in real systems and understand its engineering applications.

## 📖 Chapter 17 — Correctness, Complexity and Debugging

**Objective:** Develop the ability to reason about interval algorithms.

Topics:

1. Interval invariants.
2. Sorting correctness.
3. Greedy correctness.
4. Exchange arguments.
5. Sweep-line correctness.
6. Event-ordering correctness.
7. Boundary errors.
8. Integer overflow.
9. Duplicate intervals.
10. Nested intervals.
11. Empty intervals.
12. Time complexity.
13. Space complexity.
14. Stress testing.
15. Differential testing.

**Conceptual milestone:** Prove, test and optimise interval algorithms instead of relying only on sample outputs.

## 📖 Chapter 18 — Interval Laboratory, Assessments and Engineering Challenge

**Objective:** Demonstrate independent interval-based problem solving.

Activities:

1. Interval representation.
2. Overlap detection.
3. Interval merging.
4. Interval insertion.
5. Activity selection.
6. Meeting-room allocation.
7. Sweep-line processing.
8. Maximum overlap.
9. Job scheduling.
10. Weighted interval scheduling.
11. Calendar reservation.
12. Resource allocation.
13. Complexity comparison.
14. Correctness proofs.
15. AKTU-style questions.
16. GATE-style questions.
17. Coding interview problems.
18. Engineering challenge.

**Conceptual milestone:** Independently identify and implement the right interval or scheduling algorithm.

---

# 🧩 3. Fundamental Concepts — Start from Zero

Before learning algorithms, understand what we are actually manipulating.

## 3.1 What Is a Number Line?

A number line represents numbers in increasing order.

```text
0 ─── 1 ─── 2 ─── 3 ─── 4 ─── 5 ─── 6 ─── 7
```

An interval is a portion of this number line.

For example:

\[
[2,5]
\]

It includes:

```text
2, 3, 4, 5
```

An interval can represent a section of time, a collection of array positions or a continuous region.

## 3.2 Closed Intervals

A closed interval includes both endpoints.

\[
[a,b]
\]

Example:

\[
[2,6]
\]

Both 2 and 6 are included.

Visual representation:

```text
2 ●────────────● 6
```

## 3.3 Open Intervals

An open interval excludes both endpoints.

\[
(a,b)
\]

Example:

\[
(2,6)
\]

Neither 2 nor 6 is included.

Visual representation:

```text
2 ○────────────○ 6
```

## 3.4 Half-Open Intervals

A half-open interval includes one endpoint and excludes the other.

Example:

\[
[2,6)
\]

It includes 2 but excludes 6.

Visual representation:

```text
2 ●────────────○ 6
```

Another possibility is:

\[
(2,6]
\]

This includes 6 but excludes 2.

Half-open intervals are common in programming because they simplify range boundaries.

For example, C++ uses half-open iterator ranges:

```cpp
[begin, end)
```

## 3.5 Why Do Interval Boundaries Matter?

Consider two meetings:

```text
Meeting A: 09:00 ───── 10:00

Meeting B:                  10:00 ───── 11:00
```

Can the same room host both meetings?

If the first meeting finishes exactly when the second begins and the scheduling model treats intervals as half-open, the room can be reused.

If the model treats both intervals as closed, they share the endpoint 10:00.

Therefore, the correct interpretation depends on the problem's definition.

**Never assume endpoint behaviour without reading the problem statement.** ⚠️

---

# 🔍 4. Understanding Interval Overlap

Let's consider two intervals.

\[
A=[1,5]
\]

\[
B=[3,8]
\]

Visualise:

```text
A: 1 ───────── 5

B:       3 ───────── 8
```

The common region is:

\[
[3,5]
\]

Therefore, they overlap.

## 4.1 Overlap Condition

For closed intervals:

\[
A=[a_1,a_2]
\]

\[
B=[b_1,b_2]
\]

They overlap if:

\[
\boxed{\max(a_1,b_1)\leq\min(a_2,b_2)}
\]

Example:

\[
A=[1,5]
\]

\[
B=[3,8]
\]

Calculate:

\[
\max(1,3)=3
\]

\[
\min(5,8)=5
\]

Since:

\[
3\leq5
\]

The intervals overlap.

## 4.2 Another Way to Understand Overlap

Two non-empty closed intervals do not overlap when one ends before the other begins.

Therefore, they are disjoint if:

\[
a_2<b_1
\]

or:

\[
b_2<a_1
\]

The overlap condition is the logical opposite:

\[
\boxed{a_2\geq b_1\quad\text{and}\quad b_2\geq a_1}
\]

## 4.3 C++20 Implementation

```cpp
#include <iostream>
#include <algorithm>
using namespace std;

struct Interval {
    int start;
    int end;
};

bool overlaps(
    const Interval& a,
    const Interval& b
) {

    return max(a.start, b.start)
        <= min(a.end, b.end);
}

int main() {

    Interval a{1, 5};
    Interval b{3, 8};

    cout << boolalpha << overlaps(a, b);

    return 0;
}
```

Output:

```text
true
```

For half-open intervals, replace `<=` with `<`, assuming both intervals are non-empty.

---

# 🧠 5. Interval Relationships

Intervals can have different relationships.

Understanding these relationships is essential.

## 5.1 Overlapping Intervals

```text
A: 1 ───── 5

B:      3 ───── 8
```

Common region:

\[
[3,5]
\]

## 5.2 Disjoint Intervals

```text
A: 1 ───── 3

B:              5 ───── 8
```

No common region exists.

## 5.3 Nested Intervals

```text
A: 1 ───────────── 10

B:      3 ─── 7
```

Interval B lies completely inside interval A.

## 5.4 Identical Intervals

```text
A: 2 ───────── 7

B: 2 ───────── 7
```

Both intervals have the same boundaries.

## 5.5 Adjacent Intervals

```text
A: 1 ───── 4

B:           5 ───── 8
```

For integer closed intervals, these contain consecutive integer positions without sharing a value.

For half-open time intervals:

```text
A: [1, 4)

B: [4, 8)
```

They touch at a boundary but do not overlap.

These distinctions become important when merging intervals.

---

# ⚙️ 6. Representing Intervals in C++20

An interval generally requires two values:

- Start.
- End.

We can use `pair`, `array` or a custom structure.

## 6.1 Using Pair

```cpp
#include <iostream>
#include <vector>
using namespace std;

int main() {

    vector<pair<int, int>> intervals = {
        {1, 5},
        {3, 8},
        {10, 15}
    };

    for (auto [start, end] : intervals) {

        cout << start << " " << end << '\n';
    }

    return 0;
}
```

## 6.2 Using a Structure

```cpp
#include <iostream>
#include <vector>
using namespace std;

struct Interval {

    int start;
    int end;
};

int main() {

    vector<Interval> intervals = {
        {1, 5},
        {3, 8},
        {10, 15}
    };

    for (const auto& interval : intervals) {

        cout << interval.start
             << " "
             << interval.end
             << '\n';
    }

    return 0;
}
```

Structures are especially useful when intervals contain additional information.

For example:

```cpp
struct Job {

    int start;
    int end;
    int profit;
};
```

Now each interval also stores its associated profit.

---

# 📊 7. Sorting Intervals

Sorting is one of the most important tools in interval algorithms.

Consider:

```text
Input:

[5, 8]
[1, 3]
[2, 6]
[10, 12]
```

Sort by starting position:

```text
[1, 3]
[2, 6]
[5, 8]
[10, 12]
```

Why?

Because when intervals are processed from left to right, their relationships become easier to understand.

## 7.1 Sorting by Start Position

```cpp
#include <algorithm>
#include <iostream>
#include <vector>
using namespace std;

int main() {

    vector<pair<int, int>> intervals = {
        {5, 8},
        {1, 3},
        {2, 6},
        {10, 12}
    };

    sort(
        intervals.begin(),
        intervals.end()
    );

    for (auto [start, end] : intervals) {

        cout << "[" << start
             << ", " << end
             << "]\n";
    }

    return 0;
}
```

`std::pair` sorting uses lexicographical order.

First, it compares the first elements.

If those are equal, it compares the second elements.

## 7.2 Custom Sorting

Suppose we want to sort intervals by ending time.

```cpp
sort(
    intervals.begin(),
    intervals.end(),
    [](const auto& a, const auto& b) {

        if (a.second != b.second) {
            return a.second < b.second;
        }

        return a.first < b.first;
    }
);
```

The comparator must establish a strict weak ordering.

Do not use `<=` in sorting comparators.

---

# 🔥 8. Interval Merging

This is one of the most important interval problems.

Suppose we have:

```text
[1, 3]

[2, 6]

[8, 10]

[9, 12]
```

We want to combine overlapping intervals.

## 8.1 Visual Understanding

```text
[1, 3]
   [2, 6]

Combined:

[1, 6]
```

And:

```text
[8, 10]
    [9, 12]

Combined:

[8, 12]
```

Final answer:

```text
[1, 6]

[8, 12]
```

## 8.2 Step-by-Step Algorithm

First, sort all intervals by their starting positions.

Then maintain a result collection.

For every new interval:

1. If the result is empty, insert the interval.
2. Otherwise, compare it with the last merged interval.
3. If they overlap, extend the previous interval's ending position.
4. If they do not overlap, insert a new interval.

## 8.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

vector<pair<int, int>> mergeIntervals(
    vector<pair<int, int>> intervals
) {

    if (intervals.empty()) {
        return {};
    }

    sort(intervals.begin(), intervals.end());

    vector<pair<int, int>> result;

    result.push_back(intervals[0]);

    for (int i = 1; i < static_cast<int>(intervals.size()); i++) {

        int start = intervals[i].first;
        int end = intervals[i].second;

        if (start <= result.back().second) {

            result.back().second =
                max(result.back().second, end);

        } else {

            result.push_back({start, end});
        }
    }

    return result;
}

int main() {

    vector<pair<int, int>> intervals = {
        {1, 3},
        {2, 6},
        {8, 10},
        {9, 12}
    };

    auto answer = mergeIntervals(intervals);

    for (auto [start, end] : answer) {

        cout << "[" << start
             << ", " << end
             << "]\n";
    }

    return 0;
}
```

Output:

```text
[1, 6]
[8, 12]
```

## 8.4 Complexity Analysis

Sorting:

\[
O(n\log n)
\]

Processing intervals:

\[
O(n)
\]

Total:

\[
\boxed{O(n\log n)}
\]

Auxiliary result storage:

\[
O(n)
\]

The algorithm assumes closed intervals and merges intervals that share an endpoint.

For half-open intervals, the merge condition and desired adjacency policy must be adjusted.

---

# 🎯 9. Activity Selection — A Greedy Algorithm

Now let's move into scheduling.

Imagine you have several activities.

You can attend only one activity at a time.

Your objective is to attend the maximum number of activities.

Example:

```text
A: [1, 4]

B: [3, 5]

C: [5, 7]

D: [6, 9]

E: [8, 10]
```

Which activities should you select?

## 9.1 A Simple Idea

You might think:

"Let's choose the activity that starts first."

But that can be a bad decision.

An early-starting activity might take a very long time.

Instead, for the standard unweighted activity-selection problem, we choose the activity that finishes earliest.

Why?

Because it leaves the largest possible remaining time for future activities.

## 9.2 Greedy Strategy

1. Sort activities by ending time.
2. Select the first activity.
3. Track its finishing time.
4. Select the next activity whose start time is compatible.
5. Repeat.

For half-open activities, compatibility is:

\[
start\geq lastFinish
\]

For closed intervals with endpoint conflicts, compatibility requires:

\[
start>lastFinish
\]

Always follow the problem's interval convention.

## 9.3 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

struct Activity {

    int start;
    int finish;
};

int maximumActivities(
    vector<Activity>& activities
) {

    sort(
        activities.begin(),
        activities.end(),
        [](const Activity& a, const Activity& b) {

            if (a.finish != b.finish) {
                return a.finish < b.finish;
            }

            return a.start < b.start;
        }
    );

    int count = 0;

    int lastFinish = 0;

    bool selectedAny = false;

    for (const auto& activity : activities) {

        if (!selectedAny || activity.start >= lastFinish) {

            count++;

            lastFinish = activity.finish;

            selectedAny = true;
        }
    }

    return count;
}

int main() {

    vector<Activity> activities = {
        {1, 4},
        {3, 5},
        {5, 7},
        {6, 9},
        {8, 10}
    };

    cout << maximumActivities(activities);

    return 0;
}
```

Output:

```text
3
```

The selected activities are:

```text
[1, 4]

[5, 7]

[8, 10]
```

This implementation uses half-open-style compatibility at touching boundaries.

## 9.4 Why Does the Greedy Strategy Work?

Suppose an optimal solution begins with activity X.

Our greedy algorithm chooses activity G, which finishes no later than X because G has the earliest finishing time.

Therefore, replacing X with G cannot reduce the amount of time available for subsequent activities.

The remaining activities can still be selected.

This exchange argument establishes that there is an optimal solution beginning with the greedy choice.

Repeating this reasoning establishes optimality.

This is called an **Exchange Argument**.

---

# 🏢 10. Minimum Meeting Rooms

Now imagine a company has many meetings.

Each meeting occupies one room.

If two meetings overlap, they cannot use the same room.

We want to calculate the minimum number of rooms required.

Example:

```text
Meeting A: [1, 4)

Meeting B: [2, 5)

Meeting C: [3, 6)

Meeting D: [5, 7)
```

At time 3, three meetings are active.

Therefore:

\[
\boxed{3\text{ rooms}}
\]

## 10.1 Method 1 — Sorting Start and End Times

Separate the starting and ending times.

```text
Starts:

[1, 2, 3, 5]

Ends:

[4, 5, 6, 7]
```

Sort both arrays.

Use two pointers.

One pointer tracks the next meeting starting.

The other tracks the next meeting finishing.

When a meeting starts before the earliest active meeting finishes, we need another room.

When a meeting finishes before or at the next start, the room can be reused under half-open semantics.

## 10.2 C++20 Implementation

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int minimumRooms(
    const vector<pair<int, int>>& meetings
) {

    int n = static_cast<int>(meetings.size());

    if (n == 0) {
        return 0;
    }

    vector<int> starts;
    vector<int> ends;

    for (auto [start, finish] : meetings) {

        starts.push_back(start);

        ends.push_back(finish);
    }

    sort(starts.begin(), starts.end());

    sort(ends.begin(), ends.end());

    int startPointer = 0;

    int endPointer = 0;

    int activeRooms = 0;

    int maximumRooms = 0;

    while (startPointer < n) {

        if (starts[startPointer] < ends[endPointer]) {

            activeRooms++;

            maximumRooms = max(
                maximumRooms,
                activeRooms
            );

            startPointer++;

        } else {

            activeRooms--;

            endPointer++;
        }
    }

    return maximumRooms;
}

int main() {

    vector<pair<int, int>> meetings = {
        {1, 4},
        {2, 5},
        {3, 6},
        {5, 7}
    };

    cout << minimumRooms(meetings);

    return 0;
}
```

Output:

```text
3
```

This implementation assumes non-empty half-open intervals.

For closed intervals, equality at an endpoint represents an overlap, so the comparison must be adjusted.

## 10.3 Complexity

Sorting:

\[
O(n\log n)
\]

Two-pointer processing:

\[
O(n)
\]

Total:

\[
\boxed{O(n\log n)}
\]

Auxiliary space:

\[
O(n)
\]

---

# ⚡ 11. Sweep Line Algorithm

Now we reach one of the most powerful ideas in this module.

Imagine a timeline:

```text
0 ─── 1 ─── 2 ─── 3 ─── 4 ─── 5 ─── 6
```

Each interval creates two events:

- Start event.
- End event.

For an interval:

\[
[2,5)
\]

we create:

```text
Time 2: Start

Time 5: End
```

We sort all events by time.

Then process them from left to right.

## 11.1 Event Representation

Consider:

```text
Intervals:

[1, 4)

[2, 5)

[3, 6)
```

Events:

```text
1: Start

2: Start

3: Start

4: End

5: End

6: End
```

Maintain an active counter.

```text
Time 1:

Active = 1

Time 2:

Active = 2

Time 3:

Active = 3

Time 4:

Active = 2

Time 5:

Active = 1

Time 6:

Active = 0
```

Maximum active intervals:

\[
\boxed{3}
\]

## 11.2 Event Ordering Matters

At equal timestamps, event ordering depends on interval semantics.

For half-open intervals:

\[
[start,end)
\]

an interval ending at time \(t\) is no longer active at \(t\).

Therefore, end events must be processed before start events at the same timestamp when determining simultaneous activity.

For closed intervals, an interval ending at \(t\) still includes that point.

Therefore, start events must be processed before end events at the same timestamp.

This is an extremely important implementation detail.

## 11.3 C++20 Sweep Line Implementation

For half-open intervals:

```cpp
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;

int maximumOverlap(
    const vector<pair<int, int>>& intervals
) {

    vector<pair<int, int>> events;

    for (auto [start, finish] : intervals) {

        events.push_back({start, +1});

        events.push_back({finish, -1});
    }

    sort(
        events.begin(),
        events.end(),
        [](const auto& a, const auto& b) {

            if (a.first != b.first) {
                return a.first < b.first;
            }

            return a.second < b.second;
        }
    );

    int active = 0;

    int maximumActive = 0;

    for (auto [time, change] : events) {

        active += change;

        maximumActive = max(
            maximumActive,
            active
        );
    }

    return maximumActive;
}

int main() {

    vector<pair<int, int>> intervals = {
        {1, 4},
        {2, 5},
        {3, 6}
    };

    cout << maximumOverlap(intervals);

    return 0;
}
```

Output:

```text
3
```

The tie-breaking order processes `-1` before `+1`.

That is appropriate for half-open intervals.

## 11.4 Complexity

There are \(2n\) events.

Sorting:

\[
O(n\log n)
\]

Processing:

\[
O(n)
\]

Total:

\[
\boxed{O(n\log n)}
\]

---

# 🧮 12. Coordinate Compression

Sometimes interval coordinates are extremely large.

Example:

```text
1000000000

5000000000

9000000000
```

Creating an array indexed directly by these values would be wasteful.

Coordinate Compression converts large coordinates into smaller ordered indices.

Example:

```text
Original:

[100, 500, 1000, 5000]
```

Compressed:

```text
[0, 1, 2, 3]
```

The relative order is preserved.

This is useful with:

- Sweep Line algorithms.
- Fenwick Trees.
- Segment Trees.
- Large coordinate ranges.
- Sparse event timelines.

Important: Coordinate compression preserves ordering, not physical distance.

If an algorithm needs interval lengths, retain the original coordinate values as well.

---

# 📅 13. Job Scheduling with Deadlines

Now imagine a company has jobs.

Each job has:

- A deadline.
- A profit.
- A processing time.

The company wants to maximise profit while completing jobs before their deadlines.

This is a scheduling optimisation problem.

Example:

| Job | Deadline | Profit |
|---|---:|---:|
| A | 2 | 100 |
| B | 1 | 50 |
| C | 2 | 10 |
| D | 1 | 20 |

Assume every job requires one unit of time.

The objective is to choose jobs and schedule them before their deadlines.

A common greedy strategy:

1. Sort jobs by descending profit.
2. Consider jobs in that order.
3. Place each job in the latest available slot before its deadline.
4. Skip a job if no valid slot exists.

Why the latest available slot?

Because earlier slots remain available for jobs with tighter deadlines.

This problem has special assumptions.

If jobs have different durations, release times or more complicated constraints, the simple greedy algorithm may no longer be optimal.

---

# 🧠 14. Weighted Interval Scheduling

Activity Selection maximises the number of selected activities.

But what if activities have different profits?

Consider:

| Job | Interval | Profit |
|---|---|---:|
| A | [1, 3) | 20 |
| B | [2, 5) | 50 |
| C | [4, 6) | 30 |

Selecting A and C gives:

\[
20+30=50
\]

Selecting B gives:

\[
50
\]

Both have equal profit.

In another example, the optimal solution might require combining several shorter jobs.

Earliest finishing time alone is no longer sufficient.

We use Dynamic Programming.

## 14.1 Define the DP State

Sort jobs by finishing time.

Let:

\[
dp[i]
\]

represent the maximum profit obtainable using the first \(i\) jobs.

For each job, we have two choices:

1. Skip the job.
2. Select the job and combine its profit with the best compatible earlier solution.

Let \(p(i)\) be the number of earlier jobs compatible with job \(i\).

Then:

\[
\boxed{
dp[i]=\max(
dp[i-1],
profit_i+dp[p(i)]
)
}
\]

The compatible job index can be found using Binary Search.

## 14.2 Complexity

Sorting:

\[
O(n\log n)
\]

Finding compatible jobs using Binary Search:

\[
O(n\log n)
\]

Dynamic Programming:

\[
O(n)
\]

Total:

\[
\boxed{O(n\log n)}
\]

This is an important connection between:

- Module 14: Binary Search.
- Module 17: Intervals.
- Module 27: Dynamic Programming.

---

# 🌳 15. Interval Graphs — An Advanced Connection

An Interval Graph represents interval relationships using graph vertices and edges.

Each interval becomes a vertex.

Two vertices are connected if their intervals overlap.

Example:

```text
A: [1, 4)

B: [2, 5)

C: [6, 8)
```

A and B overlap.

C does not overlap with either.

The graph is:

```text
A ─── B

C
```

This connects interval problems with graph theory.

Important applications:

- Resource allocation.
- Conflict detection.
- Scheduling.
- Register allocation.
- Timetable construction.

An interval graph can represent which activities cannot share the same resource.

---

# ⚙️ 16. Real-World Systems Engineering Applications

Interval algorithms are not just interview tricks.

They appear in real software systems.

## 16.1 CPU Scheduling

Processes execute during time intervals.

An operating system must manage CPU time among competing processes.

Interval concepts help reason about:

- Execution windows.
- Resource occupancy.
- Scheduling conflicts.
- Time allocation.

Actual CPU scheduling also involves priorities, preemption, fairness and other operating-system-specific policies.

## 16.2 Memory Management

Memory regions can be represented as intervals.

Example:

```text
Allocated memory:

[1000, 1999]

[3000, 3999]
```

A memory allocator may need to identify available gaps.

Interval operations help reason about:

- Free memory regions.
- Allocated blocks.
- Address overlap.
- Memory fragmentation.

## 16.3 File Systems

Some storage systems represent files using extents.

An extent describes a contiguous range of storage blocks.

Interval-related operations can help manage:

- Allocated block ranges.
- Free-space ranges.
- Storage overlaps.
- Extent merging.

## 16.4 Networking

Network activity can be associated with time windows.

Examples:

- Transmission schedules.
- Bandwidth allocation.
- Connection activity.
- Monitoring traffic over intervals.

## 16.5 Database Reservation Systems

A booking system may need to prevent two users from reserving the same resource during conflicting periods.

Interval overlap detection is a natural solution.

---

# ⚖️ 17. Algorithm Selection Guide

Not every interval problem needs the same algorithm.

| Problem | Suitable Technique |
|---|---|
| Detect overlap between two intervals | Mathematical comparison |
| Merge overlapping intervals | Sort by start + linear scan |
| Insert an interval | Sorted interval processing |
| Maximum compatible activities | Greedy by earliest finishing time |
| Minimum meeting rooms | Two pointers or Min Heap |
| Maximum simultaneous intervals | Sweep Line |
| Count interval overlaps | Sorting or sweep line |
| Weighted activity selection | Dynamic Programming + Binary Search |
| Resource allocation | Greedy + Priority Queue |
| Large coordinate ranges | Coordinate Compression |
| Geometric interval processing | Sweep Line + suitable data structures |
| Complex scheduling | Depends on constraints and objective |

The most important skill is recognising the problem structure before choosing an algorithm.

---

# ⚠️ 18. Common Mistakes and Edge Cases

Always test:

1. Empty interval collection.
2. Single interval.
3. Duplicate intervals.
4. Identical intervals.
5. Nested intervals.
6. Disjoint intervals.
7. Adjacent intervals.
8. Negative coordinates.
9. Zero-length intervals.
10. Equal starting times.
11. Equal ending times.
12. Equal start and end event times.
13. Large coordinates.
14. Integer overflow.
15. Incorrect sorting comparator.
16. Incorrect event ordering.
17. Closed versus half-open boundaries.
18. Invalid intervals.
19. Empty scheduling slots.
20. Jobs with identical profits.
21. Jobs with identical deadlines.
22. Activities with zero duration.

### Mistake 1 — Assuming All Intervals Are Closed

Some problems use half-open intervals.

Read the boundary definitions carefully.

### Mistake 2 — Sorting by the Wrong Property

Interval merging usually sorts by starting time.

Standard activity selection sorts by finishing time.

### Mistake 3 — Using Earliest Start for Activity Selection

The standard maximum-cardinality activity-selection problem uses earliest finishing time.

### Mistake 4 — Incorrect Sweep-Line Tie Breaking

At equal timestamps, event order must match interval semantics.

### Mistake 5 — Assuming Greedy Always Works

Weighted interval scheduling requires Dynamic Programming in the general case.

### Mistake 6 — Ignoring Coordinate Compression Distances

Compressed indices preserve order, not actual coordinate differences.

---

# 💻 19. C++20 Engineering Standards

Use these practices:

1. Represent intervals clearly.
2. Use descriptive field names.
3. Validate start and end boundaries.
4. Document interval semantics.
5. Use `long long` for large coordinates or accumulated values when necessary.
6. Write correct strict weak ordering comparators.
7. Avoid unnecessary copying.
8. Use references for read-only interval access.
9. Test duplicate intervals.
10. Test equal endpoints.
11. Keep event ordering explicit.
12. Separate interval logic from input/output.
13. Analyse worst-case complexity.
14. Benchmark large datasets.
15. Verify greedy assumptions before implementation.

---

# 🐍 20. Python Reference Implementations

## Detect Overlap

```python
def overlaps(a, b):

    return max(a[0], b[0]) <= min(a[1], b[1])
```

This assumes closed intervals.

## Merge Intervals

```python
def merge_intervals(intervals):

    if not intervals:
        return []

    intervals.sort()

    result = [list(intervals[0])]

    for start, end in intervals[1:]:

        if start <= result[-1][1]:

            result[-1][1] = max(
                result[-1][1],
                end
            )

        else:

            result.append([start, end])

    return result
```

## Maximum Overlap for Half-Open Intervals

```python
def maximum_overlap(intervals):

    events = []

    for start, end in intervals:

        events.append((start, 1))

        events.append((end, -1))

    events.sort()

    active = 0

    answer = 0

    for time, change in events:

        active += change

        answer = max(answer, active)

    return answer
```

Python tuple sorting places `-1` before `1` at equal times, matching half-open interval semantics.

---

# 🎓 21. Four Integrated Learning Perspectives

## 21.1 AKTU Examination Preparation

Prepare:

- Interval definitions.
- Closed and open intervals.
- Interval overlap.
- Interval merging.
- Activity Selection.
- Greedy scheduling.
- Minimum meeting rooms.
- Sweep Line.
- Job scheduling.
- Weighted interval scheduling.
- Time and space complexity.

Practise algorithm writing, dry runs, numerical examples and correctness explanations.

## 21.2 GATE Preparation

Focus on:

- Sorting-based interval algorithms.
- Greedy correctness.
- Exchange arguments.
- Interval compatibility.
- Event ordering.
- Resource allocation.
- Priority Queue applications.
- Binary Search integration.
- Dynamic Programming recurrence.
- Complexity analysis.

Practise MCQ, MSQ and NAT problems.

## 21.3 Industry and LeetCode Preparation

Practise:

- Merge Intervals.
- Insert Interval.
- Non-overlapping Intervals.
- Meeting Rooms.
- Meeting Rooms II.
- Minimum Number of Arrows to Burst Balloons.
- Employee Free Time.
- My Calendar.
- Car Pooling.
- Job Scheduling.
- Maximum Profit in Job Scheduling.
- Skyline Problem.

Progress through Easy, Medium and Hard problems.

## 21.4 Systems Engineering and Open Source

Explore:

- CPU scheduling.
- Memory region management.
- File-system extents.
- Database reservations.
- Network scheduling.
- Resource allocation.
- Event processing.
- Monitoring systems.
- Calendar services.
- Operating-system resource management.

---

# 🧪 22. Five Assessment Levels

## A1 — Concept Test

Evaluate:

- Interval notation.
- Interval overlap.
- Closed versus half-open intervals.
- Interval merging.
- Sweep Line.
- Scheduling.
- Resource allocation.

## A2 — Mathematical Test

Evaluate:

- Overlap conditions.
- Interval intersection.
- Endpoint inequalities.
- Greedy reasoning.
- Exchange arguments.
- Weighted scheduling recurrence.
- Complexity derivations.

## A3 — Implementation Test

Evaluate:

- Interval representation.
- Sorting.
- Overlap detection.
- Interval merging.
- Activity Selection.
- Meeting Rooms.
- Sweep Line.
- Job Scheduling.
- Weighted Interval Scheduling.

## A4 — Problem-Solving Test

Evaluate:

- Unfamiliar interval problems.
- Resource-allocation problems.
- Timeline problems.
- Greedy optimisation.
- Binary Search integration.
- Dynamic Programming integration.
- Brute-force to optimal transitions.

## A5 — Engineering Challenge

Evaluate:

- Correctness.
- Boundary handling.
- Performance.
- Memory efficiency.
- Code quality.
- Testing.
- Benchmarking.
- Documentation.
- Algorithm selection.

---

# 📊 23. Mastery Levels

| Level | Meaning | Expected Ability |
|---|---|---|
| L0 | Not Started | Has not studied interval algorithms |
| L1 | Concepts Understood | Can explain intervals and overlap |
| L2 | Implementation Completed | Can implement standard interval algorithms |
| L3 | Standard Problems Solved | Can solve common scheduling problems |
| L4 | Unfamiliar Problems Solved | Can combine sweep line, greedy and DP |
| L5 | Advanced Mastery Demonstrated | Can design and evaluate scheduling systems |

Documentation completion and learner mastery must be tracked independently.

---

# 🧩 24. Problem Bank and Practice Requirements

Target approximately 90 curated exercises.

| Category | Target |
|---|---:|
| Conceptual questions | 15 |
| Easy programming problems | 15 |
| Medium programming problems | 20 |
| Hard programming problems | 10 |
| GATE-style questions | 10 |
| AKTU-style questions | 15 |
| Independent thinking challenges | 5 |
| **Total** | **90** |

Every significant coding problem should include:

1. Problem identification.
2. Concept and pattern.
3. Problem statement.
4. Input and output.
5. Constraints.
6. Brute-force intuition.
7. Brute-force C++ implementation.
8. Complexity analysis.
9. Bottleneck identification.
10. Optimised approach.
11. Optimised C++ implementation.
12. Detailed dry run.
13. Correctness explanation.
14. Time and space complexity.
15. Edge cases.
16. Common mistakes.
17. Alternative approaches.
18. Related variations.
19. Independent challenge.

Problems should be curated, deduplicated and tagged.

---

# 🏗️ 25. Engineering Challenge — Build an Interval Scheduling Engine

**Project Name:** IntervalCore — Scheduling and Resource Allocation Engine

## Objective

Build a C++20 application that manages intervals, reservations and scheduling operations.

## Required Features

1. Create intervals.
2. Validate interval boundaries.
3. Sort intervals.
4. Detect overlapping intervals.
5. Merge overlapping intervals.
6. Insert new intervals.
7. Remove intervals.
8. Calculate maximum overlap.
9. Implement Activity Selection.
10. Calculate minimum meeting rooms.
11. Implement Sweep Line processing.
12. Support different interval conventions.
13. Process large interval collections.
14. Validate invalid input.
15. Compare brute-force and optimised algorithms.

## Advanced Features

1. Weighted Interval Scheduling.
2. Job scheduling with deadlines.
3. Resource allocation.
4. Calendar reservations.
5. Available time-slot detection.
6. Coordinate Compression.
7. Interval Graph construction.
8. Priority Queue-based allocation.
9. Event-driven processing.
10. Performance benchmarking.

## Engineering Questions

After completing the project, answer:

- Why do we sort intervals before merging?
- Why does earliest finishing time work for ordinary Activity Selection?
- Why doesn't the same greedy strategy always work for weighted activities?
- How does Sweep Line avoid repeated pairwise comparisons?
- Why does event ordering matter?
- How does a Min Heap help allocate meeting rooms?
- Why is coordinate compression useful?
- How are intervals represented in memory management?
- How can interval algorithms support reservation systems?
- Which algorithm is appropriate for different scheduling objectives?

The project should demonstrate algorithmic reasoning, mathematical understanding and practical systems-engineering ability.

---

# 📁 26. Suggested Repository Organisation

```text
17-intervals-sweep-line-and-scheduling/
│
├── README.md
│
├── concepts/
│   ├── intervals-and-scheduling.md
│   ├── mathematical-foundations-of-intervals.md
│   ├── interval-representation-and-comparison.md
│   ├── interval-overlap-and-intersection.md
│   ├── interval-merging.md
│   ├── interval-insertion-and-removal.md
│   ├── activity-selection.md
│   ├── minimum-meeting-rooms.md
│   ├── sweep-line-fundamentals.md
│   ├── maximum-overlap-and-event-counting.md
│   ├── advanced-sweep-line.md
│   ├── job-scheduling.md
│   ├── weighted-interval-scheduling.md
│   ├── interval-partitioning.md
│   ├── calendar-and-reservation-problems.md
│   ├── systems-engineering-applications.md
│   └── correctness-complexity-and-debugging.md
│
├── implementations/
│   ├── README.md
│   └── cpp/
│
├── practice/
│   ├── README.md
│   └── problem-solutions/
│
├── assessments/
│   ├── README.md
│   ├── A1-concept-test/
│   ├── A2-mathematical-test/
│   ├── A3-implementation-test/
│   ├── A4-problem-solving-test/
│   └── A5-engineering-challenge/
│
└── engineering-challenge/
    └── README.md
```

This is a suggested structure, not a requirement to create every file immediately.

Create documentation as the corresponding concepts are taught.

---

# 🧠 27. Independent Learning Rules

Follow these rules throughout the module.

1. Understand the number line.
2. Understand interval notation.
3. Distinguish closed and half-open intervals.
4. Understand interval overlap.
5. Practise mathematical overlap conditions.
6. Represent intervals using C++ structures.
7. Understand sorting by start and end.
8. Master interval merging.
9. Understand Activity Selection.
10. Learn the exchange argument.
11. Understand minimum meeting rooms.
12. Master event generation.
13. Understand Sweep Line.
14. Practise equal-time event ordering.
15. Learn coordinate compression.
16. Understand deadline-based scheduling.
17. Learn weighted interval scheduling.
18. Understand interval graphs.
19. Connect interval processing with systems engineering.
20. Develop brute-force solutions first.
21. Prove greedy assumptions.
22. Test boundary conditions.
23. Analyse worst-case complexity.
24. Benchmark large inputs.
25. Solve unfamiliar interval problems independently.

---

# 🏁 28. Module Completion Criteria

You can consider Module 17 complete when you can independently demonstrate the following abilities.

## Conceptual Understanding

- [ ] Explain intervals.
- [ ] Understand closed intervals.
- [ ] Understand open intervals.
- [ ] Understand half-open intervals.
- [ ] Explain interval overlap.
- [ ] Understand interval containment.
- [ ] Understand interval merging.
- [ ] Explain Activity Selection.
- [ ] Understand greedy scheduling.
- [ ] Explain Sweep Line.
- [ ] Understand event ordering.
- [ ] Explain coordinate compression.
- [ ] Understand weighted interval scheduling.
- [ ] Understand interval graphs.

## Programming Ability

- [ ] Represent intervals in C++20.
- [ ] Sort intervals.
- [ ] Detect overlapping intervals.
- [ ] Merge intervals.
- [ ] Insert intervals.
- [ ] Remove intervals.
- [ ] Implement Activity Selection.
- [ ] Calculate minimum meeting rooms.
- [ ] Implement Sweep Line.
- [ ] Calculate maximum overlap.
- [ ] Solve deadline-based scheduling.
- [ ] Implement weighted interval scheduling.

## Algorithmic Understanding

- [ ] Derive overlap conditions.
- [ ] Understand sorting-based optimisation.
- [ ] Explain the earliest-finish-time strategy.
- [ ] Understand exchange arguments.
- [ ] Analyse event ordering.
- [ ] Understand resource allocation.
- [ ] Compare greedy and dynamic programming.
- [ ] Understand Binary Search integration.
- [ ] Select appropriate interval algorithms.
- [ ] Analyse time and space complexity.

## Engineering Ability

- [ ] Write maintainable C++20 code.
- [ ] Handle interval boundaries correctly.
- [ ] Test equal endpoints.
- [ ] Handle duplicate intervals.
- [ ] Avoid invalid comparator logic.
- [ ] Benchmark large inputs.
- [ ] Analyse memory usage.
- [ ] Complete IntervalCore.
- [ ] Demonstrate A1–A5 mastery.

---

# 🚀 29. Final Mission — Think in Intervals, Events and Resources

The most important lesson of this module is not interval merging.

It is learning to recognise structure in time and space.

A beginner compares intervals one by one.

A programmer sorts intervals and processes them efficiently.

A computer scientist understands overlap conditions, greedy proofs, event ordering and scheduling optimisation.

An engineer applies these ideas to resource allocation, operating systems, databases, memory management and reservation systems.

Your mission is to develop all four levels.

Remember:

- Intervals represent continuous ranges.
- Sorting makes many interval relationships easier to process.
- Interval merging combines overlapping ranges.
- Greedy scheduling selects compatible activities.
- Sweep Line transforms interval problems into ordered event processing.
- Priority Queues help allocate resources.
- Weighted Interval Scheduling connects intervals with Dynamic Programming.
- Coordinate Compression handles large coordinate domains.

**Don't just look at individual intervals. Understand how they interact.** 🧠

**Think in timelines. Process events. Allocate resources intelligently.** ⚡

**Build algorithms that solve real scheduling problems.** 🚀

---

# 🎯 Module 17 Begins Here

**First Learning Chapter:**

## Chapter 01 — Introduction to Intervals and Scheduling

Your first mission is to understand the number line, intervals, endpoints, continuous ranges, scheduling and interval relationships.

We'll start with everyday examples and gradually develop the mathematical and computational foundations required for advanced interval algorithms.
