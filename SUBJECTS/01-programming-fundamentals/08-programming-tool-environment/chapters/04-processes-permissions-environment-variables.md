# ⚙️ Chapter 04 — Processes, Permissions & Environment Variables

> 🚀 **Module 08:** Programming Tools & Environment  
> 🖥️ **Section 01:** Computer Systems & Development Environments  
> 📚 **Chapter:** 04 of 24  
> 🎯 **Objective:** Understand process and thread fundamentals, process identification, execution states, permissions, ownership, environment variables, PATH configuration, and process-management workflows across Linux and Windows.

---

# 📖 1. Introduction — What Happens When You Run an Application?

Imagine opening your terminal and executing:

```bash
python main.py
```

Your program starts running.

But what actually happens?

- The operating system creates an execution context.
- A process is established.
- Memory resources are assigned or mapped.
- The CPU executes instructions.
- The program accesses files and other resources.
- The process eventually terminates.

Now imagine another situation.

You execute:

```bash
sudo pacman -S git
```

The system asks for your password.

Why?

Because installing system software requires administrative privileges.

And one more situation:

```bash
python --version
```

Your terminal recognizes the command.

But how does it know where the Python executable is located?

The answer involves an environment variable called `PATH`.

🤔 **Think about it:** Processes, permissions, and environment variables may appear unrelated, but they work together to control how software executes inside an operating system.

Let's understand each concept.

---

# 🧠 2. What Is a Process?

## 2.1 Definition

A process is an instance of a program in execution.

A program is a passive collection of instructions, whereas a process is an active execution instance managed by the operating system.

### Program vs Process

| Program | Process |
|---|---|
| Passive set of instructions | Active execution instance |
| Usually stored as an executable file | Exists as an operating-system-managed entity |
| Does not execute by itself | Executes or waits for resources |
| Can exist without running | Has an execution lifecycle |
| Example: `firefox` executable | Running Firefox instance |

### Example

Suppose you have:

```text
calculator.exe
```

This is a program.

When you execute it, the operating system creates a process.

If you open the same application twice, multiple execution instances may exist.

```text
             PROGRAM
          calculator.exe
                |
       +--------+--------+
       |                 |
       v                 v
   PROCESS 1         PROCESS 2
```

😎 **Developer Insight:** A single executable can create multiple processes. Each process has its own operating-system-managed execution context.

## 2.2 What Does a Process Contain?

A process typically has:

- Process identifier (PID)
- Virtual address space
- One or more threads
- Execution state
- Open file descriptors or handles
- Security credentials
- Resource-management information

Conceptual representation:

```text
+----------------------------------+
|             PROCESS              |
+----------------------------------+
| Process ID (PID)                 |
| Process State                    |
| Virtual Address Space            |
|                                  |
|  +----------------------------+  |
|  |            CODE            |  |
|  +----------------------------+  |
|  |            DATA            |  |
|  +----------------------------+  |
|  |            HEAP            |  |
|  +----------------------------+  |
|  |            STACK           |  |
|  +----------------------------+  |
|                                  |
| Threads                          |
| Open File Descriptors            |
| Security Credentials             |
+----------------------------------+
```

The exact organization depends on the operating system and process implementation.

---

# ⚙️ 3. Process Identification — PID and PPID

Every process is associated with an identifier.

## 3.1 Process ID (PID)

A Process ID is a numeric identifier assigned to a process by the operating system.

Example:

```text
PID     COMMAND
1024    firefox
2048    python
3072    code
```

These are illustrative values.

## 3.2 Parent Process ID (PPID)

A Parent Process ID identifies the parent process associated with a process.

When a process creates another process, the newly created process is commonly called a child process.

Example:

```text
             PARENT PROCESS
                 PID 1000
                     |
             +-------+-------+
             |               |
             v               v
         CHILD 1          CHILD 2
         PID 1001         PID 1002
```

## 3.3 Linux Process Inspection

Display running processes:

```bash
ps aux
```

Display processes with their parent IDs:

```bash
ps -ef
```

Display a process tree:

```bash
pstree
```

Display a particular process:

```bash
ps -p 1234 -o pid,ppid,stat,comm
```

Replace `1234` with an actual PID.

Find a process by name:

```bash
pgrep -a firefox
```

## 3.4 Windows Process Inspection

Open PowerShell.

Display running processes:

```powershell
Get-Process
```

Find a process:

```powershell
Get-Process -Name chrome
```

Display process IDs:

```powershell
Get-Process | Select-Object ProcessName, Id
```

Inspect a process using its PID:

```powershell
Get-Process -Id 1234
```

---

# 🔄 4. Process Lifecycle and States

Processes change states throughout their execution.

