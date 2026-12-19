# 🌐 Chapter 24 — Networking Fundamentals for Developers, TCP/IP, DNS, Ports, Sockets, TLS & Network Debugging

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 24  
**Level:** Beginner → Intermediate → Advanced Engineering Practice  
**Career Connection:** Backend Engineering, Android Development, Linux Networking, Systems Programming & Open Source

---

# 🎯 1. Learning Objectives

After completing this chapter, you should be able to:

- 🧠 Understand computer networking fundamentals.
- 🌐 Understand network types and network communication.
- 🔗 Understand the OSI and TCP/IP models.
- 📡 Understand IP addresses and network interfaces.
- 🧭 Understand IPv4 and IPv6.
- 📍 Understand MAC addresses.
- 🚪 Understand ports and sockets.
- 📦 Understand TCP and UDP.
- 🔍 Understand DNS resolution.
- 🛣️ Understand routing and gateways.
- 🔐 Understand TLS and HTTPS.
- ⚙️ Understand HTTP communication over TCP.
- 🐍 Create basic network programs using Python sockets.
- 💻 Use Linux and Windows network diagnostic commands.
- 🧪 Debug common network failures.
- 📱 Understand Android network communication.
- 🚀 Understand networking in real software systems.

---

# 🧠 2. What Is Computer Networking?

Imagine two computers.

Computer A contains a file that Computer B needs.

How can Computer B receive that file?

The computers need a communication mechanism.

They need to exchange data through a network.

### Definition

A computer network is a collection of interconnected computing devices that communicate and exchange data using communication protocols.

In simple words:

**A computer network allows multiple devices to communicate and share information.**

## 2.1 Why Do We Need Networking?

Networking allows systems to:

- Exchange information.
- Access remote services.
- Share files.
- Communicate with databases.
- Access the internet.
- Use cloud infrastructure.
- Connect IoT devices.
- Support distributed applications.

## 2.2 Basic Network Communication

```text id="m4x7qa"
              Computer A
                  |
                  |
                  v
              Network
                  |
                  |
                  v
              Computer B
```

Computer A sends information.

The network transports the information.

Computer B receives and processes it.

## 2.3 Real-World Example

When you open a website:

1. Your browser needs the website's server address.
2. DNS helps resolve its domain name.
3. Your computer communicates with the destination.
4. A transport connection is established when required.
5. TLS protects HTTPS communication.
6. HTTP requests and responses exchange application data.
7. Your browser renders the received content.

Networking involves several layers working together.

---

# 🏢 3. Types of Computer Networks

Networks can be classified according to their geographical coverage and purpose.

## 3.1 PAN — Personal Area Network

A Personal Area Network connects devices around an individual.

Examples:

- Smartphone and smartwatch.
- Bluetooth headphones.
- Personal wireless peripherals.

## 3.2 LAN — Local Area Network

A Local Area Network connects devices within a limited geographical area.

Examples:

- College computer laboratory.
- Office network.
- Home Wi-Fi network.

## 3.3 MAN — Metropolitan Area Network

A Metropolitan Area Network connects networks across a city or metropolitan region.

## 3.4 WAN — Wide Area Network

A Wide Area Network connects networks across large geographical distances.

The internet is the most prominent example of a global interconnected network.

## 3.5 Comparison

| Network | Full Form | Coverage |
|---|---|---|
| PAN | Personal Area Network | Personal area |
| LAN | Local Area Network | Building or campus |
| MAN | Metropolitan Area Network | City |
| WAN | Wide Area Network | Large geographical area |

---

# 🧱 4. Network Architecture Models

Networking is complex.

To understand it, engineers organize communication responsibilities into layers.

Two important models are:

1. OSI Model.
2. TCP/IP Model.

## 4.1 OSI Model

OSI stands for **Open Systems Interconnection**.

It is a conceptual seven-layer networking model.

The seven layers are:

```text id="7q4pma"
          7. Application
                  |
          6. Presentation
                  |
           5. Session
                  |
           4. Transport
                  |
           3. Network
                  |
           2. Data Link
                  |
            1. Physical
```

## 4.2 Layer 1 — Physical Layer

The Physical Layer handles the transmission of raw bits over a physical medium.

Examples:

- Electrical signals.
- Radio signals.
- Optical signals.
- Cables.
- Physical connectors.

Its responsibilities include physical signaling and transmission characteristics.

## 4.3 Layer 2 — Data Link Layer

The Data Link Layer handles communication over a local link.

Responsibilities include:

- Frame transmission.
- MAC addressing.
- Link-level error detection.
- Media access mechanisms.

Examples of technologies:

- Ethernet.
- Wi-Fi link-layer communication.

## 4.4 Layer 3 — Network Layer

The Network Layer handles logical addressing and routing between networks.

Important protocol:

- IP.

Responsibilities include:

- IP addressing.
- Packet forwarding.
- Routing.

## 4.5 Layer 4 — Transport Layer

The Transport Layer provides communication between application endpoints.

Important protocols:

- TCP.
- UDP.

Responsibilities include:

- Port addressing.
- Transport communication.
- Reliability features in TCP.
- Flow control in TCP.

## 4.6 Layer 5 — Session Layer

The Session Layer represents session-related communication responsibilities in the OSI model.

Examples include:

- Session establishment.
- Session management.
- Session termination.

Real-world Internet protocols do not necessarily implement this as a separate layer.

## 4.7 Layer 6 — Presentation Layer

The Presentation Layer concerns data representation and transformation.

Examples:

- Character encoding.
- Data serialization.
- Data format conversion.
- Encryption-related representation functions.

In practical Internet stacks, these responsibilities are distributed across application protocols and libraries.

## 4.8 Layer 7 — Application Layer

The Application Layer provides network services used by applications.

Examples:

- HTTP.
- DNS.
- SMTP.
- SSH.

Applications use these protocols to communicate.

