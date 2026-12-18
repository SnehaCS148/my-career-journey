# Computer Networks

> **Packets travel the world. Sometimes they take a scenic route. 🌐**

## 🌷 What is this subject, and why should I care?

Computer networks move data between devices using layered protocols.
Understanding the layers helps debug connectivity, latency, reliability
and security problems.

## 🧭 Prerequisites

Binary/hexadecimal basics, programming fundamentals and elementary
computer architecture.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Network models and encapsulation

Study OSI and TCP/IP models, protocol layering, encapsulation and
decapsulation. Each layer adds information needed by the next hop or
endpoint.

### 2. Physical and data-link layers

Understand signals, bandwidth, Ethernet frames, MAC addresses,
switching, ARP and error detection. Distinguish a local link from
end-to-end routing.

### 3. IP addressing and routing

Learn IPv4/IPv6, subnet masks, CIDR, private/public addresses, routing
tables, ICMP, NAT and the role of routers.

### 4. Transport layer

Compare TCP and UDP. Study ports, connection setup/teardown, sequence
numbers, acknowledgements, retransmission, flow control and congestion
control.

### 5. Application protocols

Understand DNS, DHCP, HTTP, HTTPS, SMTP and SSH. Learn request/response
semantics, headers, status codes, caching and name resolution.

### 6. TLS and network security

Study certificates, public-key cryptography at a high level, TLS
handshakes, trust chains, firewalls, proxies and common network threats.

### 7. Performance and operations

Measure latency, throughput, packet loss and jitter. Learn tracing,
packet capture, load balancing, CDNs and basic network troubleshooting.

## 👀 Concept visualisation

``` text
Browser
  | HTTP request
  v
TCP / QUIC transport
  | segments / streams
  v
IP routing
  | packets
  v
Link layer --> local network --> routers --> destination
```

## 🏙️ Practical applications

-   Video calls care about latency and jitter.
-   File downloads need reliable transfer and congestion control.
-   DNS maps human-readable names to network addresses.
-   CDNs move content closer to users.

## 🧪 Practical labs

-   [ ] Capture a DNS lookup and TCP handshake with Wireshark.
-   [ ] Use ping and traceroute to compare paths.
-   [ ] Write a basic TCP client/server and a UDP message sender.
-   [ ] Inspect HTTP headers with curl.
-   [ ] Calculate subnet ranges for sample CIDR blocks.

## 🧩 Problems and exercises

-   [ ] Given an IP and prefix, find network and host ranges.
-   [ ] Explain why TCP retransmits a lost segment.
-   [ ] Trace the DNS resolution sequence for a domain.
-   [ ] Diagnose whether a failure is DNS, routing, transport or
    application-level.

## 🧠 Engineering case study

A website works on mobile data but not on a campus network. Build a
layered diagnosis: DNS, route, firewall/proxy, TLS certificate and
application response. Record evidence at each layer.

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

-   https://www.cloudflare.com/learning/
-   https://www.wireshark.org/docs/
-   https://developer.mozilla.org/en-US/docs/Web/HTTP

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