A simplified process-state model contains:

1. New
2. Ready
3. Running
4. Waiting / Blocked
5. Terminated

## 4.1 New

The process is being created.

## 4.2 Ready

The process is prepared to execute but is waiting for CPU scheduling.

## 4.3 Running

The process is currently executing on a CPU.

## 4.4 Waiting / Blocked

The process is waiting for an event or resource.

Examples:

- Waiting for disk I/O.
- Waiting for network data.
- Waiting for synchronization.
- Waiting for another process.

## 4.5 Terminated

The process has completed or has been terminated.

### Process State Diagram

```text
             +---------+
             |   NEW   |
             +----+----+
                  |
                  v
             +---------+
       +---->|  READY  |<------+
       |     +----+----+       |
       |          |            |
       |      Scheduled        |
       |          |            |
       |          v            |
       |     +---------+       |
       |     | RUNNING |       |
       |     +----+----+       |
       |          |            |
       |       Waiting         |
       |          |            |
       |          v            |
       |     +---------+       |
       +-----| WAITING |-------+
             +---------+
                  |
                  v
             +----------+
             |TERMINATED|
             +----------+
```

This is a simplified conceptual model. Actual operating systems use more detailed states.

## 4.6 Linux Process States

Linux process listings can show state characters.

Example:

```bash
ps -eo pid,ppid,stat,comm
```

Common state indicators:

| State | Meaning |
|---|---|
| R | Running or runnable |
| S | Interruptible sleep |
| D | Uninterruptible sleep, commonly associated with I/O |
| T | Stopped |
| Z | Zombie |

🤔 **What is a zombie process?**

A zombie process is a terminated child process whose exit status has not yet been collected by its parent.

It has finished executing but still has a process-table entry.

The parent normally collects the exit status using a wait operation.

---

# 🧵 5. Process vs Thread

A process can contain multiple threads.

## 5.1 What Is a Thread?

A thread is an execution unit within a process.

Threads within the same process generally share:

- Virtual address space
- Heap memory
- Global data
- Open file descriptors and other process resources

Each thread maintains its own execution context, including:

- Stack
- CPU registers
- Instruction pointer
- Scheduling state

### Visual Representation

```text
              PROCESS
                 |
       +---------+---------+
       |         |         |
       v         v         v
    THREAD 1  THREAD 2  THREAD 3
       |         |         |
     Stack     Stack     Stack
       |         |         |
       +---------+---------+
                 |
          Shared Resources
                 |
          Heap / Global Data
```

## 5.2 Example: Web Browser

Imagine a browser handling:

- User-interface operations
- Network communication
- Background tasks
- Rendering

Different threads may perform different operations.

Actual modern browsers often use multiple processes as well as multiple threads.

## 5.3 Process vs Thread Comparison

| Feature | Process | Thread |
|---|---|---|
| Definition | Program execution instance | Execution unit within a process |
| Address space | Separate process address space | Shared within the process |
| Resource ownership | Owns process resources | Uses process resources |
| Creation overhead | Generally higher | Generally lower |
| Communication | Often requires IPC | Can use shared memory directly |
| Isolation | Generally stronger | Threads share process resources |
| Failure impact | Often isolated | Thread failures can affect the process |

## 5.4 Why Do We Need Threads?

Consider a program downloading multiple files.

A single-threaded program might download them sequentially.

A multithreaded implementation can perform multiple download tasks concurrently.

However, threads introduce challenges:

- Race conditions
- Deadlocks
- Synchronization
- Data consistency
- Resource contention

😎 **Engineering Insight:** Multithreading can improve responsiveness and concurrency, but it does not automatically make every program faster.

---

# 🔁 6. Context Switching and CPU Scheduling

## 6.1 What Is CPU Scheduling?

CPU scheduling is the operating-system activity of selecting which runnable thread or process receives CPU execution time.

The scheduler makes decisions based on scheduling policies and system conditions.

## 6.2 What Is Context Switching?

A context switch occurs when the CPU stops executing one thread or process and switches to another.

The operating system preserves the required execution state and restores the state of the next scheduled task.

### Example

```text
Time ----->

CPU:
+-----------+-----------+-----------+
| Process A | Process B | Process C |
+-----------+-----------+-----------+
```

The CPU switches between execution contexts.

## 6.3 Why Context Switching Matters

Without scheduling and context switching, multitasking systems would be much more limited.

Context switching enables:

- Multitasking
- Responsive applications
- Resource sharing
- Concurrent execution

However, switching has overhead.

😵 Excessive context switching can reduce performance because the CPU spends additional time managing execution transitions rather than performing useful application work.

---

# 🛠️ 7. Managing Processes in Linux