## 4.9 TCP/IP Model

The TCP/IP model is commonly represented using four layers.

```text id="l8w5rp"
          Application
               |
           Transport
               |
             Internet
               |
         Network Access
```

Some educational models use five layers by separating the physical and data-link responsibilities.

## 4.10 OSI vs TCP/IP

| OSI Model | TCP/IP Model |
|---|---|
| Seven layers | Commonly four layers |
| Conceptual reference model | Practical Internet architecture |
| Separates session and presentation | Groups these responsibilities into application layer |
| Separates physical and data link | Combines them in network access layer |

## 4.11 Why Layering Matters

Suppose a web application cannot connect to a server.

The problem may be:

- Physical connectivity.
- Wi-Fi configuration.
- IP routing.
- DNS resolution.
- TCP connection establishment.
- TLS negotiation.
- HTTP application behavior.

Layering helps isolate the problem.

---

# 📍 5. IP Addressing Fundamentals

IP stands for **Internet Protocol**.

IP provides logical addressing and packet delivery across interconnected networks.

An IP address identifies a network interface within an IP networking context.

## 5.1 What Is an IP Address?

An IP address is a numerical identifier assigned to a network interface.

It helps identify the source and destination of IP packets.

Example:

```text id="g0u7jw"
192.168.1.10
```

This is an IPv4 address.

## 5.2 IPv4

IPv4 uses a 32-bit address.

It is commonly written in dotted-decimal notation.

Example:

```text id="y21v7r"
192.168.1.100
```

An IPv4 address contains four decimal octets.

Each octet represents eight bits.

Example:

```text id="v6l1qq"
192       .168       .1        .100
11000000  .10101000  .00000001 .01100100
```

Total:

\[
4 \times 8 = 32 \text{ bits}
\]

## 5.3 IPv6

IPv6 uses a 128-bit address.

Example:

```text id="9j3jvq"
2001:db8:1234:5678::1
```

IPv6 provides a much larger address space than IPv4.

It also introduces other improvements to IP addressing and network operation.

## 5.4 IPv4 vs IPv6

| IPv4 | IPv6 |
|---|---|
| 32-bit | 128-bit |
| Dotted-decimal notation | Hexadecimal colon notation |
| Smaller address space | Much larger address space |
| Example: 192.168.1.10 | Example: 2001:db8::1 |

## 5.5 Public and Private IP Addresses

### Private IPv4 Addresses

Private IPv4 ranges include:

| Range | CIDR |
|---|---|
| 10.0.0.0 – 10.255.255.255 | 10.0.0.0/8 |
| 172.16.0.0 – 172.31.255.255 | 172.16.0.0/12 |
| 192.168.0.0 – 192.168.255.255 | 192.168.0.0/16 |

These addresses are commonly used inside private networks.

They are not globally routed as ordinary public IPv4 addresses.

### Public IP Addresses

Public IP addresses are globally routable under the applicable routing and address-allocation arrangements.

They are used for communication across the public internet.

## 5.6 Loopback Address

IPv4 loopback:

```text id="q9jvna"
127.0.0.1
```

IPv6 loopback:

```text id="c8u0la"
::1
```

Loopback refers to the local machine.

When a server listens on `127.0.0.1`, it is generally accessible only through the local loopback interface.

---

# 🧮 6. Subnetting and CIDR

Subnetting divides an IP network into smaller logical networks.

CIDR stands for **Classless Inter-Domain Routing**.

It uses prefix lengths to identify the network portion of an IP address.

## 6.1 Example

```text id="g9r3jw"
192.168.1.0/24
```

Here:

- `/24` means the first 24 bits form the network prefix.
- The remaining 8 bits identify addresses within the IPv4 subnet.

For a typical `/24` subnet:

- Network address: `192.168.1.0`
- Usable host addresses: `192.168.1.1` to `192.168.1.254`
- Broadcast address: `192.168.1.255`

This is the traditional subnet calculation for a normal IPv4 broadcast subnet.

## 6.2 Common Prefixes

| CIDR | Subnet Mask |
|---|---|
| /8 | 255.0.0.0 |
| /16 | 255.255.0.0 |
| /24 | 255.255.255.0 |
| /25 | 255.255.255.128 |
| /26 | 255.255.255.192 |
| /30 | 255.255.255.252 |

## 6.3 Why Subnetting Matters

Subnetting helps:

- Organize networks.
- Control address allocation.
- Separate network segments.
- Improve routing efficiency.
- Support network administration.

---

# 🪪 7. MAC Addresses

MAC stands for **Media Access Control**.

A MAC address is a link-layer address used by network interfaces in technologies such as Ethernet and Wi-Fi.

Example:

```text id="xq7n5b"
A4:5E:60:12:34:56
```

A typical Ethernet MAC address is 48 bits long.

## 7.1 IP vs MAC Address

| IP Address | MAC Address |
|---|---|
| Network-layer logical address | Data-link-layer address |
| Used for IP packet routing | Used for local-link frame delivery |
| Can change with network configuration | Often associated with a network interface |
| IPv4 is 32-bit | Common Ethernet MAC is 48-bit |

Modern devices may use randomized MAC addresses for privacy, especially on Wi-Fi networks.

## 7.2 ARP

ARP stands for **Address Resolution Protocol**.

In IPv4 local networks, ARP helps discover the link-layer address associated with an IPv4 address.

Example:

A computer wants to send an Ethernet frame to another device on the same local network.

It may use ARP to discover the destination MAC address.

## 7.3 IPv6 Neighbor Discovery

IPv6 uses Neighbor Discovery Protocol (NDP), which operates through ICMPv6.

It performs functions including neighbor address resolution and router discovery.

ARP is not used for IPv6.

---

# 🚪 8. Ports and Sockets

Understanding ports and sockets is essential for backend and systems programming.

## 8.1 What Is a Port?

