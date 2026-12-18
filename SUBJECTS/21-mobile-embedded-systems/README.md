# Mobile & Embedded Systems

> **Small devices, real-world constraints, and batteries that do not
> appreciate infinite loops. 🔋**

## 🌷 What is this subject, and why should I care?

Embedded and mobile systems combine software with constrained hardware,
sensors, power, connectivity and real-time or user-facing requirements.

## 🧭 Prerequisites

C/C++, programming fundamentals, digital logic, OS and basic
electronics.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Embedded foundations

Understand microcontrollers, microprocessors, memory-mapped I/O, GPIO,
timers, interrupts and constrained resources.

### 2. C/C++ for embedded work

Study fixed-width types, volatile, bitwise operations, memory layout,
static allocation, safe interfaces and compiler/toolchain basics.

### 3. Electronics and interfaces

Learn voltage/current fundamentals, pull-up/down resistors, ADC/DAC
concepts and communication interfaces such as UART, SPI and I2C.

### 4. Real-time systems

Understand deadlines, latency, periodic tasks, scheduling, interrupt
handling, priority inversion and the difference between hard and soft
real-time constraints.

### 5. Sensors and device communication

Read sensor datasheets, sample signals, filter noise and design robust
communication with peripherals.

### 6. Power and reliability

Measure power use, use sleep states, handle brownouts, watchdogs, fault
recovery and environmental constraints.

### 7. Mobile integration

Explore Android sensor APIs, Bluetooth Low Energy concepts, permissions,
background limits and communication with external devices.

### 8. Testing and debugging

Use serial logs, hardware debuggers, unit tests, hardware-in-the-loop
concepts and repeatable test procedures.

## 👀 Concept visualisation

``` text
Sensor --> MCU / processor --> Decision logic
  ^              |                 |
  |              v                 v
Physical world  Memory          Actuator / radio
                 |
             Power limits
```

## 🏙️ Practical applications

-   Wearables and fitness devices.
-   Smart-home sensors.
-   Industrial monitoring.
-   Medical and environmental instrumentation.
-   Mobile apps that communicate with peripherals.

## 🧪 Practical labs

-   [ ] Read a sensor datasheet and document its interface.
-   [ ] Build a simulated sensor-reading program before using hardware.
-   [ ] Measure how sampling frequency affects power and responsiveness.
-   [ ] Create a simple Android app that reads an available device
    sensor.

## 🧩 Problems and exercises

-   [ ] Choose polling versus interrupts for a sensor.
-   [ ] Estimate memory use for a fixed-size data buffer.
-   [ ] Diagnose missed deadlines in a periodic task.
-   [ ] Design safe recovery after a communication timeout.

## 🧠 Engineering case study

A battery-powered environmental sensor reports intermittent readings and
drains its battery too quickly. Investigate sampling interval, sleep
states, communication retries, sensor noise and watchdog behaviour.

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

-   https://www.freertos.org/Documentation/00-Overview
-   https://docs.arduino.cc/
-   https://developer.android.com/develop/sensors-and-location/sensors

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