Now let's use real commands.

## 7.1 Display Processes

```bash
ps aux
```

## 7.2 Live Process Monitoring

```bash
top
```

Alternative:

```bash
htop
```

Install `htop` on Arch Linux:

```bash
sudo pacman -S htop
```

## 7.3 Start a Background Process

```bash
sleep 300 &
```

The `&` starts the command asynchronously in the shell.

Display jobs:

```bash
jobs
```

## 7.4 Bring a Job to the Foreground

```bash
fg
```

## 7.5 Stop a Process

Press:

```text
Ctrl + C
```

This sends an interrupt signal to the foreground process through the terminal.

## 7.6 Send a Signal Using kill

Find a process:

```bash
pgrep -a sleep
```

Then:

```bash
kill PID
```

Replace `PID` with the actual process ID.

The default signal is SIGTERM.

## 7.7 Forceful Termination

```bash
kill -9 PID
```

This sends SIGKILL.

⚠️ Use SIGKILL only when necessary. It does not allow the process to perform normal cleanup.

## 7.8 Common Linux Signals

| Signal | Number | Purpose |
|---|---:|---|
| SIGHUP | 1 | Hangup |
| SIGINT | 2 | Interrupt |
| SIGKILL | 9 | Forceful termination |
| SIGTERM | 15 | Request termination |
| SIGSTOP | 19 on common Linux architectures | Stop process |
| SIGCONT | 18 on common Linux architectures | Continue stopped process |

Signal numbers can vary across architectures.

## 7.9 Monitor Resource Usage

```bash
ps aux --sort=-%cpu | head
```

Find processes using the most CPU.

```bash
ps aux --sort=-%mem | head
```

Find processes using the most memory.

---

# 🪟 8. Managing Processes in Windows

PowerShell provides commands for process management.

## 8.1 List Processes

```powershell
Get-Process
```

## 8.2 Find a Process

```powershell
Get-Process -Name chrome
```

## 8.3 Start a Process

```powershell
Start-Process notepad
```

## 8.4 Stop a Process

```powershell
Stop-Process -Name notepad
```

## 8.5 Stop by PID

```powershell
Stop-Process -Id 1234
```

## 8.6 Inspect Process Information

```powershell
Get-Process | Select-Object ProcessName, Id, CPU, WorkingSet
```

## 8.7 Compare Linux and Windows Commands

| Operation | Linux | Windows PowerShell |
|---|---|---|
| List processes | `ps aux` | `Get-Process` |
| Find process | `pgrep` | `Get-Process -Name` |
| Monitor processes | `top` | `Get-Process` |
| Terminate process | `kill` | `Stop-Process` |
| Start process | Command / `&` | `Start-Process` |
| Process tree | `pstree` | Process parent information via CIM |

---

# 🔐 9. Understanding File Permissions

Now let's move to permissions.

An operating system must control which users and processes can access system resources.

Imagine a file contains:

```text
database_passwords.txt
```

Should every user be able to read it?

Obviously not.

This is why operating systems implement access-control mechanisms.

## 9.1 What Are File Permissions?

File permissions define which operations users or processes are allowed to perform on filesystem objects.

Common operations include:

- Read
- Write
- Execute

Linux traditionally uses an owner/group/others permission model for standard file permissions.

## 9.2 Three Permission Categories

### Owner

The user who owns the file.

### Group

The group associated with the file.

### Others

Users who are neither the owner nor members of the associated group.

### Example

```text
-rwxr-xr--
```

Breakdown:

```text
- | rwx | r-x | r--
    |      |     |
 Owner   Group Others
```

| Category | Permission |
|---|---|
| Owner | Read, Write, Execute |
| Group | Read, Execute |
| Others | Read only |

---

# 📊 10. Numeric Permission Representation

Linux permissions can be represented using numeric values.

| Permission | Value |
|---|---:|
| Read (`r`) | 4 |
| Write (`w`) | 2 |
| Execute (`x`) | 1 |

The values are added together.

### Examples

| Numeric Value | Binary Permission | Meaning |
|---|---|---|
| 7 | 111 | Read + Write + Execute |
| 6 | 110 | Read + Write |
| 5 | 101 | Read + Execute |
| 4 | 100 | Read only |
| 3 | 011 | Write + Execute |
| 2 | 010 | Write only |
| 1 | 001 | Execute only |
| 0 | 000 | No permission |

### Example: 755

```bash
chmod 755 script.sh
```

Breakdown:

```text
7 = Owner  = rwx
5 = Group  = r-x
5 = Others = r-x
```

### Example: 644

```bash
chmod 644 document.txt
```

Breakdown:

```text
6 = Owner  = rw-
4 = Group  = r--
4 = Others = r--
```

### Example: 600

```bash
chmod 600 secret.txt
```

Only the owner gets read and write permissions.

---

# 📁 11. File and Directory Permission Differences

One important detail: permissions have slightly different practical meanings for files and directories.

| Permission | File | Directory |
|---|---|---|
| Read (`r`) | Read file contents | List directory entries |
| Write (`w`) | Modify file contents | Create, delete, or rename entries, subject to other controls |
| Execute (`x`) | Execute the file if it is executable | Traverse/search the directory |

### Example

Suppose you have:

```text
project/
└── main.c
```

You might have permission to read `main.c` but still be unable to access it if you lack search/execute permission on a parent directory.

🤔 **Why?**

The operating system must traverse the directory hierarchy to reach the file.

This is an important detail when diagnosing permission problems.

---

# 🛠️ 12. Managing Linux Permissions

## 12.1 Inspect Permissions

```bash
ls -l
```

## 12.2 Change Permissions

```bash
chmod 755 script.sh
```

## 12.3 Symbolic Permission Changes

Add execute permission for the owner:

```bash
chmod u+x script.sh
```

Remove write permission from others:

```bash
chmod o-w document.txt
```

Add read permission for the group:

```bash
chmod g+r document.txt
```

### Permission Categories

| Symbol | Category |
|---|---|
| `u` | User / Owner |
| `g` | Group |
| `o` | Others |
| `a` | All |

## 12.4 Change Ownership

```bash
sudo chown aman:developers project.txt
```

This changes the owner and group.

## 12.5 Change Group

```bash
sudo chgrp developers project.txt
```

## 12.6 Inspect User Identity

```bash
whoami
```

```bash
id
```

## 12.7 Default Permissions and umask

The `umask` controls which permission bits are removed from the default permissions of newly created files and directories.

Inspect:

```bash
umask
```

Example:

```text
0022
```

A common conceptual example:

- Regular file base permissions: `666`
- Directory base permissions: `777`
- umask: `022`

Result:

- Files: `644`
- Directories: `755`

Actual creation modes also depend on the application and system behavior.

💡 **Remember:** umask removes permissions; it does not directly specify the final permission value.

---

# 🛡️ 13. Administrative Privileges and sudo

Linux provides administrative privileges through the root account and privilege-escalation mechanisms.

## 13.1 Root User

The root user is the traditional superuser account.

It has extensive privileges over the system.

## 13.2 sudo

`sudo` allows authorized users to execute commands with elevated privileges according to system configuration.

Example:

```bash
sudo pacman -S git
```

This executes the package-management command with administrative privileges.

## 13.3 Why Not Run Everything as Root?

Running every application with elevated privileges increases security risks.

A compromised application running with administrative privileges may cause significantly greater damage.

### Professional Practice

- Use normal user accounts for everyday work.
- Use `sudo` only when required.
- Verify commands before executing destructive operations.
- Avoid unnecessary recursive ownership and permission changes.

😎 **Engineering Insight:** Least privilege is a fundamental security principle: grant only the permissions required for a task.

---

# 🌍 14. What Are Environment Variables?

Now comes another extremely important development concept.

## 14.1 Definition

An environment variable is a named value provided to a process through its execution environment.

Environment variables are commonly used to configure applications without hardcoding every setting into source code.

Examples:

```text
PATH
HOME
USER
SHELL
TEMP
JAVA_HOME
```

### Example

Your application may need to know where a configuration directory is located.

Instead of hardcoding:

```python
config_path = "/home/aman/.config/myapp"
```

You can use an environment variable.

```python
import os

home = os.environ.get("HOME")

print(home)
```

This makes the application easier to configure across different environments.

## 14.2 Why Environment Variables Matter

They are commonly used for:

- Executable search paths
- Runtime configuration
- Application settings
- Development modes
- Temporary directories
- SDK locations
- API configuration
- Database connection settings

---

# 🔍 15. Important Environment Variables

## 15.1 Linux Environment Variables

| Variable | Purpose |
|---|---|
| `PATH` | Directories searched for executable commands |
| `HOME` | User's home directory |
| `USER` | Current username in common environments |
| `SHELL` | User's configured login shell |
| `PWD` | Current working directory in common shells |
| `LANG` | Locale configuration |
| `TMPDIR` | Temporary-directory location when configured |

## 15.2 Windows Environment Variables

| Variable | Purpose |
|---|---|
| `PATH` | Executable search directories |
| `USERPROFILE` | User profile directory |
| `USERNAME` | Current username |
| `TEMP` | Temporary directory |
| `SystemRoot` | Windows system directory |
| `JAVA_HOME` | Java installation location when configured |
| `APPDATA` | User roaming application data directory |