A port is a 16-bit transport-layer number used to identify a communication endpoint on a host.

Port range:

\[
0 \text{ to } 65535
\]

Ports help the operating system deliver transport data to the appropriate application endpoint.

## 8.2 Common Ports

| Port | Protocol/Service |
|---|---|
| 20/21 | FTP data/control |
| 22 | SSH |
| 25 | SMTP |
| 53 | DNS |
| 80 | HTTP |
| 110 | POP3 |
| 143 | IMAP |
| 443 | HTTPS |
| 3306 | Common MySQL port |
| 5432 | Common PostgreSQL port |
| 6379 | Common Redis port |

These are conventional service ports, not guarantees that a service is actually running there.

## 8.3 Port Categories

| Range | Category |
|---|---|
| 0–1023 | Well-known ports |
| 1024–49151 | Registered ports |
| 49152–65535 | Dynamic/private ports |

## 8.4 What Is a Socket?

A socket is a software communication endpoint used by applications to send and receive data.

A network socket is commonly associated with:

- Address family.
- Socket type.
- Protocol.
- Local endpoint.
- Remote endpoint, when connected.

For TCP, a connection is identified by the source and destination IP addresses and ports, together with the transport protocol.

## 8.5 Socket Communication

```text id="b2v7xn"
          Client Application
                  |
                  v
             Client Socket
                  |
                  | Network
                  |
                  v
             Server Socket
                  |
                  v
          Server Application
```

## 8.6 Example

Suppose:

```text id="h9c6qd"
Client: 192.168.1.10:53000
Server: 203.0.113.20:443
```

The client uses a temporary local port to communicate with the server's HTTPS port.

The address `203.0.113.20` is from a documentation-only range and is used here as an example.

---

# 📦 9. TCP — Transmission Control Protocol

TCP stands for **Transmission Control Protocol**.

TCP is a connection-oriented transport protocol.

It provides a reliable, ordered byte stream between communicating endpoints.

## 9.1 TCP Characteristics

- Connection-oriented.
- Reliable delivery.
- Ordered byte stream.
- Error detection.
- Retransmission.
- Flow control.
- Congestion control.

## 9.2 TCP Three-Way Handshake

TCP establishes a connection using a three-way handshake.

```text id="l8v5pd"
          Client                 Server
             |                     |
             |------ SYN --------->|
             |                     |
             |<--- SYN + ACK ------|
             |                     |
             |------ ACK --------->|
             |                     |
             |                     |
             |   Connection Ready  |
```

### Step 1 — SYN

Client requests connection establishment.

### Step 2 — SYN-ACK

Server acknowledges the request and sends its own synchronization information.

### Step 3 — ACK

Client acknowledges the server's response.

The connection is established.

## 9.3 TCP Reliability

TCP uses sequence numbers, acknowledgements and retransmission mechanisms to provide reliable, ordered delivery.

If transmitted data is not acknowledged as expected, TCP may retransmit it.

## 9.4 Flow Control

Flow control prevents a sender from overwhelming the receiver.

TCP uses a receive window to communicate how much data the receiver can accept.

## 9.5 Congestion Control

Congestion control helps regulate traffic according to network conditions.

It aims to avoid overwhelming the network.

## 9.6 TCP Connection Termination

TCP commonly uses a four-segment exchange to close a connection gracefully.

```text id="c3q7nz"
          Client                 Server
             |                     |
             |------ FIN --------->|
             |<----- ACK ----------|
             |                     |
             |<----- FIN ----------|
             |------ ACK --------->|
             |                     |
             |   Connection Closed |
```

Actual packet sequences may vary depending on the state and implementation.

---

# ⚡ 10. UDP — User Datagram Protocol

UDP stands for **User Datagram Protocol**.

UDP is a connectionless transport protocol.

Unlike TCP, UDP does not provide built-in reliable, ordered delivery.

## 10.1 UDP Characteristics

- Connectionless.
- Low protocol overhead.
- No built-in retransmission.
- No built-in ordering guarantee.
- No built-in flow control.
- Supports datagram communication.

## 10.2 UDP Use Cases

UDP is commonly used in applications where low overhead or application-controlled delivery behavior is important.

Examples:

- DNS queries.
- Real-time media.
- Online games.
- Certain telemetry systems.
- QUIC transport.

## 10.3 TCP vs UDP

| TCP | UDP |
|---|---|
| Connection-oriented | Connectionless |
| Reliable ordered byte stream | Datagram delivery without built-in reliability |
| Retransmission mechanisms | No built-in retransmission |
| Flow and congestion control | No built-in TCP-style flow control |
| More protocol state | Less protocol overhead |
| Web traffic using HTTP/1.1 and HTTP/2 commonly uses TCP | DNS and real-time applications commonly use UDP |

**Important:** UDP is not automatically faster for every application. Performance depends on the application, network conditions and protocol requirements.

---

# 🧭 11. DNS — Domain Name System

DNS stands for **Domain Name System**.

DNS translates domain names into information such as IP addresses.

Humans generally prefer domain names.

Computers need network addresses for communication.

DNS helps connect the two.

## 11.1 Example

You enter:

```text id="c1s8pl"
example.com
```

Your system needs the relevant address information.

DNS resolution provides the answer.

## 11.2 DNS Resolution Process

```text id="j2r7qx"
          User Application
                 |
                 v
           DNS Resolver
                 |
                 v
           Root DNS Server
                 |
                 v
           TLD DNS Server
                 |
                 v
        Authoritative DNS Server
                 |
                 v
            DNS Response
                 |
                 v
           User Application
```

This illustrates a simplified recursive resolution process. In practice, caching and resolver behavior may eliminate some of these steps.

## 11.3 DNS Record Types

| Record | Purpose |
|---|---|
| A | Maps a hostname to an IPv4 address |
| AAAA | Maps a hostname to an IPv6 address |
| CNAME | Alias to another domain name |
| MX | Mail server information |
| NS | Authoritative name server |
| TXT | Text information |
| PTR | Reverse DNS lookup |
| SRV | Service location information |

