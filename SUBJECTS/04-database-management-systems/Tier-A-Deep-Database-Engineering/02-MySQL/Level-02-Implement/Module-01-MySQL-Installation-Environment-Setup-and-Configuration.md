# 🍎 MYSQL L2 — MODULE 01
# MySQL Installation, Environment Setup and Configuration

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Mastery Level:** L2 — Implement  
**Module:** 01 of 05  
**Primary Technology:** MySQL Community Server  
**Primary Storage Engine:** InnoDB  
**Learning Mode:** Understand → Install → Configure → Connect → Verify → Troubleshoot

---

# 🧭 1. OUR MISSION

Imagine you have developed a university management application.

Your application needs to store:

- Student information.
- Teacher information.
- Courses.
- Examination results.
- Attendance.
- Payments.

Where will all this information live?

You need a database.

But a database is not simply a folder containing Excel-like files. It is managed by a software system called a **Database Management System (DBMS)**.

In this module, we will install and prepare MySQL so that our applications can communicate with it.

## 🎯 What will you achieve?

By the end of this module, you should be able to:

1. Explain the difference between MySQL Server and MySQL Client.
2. Install MySQL on Windows and Linux.
3. Understand the MySQL installation structure.
4. Start, stop and restart the server.
5. Understand MySQL configuration files.
6. Connect to MySQL through a command-line client.
7. Execute SQL statements.
8. Verify server configuration.
9. Understand ports, sockets and network connections.
10. Diagnose common installation and connection failures.

Our final target:

```text
YOUR COMPUTER
     │
     ▼
MYSQL INSTALLED
     │
     ▼
MYSQL SERVER RUNNING
     │
     ▼
MYSQL CLIENT CONNECTED
     │
     ▼
SQL COMMAND EXECUTED
     │
     ▼
RESULT VERIFIED
     │
     ▼
DEVELOPMENT ENVIRONMENT READY
```

---

# 🧠 2. FIRST UNDERSTAND WHAT WE ARE INSTALLING

Before installing anything, let's understand the components.

## 2.1 What is MySQL?

MySQL is a relational database management system.

It manages structured data using relational tables and SQL.

For example, imagine a student table:

| student_id | name | branch |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | IT |
| 103 | Priya | ECE |

MySQL manages this data and allows applications to:

- Insert records.
- Retrieve records.
- Update records.
- Delete records.
- Maintain relationships.
- Enforce constraints.
- Manage transactions.

But MySQL itself contains multiple components.

## 2.2 MySQL Server vs MySQL Client

This distinction is extremely important.

Imagine a restaurant. 🍽️

- The kitchen prepares food.
- The waiter receives your request.
- The customer communicates through the waiter.
- The kitchen performs the actual work.

Now map that to MySQL.

| Restaurant | MySQL |
|---|---|
| Kitchen | MySQL Server |
| Waiter | MySQL Client |
| Customer's order | SQL query |
| Prepared food | Query result |
| Restaurant communication | Client-server protocol |

### MySQL Server

The server is the actual database management process.

It:

- Accepts connections.
- Authenticates users.
- Processes SQL statements.
- Communicates with storage engines.
- Manages transactions.
- Reads and writes database data.
- Returns query results.

The server executable is commonly called:

```text
mysqld
```

### MySQL Client

A client is a program that communicates with the server.

Examples include:

- `mysql`
- MySQL Shell
- MySQL Workbench
- Python database connectors.
- Java JDBC applications.
- Node.js database drivers.

The command-line client is commonly called:

```text
mysql
```

### Important distinction

```text
mysql       = CLIENT PROGRAM
mysqld      = SERVER PROGRAM
```

Remember this distinction. It will save you from many installation and troubleshooting headaches.

---

# 🏗️ 3. UNDERSTANDING THE CLIENT-SERVER ARCHITECTURE

Let's imagine your application wants to retrieve student records.

It sends a request to MySQL.

```text
                 YOUR APPLICATION
                        │
                        │ SQL REQUEST
                        ▼
                MYSQL CLIENT / DRIVER
                        │
                        │ CONNECTION
                        ▼
                 MYSQL SERVER
                    mysqld
                        │
                        ▼
                 SQL PROCESSING
                        │
                        ▼
                 STORAGE ENGINE
                    INNODB
                        │
                        ▼
                  DATABASE DATA
                        │
                        ▼
                  QUERY RESULT
                        │
                        ▼
                 YOUR APPLICATION
```

The client and server are separate components, even when they run on the same computer.

## 3.1 Why separate client and server?

Because database applications do not always run on the same machine as their database.

Consider an online shopping application.

```text
       USER'S MOBILE PHONE
                │
                ▼
          SHOPPING APP
                │
                ▼
          APPLICATION API
                │
                ▼
          DATABASE SERVER
                │
                ▼
          MYSQL + INNODB
```