Not every application relies on every variable.

---

# 💻 16. Working with Environment Variables in Linux

## 16.1 Display an Environment Variable

```bash
echo $HOME
```

Display PATH:

```bash
echo $PATH
```

Display all environment variables:

```bash
printenv
```

Or:

```bash
env
```

## 16.2 Create a Temporary Environment Variable

```bash
export PROJECT_NAME="Companion OS"
```

Read it:

```bash
echo "$PROJECT_NAME"
```

This variable is available to the current shell and processes launched from it.

## 16.3 Remove an Environment Variable

```bash
unset PROJECT_NAME
```

## 16.4 Set a Variable for One Command

```bash
PROJECT_MODE=development python main.py
```

The variable is supplied to that command's environment without permanently changing the shell environment.

## 16.5 Inspect Environment Variables in Python

```python
import os

print(os.environ.get("HOME"))
```

Get a variable with a default value:

```python
import os

mode = os.environ.get("APP_MODE", "production")

print(mode)
```

## 16.6 Environment Variables in C

```c
#include <stdio.h>
#include <stdlib.h>

int main() {
    const char *home = getenv("HOME");

    if (home != NULL) {
        printf("Home directory: %s\n", home);
    } else {
        printf("HOME is not defined\n");
    }

    return 0;
}
```

Compile:

```bash
gcc main.c -o main
```

Execute:

```bash
./main
```

---

# 🪟 17. Working with Environment Variables in Windows

Open PowerShell.

## 17.1 Display an Environment Variable

```powershell
$env:USERPROFILE
```

Display PATH:

```powershell
$env:PATH
```

Display all environment variables:

```powershell
Get-ChildItem Env:
```

## 17.2 Create a Temporary Environment Variable

```powershell
$env:PROJECT_NAME = "Companion OS"
```

Display:

```powershell
$env:PROJECT_NAME
```

## 17.3 Remove a Variable

```powershell
Remove-Item Env:PROJECT_NAME
```

## 17.4 Set a Persistent User Environment Variable

```powershell
[Environment]::SetEnvironmentVariable(
    "PROJECT_NAME",
    "Companion OS",
    "User"
)
```

A newly started process or shell can read the updated user environment.

Existing processes generally do not automatically receive environment-variable changes made elsewhere.

## 17.5 Inspect Environment Variables in Python

```python
import os

print(os.environ.get("USERPROFILE"))
```

---

# 🧭 18. Understanding PATH

This is one of the most important environment variables for developers.

## 18.1 What Is PATH?

`PATH` is an environment variable containing a list of directories that a command interpreter or process-launching mechanism searches when resolving executable commands by name.

Imagine executing:

```bash
python
```

Your terminal needs to locate the Python executable.

It searches directories listed in PATH.

### Conceptual Example

```text
PATH=
/usr/local/bin:
/usr/bin:
/bin
```

When you execute:

```bash
python
```

The shell searches these directories in order for an executable named `python`.

If it finds a suitable executable, it can launch it.

## 18.2 PATH Search Diagram

```text
       USER ENTERS COMMAND
              |
              v
          python
              |
              v
       READ PATH VARIABLE
              |
              v
       +--------------+
       | /usr/local/bin|
       +------+-------+
              |
          Not Found
              |
              v
       +--------------+
       | /usr/bin     |
       +------+-------+
              |
          Found!
              |
              v
       EXECUTE PROGRAM
```

This is a simplified representation of shell command lookup.

Shell functions, aliases, built-ins, command hashing, and other lookup rules can also affect command resolution.

## 18.3 Inspect PATH in Linux

```bash
echo "$PATH"
```

Display one directory per line:

```bash
printf '%s\n' "${PATH//:/$'\n'}"
```

Inspect the location of a command:

```bash
command -v python
```

Or:

```bash
which python
```

`command -v` is generally preferable when checking shell command resolution.

## 18.4 Inspect PATH in Windows

```powershell
$env:PATH -split ';'
```

Find an executable:

```powershell
Get-Command python
```

---

# ⚙️ 19. Configuring PATH in Linux

Suppose you install a development tool at:

```text
/home/aman/tools/mycompiler/bin
```

But the terminal cannot find it.

You can add the directory to PATH.

## 19.1 Temporary Configuration

```bash
export PATH="$PATH:$HOME/tools/mycompiler/bin"
```

Now check:

```bash
echo "$PATH"
```

## 19.2 Persistent Configuration

For Bash, you can add the following to `~/.bashrc`:

```bash
export PATH="$PATH:$HOME/tools/mycompiler/bin"
```