## 11.4 DNS Caching

DNS responses can be cached.

Caching reduces repeated lookups and can improve performance.

DNS records commonly have a Time to Live (TTL), which controls how long a response may be cached.

## 11.5 DNS Troubleshooting

Linux:

```bash id="0x7jms"
dig example.com
```

Alternative:

```bash id="0j4w8x"
nslookup example.com
```

Windows PowerShell:

```powershell id="31i8sl"
Resolve-DnsName example.com
```

## 11.6 DNS Failure Example

Suppose an API server is running correctly, but clients cannot access:

```text id="a3p7ks"
api.example.com
```

The server may be healthy while DNS is returning an incorrect address or failing to resolve the domain.

This is why DNS should be checked separately from server availability.

---

# 🛣️ 12. Routing and Default Gateway

Routing determines how IP packets move between networks.

## 12.1 What Is a Router?

A router forwards IP packets between networks.

Example:

A home router connects a local network to an internet service provider.

## 12.2 What Is a Default Gateway?

A default gateway is the next-hop router used when a destination does not match a more specific route.

Example:

```text id="u4p8wm"
Computer
192.168.1.10
     |
     v
Router
192.168.1.1
     |
     v
Internet
```

The computer sends traffic for external networks to the configured gateway.

## 12.3 Routing Table

An operating system maintains a routing table.

It contains information used to determine where packets should be sent.

Linux:

```bash id="a0m4ke"
ip route
```

Windows:

```powershell id="g2k9fx"
route print
```

## 12.4 Why Routing Matters

If an application can communicate with devices on the same network but cannot access external servers, the routing configuration may be incorrect.

---

# 🔐 13. TLS — Transport Layer Security

TLS stands for **Transport Layer Security**.

TLS provides security for communication over networks.

HTTPS uses HTTP over TLS.

## 13.1 What Does TLS Provide?

TLS helps provide:

1. Confidentiality.
2. Integrity.
3. Authentication.

### Confidentiality

Protects communication from being read by unauthorized parties.

### Integrity

Helps detect unauthorized modification of transmitted data.

### Authentication

Allows the client to verify the server's identity through certificate validation.

## 13.2 TLS Certificate

A server commonly presents a digital certificate.

The certificate contains information such as:

- Subject identity.
- Public key.
- Issuer.
- Validity period.
- Digital signature.

The client validates the certificate according to its trust configuration and hostname requirements.

## 13.3 Simplified TLS Handshake

```text id="k2x8rp"
             Client
                |
                | ClientHello
                v
             Server
                |
                | ServerHello
                | Certificate
                | Key Exchange
                v
             Client
                |
                | Verification
                | Key Exchange
                v
        Secure Session Established
```

Modern TLS 1.3 handshakes use a specific message sequence and key-establishment process. The diagram above is conceptual.

## 13.4 TLS vs SSL

SSL is an older security protocol.

It has been deprecated.

Modern systems should use supported TLS versions.

## 13.5 Certificate Validation Problems

Common problems include:

- Expired certificate.
- Incorrect hostname.
- Untrusted certificate authority.
- Incomplete certificate chain.
- Incorrect device clock.

Never solve certificate errors by disabling certificate validation in production.

---

# 🧰 14. Network Diagnostic Commands

A software engineer should be comfortable diagnosing network problems.

Let's study important commands for Linux and Windows.

## 14.1 Check Network Interfaces

Linux:

```bash id="j7x9pa"
ip addr
```

Windows:

```powershell id="x8d0q2"
ipconfig
```

## 14.2 Check Routing

Linux:

```bash id="2h5l8z"
ip route
```

Windows:

```powershell id="0g8x7m"
route print
```

## 14.3 Test Connectivity

Linux and Windows:

```bash id="q8d2zm"
ping example.com
```

Ping uses ICMP Echo messages.

A failed ping does not necessarily mean that a server is unavailable because ICMP may be filtered.

## 14.4 Trace Network Path

Linux:

```bash id="r7p2mx"
traceroute example.com
```

Windows:

```powershell id="v5l8zk"
tracert example.com
```

These commands help examine the network path toward a destination.

Some intermediate routers may not respond to tracing probes.

## 14.5 Inspect Listening Ports

Linux:

```bash id="p8m2xq"
ss -tuln
```

Windows:

```powershell id="j3w7az"
netstat -ano
```

## 14.6 Inspect DNS

Linux:

```bash id="y2x6vr"
dig example.com
```

Windows:

```powershell id="q4n7mk"
Resolve-DnsName example.com
```

## 14.7 Inspect HTTP Requests

```bash id="x3k8pq"
curl -v https://example.com
```

This can display useful connection, TLS and HTTP details.

## 14.8 Check a TCP Port

Linux:

```bash id="b7q4nm"
nc -vz example.com 443
```

PowerShell:

```powershell id="k2m9xw"
Test-NetConnection example.com -Port 443
```

---

# 🐍 15. Socket Programming with Python

Socket programming allows applications to communicate over networks.

Python provides the built-in `socket` module.

We will create a basic TCP client-server application.

## 15.1 What Is a TCP Server?

A TCP server:

1. Creates a socket.
2. Binds to an address and port.
3. Listens for connections.
4. Accepts a client.
5. Exchanges data.
6. Closes the connection.

## 15.2 TCP Server Example

Create `server.py`:

```python id="z8k2pw"
import socket

HOST = "127.0.0.1"
PORT = 5000

with socket.socket(
    socket.AF_INET,
    socket.SOCK_STREAM
) as server:

    server.setsockopt(
        socket.SOL_SOCKET,
        socket.SO_REUSEADDR,
        1
    )

    server.bind((HOST, PORT))

    server.listen()

    print(f"Server listening on {HOST}:{PORT}")

    connection, address = server.accept()

    with connection:
        print("Connected by:", address)

        data = connection.recv(1024)

        print("Received:", data.decode())

        connection.sendall(
            b"Hello from server!"
        )
```