The user interacts with the mobile application.

The application server communicates with MySQL.

The database server manages the actual data.

This separation provides flexibility, security and scalability.

## 3.2 Can client and server run on the same machine?

Yes.

For development, you will commonly run both locally.

```text
              YOUR LAPTOP
                   │
          ┌────────┴────────┐
          ▼                 ▼
      MYSQL SERVER      MYSQL CLIENT
          │                 │
          └──── CONNECTION ─┘
```

This is called a local database environment.

## 3.3 Can they run on different machines?

Yes.

For example:

```text
             LAPTOP
                │
                │ TCP/IP
                ▼
          NETWORK ROUTER
                │
                ▼
          SERVER MACHINE
                │
                ▼
           MYSQL SERVER
```

This is a remote database connection.

You will understand the networking implications later in this module.

---

# 🧰 4. UNDERSTANDING MYSQL INSTALLATION COMPONENTS

When installing MySQL, you may encounter several components.

Let's understand what they do.

## 4.1 MySQL Community Server

This is the primary database server.

It provides:

- SQL processing.
- Database management.
- Storage-engine integration.
- Authentication.
- Transaction management.
- Server configuration.

This is the main component we need.

## 4.2 MySQL Client

The client allows us to communicate with the server.

Example:

```bash
mysql -u root -p
```

Here:

- `mysql` starts the client.
- `-u root` specifies the username.
- `-p` requests a password.

## 4.3 MySQL Workbench

MySQL Workbench is a graphical database development and administration tool.

It can help with:

- SQL development.
- Database connections.
- Schema visualisation.
- ER diagrams.
- Server administration.
- Query execution.

It is optional.

You should still learn the command-line client because professional database troubleshooting often requires terminal-level interaction.

## 4.4 MySQL Shell

MySQL Shell provides an advanced environment for interacting with MySQL.

It supports:

- SQL.
- JavaScript.
- Python.
- Administrative operations.
- MySQL ecosystem workflows.

Do not confuse MySQL Shell with the traditional `mysql` command-line client.

## 4.5 MySQL Utilities

Some useful tools include:

| Tool | Purpose |
|---|---|
| mysql | SQL command-line client |
| mysqld | Database server |
| mysqladmin | Server administration |
| mysqldump | Logical backup and export |
| mysqlimport | Data import |
| mysqlcheck | Table checking and maintenance operations |
| mysqlshow | Database and table information |
| mysqlsh | MySQL Shell |

Some utilities and capabilities depend on the MySQL version and installation package.

---

# 🖥️ 5. CHOOSING YOUR INSTALLATION ENVIRONMENT

We can install MySQL in different ways.

## 5.1 Native Windows Installation

MySQL runs directly as a Windows service.

Advantages:

- Native Windows integration.
- Easy service management.
- Convenient for Windows-based development.
- Direct access to installed tools.

## 5.2 Native Linux Installation

MySQL runs as a Linux service.

Advantages:

- Excellent development environment.
- Familiar server-management workflow.
- Useful for learning production-style administration.
- Easy integration with Linux development tools.

## 5.3 Docker Installation

MySQL runs inside a container.

Advantages:

- Isolation.
- Reproducible configuration.
- Easy environment recreation.
- Useful for testing different versions.

However, Docker introduces its own concepts:

- Containers.
- Images.
- Volumes.
- Container networking.
- Port mapping.

We will treat Docker as an alternative environment, not a prerequisite for basic MySQL learning.

## 5.4 Our environment strategy

We will use native installation for the primary learning path.

Docker can be explored after understanding the server and service-management fundamentals.

---

# 🪟 6. MYSQL INSTALLATION ON WINDOWS

Let's install MySQL on Windows.

## 6.1 Download the installer

Visit the official MySQL Community Downloads page:

https://dev.mysql.com/downloads/installer/

Choose the appropriate MySQL Installer package for your Windows environment.

The installer may provide different package sizes and installation options.

Follow the current official installer instructions.

## 6.2 Understand installation choices

The installer may offer different setup types.

Common categories include:

- Server only.
- Client only.
- Full installation.
- Custom installation.

For our learning environment, install at least:

1. MySQL Community Server.
2. MySQL command-line client.
3. MySQL Shell if available and desired.
4. MySQL Workbench if you want a graphical interface.

## 6.3 Server configuration

During installation, the configuration wizard may ask for:

- Server type.
- Networking configuration.
- Port.
- Authentication method.
- Root password.
- Windows service name.
- Startup configuration.

Let's understand each.

### Server type

This influences the initial server resource configuration.

For local learning, use a development-oriented configuration.

### Port

MySQL commonly uses TCP port:

```text
3306
```

Think of a port as a numbered entrance to a network service.

If your computer is a building, the IP address identifies the building and the port identifies a particular entrance.

### Authentication

The installer configures how accounts authenticate.

Use a strong password for the administrative account.

Do not reuse passwords from other services.

### Windows service

The installer may register MySQL as a Windows service.

A service can run in the background without requiring you to open the database application manually.

## 6.4 Verify installation

Open PowerShell.

Check whether the MySQL client is available:

```powershell
mysql --version
```

Expected output will contain a MySQL client version.

If PowerShell reports that `mysql` is not recognised, the executable may not be in PATH.

This does not automatically mean MySQL is not installed.

## 6.5 Understand PATH

PATH is an operating-system environment variable.

It tells the operating system where to search for executable programs.

Imagine:

```text
You type: mysql

Windows asks:
"Where is mysql.exe?"

PATH tells Windows:
"Check these directories."
```

If the MySQL executable directory is not included in PATH, you may need to:

- Use the full executable path.
- Add the appropriate MySQL `bin` directory to PATH.

Example path format:

```text
C:\Program Files\MySQL\MySQL Server 8.4\bin
```

The exact path depends on the installed version and configuration.

## 6.6 Check the Windows service

Open PowerShell:

```powershell
Get-Service *mysql*
```

This searches for services with MySQL in their names.

You may see a service named something like:

```text
MySQL84
```

The exact service name depends on the installation.

Check service status:

```powershell
Get-Service MySQL84
```

Start the service:

```powershell
Start-Service MySQL84
```

Stop the service:

```powershell
Stop-Service MySQL84
```

Restart the service:

```powershell
Restart-Service MySQL84
```

Replace `MySQL84` with your actual service name.

## 6.7 Connect to MySQL

Open PowerShell:

```powershell
mysql -u root -p
```

Enter the password when prompted.

If successful, you should see a MySQL prompt:

```text
mysql>
```

Congratulations.

Your client is communicating with the server.

---

# 🐧 7. MYSQL INSTALLATION ON ARCH LINUX

Since Arch Linux is a useful development environment, let's understand the installation process here too.

Important: MySQL packages and repository availability can change. Check the current package availability and official package documentation before installing.

## 7.1 Update your system

```bash
sudo pacman -Syu
```

This updates the package database and installed packages.

## 7.2 Search for available MySQL packages

```bash
pacman -Ss mysql
```

Inspect available packages and their descriptions.

If a suitable server package is available in your configured repositories, install it using pacman.

If it is not available, verify the current official MySQL Linux installation instructions or available compatible package alternatives.

Do not blindly install a similarly named package without checking whether it provides the actual MySQL server.

## 7.3 Initialise the data directory

The exact initialisation procedure depends on the installed package.

Some packages provide an initialisation script.

Others require the server initialisation utility.

For a manually managed MySQL installation, the general command is:

```bash
mysqld --initialize --user=mysql
```

This is an example of server initialisation, not a command to run blindly on an already initialised data directory.

Initialisation creates the system database structures and prepares the data directory.

Follow the installed package's instructions for:

- Data-directory location.
- Ownership.
- Permissions.
- Temporary root credentials.
- Initial security configuration.

## 7.4 Start MySQL service

If the installed package provides a systemd unit named `mysqld`, use:

```bash
sudo systemctl start mysqld
```

Check status:

```bash
systemctl status mysqld
```

Enable automatic startup:

```bash
sudo systemctl enable mysqld
```

Restart:

```bash
sudo systemctl restart mysqld
```

The actual service name is package-dependent.

Inspect available unit files if necessary:

```bash
systemctl list-unit-files | grep -i mysql
```

## 7.5 Check server process

```bash
ps aux | grep mysqld
```

This helps identify whether the server process is running.

## 7.6 Check listening port

```bash
ss -lntp
```

To inspect the usual MySQL TCP port:

```bash
ss -lntp | grep 3306
```

If the server listens on TCP port 3306, you should see a corresponding listening socket.

A server configured for socket-only local access may not show a TCP listener.

## 7.7 Connect

```bash
mysql -u root -p
```

Enter the configured password.

You should reach:

```text
mysql>
```

---

# 🔌 8. UNDERSTANDING MYSQL CONNECTIONS

Now let's understand what happens when you execute:

```bash
mysql -u root -p
```

A connection involves multiple steps.

## 8.1 Connection lifecycle

```text
          CLIENT STARTS
               │
               ▼
       CONNECTION REQUEST
               │
               ▼
       SERVER REACHABILITY
               │
               ▼
       HANDSHAKE PROCESS
               │
               ▼
       AUTHENTICATION
               │
               ▼
       PRIVILEGE CHECKS
               │
               ▼
       SESSION CREATED
               │
               ▼
         SQL EXECUTION
```