For Fish, use:

```fish
fish_add_path $HOME/tools/mycompiler/bin
```

Then open a new shell or reload the relevant configuration.

### Important Fish Note

Fish does not use Bash's configuration syntax.

This is incorrect in Fish:

```bash
export PATH="$PATH:/some/path"
```

Use Fish-native configuration commands instead.

😎 **Developer Insight:** Different shells have different syntax and configuration systems. Always identify your active shell before editing configuration files.

## 19.3 Common PATH Mistakes

### Mistake 1 — Replacing PATH Accidentally

Incorrect:

```bash
export PATH="/home/aman/tools"
```

This removes previously configured directories from the shell's PATH.

Potential result:

```text
bash: ls: command not found
```

Correct:

```bash
export PATH="$PATH:/home/aman/tools"
```

### Mistake 2 — Adding an Executable Instead of Its Directory

Incorrect:

```bash
export PATH="$PATH:/home/aman/tools/compiler"
```

If `compiler` is the executable file, the PATH entry should usually be its containing directory.

Correct:

```bash
export PATH="$PATH:/home/aman/tools"
```

### Mistake 3 — Incorrect Separator

Linux uses:

```text
:
```

Windows uses:

```text
;
```

---

# 🧪 20. Practical Lab — Environment Configuration

Let's build a small experiment.

## Lab 01 — Linux Environment Variables

Execute:

```bash
echo "$HOME"
echo "$USER"
echo "$SHELL"
echo "$PATH"
```

Create a variable:

```bash
export MY_PROJECT="DHritii"
```

Read it:

```bash
echo "$MY_PROJECT"
```

Remove it:

```bash
unset MY_PROJECT
```

Verify:

```bash
echo "$MY_PROJECT"
```

## Lab 02 — Windows Environment Variables

Execute:

```powershell
$env:USERPROFILE
$env:USERNAME
$env:PATH
```

Create:

```powershell
$env:MY_PROJECT = "DHritii"
```

Read:

```powershell
$env:MY_PROJECT
```

Remove:

```powershell
Remove-Item Env:MY_PROJECT
```

## Lab 03 — Process Investigation

Linux:

```bash
sleep 300 &
```

Find the process:

```bash
pgrep -a sleep
```

Inspect it:

```bash
ps -p PID -o pid,ppid,stat,comm
```

Terminate it:

```bash
kill PID
```

Replace `PID` with the actual identifier.

## Lab 04 — PATH Investigation

Linux:

```bash
command -v gcc
command -v python
command -v git
```

Windows:

```powershell
Get-Command gcc
Get-Command python
Get-Command git
```

Record the executable paths.

## Lab 05 — Permission Investigation

Create:

```bash
echo '#!/bin/bash' > test.sh
echo 'echo "Hello Developer"' >> test.sh
```

Inspect:

```bash
ls -l test.sh
```

Add execute permission:

```bash
chmod u+x test.sh
```

Execute:

```bash
./test.sh
```

---

# 🏢 21. Hypothetical Industry Reality Check

> ⚠️ This is a hypothetical engineering scenario for practical learning.

## Scenario: A Development Tool Works on One Machine but Not Another

Imagine you're working on a software project.

Your teammate executes:

```bash
gcc --version
```

It works perfectly.

You execute the same command:

```bash
gcc --version
```

But your terminal reports:

```text
bash: gcc: command not found
```

😱 What's happening?

Both machines may have similar hardware, but their development environments differ.

## 21.1 Problem Identification

Potential causes:

1. GCC is not installed.
2. GCC is installed but missing from PATH.
3. The shell has stale command lookup information.
4. The executable directory is incorrectly configured.
5. The user environment is incomplete.

## 21.2 Root-Cause Investigation

First:

```bash
command -v gcc
```

Then:

```bash
echo "$PATH"
```

Check the compiler package on Arch Linux:

```bash
pacman -Q gcc
```

Check common compiler locations:

```bash
ls -l /usr/bin/gcc
```

## 21.3 Possible Solution

If GCC is not installed:

```bash
sudo pacman -S gcc
```

If it is installed but the expected executable directory is missing from PATH, correct the shell configuration.

Then verify:

```bash
gcc --version
```

## 21.4 Testing

Verify:

- GCC is discoverable.
- The compiler launches.
- A sample C program compiles.
- The resulting executable runs.
- The configuration survives a new terminal session.

## 21.5 Trade-offs

| Solution | Benefit | Trade-off |
|---|---|---|
| System package installation | Standard system integration | Requires administrative privileges |
| PATH configuration | Makes tools discoverable | Incorrect configuration can break command lookup |
| Project-local tools | Better project isolation | More setup and maintenance |
| Environment documentation | Easier team onboarding | Must be maintained |