## 15.3 TCP Client Example

Create `client.py`:

```python id="p5m7xq"
import socket

HOST = "127.0.0.1"
PORT = 5000

with socket.socket(
    socket.AF_INET,
    socket.SOCK_STREAM
) as client:

    client.connect((HOST, PORT))

    client.sendall(
        b"Hello from client!"
    )

    response = client.recv(1024)

    print("Server response:", response.decode())
```

## 15.4 Run the Server

Terminal 1:

```bash id="j8w4zp"
python server.py
```

## 15.5 Run the Client

Terminal 2:

```bash id="m6q2xr"
python client.py
```

Expected client output:

```text id="k3p9mw"
Server response: Hello from server!
```

Expected server output:

```text id="w4q8zp"
Server listening on 127.0.0.1:5000
Connected by: ('127.0.0.1', ...)
Received: Hello from client!
```

## 15.6 Understand the Socket Parameters

```python id="x7m2pq"
socket.socket(
    socket.AF_INET,
    socket.SOCK_STREAM
)
```

### AF_INET

Selects the IPv4 address family.

### SOCK_STREAM

Creates a stream socket, commonly used with TCP.

### bind()

Associates the socket with a local address and port.

### listen()

Marks the socket as accepting incoming connections.

### accept()

Accepts an incoming connection.

### connect()

Connects a client socket to a server.

### sendall()

Sends the complete supplied buffer or raises an error.

### recv()

Receives data from the socket.

**Important:** TCP is a byte stream, not a message protocol. A single `sendall()` does not guarantee that the receiving application gets one complete matching message in a single `recv()` call. Real applications need message framing, such as length prefixes or delimiters, and must handle partial reads.

---

# ⚡ 16. UDP Socket Programming

UDP uses datagrams rather than a connection-oriented byte stream.

## 16.1 UDP Server

Create `udp_server.py`:

```python id="g3m7qx"
import socket

HOST = "127.0.0.1"
PORT = 5001

with socket.socket(
    socket.AF_INET,
    socket.SOCK_DGRAM
) as server:

    server.bind((HOST, PORT))

    print("UDP server running")

    data, address = server.recvfrom(1024)

    print("Received:", data.decode())

    server.sendto(
        b"Hello from UDP server!",
        address
    )
```

## 16.2 UDP Client

Create `udp_client.py`:

```python id="h5n8zx"
import socket

HOST = "127.0.0.1"
PORT = 5001

with socket.socket(
    socket.AF_INET,
    socket.SOCK_DGRAM
) as client:

    client.sendto(
        b"Hello UDP server!",
        (HOST, PORT)
    )

    response, address = client.recvfrom(1024)

    print(response.decode())
```

Run the server and client in separate terminals.

Unlike TCP, UDP does not establish a connection before sending the datagram.

---

# 📱 17. Networking in Android Applications

Android applications frequently communicate with remote systems.

Examples:

- Authentication.
- Messaging.
- Cloud synchronization.
- File uploads.
- Notifications.
- Data retrieval.

## 17.1 Android Network Architecture

```text id="t7p2mz"
              Android Application
                       |
                       v
                    ViewModel
                       |
                       v
                    Repository
                       |
                       v
                  HTTP Client
                       |
                       v
                    Network
                       |
                       v
                  Backend API
                       |
                       v
                    Database
```

## 17.2 Common Networking Libraries

### Retrofit

A type-safe HTTP client interface commonly used in Android applications.

### OkHttp

An HTTP client providing networking functionality such as connection management, interceptors and caching support.

### Ktor Client

A Kotlin-based asynchronous HTTP client.

## 17.3 Android Internet Permission

An application that needs internet access generally declares:

```xml id="h9q2xp"
<uses-permission android:name="android.permission.INTERNET" />
```

The permission belongs in the manifest.

It is a normal permission and does not require a runtime permission dialog.

## 17.4 Main Thread Consideration

Network operations should not block the Android main thread.

Use appropriate asynchronous programming mechanisms.

Examples:

- Kotlin Coroutines.
- Async APIs.
- Background execution mechanisms appropriate to the task.

## 17.5 Network Security

Android applications should:

- Use HTTPS.
- Validate server certificates.
- Protect authentication tokens.
- Avoid logging sensitive information.
- Handle network interruptions.
- Implement secure authentication flows.

Do not disable TLS certificate verification to make a development request succeed.

---

# 🐧 18. Linux Networking Fundamentals

Linux provides extensive networking capabilities.

These are important for backend and systems engineers.

## 18.1 Network Interfaces

View interfaces:

```bash id="k5m9xz"
ip link
```

View addresses:

```bash id="z7q3mw"
ip addr
```

## 18.2 Routing

```bash id="q9x2kp"
ip route
```

## 18.3 Network Connections

```bash id="n4w8zy"
ss -tuln
```

## 18.4 Firewall

Linux systems may use firewall frameworks such as:

- nftables.
- iptables.
- firewalld.
- UFW.

The available configuration depends on the distribution and system setup.

## 18.5 Network Namespaces

Linux network namespaces isolate networking resources.

Different namespaces can have separate:

- Network interfaces.
- Routing tables.
- Protocol stacks.
- Firewall rules.

They are important in container and systems infrastructure.

## 18.6 Why Network Namespaces Matter

Containers often use network namespaces to isolate their networking environments.

This helps multiple isolated workloads operate on the same host.

---

# 🧪 19. Network Debugging — A Professional Workflow

Network debugging should follow a systematic process.

Do not immediately assume that the API server is broken.

A failure can originate from multiple layers.

## 19.1 Scenario

Your application cannot connect to:

```text id="k6p2vx"
https://api.example.com
```