If one stage fails, the connection may fail.

Let's understand the stages.

### Stage 1 — Client starts

The client executable runs.

### Stage 2 — Connection request

The client attempts to contact the MySQL server.

### Stage 3 — Server reachability

The operating system and network stack determine whether the server can be reached through the selected connection method.

### Stage 4 — Handshake

The client and server exchange connection information.

### Stage 5 — Authentication

The server checks the supplied credentials using the account's configured authentication mechanism.

### Stage 6 — Privilege checks

The account's permissions determine which operations it may perform.

### Stage 7 — Session creation

A server session is established.

The client can now submit SQL statements.

---

# 🌐 9. UNDERSTANDING PORTS, IP ADDRESSES AND SOCKETS

This topic connects Database Management Systems with Computer Networks.

## 9.1 What is an IP address?

An IP address identifies a network interface or endpoint.

Examples:

```text
127.0.0.1
192.168.1.10
```

`127.0.0.1` is the IPv4 loopback address.

It refers to the local machine.

## 9.2 What is a port?

A port identifies a particular transport-layer endpoint on a machine.

MySQL commonly uses:

```text
3306
```

A TCP connection can be represented as:

```text
HOST + PORT
```

Example:

```text
127.0.0.1:3306
```

This means:

- Host: local machine.
- Port: 3306.

## 9.3 What is localhost?

`localhost` is a hostname that normally resolves to loopback addresses.

Depending on the system and client configuration, connecting to `localhost` may use a Unix socket or named pipe instead of TCP.

This distinction is important.

Compare:

```bash
mysql -h localhost -u root -p
```

and:

```bash
mysql -h 127.0.0.1 -u root -p
```

The first may use a local socket depending on the client and platform.

The second explicitly specifies an IPv4 address and normally uses TCP.

## 9.4 What is a Unix socket?

A Unix-domain socket is a local communication mechanism between processes.

It does not require communication through a TCP network port.

Example:

```text
MYSQL CLIENT
     │
     │ UNIX SOCKET
     ▼
MYSQL SERVER
```

On Linux, a socket path may resemble:

```text
/run/mysqld/mysqld.sock
```

The actual path is configuration-dependent.

## 9.5 Named pipes on Windows

Windows can support local named-pipe communication.

MySQL also supports Windows-specific connection mechanisms depending on configuration.

For beginner development, TCP connections are often easier to reason about because the same connection model works across local and remote systems.

---

# ⚙️ 10. MYSQL CONFIGURATION FILES

Now we enter an important server-administration concept.

Installing MySQL provides a working server.

Configuration determines how that server behaves.

Imagine buying a computer.

The hardware exists, but you still configure:

- Memory usage.
- Startup behaviour.
- Network settings.
- Storage locations.
- Security settings.

MySQL works similarly.

## 10.1 What is a configuration file?

A configuration file contains options that influence server or client behaviour.

Common configuration filenames include:

```text
my.cnf
my.ini
```

The actual filename and location depend on the operating system and installation.

## 10.2 Configuration file locations

Typical locations include:

| Environment | Common locations |
|---|---|
| Linux | `/etc/my.cnf` |
| Linux | `/etc/mysql/my.cnf` |
| Linux | `/etc/mysql/mysql.conf.d/mysqld.cnf` |
| Windows | Installation-specific `my.ini` |
| Custom | User-defined configuration paths |

Do not assume every installation uses the same path.

## 10.3 Configuration file structure

Example:

```ini
[mysqld]
port=3306
bind-address=127.0.0.1

[client]
port=3306
```

Understand the sections:

- `[mysqld]` contains server options.
- `[client]` contains common client options.

An option placed under the wrong section may not have the intended effect.

## 10.4 Important configuration parameters

### Port

```ini
port=3306
```

Defines the TCP port used by the server.

### Bind address

```ini
bind-address=127.0.0.1
```

Controls which local network interface the server listens on for TCP connections.

Binding to loopback restricts TCP listening to local connections.

Binding to a broader interface can expose the server to other machines and requires careful firewall and authentication configuration.

### Data directory

```ini
datadir=/var/lib/mysql
```

Specifies where database files are stored.

The actual path is installation-dependent.

### Character set

```ini
character-set-server=utf8mb4
```

Sets the server's default character set.

### Collation

```ini
collation-server=utf8mb4_0900_ai_ci
```

This is an example collation associated with MySQL 8.0.

Collation availability and defaults vary by version.

### Connection limit

```ini
max_connections=150
```

Controls the maximum permitted concurrent client connections, subject to server constraints and configuration.

### InnoDB buffer pool

```ini
innodb_buffer_pool_size=512M
```