## 21.6 Career Connection

This situation is relevant to:

- Linux systems engineering
- Android platform development
- Build engineering
- C/C++ development
- Open-source collaboration

🚀 **Engineering Lesson:** Before debugging source code, verify that the required process, permissions, executable, and environment configuration are correct.

---

# 🧩 22. Important Technical Terminology

| Term | Meaning |
|---|---|
| Process | Instance of a program in execution |
| PID | Process Identifier |
| PPID | Parent Process Identifier |
| Thread | Execution unit within a process |
| Scheduler | Selects runnable tasks for CPU execution |
| Context Switch | Transition between execution contexts |
| Zombie Process | Terminated child awaiting status collection |
| Foreground Process | Process associated with the shell's foreground job |
| Background Process | Process running without occupying the shell's foreground job |
| Signal | Mechanism for notifying or controlling processes |
| Permission | Rule controlling access to a resource |
| Owner | User associated with a filesystem object |
| Group | Group associated with a filesystem object |
| Root | Linux superuser account |
| sudo | Privilege-escalation command |
| umask | Controls permissions removed from default creation modes |
| Environment Variable | Named value supplied through a process environment |
| PATH | Environment variable containing executable search directories |
| CWD | Current Working Directory |
| Export | Makes a shell variable available to child processes in compatible shells |

---

# ⚖️ 23. Engineering Trade-offs & Security Considerations

### Process Isolation vs Resource Overhead

Separate processes provide stronger isolation but generally consume additional resources.

### Multithreading vs Synchronization Complexity

Threads enable concurrent work but introduce shared-state problems.

### Administrative Privileges vs Security

Elevated permissions allow system administration but increase the consequences of mistakes.

### Global Configuration vs Project Isolation

Global PATH changes simplify access to tools but can cause conflicts between versions.

### Environment Variables vs Hardcoded Configuration

Environment variables improve flexibility, but configuration must be validated and sensitive values must be protected.

### Process Termination vs Graceful Cleanup

SIGTERM gives applications an opportunity to clean up. SIGKILL forces termination without normal cleanup.

💡 **Engineering Principle:** Reliable systems require deliberate control over execution, access permissions, and configuration.

---

# 🎯 24. Knowledge Check

Try answering independently.

## Part A — Conceptual Questions

1. What is a process?
2. What is the difference between a program and a process?
3. What are PID and PPID?
4. What is a thread?
5. What is a context switch?
6. What is a zombie process?
7. What are file permissions?
8. What are owner, group, and others?
9. What is the purpose of sudo?
10. What is an environment variable?
11. What is PATH?
12. What is umask?

## Part B — Technical Questions

1. Explain the process lifecycle.
2. Compare processes and threads.
3. Explain CPU scheduling and context switching.
4. Explain Linux process states.
5. Explain numeric Linux permissions.
6. Compare file and directory permissions.
7. Explain how environment variables are inherited by child processes.
8. Explain how PATH helps resolve executable commands.
9. Compare temporary and persistent environment-variable configuration.
10. Explain why running everything as root is dangerous.

## Part C — Interview Questions

1. What happens internally when you execute a command in Linux?
2. How does an operating system identify processes?
3. What is the difference between SIGTERM and SIGKILL?
4. Why are threads generally cheaper to create than processes?
5. Can a process have multiple threads?
6. Why does a program sometimes report permission denied?
7. What happens when you modify PATH?
8. Why might an environment variable be available in one terminal but unavailable in another?
9. What is the difference between an environment variable and a shell variable?
10. How would you diagnose a command-not-found error?

---

# 🐛 25. Debugging & Critical Thinking Challenges

## Challenge 01 — Command Not Found

You execute:

```bash
python --version
```

The terminal reports:

```text
bash: python: command not found
```

🤔 Is Python missing, or is the PATH configuration incorrect?

Explain how you would distinguish these situations.

## Challenge 02 — Permission Denied

You execute:

```bash
./build.sh
```

But the system reports:

```text
Permission denied
```

Inspect:

```bash
ls -l build.sh
```

Identify the missing permission.

## Challenge 03 — Process Consuming CPU

You notice a process consuming nearly all available CPU.

Which commands would you use to:

1. Identify the process.
2. Inspect its PID.
3. Check its parent process.
4. Terminate it safely.

## Challenge 04 — Environment Variable Missing

You execute:

```bash
echo "$PROJECT_HOME"
```

Nothing appears.

What could be the reason?

Consider:

- Variable not defined.
- Variable defined only in another shell.
- Variable not exported.
- Configuration file not loaded.

## Challenge 05 — Unexpected Permission Problem