## 19.2 Step 1 — Check Local Connectivity

Linux:

```bash id="b5m7xz"
ip addr
```

Windows:

```powershell id="r8q2mw"
ipconfig
```

Verify that the network interface has an appropriate configuration.

## 19.3 Step 2 — Check the Gateway

Linux:

```bash id="n7x4pz"
ip route
```

Windows:

```powershell id="m2q8zx"
route print
```

Verify the default route.

## 19.4 Step 3 — Check DNS

Linux:

```bash id="q5w9xp"
dig api.example.com
```

Windows:

```powershell id="j4m8zx"
Resolve-DnsName api.example.com
```

If DNS fails, investigate the resolver and domain configuration.

## 19.5 Step 4 — Check Connectivity

```bash id="x8p2mw"
ping api.example.com
```

Remember that ping can fail even when HTTPS works because ICMP may be filtered.

## 19.6 Step 5 — Check TCP Port

Linux:

```bash id="p3k7xz"
nc -vz api.example.com 443
```

Windows:

```powershell id="w9m2qx"
Test-NetConnection api.example.com -Port 443
```

## 19.7 Step 6 — Check TLS and HTTP

```bash id="a7q5mx"
curl -v https://api.example.com
```

Inspect:

- DNS resolution.
- Connection establishment.
- TLS handshake.
- Certificate validation.
- HTTP status.
- Response headers.

## 19.8 Step 7 — Inspect Server Logs

If the request reaches the server, inspect:

- Application logs.
- Reverse proxy logs.
- Authentication logs.
- Database logs.
- Request identifiers.

## 19.9 Debugging Decision Tree

```text id="r5m8xz"
          API Request Fails
                  |
                  v
           Check Interface
                  |
                  v
           Check Routing
                  |
                  v
             Check DNS
                  |
                  v
           Check TCP Port
                  |
                  v
            Check TLS
                  |
                  v
           Check HTTP/API
                  |
                  v
           Inspect Backend
```

This is a practical troubleshooting sequence, not a requirement that every failure must be diagnosed in precisely this order.

---

# 🏢 20. Hypothetical Industry Reality Check

## Scenario: A Production Backend Becomes Unreachable

**Context:** A team operates an Android application connected to a backend API.

Suddenly, users report that the application cannot load their profiles.

The backend team initially suspects an application bug.

However, the application itself has not changed.

😟 The team begins investigating.

## 🔍 Step 1 — Identify Symptoms

- API requests time out.
- Some devices cannot resolve the domain.
- Existing connections occasionally succeed.
- Direct requests to the server's IP address behave differently from domain-based requests.

## 🧠 Step 2 — Investigate Network Layers

The team checks:

1. Local network connectivity.
2. IP routing.
3. DNS resolution.
4. TCP connectivity.
5. TLS negotiation.
6. HTTP responses.

## 🔬 Step 3 — Identify the Root Cause

The investigation discovers that the domain's DNS configuration points some clients to an incorrect server address.

The backend service itself is healthy.

This explains why requests using the incorrect address fail while requests reaching the correct server succeed.

## ⚙️ Step 4 — Correct the DNS Configuration

The team:

- Corrects the DNS record.
- Verifies authoritative DNS responses.
- Checks TTL behavior.
- Confirms the expected server address.
- Monitors resolver responses.

## 🧪 Step 5 — Verify the Fix

The team tests:

```bash
dig api.example.com
```

Then:

```bash
curl -v https://api.example.com
```

They verify:

- Correct address resolution.
- TCP connectivity.
- TLS certificate validity.
- Successful HTTP response.

## 📊 Step 6 — Improve Monitoring

The team adds checks for:

- DNS resolution.
- API availability.
- TLS certificate expiration.
- Response latency.
- Error rates.

### Engineering Trade-offs

| Improvement | Benefit | Cost |
|---|---|---|
| DNS monitoring | Earlier detection | Monitoring infrastructure |
| Health checks | Better availability visibility | Additional probes |
| TLS monitoring | Prevents certificate surprises | Certificate management |
| Structured logging | Easier diagnosis | Logging overhead |
| Network observability | Better root-cause analysis | Operational complexity |

### 🚀 Engineering Lesson

A failed API request does not necessarily mean the API code is defective.

Professional network debugging requires understanding the entire communication path.

---

# 🧪 21. Practical Lab — Build a Network Diagnostic Toolkit

Now create a simple Python program that checks basic network connectivity.

## Step 1 — Create Project

```bash id="q7m3xp"
mkdir network-diagnostic
cd network-diagnostic
```

## Step 2 — Create File

```text id="j5x9mz"
network-diagnostic/
│
└── network_check.py
```

## Step 3 — Write the Program

```python id="z4p8qw"
import socket
import time


HOST = "example.com"
PORT = 443


def check_dns(host):
    try:
        address = socket.gethostbyname(host)

        print("[DNS] Resolved:", address)

        return True

    except socket.gaierror as error:
        print("[DNS] Failed:", error)

        return False


def check_tcp(host, port):
    try:
        start = time.perf_counter()

        with socket.create_connection(
            (host, port),
            timeout=5
        ):
            elapsed = time.perf_counter() - start

            print("[TCP] Connection successful")

            print(
                f"[TCP] Connection time: {elapsed:.3f}s"
            )

            return True

    except OSError as error:
        print("[TCP] Connection failed:", error)

        return False


def main():
    print("Network Diagnostic Tool")

    dns_ok = check_dns(HOST)

    if dns_ok:
        check_tcp(HOST, PORT)


if __name__ == "__main__":
    main()
```

## Step 4 — Execute

```bash id="w3q8mz"
python network_check.py
```

The program:

1. Resolves the domain.
2. Obtains an IPv4 address.
3. Attempts a TCP connection to port 443.
4. Measures connection-establishment time.
5. Displays the result.