Controls the size of the main InnoDB buffer pool.

Do not copy this value blindly.

Choose memory settings based on the available RAM and the machine's other workloads.

## 10.5 How does MySQL read configuration?

The server reads configuration options during startup.

Some settings can also be changed dynamically.

Others require a restart.

Therefore:

```text
EDIT CONFIGURATION
        │
        ▼
CHECK OPTION VALIDITY
        │
        ▼
RESTART IF REQUIRED
        │
        ▼
VERIFY EFFECTIVE VALUE
```

Never assume that editing a configuration file means the server has adopted the new setting.

## 10.6 Inspect server configuration

After connecting:

```sql
SHOW VARIABLES;
```

Inspect a particular variable:

```sql
SHOW VARIABLES LIKE 'port';
```

Inspect the data directory:

```sql
SHOW VARIABLES LIKE 'datadir';
```

Inspect character-set configuration:

```sql
SHOW VARIABLES LIKE 'character_set%';
```

Inspect connection limits:

```sql
SHOW VARIABLES LIKE 'max_connections';
```

## 10.7 Global and session variables

MySQL settings can have different scopes.

### Global scope

Affects server-wide configuration or the default for new sessions, depending on the variable.

### Session scope

Affects the current connection.

Example:

```sql
SELECT @@GLOBAL.max_connections;
```

And:

```sql
SELECT @@SESSION.sql_mode;
```

Not every variable supports both scopes.

Always inspect the variable's documentation.

---

# 🧪 11. YOUR FIRST MYSQL SESSION

Now let's perform our first proper database interaction.

Connect to MySQL:

```bash
mysql -u root -p
```

After authentication:

```text
mysql>
```

This prompt means you are inside the MySQL client.

## 11.1 Check server version

```sql
SELECT VERSION();
```

This returns the server version.

## 11.2 Check current user

```sql
SELECT CURRENT_USER();
```

This shows the MySQL account used for privilege checking.

## 11.3 Check connection identity

```sql
SELECT USER();
```

This returns the username and host information presented for the connection.

Note that `USER()` and `CURRENT_USER()` can return different values.

## 11.4 Check current database

```sql
SELECT DATABASE();
```

If no database has been selected, the result is NULL.

## 11.5 Check server uptime

```sql
SHOW GLOBAL STATUS LIKE 'Uptime';
```

This reports the server uptime in seconds.

## 11.6 Check the server port

```sql
SHOW VARIABLES LIKE 'port';
```

## 11.7 Check the storage engine

```sql
SHOW VARIABLES LIKE 'default_storage_engine';
```

## 11.8 Display available databases

```sql
SHOW DATABASES;
```

## 11.9 Execute a simple calculation

```sql
SELECT 10 + 20;
```

Expected result:

```text
30
```

Congratulations.

You have executed a SQL expression through the MySQL client and received a result from the server.

---

# 🗂️ 12. UNDERSTANDING THE MYSQL DATA DIRECTORY

A database server must persist data.

Persistence means information survives server restarts and, under suitable durability settings, system failures.

The MySQL data directory stores database-related files and system data.

Its actual structure depends on the MySQL version, configuration and storage engine.

## 12.1 What is the data directory?

It is the directory configured through the server's `datadir` option.

Check it:

```sql
SHOW VARIABLES LIKE 'datadir';
```

Example output might resemble:

```text
/var/lib/mysql/
```

Do not assume this exact path on every system.

## 12.2 What does it contain?

Depending on version and configuration, it can contain:

- System database files.
- User database files.
- InnoDB tablespaces.
- Redo logs.
- Undo-related storage.
- Metadata.
- Other server-managed files.

## 12.3 Why should you not manually edit these files?

Because MySQL manages their internal structure.

Manually changing or deleting files can cause:

- Data corruption.
- Inconsistent metadata.
- Server startup failures.
- Missing tables.
- Recovery problems.

Use SQL statements and supported administration utilities.

## 12.4 Database storage vs ordinary files

Think of the data directory as a machine-managed storage area.

```text
DATA DIRECTORY
      │
      ├── SYSTEM DATA
      │
      ├── USER DATABASE DATA
      │
      ├── INNODB STORAGE
      │
      ├── REDO LOGS
      │
      └── OTHER SERVER FILES
```

Do not treat it like an ordinary folder in which you can safely rename database files.

---

# 🔍 13. VERIFYING THE MYSQL SERVER

An engineer does not stop after installation.

We verify that the server is functioning correctly.

## 13.1 Verification checklist

| Test | What it verifies |
|---|---|
| Version query | Server responds |
| Current user | Authentication identity |
| Current database | Session context |
| SHOW DATABASES | Database visibility |
| Port variable | Server configuration |
| Data directory | Storage location |
| Uptime | Server activity |
| Simple SELECT | SQL execution |

