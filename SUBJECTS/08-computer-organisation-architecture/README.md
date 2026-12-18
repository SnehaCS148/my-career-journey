# Computer Organization & Architecture

> **From a line of code to tiny electrical decisions. Your CPU is doing
> a lot. 🖥️**

## 🌷 What is this subject, and why should I care?

Computer architecture explains the programmer-visible structure of a
computer; organisation explains how hardware components implement it.

## 🧭 Prerequisites

Binary arithmetic, Boolean algebra and basic programming.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Data representation

Study binary, octal and hexadecimal systems, signed integers, two's
complement, floating-point representation, character encoding and
overflow.

### 2. Digital logic

Understand logic gates, Boolean algebra, combinational circuits, adders,
multiplexers, decoders, flip-flops, registers and counters.

### 3. CPU datapath and control

Study ALU, registers, buses, control signals, instruction formats,
addressing modes and the fetch-decode-execute cycle.

### 4. Instruction execution

Understand machine instructions, assembly, instruction sequencing,
interrupts, exceptions and the role of compilers and assemblers.

### 5. Pipelining

Learn pipeline stages, throughput, latency, structural/data/control
hazards, forwarding, stalls and branch prediction fundamentals.

### 6. Memory hierarchy

Study registers, caches, main memory and secondary storage. Learn
locality, cache mapping, hit/miss rates, replacement and write policies.

### 7. I/O organisation

Understand programmed I/O, interrupts, DMA, device controllers and the
interaction between CPU and peripherals.

### 8. Parallel architecture

Explore multicore processors, SIMD, shared memory, cache coherence
concepts and RISC versus CISC design philosophies.

## 👀 Concept visualisation

``` text
Instruction
   |
   v
Fetch --> Decode --> Execute --> Memory --> Write back
   ^                                      |
   +----------- next instruction ---------+
```

## 🏙️ Practical applications

-   Cache locality affects application performance.
-   Pipelining increases instruction throughput.
-   DMA transfers data without the CPU copying every byte.
-   Multicore systems run parallel workloads.

## 🧪 Practical labs

-   [ ] Convert signed numbers and trace overflow cases.
-   [ ] Design a truth table for a combinational circuit.
-   [ ] Simulate a simple CPU instruction cycle.
-   [ ] Calculate cache hit rate for an address trace.
-   [ ] Compare pipelined and non-pipelined execution timing.

## 🧩 Problems and exercises

-   [ ] Calculate 2's complement representation and range.
-   [ ] Trace register values through an instruction sequence.
-   [ ] Calculate effective memory access time from hit/miss data.
-   [ ] Identify pipeline hazards in a sequence of instructions.

## 🧠 Engineering case study

A program is CPU-bound despite using efficient algorithms. Profile
memory access patterns and explain how cache misses, branch behaviour
and data layout may influence performance.

### Case-study method

1.  Define the problem and the user/system affected.
2.  List constraints, assumptions and available evidence.
3.  Draw the system or trace the relevant data/control flow.
4.  Compare at least two approaches and explain trade-offs.
5.  Implement or simulate a small solution.
6.  Test normal cases, edge cases and failure cases.
7.  Write down what you learned and what remains uncertain.

## ✅ Mastery checklist

-   [ ] I can explain the core ideas without reading notes.
-   [ ] I can solve representative problems independently.
-   [ ] I can implement the important concepts.
-   [ ] I can debug a failure and explain its cause.
-   [ ] I can apply the subject to a realistic case.
-   [ ] I can explain trade-offs and limitations.

## 📎 Learning resources

-   https://www.nand2tetris.org/
-   https://www.cs.cornell.edu/courses/cs3410/
-   https://www.riscv.org/

## 📝 Learning log

  -----------------------------------------------------------------------
  Date              Concept / lab     Evidence (commit, Confidence (1--5)
                                      notes, test)      
  ----------------- ----------------- ----------------- -----------------
  YYYY-MM-DD                                            

  -----------------------------------------------------------------------

## 🌱 Final reminder

Do not mark this subject complete because you watched a playlist. Mark
progress when you can explain, implement, test and apply the ideas. Tiny
consistent commits beat heroic plans that never leave the README. 💗
