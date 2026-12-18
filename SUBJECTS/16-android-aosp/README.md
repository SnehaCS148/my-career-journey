# Android & AOSP Engineering

> **An Android phone is a computer with a very ambitious app launcher.
> 📱**

## 🌷 What is this subject, and why should I care?

Android engineering spans applications, framework services, runtime,
hardware abstraction, vendor interfaces, kernel integration, security
and platform builds.

## 🧭 Prerequisites

Java/Kotlin, Linux command line, Git, OOP, OS and basic computer
architecture.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Android application foundations

Learn app components, Activity lifecycle, services, broadcast receivers,
content providers, intents, permissions, resources and Gradle builds.

### 2. Runtime and framework

Understand ART, application process startup, framework APIs, system
services, Binder IPC and how apps request platform capabilities.

### 3. Platform architecture

Study Android layers: apps, framework, Android Runtime/native libraries,
HAL and Linux kernel. Understand why hardware-specific code is separated
behind interfaces.

### 4. Build system and source tree

Learn AOSP repository structure, repo tool, manifests, build targets,
lunch configuration, Soong and build artefacts.

### 5. HAL, vendor and compatibility

Understand HAL interfaces, vendor implementation, Treble, VINTF and
compatibility requirements. Learn why proprietary vendor components can
constrain long-term device support.

### 6. Boot and update lifecycle

Study boot stages conceptually, partitions, boot images, verified boot,
OTA update concepts, recovery and update compatibility. Use official
device documentation and avoid experimenting on a primary device.

### 7. Security architecture

Learn app sandboxing, UID isolation, SELinux, permissions, verified
boot, signing and security patch delivery.

### 8. Testing and device maintenance

Explore CTS/VTS concepts, logs, bug reports, kernel/vendor dependencies,
device trees and the maintenance burden of supporting a device across
releases.

## 👀 Concept visualisation

``` text
Android apps
    |
Android Framework / system services
    |
ART + native libraries
    |
HAL interfaces <--> vendor implementations
    |
Linux kernel
    |
Device hardware
```

## 🏙️ Practical applications

-   Build Android apps and system utilities.
-   Investigate platform bugs using logs and source.
-   Understand custom ROM maintenance and compatibility.
-   Evaluate software longevity and device support.

## 🧪 Practical labs

-   [ ] Build a simple Kotlin app and inspect its lifecycle.
-   [ ] Use ADB to collect logs from a test device.
-   [ ] Trace an app-to-system-service interaction from
    documentation/source.
-   [ ] Build AOSP only after checking hardware, storage and host
    requirements.

## 🧩 Problems and exercises

-   [ ] Explain why an app process may be killed and recreated.
-   [ ] Diagnose a permission denial from logs.
-   [ ] Explain the role of HAL between framework and hardware.
-   [ ] Map a security update from source change to device release.

## 🧠 Engineering case study

A device has working hardware but cannot receive a newer Android
release. Investigate kernel support, vendor interfaces, proprietary
blobs, compatibility tests, build configuration and maintenance capacity
before concluding what blocks the update.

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

-   https://source.android.com/
-   https://developer.android.com/
-   https://code.fairphone.com/
-   https://lineageos.org/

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