## 13.2 Verification script

Execute:

```sql
SELECT VERSION();

SELECT CURRENT_USER();

SELECT USER();

SELECT DATABASE();

SHOW DATABASES;

SHOW VARIABLES LIKE 'port';

SHOW VARIABLES LIKE 'datadir';

SHOW GLOBAL STATUS LIKE 'Uptime';
```

Save the output in your laboratory notes.

## 13.3 What counts as a successful installation?

A successful installation requires more than the existence of an executable.

You should verify:

1. Server binaries exist.
2. The data directory is initialised.
3. The service starts successfully.
4. The client can connect.
5. Authentication works.
6. SQL statements execute.
7. The server returns correct results.

---

# 🚨 14. MYSQL TROUBLESHOOTING ENGINEERING

Now comes the fun part.

Real engineers do not work only when everything goes perfectly.

They investigate failures.

We will use a repeatable debugging process.

## The SCOPE method

```text
S — SYMPTOM
O — OBSERVE
C — CHECK
P — PINPOINT
E — EVALUATE
```

### S — Symptom

What exactly failed?

### O — Observe

What error message appeared?

### C — Check

Inspect service status, processes, ports and configuration.

### P — Pinpoint

Identify the actual cause.

### E — Evaluate

Apply a correction and verify the result.

---

## 14.1 Problem: mysql command not recognised

Example:

```text
'mysql' is not recognized as an internal or external command
```

Possible causes:

- MySQL client is not installed.
- PATH does not contain the client executable directory.
- Terminal was opened before PATH was updated.
- Incorrect executable location.

### Investigation

Windows:

```powershell
where.exe mysql
```

Linux:

```bash
which mysql
```

If the command cannot be found, inspect the installation directory and PATH.

### Important lesson

A missing client command does not prove the MySQL server is absent.

The client and server are separate components.

---

## 14.2 Problem: Connection refused

Example:

```text
ERROR 2003 (HY000): Can't connect to MySQL server
```

Possible causes:

- Server is stopped.
- Wrong port.
- Incorrect host.
- TCP listener is unavailable.
- Firewall restrictions.
- Network failure.

### Investigation on Windows

```powershell
Get-Service *mysql*
```

Check port:

```powershell
Test-NetConnection 127.0.0.1 -Port 3306
```

### Investigation on Linux

```bash
systemctl status mysqld
```

Check listener:

```bash
ss -lntp | grep 3306
```

Do not immediately reinstall MySQL.

Find out why the server is unreachable.

---

## 14.3 Problem: Access denied

Example:

```text
ERROR 1045 (28000): Access denied for user
```

Possible causes:

- Incorrect password.
- Incorrect username.
- Incorrect host component.
- Authentication mismatch.
- Account restrictions.
- Privilege configuration problems.

Remember:

```text
'username'@'host'
```

is the MySQL account identity.

The account `'aman'@'localhost'` is not automatically equivalent to `'aman'@'%'`.

Investigate the account configuration before changing authentication settings.

---

## 14.4 Problem: Port already in use

Example:

```text
Bind on TCP/IP port: Address already in use
```

Possible causes:

- Another MySQL instance is running.
- Another service uses port 3306.
- A previous server process did not terminate correctly.

Windows:

```powershell
netstat -ano | findstr :3306
```

Linux:

```bash
sudo ss -lntp | grep 3306
```

Identify the process before terminating anything.

Never kill an unknown process simply because it uses the port.

---

## 14.5 Problem: Server fails to start

Possible causes:

- Incorrect configuration.
- Data-directory permissions.
- Missing initialisation.
- Storage errors.
- Port conflict.
- Incompatible or damaged data files.

Check service logs.

Linux:

```bash
journalctl -u mysqld -n 100 --no-pager
```

Windows:

Inspect the MySQL error log and Windows Event Viewer.

The error log is one of the most important diagnostic sources.

---

# 🧪 15. PRACTICAL LABORATORY 01 — INSTALL AND VERIFY MYSQL

## Objective

Install MySQL and establish a working local connection.

## Requirements

- Windows or Linux computer.
- Internet connection for installation.
- MySQL Community Server.
- MySQL command-line client.

## Task A — Installation

Install the server and client.

Record:

- MySQL version.
- Installation location.
- Service name.
- Configuration file location.
- Data directory.

## Task B — Service management

Demonstrate:

- Start.
- Stop.
- Restart.
- Status inspection.

## Task C — Client connection

Connect using:

```bash
mysql -u root -p
```

## Task D — Server verification

Execute:

```sql
SELECT VERSION();

SELECT CURRENT_USER();

SELECT DATABASE();

SHOW DATABASES;
```

## Task E — Configuration inspection

Execute:

```sql
SHOW VARIABLES LIKE 'port';

SHOW VARIABLES LIKE 'datadir';

SHOW VARIABLES LIKE 'max_connections';
```

## Task F — Exit safely

```sql
exit;
```

## Expected outcome

A working MySQL server with a verified client connection.

---

# 🔬 16. PRACTICAL LABORATORY 02 — UNDERSTANDING THE CONNECTION PATH

## Objective

Understand how the MySQL client reaches the server.

### Experiment A — Default local connection

```bash
mysql -u root -p
```

### Experiment B — Explicit TCP connection

```bash
mysql --protocol=TCP -h 127.0.0.1 -P 3306 -u root -p
```

### Experiment C — Inspect connection details

After connecting:

```sql
status;
```

Observe:

- Connection type.
- Server version.
- User.
- Host.
- Database.

### Experiment D — Compare results

Write down:

- Whether both connections succeed.
- Which protocol was used.
- Whether the account configuration affects the result.
- Any differences in connection behaviour.

Do not assume both connection commands use identical transport mechanisms.

---

# 🧩 17. PRACTICAL LABORATORY 03 — CONFIGURATION EXPERIMENT

## Objective

Understand how configuration affects server behaviour.

### Step 1

Inspect the port:

```sql
SHOW VARIABLES LIKE 'port';
```

### Step 2

Inspect the connection limit:

```sql
SHOW VARIABLES LIKE 'max_connections';
```

### Step 3

Inspect the character set:

```sql
SHOW VARIABLES LIKE 'character_set_server';
```

### Step 4

Inspect the collation:

```sql
SHOW VARIABLES LIKE 'collation_server';
```

### Step 5

Document the observed values.

Do not change multiple settings simultaneously.

For this beginner lab, observation and verification are sufficient.

Later, we will perform controlled configuration modifications.

---

# 🧠 18. PRACTICAL LABORATORY 04 — FAILURE INVESTIGATION

## Objective

Learn to diagnose a connection problem.

Use a controlled test environment.

### Scenario

Your MySQL client cannot connect to the server.

Investigate in this order:

1. Does the MySQL client executable exist?
2. Is the MySQL server service running?
3. Is the expected port configured?
4. Is the server listening?
5. Are you using the correct host?
6. Are the credentials correct?
7. Is the account permitted to connect from that host?

Prepare a short incident report.

```text
INCIDENT REPORT

Problem:
MySQL connection failure.

Observed error:
[Record actual error]

Investigation:
[Record commands and observations]

Root cause:
[Identify the confirmed cause]

Correction:
[Describe the action taken]

Verification:
[Show evidence that the connection works]
```

Never write a guessed root cause.

A root cause must be supported by evidence.

---

# 🏛️ 19. MINI PROJECT — MYSQL ENVIRONMENT INVENTORY

Create a small technical report describing your MySQL installation.

Your report must contain:

## Environment information

- Operating system.
- MySQL version.
- Client version.
- Server version.
- Service name.
- Installation path.
- Configuration file path.
- Data directory.
- Server port.

## Connectivity information

- Connection method.
- Host.
- Account used.
- Connection result.

Do not include passwords or sensitive credentials.

## Server information

- Default storage engine.
- Server character set.
- Server collation.
- Maximum connections.
- Server uptime.

## Troubleshooting information

Document at least three potential or observed failures.

For each, include:

- Symptoms.
- Diagnostic steps.
- Root cause.
- Correction.
- Verification.

---

# 🎓 20. AKTU EXAMINATION CONNECTION

Although this module is implementation-focused, the concepts connect with database theory and practical examination questions.

## Short-answer questions

1. Define MySQL.
2. What is a database server?
3. Differentiate between MySQL Server and MySQL Client.
4. What is a database connection?
5. Define a database port.
6. What is the default MySQL TCP port commonly used?
7. What is a configuration file?
8. What is a database data directory?
9. What is the role of `mysqld`?
10. What is the purpose of the MySQL command-line client?

## Long-answer questions

1. Explain MySQL client-server architecture with a diagram.
2. Describe the steps involved in installing and configuring MySQL.
3. Explain the MySQL connection establishment process.
4. Discuss the role of MySQL configuration files.
5. Explain the difference between local socket and TCP connections.

## Practical examination questions

1. Write the command to connect to MySQL using a username and password prompt.
2. Write SQL statements to display server version and current user.
3. Explain how to inspect the MySQL server port.
4. Describe the steps to diagnose a server connection failure.
5. Explain the difference between server startup and client connection.

---

# 🧠 21. GATE-STYLE CONCEPTUAL QUESTIONS

### Question 1

Which component is responsible for accepting client connections and processing SQL statements?

A. MySQL Workbench  
B. MySQL Server  
C. SQL editor  
D. Operating-system shell