**Important limitation:** A successful TCP connection does not prove that HTTPS, TLS or the API itself is working. This lab checks only DNS resolution and TCP connectivity.

## Step 5 — Extend the Program

Add:

- IPv6 resolution.
- Configurable host.
- Configurable port.
- DNS timing.
- Multiple connection attempts.
- Structured output.
- Logging.
- Unit tests.

### Lab Completion Criteria

- [ ] Create the diagnostic program.
- [ ] Understand Python sockets.
- [ ] Perform DNS resolution.
- [ ] Establish a TCP connection.
- [ ] Handle connection errors.
- [ ] Measure connection time.
- [ ] Test with different hosts.
- [ ] Explain why TCP success does not guarantee HTTP success.
- [ ] Extend the tool with additional diagnostics.

---

# 🧩 22. Engineering Challenge — Debug an Android API Connection

Imagine your Android application cannot connect to its backend.

The application displays:

```text id="n6x2pw"
Unable to connect to server.
```

Investigate possible causes.

## Challenge A — Device Configuration

Check:

- Wi-Fi connection.
- Mobile data.
- IP address.
- Default gateway.
- DNS configuration.

## Challenge B — Domain Resolution

Determine whether:

```text id="g5q9mw"
api.example.com
```

resolves correctly.

## Challenge C — Port Connectivity

Determine whether the server accepts connections on port 443.

## Challenge D — TLS

Check:

- Certificate validity.
- Hostname matching.
- Certificate chain.
- Device clock.

## Challenge E — API Behavior

Check:

- HTTP status.
- Authentication.
- Authorization.
- Request body.
- Response format.

## Challenge F — Android Application

Investigate:

- Internet permission.
- Network security configuration.
- HTTP client timeouts.
- Request cancellation.
- Error handling.
- Main-thread blocking.

### Advanced Challenge

Explain how you would distinguish these failures:

1. DNS resolution failure.
2. TCP connection timeout.
3. TLS certificate validation failure.
4. HTTP 401 response.
5. HTTP 403 response.
6. HTTP 500 response.

Each failure occurs at a different stage of communication and needs a different debugging approach.

---

# 📝 23. AKTU Examination Preparation

## Important Short Questions

**Q1. Define computer network.**

A computer network is a collection of interconnected computing devices that communicate and exchange information.

**Q2. What is an IP address?**

An IP address is a logical network address used to identify an interface for IP communication.

**Q3. What is IPv4?**

IPv4 is an Internet Protocol version that uses 32-bit addresses.

**Q4. What is IPv6?**

IPv6 is an Internet Protocol version that uses 128-bit addresses.

**Q5. What is a MAC address?**

A MAC address is a link-layer address used by network interfaces for local network communication.

**Q6. Define DNS.**

DNS is a distributed naming system that provides information such as IP addresses for domain names.

**Q7. What is a port?**

A port is a 16-bit transport-layer number used to identify a communication endpoint on a host.

**Q8. Define socket.**

A socket is a software communication endpoint used by applications to send and receive data.

**Q9. What is TCP?**

TCP is a connection-oriented transport protocol that provides reliable and ordered byte-stream communication.

**Q10. What is UDP?**

UDP is a connectionless transport protocol that sends datagrams without built-in reliable, ordered delivery.

**Q11. What is TLS?**

TLS is a security protocol that provides confidentiality, integrity and authentication for network communication.

**Q12. What is a default gateway?**

A default gateway is the next-hop router used when a destination does not match a more specific route.

## Important Long-Answer Questions

1. Explain the types of computer networks.
2. Describe the OSI model with a diagram.
3. Explain the TCP/IP model.
4. Differentiate OSI and TCP/IP models.
5. Explain IPv4 and IPv6.
6. Discuss IP addressing and subnetting.
7. Differentiate IP and MAC addresses.
8. Explain ARP and IPv6 Neighbor Discovery.
9. Discuss ports and sockets.
10. Explain TCP and its three-way handshake.
11. Differentiate TCP and UDP.
12. Explain DNS resolution and record types.
13. Discuss routing and default gateways.
14. Explain TLS and HTTPS.
15. Describe network diagnostic commands.

## Interview Questions

1. What happens when you open a website?
2. What is the difference between TCP and UDP?
3. Why does TCP use a handshake?
4. What is the purpose of DNS?
5. What happens when DNS resolution fails?
6. What is the difference between an IP address and a MAC address?
7. What is a socket?
8. What is a port number?
9. What is the purpose of a default gateway?
10. How does TLS protect communication?
11. Why is HTTPS important?
12. What is the difference between a connection timeout and a read timeout?
13. Why can ping fail while HTTPS works?
14. How would you debug an Android network failure?
15. What is the difference between network-layer and transport-layer responsibilities?

---

# 🧠 24. Interactive Knowledge Check

Try answering these questions without reviewing the earlier sections. 😄

### Challenge 1 🌐

What is a computer network?

A. A single isolated program.  
B. Interconnected devices that exchange information.  
C. A programming language.  
D. A database table.

### Challenge 2 🧱

How many layers are in the OSI model?

A. 4  
B. 5  
C. 7  
D. 8

### Challenge 3 📍

What is the size of an IPv4 address?

A. 16 bits.  
B. 32 bits.  
C. 64 bits.  
D. 128 bits.

### Challenge 4 🪪

Which protocol resolves IPv4 addresses to MAC addresses on a local network?

A. DNS.  
B. ARP.  
C. HTTP.  
D. SMTP.

### Challenge 5 🚪

What is the port number size?

A. 8 bits.  
B. 16 bits.  
C. 32 bits.  
D. 128 bits.

### Challenge 6 📦

Which protocol provides a reliable, ordered byte stream?

A. UDP.  
B. TCP.  
C. IP only.  
D. ARP.

### Challenge 7 ⚡

Which protocol sends datagrams without built-in reliable delivery?