A file has:

```text
-rw-r--r--
```

But your application cannot execute it directly.

Why?

Explain the difference between read permission and execute permission.

## Challenge 06 — Process vs Program

You open the same application three times.

Does the operating system necessarily create three separate processes?

Explain why your answer depends on the application's architecture and launch behavior.

---

# 🧑‍💻 26. Engineering Exercises

## Exercise 01 — Process Inventory

Create a document containing:

- Process name
- PID
- PPID
- CPU usage
- Memory usage
- Process state

Use Linux process-inspection tools.

## Exercise 02 — Process Management

Write a small program that:

1. Starts another process.
2. Observes its execution.
3. Waits for completion.
4. Collects its exit status.

You can use Python's `subprocess` module.

## Exercise 03 — Permission Experiment

Create three files and configure:

```text
File A → 644
File B → 755
File C → 600
```

Explain the resulting permissions.

## Exercise 04 — Environment Configuration

Create a variable:

```text
PROJECT_ROOT
```

Configure it temporarily, then persist it using your active shell's configuration mechanism.

Verify it from a newly opened terminal.

## Exercise 05 — PATH Investigation

Identify the executable locations of:

- GCC
- Python
- Git
- Node.js
- Java

Record their paths and explain how the shell finds them.

## Exercise 06 — Process and Permission Integration

Create a shell script that:

1. Checks whether a required command exists.
2. Verifies that a target file is readable.
3. Reports an appropriate error if either condition fails.
4. Executes the command only when the checks succeed.

---

# 🏆 27. Chapter Completion Assessment

Before marking this chapter complete:

- [ ] I understand what a process is.
- [ ] I can differentiate programs and processes.
- [ ] I understand PID and PPID.
- [ ] I understand process states.
- [ ] I understand threads and context switching.
- [ ] I can inspect and manage processes.
- [ ] I understand Linux file permissions.
- [ ] I can use chmod, chown, and chgrp.
- [ ] I understand sudo and administrative privileges.
- [ ] I understand umask.
- [ ] I understand environment variables.
- [ ] I can configure temporary environment variables.
- [ ] I understand PATH.
- [ ] I can diagnose command-not-found errors.
- [ ] I can configure my active shell environment.
- [ ] I can investigate basic process and permission problems.

## 📊 Self-Assessment

| Level | Description |
|---|---|
| 🔴 Beginner | I recognize the terminology but cannot explain it. |
| 🟡 Developing | I understand the concepts but need practical assistance. |
| 🟢 Competent | I can independently configure and investigate processes and permissions. |
| 🔵 Advanced | I can diagnose complex execution and environment-related problems. |

---

# 💼 28. Career Connection — Linux and Android Systems Engineering

These concepts are fundamental to your long-term engineering direction.

### Linux Systems Engineering

You will use:

- Process management
- Signals
- Permissions
- Environment configuration
- User and group management

### Android Engineering

Android applications execute within Linux-based process and security mechanisms.

Important concepts include:

- Application processes
- Process isolation
- Linux users and groups
- Application sandboxing
- Permissions
- Binder-based inter-process communication
- Runtime environments

### AOSP Development

AOSP development requires a reliable environment containing:

- Compiler toolchains
- Build-system dependencies
- Environment configuration
- Source-tree permissions
- Build processes
- Development utilities

### Your Engineering Progression

```text
🖥️ Computer Architecture
        |
        v
🏛️ Operating Systems
        |
        v
📁 Filesystems & Paths
        |
        v
⚙️ Processes & Permissions
        |
        v
🐧 Linux Internals
        |
        v
📱 Android Architecture
        |
        v
🤖 AOSP Development
        |
        v
🔌 HAL & Device Trees
        |
        v
📲 Custom ROM Engineering
        |
        v
🌍 Open-Source Contributions
```

🚀 Understanding process execution and resource permissions will help you investigate real Android and Linux system behavior.

---

# 🎉 29. Final Takeaway

Processes represent running programs.

Threads provide execution units within processes.

Permissions control access to resources.

Environment variables provide configurable information to applications.

PATH helps the shell locate executable commands.

Together, these concepts form an important part of the operating-system environment.

😎 **Engineering Mindset:** Don't just ask why a command failed. Investigate which process executed it, which user executed it, what permissions were available, and which environment the process inherited.

---

## 📌 Chapter Status

**Chapter 04:** Learning material delivered.

**Practical mastery:** Pending process experiments, permission exercises, environment configuration, and assessment.

**Next Chapter:** ⌨️ Chapter 05 — Terminal, Shell & Command-Line Fundamentals.

🥳 Congratulations on completing the foundational concepts of Section 01!