**Answer:** B — MySQL Server.

### Question 2

Which command is commonly used to connect to MySQL from a terminal?

A. `mysqld`  
B. `mysql`  
C. `mysqlserver`  
D. `sqlrun`

**Answer:** B — `mysql`.

### Question 3

What is the primary purpose of a port number?

A. Identify a database table.  
B. Identify a particular transport-layer service endpoint.  
C. Store a password.  
D. Identify a SQL statement.

**Answer:** B.

### Question 4

A MySQL client reports that the server refused the connection.

Which should be investigated first?

A. Table normalisation.  
B. Foreign-key design.  
C. Server availability and connection endpoint.  
D. SQL aggregation.

**Answer:** C.

### Question 5

Which statement is correct?

A. Every MySQL connection must use TCP.  
B. MySQL clients and servers must always run on different machines.  
C. A local MySQL client can communicate with a local server.  
D. MySQL Workbench is the database storage engine.

**Answer:** C.

---

# 🧩 22. KNOWLEDGE CHECK — TEST YOUR BRAIN

Try answering these without looking at the earlier sections.

1. What is the difference between `mysql` and `mysqld`?
2. Why does a MySQL application need a client driver?
3. What is the purpose of port 3306?
4. How is `localhost` different from explicitly using `127.0.0.1`?
5. What is a Unix-domain socket?
6. Why should you not manually modify MySQL data files?
7. What is the difference between a server configuration file and a SQL statement?
8. Why might MySQL be installed but the `mysql` command still fail?
9. What does an access-denied error tell you?
10. Why is service status important during troubleshooting?

## Challenge

Explain this complete sequence in your own words:

```text
APPLICATION
    │
    ▼
DATABASE DRIVER
    │
    ▼
CONNECTION REQUEST
    │
    ▼
MYSQL SERVER
    │
    ▼
AUTHENTICATION
    │
    ▼
SQL PROCESSING
    │
    ▼
QUERY RESULT
```

If you can explain every step without memorising the paragraph, you are building real understanding.

---

# 🏆 23. MODULE 01 MASTERY CHECKLIST

## Conceptual understanding

- [ ] I understand MySQL Server.
- [ ] I understand MySQL Client.
- [ ] I understand client-server architecture.
- [ ] I understand TCP/IP connections.
- [ ] I understand ports and sockets.
- [ ] I understand configuration files.
- [ ] I understand the data directory.

## Installation

- [ ] I installed MySQL Server.
- [ ] I installed a MySQL client.
- [ ] I verified the installation.
- [ ] I identified the service name.
- [ ] I identified the configuration file.

## Practical ability

- [ ] I started MySQL.
- [ ] I stopped MySQL.
- [ ] I restarted MySQL.
- [ ] I connected using the CLI.
- [ ] I executed SQL statements.
- [ ] I inspected server variables.
- [ ] I checked server uptime.

## Troubleshooting

- [ ] I can investigate a missing client command.
- [ ] I can investigate a connection refusal.
- [ ] I can investigate authentication failure.
- [ ] I can investigate a port conflict.
- [ ] I can inspect server logs.

## Engineering documentation

- [ ] I prepared an environment inventory.
- [ ] I documented connection details.
- [ ] I documented configuration.
- [ ] I documented troubleshooting findings.

---

# 🔗 24. KNOWLEDGE BRIDGE — WHAT COMES NEXT?

Now that MySQL is installed and running, we need to learn how to administer it properly.

A running server is not automatically a secure server.

Consider this:

```text
MYSQL SERVER
     │
     ├── Who can connect?
     │
     ├── Which accounts exist?
     │
     ├── What can each account access?
     │
     ├── Who can modify data?
     │
     └── Who has administrative permissions?
```

These questions lead us to Module 02.

## Next module

**Module 02 — MySQL Server Administration, Users, Security and Operational Management**

We will learn:

- Database account architecture.
- User creation and management.
- Authentication.
- Privileges.
- Roles.
- GRANT and REVOKE.
- Session management.
- Server variables.
- Security configuration.
- Operational monitoring.

---

# ❤️ FINAL MESSAGE

Bhai, aaj tumne sirf MySQL install karna nahi seekha. 😎

You learned how a database server exists as an operating-system process, how clients communicate with it, how network endpoints work and how engineers verify whether the database is actually operational.

Remember this:

**Installing software is a task. Building a reliable environment is engineering.** 🔧

And please, agar kabhi `mysql` command not recognised aaye, toh seedha reinstall mat kar dena. 😂

Pehle PATH check karna, server check karna, client check karna — engineer bano, panic button operator nahi. 🫡

**Module 01 objective: Build a working, verified and understandable MySQL environment.** 🚀