A. TCP.  
B. UDP.  
C. TLS.  
D. HTTP.

### Challenge 8 🧭

What is the main purpose of DNS?

A. Convert source code to machine code.  
B. Resolve domain names into network information.  
C. Encrypt database files.  
D. Allocate RAM.

### Challenge 9 🔐

What does TLS provide?

A. Confidentiality, integrity and authentication.  
B. Only file compression.  
C. Only IP addressing.  
D. Only routing.

### Challenge 10 🐍

Which Python module provides socket programming functionality?

A. math.  
B. socket.  
C. random.  
D. pathlib.

---

# 📚 25. Important Terminology

| Term | Meaning |
|---|---|
| Network | Interconnected devices communicating |
| PAN | Personal Area Network |
| LAN | Local Area Network |
| MAN | Metropolitan Area Network |
| WAN | Wide Area Network |
| OSI | Open Systems Interconnection |
| TCP/IP | Internet protocol architecture |
| IP | Internet Protocol |
| IPv4 | 32-bit Internet Protocol |
| IPv6 | 128-bit Internet Protocol |
| MAC | Media Access Control |
| ARP | Address Resolution Protocol |
| NDP | Neighbor Discovery Protocol |
| Port | Transport-layer endpoint identifier |
| Socket | Software communication endpoint |
| TCP | Transmission Control Protocol |
| UDP | User Datagram Protocol |
| DNS | Domain Name System |
| Router | Device forwarding packets between networks |
| Gateway | Network next-hop or entry point |
| Subnet | Logical subdivision of an IP network |
| CIDR | Classless Inter-Domain Routing |
| TLS | Transport Layer Security |
| HTTPS | HTTP over TLS |
| Handshake | Protocol exchange establishing communication parameters |
| Routing | Determining packet forwarding paths |
| Loopback | Local network interface for self-communication |
| NAT | Network Address Translation |
| TTL | Time To Live |

---

# 🛤️ 26. Career Connection — Android, Linux & Systems Engineering

## 🐧 Linux Networking

Linux networking knowledge is important for:

- System administration.
- Network configuration.
- Kernel networking.
- Firewall management.
- Container networking.
- Socket programming.
- Network debugging.

## 💻 C/C++ Systems Programming

Networking knowledge helps you understand:

- Socket APIs.
- TCP server development.
- UDP applications.
- Network protocol implementation.
- Connection management.
- Buffer handling.
- Concurrent network services.

## 📱 Android Engineering

Android developers must understand:

- HTTP communication.
- TLS certificate validation.
- Network permissions.
- DNS resolution.
- Request timeouts.
- Offline behavior.
- Secure token handling.

## 🌍 Open-Source Engineering

Networking knowledge helps with:

- Backend development.
- API debugging.
- Distributed systems.
- Network libraries.
- Linux networking tools.
- Android connectivity issues.

## 🎓 GSoC Preparation

Many open-source projects involve network communication.

You should be able to:

1. Understand a communication protocol.
2. Reproduce network failures.
3. Inspect request and response behavior.
4. Diagnose DNS and connection problems.
5. Read network-related logs.
6. Write automated network tests.
7. Explain security implications.

---

# 🏁 27. Chapter Completion Checklist

Before moving forward, verify that you can:

- [ ] Define computer networking.
- [ ] Differentiate PAN, LAN, MAN and WAN.
- [ ] Explain the OSI model.
- [ ] Explain the TCP/IP model.
- [ ] Differentiate OSI and TCP/IP.
- [ ] Understand IPv4.
- [ ] Understand IPv6.
- [ ] Explain public and private IPv4 addresses.
- [ ] Understand subnetting and CIDR.
- [ ] Differentiate IP and MAC addresses.
- [ ] Explain ARP.
- [ ] Understand ports.
- [ ] Understand sockets.
- [ ] Explain TCP.
- [ ] Explain TCP three-way handshake.
- [ ] Explain UDP.
- [ ] Differentiate TCP and UDP.
- [ ] Explain DNS resolution.
- [ ] Understand DNS record types.
- [ ] Explain routing and gateways.
- [ ] Understand TLS.
- [ ] Explain HTTPS.
- [ ] Use network diagnostic commands.
- [ ] Write a basic TCP server.
- [ ] Write a basic TCP client.
- [ ] Understand UDP socket programming.
- [ ] Debug common networking failures.
- [ ] Explain Android networking architecture.

---

# 🎓 Final Engineering Takeaway

When an application communicates with another computer, many networking components work together.

A successful request depends on:

- Correct addressing.
- Appropriate routing.
- Domain resolution.
- Transport communication.
- Application protocols.
- Security mechanisms.
- Correct server behavior.

Remember:

```text id="v5q2mx"
              Application
                   |
                   v
                 HTTP
                   |
                   v
                  TLS
                   |
                   v
                  TCP
                   |
                   v
                   IP
                   |
                   v
              Network Link
                   |
                   v
              Remote Server
```

This is a simplified view of a typical HTTPS communication stack using TCP. Other modern protocols, such as HTTP/3, use QUIC over UDP instead.

**A strong software engineer should not only know how to make an API request. They should understand what happens when that request travels through the network—and how to diagnose it when something goes wrong.** 🌐🐧🚀

---

## 📌 Module 08 Progress

**Chapter 24 completed.**

You have covered:

- Networking fundamentals.
- Network types.
- OSI and TCP/IP models.
- IPv4 and IPv6.
- Subnetting and CIDR.
- MAC addresses.
- ARP and NDP.
- Ports and sockets.
- TCP and UDP.
- DNS.
- Routing and gateways.
- TLS and HTTPS.
- Network diagnostic commands.
- Python socket programming.
- Android networking.
- Linux networking.
- Network debugging.

**Next Chapter: Chapter 25 — Shell Scripting, Bash Automation, PowerShell, Task Scheduling & Developer Workflow Automation.**
