# ⚙️ Chapter 16 — Environment Variables, Shell Configuration, Scripting & Development Automation

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 16  
**Level:** Beginner → Intermediate → Advanced Engineering Practice  
**Career Connection:** C/C++, Python, Linux, Android, AOSP, DevOps, Open Source & GSoC

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- 🧠 Understand environment variables and their purpose.
- 🔍 Differentiate shell variables and environment variables.
- ⚙️ Create, modify and remove environment variables.
- 🐧 Configure environment variables on Linux.
- 🪟 Configure environment variables on Windows.
- 🐚 Understand shell startup and configuration files.
- 💻 Work with Bash, Zsh, Fish and PowerShell configuration.
- 📁 Understand PATH and executable discovery.
- 🔐 Manage sensitive environment configuration safely.
- 📜 Write Bash and PowerShell scripts.
- 🔄 Understand conditions, loops and functions in shell scripts.
- 🧪 Handle errors and exit codes.
- 🚀 Automate development workflows.
- 📦 Automate builds, tests and project setup.
- 🛠️ Understand CI/CD automation.
- 🏗️ Build reusable developer automation scripts.
- 📱 Understand environment configuration in Android development.

---

# 🧠 2. What Is an Environment Variable?

Imagine you have several projects:

```text
Project A → Python 3.12
Project B → Python 3.15
Project C → Node.js
Project D → Android SDK
```

Each project may need access to specific tools, directories or configuration values.

Instead of hardcoding these values inside every application, operating systems provide environment variables.

An **environment variable** is a named value maintained by the operating system or execution environment and made available to processes.

Example:

```text
HOME=/home/developer
```

Another example:

```text
JAVA_HOME=/usr/lib/jvm/java-21-openjdk
```

A program can read these values while executing.

## 2.1 Why Do Environment Variables Exist?

They allow applications to access configuration without hardcoding every system-specific value.

Common uses:

- Locating executable programs.
- Identifying user directories.
- Configuring development tools.
- Selecting language runtimes.
- Configuring application behavior.
- Locating SDK installations.
- Providing configuration to build systems.

## 2.2 Basic Structure

An environment variable generally consists of:

```text
NAME=VALUE
```

Example:

```text
DATABASE_HOST=localhost
```

Here:

- `DATABASE_HOST` is the variable name.
- `localhost` is the variable value.

Variable names are conventionally written in uppercase with underscores, although operating systems do not universally require that convention.

---

# 🔬 3. Shell Variables vs Environment Variables

These two concepts are related but different.

## 3.1 Shell Variable

A shell variable exists inside the current shell session.

Example in Bash:

```bash
username="developer"
```

Display:

```bash
echo "$username"
```

Output:

```text
developer
```

By default, an ordinary shell variable is not automatically exported to child processes.

## 3.2 Environment Variable

An environment variable is exported to child processes.

Example:

```bash
export username="developer"
```

Now a program launched by that shell can inherit the variable.

## 3.3 Demonstration

Create a shell variable:

```bash
project_name="DHritii"
```

Check it:

```bash
echo "$project_name"
```

Export it:

```bash
export project_name
```

Now child processes can inherit it.

## 3.4 Conceptual Difference

```text
               Current Shell
                    |
             Shell Variable
                    |
                    v
             Export Operation
                    |
                    v
            Environment Variable
                    |
                    v
              Child Process
                    |
                    v
             Reads Variable
```

## 3.5 Important Concept: Process Inheritance

When a process starts another process, the child commonly receives an environment inherited from its parent.

Example:

```text
Terminal
   |
   v
Shell
   |
   v
Python Process
   |
   v
Python Application
```

The Python application can access environment variables inherited through this process chain.

However, changes made inside a child process do not automatically modify the environment of its parent.

This is an important operating-system concept.

---

# 🐧 4. Environment Variables in Linux

Linux shells such as Bash, Zsh and Fish support environment configuration.

## 4.1 Display Environment Variables

```bash
printenv
```

Displays the current environment.

To inspect a specific variable:

```bash
printenv HOME
```

Or:

```bash
echo "$HOME"
```

## 4.2 Display All Shell Variables

In Bash:

```bash
set
```

This can display shell variables, functions and other shell state.

It may produce extensive output.

## 4.3 Create a Shell Variable

```bash
project="companion-os"
```

## 4.4 Export an Environment Variable

```bash
export PROJECT="companion-os"
```

## 4.5 Display It

```bash
echo "$PROJECT"
```

## 4.6 Remove a Variable

For a shell variable:

```bash
unset project
```

For an environment variable:

```bash
unset PROJECT
```

This removes the variable from the current shell environment.

## 4.7 Create a Variable for One Command

You can define an environment variable only for a particular command.

```bash
DEBUG=true python main.py
```

The `DEBUG` variable is supplied to that command's environment.

It does not permanently modify your shell configuration.

## 4.8 Important Linux Environment Variables

| Variable | Purpose |
|---|---|
| `HOME` | User home directory |
| `USER` | Current username |
| `PATH` | Executable search directories |
| `SHELL` | User's configured login shell |
| `PWD` | Current working directory |
| `OLDPWD` | Previous working directory |
| `LANG` | Locale configuration |
| `EDITOR` | Preferred text editor |
| `VISUAL` | Preferred visual editor |
| `TMPDIR` | Temporary-file directory |
| `JAVA_HOME` | Java installation location |
| `ANDROID_HOME` | Common Android SDK location variable |

Note that some variables are conventions used by particular tools rather than universal operating-system requirements.

---

# 📁 5. Understanding PATH

`PATH` is one of the most important environment variables for developers.

It contains directories that the shell searches when you execute a command without specifying its full path.

Example:

```text
/usr/local/bin:/usr/bin:/bin
```

Each directory is separated by a colon on typical Linux systems.

## 5.1 How PATH Works

Suppose you execute:

```bash
python
```

The shell searches directories in `PATH` to locate an executable named `python`.

Conceptually:

```text
Command: python
       |
       v
   Read PATH
       |
       v
Search Directory 1
       |
       v
Search Directory 2
       |
       v
Search Directory 3
       |
       v
Executable Found
       |
       v
Launch Process
```

If the executable cannot be found, the shell reports an error.

## 5.2 Display PATH

```bash
echo "$PATH"
```

Display each directory separately:

```bash
printf '%s\n' "${PATH//:/\n}"
```

This particular expansion is Bash-specific.

## 5.3 Find a Command

```bash
command -v python
```

Other useful commands:

```bash
which python
```

```bash
type python
```

`type` can also identify aliases, shell functions and built-in commands.

## 5.4 Add a Directory to PATH Temporarily

Bash:

```bash
export PATH="$HOME/bin:$PATH"
```

This adds `$HOME/bin` to the beginning of the current PATH.

Why place it at the beginning?

Because the shell searches PATH entries in order.

If multiple directories contain executables with the same name, an earlier match may be selected.

## 5.5 Add a Directory Permanently

Add this line to the appropriate shell configuration file:

```bash
export PATH="$HOME/bin:$PATH"
```

Then reload the configuration or start a new shell.

## 5.6 Common PATH Mistakes

| Problem | Possible Cause |
|---|---|
| `command not found` | Executable directory missing from PATH |
| Wrong Python version | Another Python executable appears earlier |
| Old compiler selected | PATH points to another toolchain |
| Command works in one terminal only | Different shell initialization or environment |
| Script cannot find a tool | Script receives a different PATH |

### ⚠️ Security Warning

Do not blindly add unknown directories to PATH.

An untrusted directory placed early in PATH may contain a malicious executable that gets selected instead of the expected system command.

---

# 🪟 6. Environment Variables in Windows

Windows also supports environment variables.

They are available to applications and processes.

Common examples:

- `PATH`
- `USERPROFILE`
- `USERNAME`
- `TEMP`
- `TMP`
- `SYSTEMROOT`
- `JAVA_HOME`

## 6.1 Display Variables in PowerShell

```powershell
Get-ChildItem Env:
```

Display a specific variable:

```powershell
$env:USERNAME
```

```powershell
$env:PATH
```

## 6.2 Create a Temporary Environment Variable

```powershell
$env:PROJECT = "companion-os"
```

Display:

```powershell
$env:PROJECT
```

## 6.3 Remove an Environment Variable

```powershell
Remove-Item Env:PROJECT
```

This affects the current PowerShell process environment.

## 6.4 Set a Variable for a Command

```powershell
$env:DEBUG = "true"
python main.py
```

## 6.5 Permanently Set a User Environment Variable

```powershell
[Environment]::SetEnvironmentVariable(
    "PROJECT",
    "companion-os",
    "User"
)
```

A new process generally needs to start to receive updated persistent environment values.

## 6.6 Read a Persistent Variable

```powershell
[Environment]::GetEnvironmentVariable(
    "PROJECT",
    "User"
)
```

## 6.7 Environment Variable Scopes

Windows commonly distinguishes:

| Scope | Meaning |
|---|---|
| Process | Current process |
| User | Current user's persistent environment |
| Machine | System-wide environment |

Changing machine-wide environment configuration may require administrator privileges.

### PowerShell vs Bash

| Operation | Bash | PowerShell |
|---|---|---|
| Read variable | `$NAME` | `$env:NAME` |
| Set temporary variable | `export NAME=value` | `$env:NAME="value"` |
| Remove variable | `unset NAME` | `Remove-Item Env:NAME` |
| Display environment | `printenv` | `Get-ChildItem Env:` |

---

# 🐚 7. Shell Configuration Files

Your shell needs configuration.

Configuration files define:

- Environment variables.
- PATH modifications.
- Aliases.
- Functions.
- Shell options.
- Startup commands.
- Prompt behavior.

Different shells use different configuration files.

## 7.1 Bash Configuration

Common files:

| File | Purpose |
|---|---|
| `~/.bashrc` | Interactive non-login Bash configuration |
| `~/.bash_profile` | Common Bash login configuration |
| `~/.profile` | General login-shell configuration used by several shells |

The exact startup behavior depends on whether Bash is interactive, a login shell or a non-interactive shell.

## 7.2 Zsh Configuration

Common file:

```text
~/.zshrc
```

Used for interactive Zsh configuration.

## 7.3 Fish Configuration

Common file:

```text
~/.config/fish/config.fish
```

Since your Arch setup uses Fish, this file is especially relevant.

Example:

```fish
set -gx PROJECT "companion-os"
```

Here:

- `set` assigns a variable.
- `-g` makes it global within the Fish session.
- `-x` exports it to child processes.

## 7.4 Bash vs Fish Syntax

Bash:

```bash
export PROJECT="companion-os"
```

Fish:

```fish
set -gx PROJECT "companion-os"
```

Do not copy Bash syntax directly into Fish configuration files.

## 7.5 Reload Fish Configuration

```fish
source ~/.config/fish/config.fish
```

## 7.6 Reload Bash Configuration

```bash
source ~/.bashrc
```

## 7.7 Example Fish Configuration

```fish
# Preferred editor
set -gx EDITOR nvim

# Project directory
set -gx PROJECTS "$HOME/Projects"

# Android SDK
set -gx ANDROID_HOME "$HOME/Android/Sdk"

# Add Android tools to PATH
fish_add_path "$ANDROID_HOME/platform-tools"
fish_add_path "$ANDROID_HOME/cmdline-tools/latest/bin"
```

The Android SDK location should match your actual installation.

Do not add nonexistent directories to PATH.

---

# 🔐 8. Managing Configuration and Secrets

Environment variables are commonly used to configure applications.

Example:

```text
DATABASE_URL=postgresql://localhost/app
```

An application reads the value instead of hardcoding it.

## 8.1 Why Avoid Hardcoding Configuration?

Consider:

```python
database_host = "192.168.1.10"
```

This creates problems when:

- The server changes.
- The application moves to another environment.
- Different developers use different databases.
- Production and development require different configurations.

Instead:

```python
import os

database_host = os.getenv(
    "DATABASE_HOST",
    "localhost"
)
```

Now the application can receive configuration externally.

## 8.2 Environment-Specific Configuration

A project may use:

```text
Development:
DATABASE_HOST=localhost

Testing:
DATABASE_HOST=test-database

Production:
DATABASE_HOST=production-database
```

The application code can remain unchanged.

## 8.3 Secrets

Sensitive values include:

- API keys.
- Database passwords.
- Authentication tokens.
- Private signing credentials.
- Cloud access credentials.

Example:

```python
import os

api_key = os.getenv("API_KEY")

if not api_key:
    raise RuntimeError("API_KEY is not configured")
```

## 8.4 Are Environment Variables Completely Secure?

No.

Environment variables are a configuration mechanism, not a complete secrets-management solution.

Depending on the operating system and process permissions, environment values may be exposed through process inspection, debugging, crash reports or accidental logging.

For production systems, use an appropriate secret-management solution.

## 8.5 .env Files

Many development projects use `.env` files.

Example:

```text
APP_ENV=development
DEBUG=true
DATABASE_HOST=localhost
```

A Python project may load them through a library such as `python-dotenv`.

A JavaScript project may use a framework-specific environment configuration mechanism.

Important rules:

- Do not commit real credentials.
- Add sensitive `.env` files to `.gitignore`.
- Provide `.env.example` with placeholder values.
- Restrict access to secret files.

Example `.gitignore`:

```gitignore
.env
.env.*
!.env.example
```

---

# 📜 9. What Is Shell Scripting?

A shell script is a text file containing commands that a shell executes.

Instead of typing the same commands repeatedly, you can place them inside a script.

Example:

```bash
#!/usr/bin/env bash

echo "Hello Developer"
```

Save as:

```text
hello.sh
```

Execute:

```bash
bash hello.sh
```

Or make it executable:

```bash
chmod +x hello.sh
./hello.sh
```

## 9.1 Why Shell Scripting Matters

Shell scripting helps automate:

- Project setup.
- Compilation.
- Testing.
- File management.
- Dependency checks.
- Backup operations.
- System maintenance.
- Development workflows.

### Example

Imagine a project requires:

```bash
mkdir build
cmake -S . -B build
cmake --build build
ctest --test-dir build
```

Instead of remembering and executing every command manually, you can create a script that performs the workflow.

---

# 🧱 10. Structure of a Bash Script

A Bash script commonly contains:

1. Shebang.
2. Comments.
3. Variables.
4. Commands.
5. Conditions.
6. Loops.
7. Functions.
8. Exit handling.

Example:

```bash
#!/usr/bin/env bash

# Simple project script

PROJECT="DeveloperLab"

echo "Starting $PROJECT"

mkdir -p build

echo "Build directory created"
```

## 10.1 Shebang

```bash
#!/usr/bin/env bash
```

The shebang identifies the interpreter used when the script is executed directly.

`/usr/bin/env` locates Bash using the environment's PATH.

## 10.2 Comments

```bash
# This is a comment
```

Comments explain the purpose of script sections.

## 10.3 Variables

```bash
name="Aman"
```

Read:

```bash
echo "$name"
```

Important:

There must not be spaces around `=` in Bash assignment syntax.

Correct:

```bash
name="developer"
```

Incorrect:

```bash
name = "developer"
```

---

# 🔀 11. Conditional Statements in Bash

Conditions allow scripts to make decisions.

## 11.1 if Statement

```bash
#!/usr/bin/env bash

age=20

if [ "$age" -ge 18 ]; then
    echo "Eligible"
else
    echo "Not eligible"
fi
```

## 11.2 Comparison Operators

| Operator | Meaning |
|---|---|
| `-eq` | Equal |
| `-ne` | Not equal |
| `-gt` | Greater than |
| `-lt` | Less than |
| `-ge` | Greater than or equal |
| `-le` | Less than or equal |

## 11.3 String Comparison

```bash
name="developer"

if [ "$name" = "developer" ]; then
    echo "Matched"
fi
```

## 11.4 File Checks

| Expression | Purpose |
|---|---|
| `-f file` | Regular file exists |
| `-d directory` | Directory exists |
| `-e path` | Path exists |
| `-r file` | File is readable |
| `-w file` | File is writable |
| `-x file` | File is executable |

Example:

```bash
if [ -f "main.cpp" ]; then
    echo "Source file found"
else
    echo "Source file missing"
fi
```

---

# 🔁 12. Loops in Bash

Loops repeat operations.

## 12.1 for Loop

```bash
for language in C Python JavaScript; do
    echo "$language"
done
```

Output:

```text
C
Python
JavaScript
```

## 12.2 while Loop

```bash
count=1

while [ "$count" -le 5 ]; do
    echo "$count"
    count=$((count + 1))
done
```

## 12.3 Loop Through Files

```bash
for file in *.cpp; do
    [ -e "$file" ] || continue
    echo "Found: $file"
done
```

This checks for matching C++ source files in the current directory.

## 12.4 break and continue

`break` terminates a loop.

`continue` skips the current iteration and moves to the next one.

Example:

```bash
for number in 1 2 3 4 5; do
    if [ "$number" -eq 3 ]; then
        continue
    fi

    echo "$number"
done
```

Output:

```text
1
2
4
5
```

---

# 🧩 13. Functions in Bash

Functions allow you to reuse script logic.

Example:

```bash
#!/usr/bin/env bash

greet() {
    echo "Hello Developer"
}

greet
```

## 13.1 Function Arguments

```bash
greet() {
    echo "Hello, $1"
}

greet "Developer"
```

Here `$1` represents the first positional argument.

## 13.2 Important Special Variables

| Variable | Meaning |
|---|---|
| `$0` | Script name |
| `$1` | First argument |
| `$2` | Second argument |
| `$#` | Number of arguments |
| `$@` | Positional arguments |
| `$?` | Previous command exit status |
| `$$` | Current shell process ID |

## 13.3 Example

```bash
#!/usr/bin/env bash

echo "Script: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "Total arguments: $#"
```

Execute:

```bash
bash script.sh Aman CSE
```

---

# 🚨 14. Exit Codes and Error Handling

A shell command returns an exit status.

Conventionally:

```text
0 = Success
Non-zero = Failure
```

Example:

```bash
mkdir test-directory
echo $?
```

If the command succeeds, the exit status is normally `0`.

## 14.1 Why Exit Codes Matter

Scripts need to know whether commands succeeded.

Example:

```bash
if mkdir build; then
    echo "Directory created"
else
    echo "Directory creation failed"
fi
```

## 14.2 set -e

```bash
set -e
```

This causes a Bash script to exit when certain simple commands fail.

However, its behavior has exceptions involving conditional tests, pipelines and other shell constructs.

It should not be treated as a complete error-handling solution.

## 14.3 set -u

```bash
set -u
```

Treats references to unset variables as errors in many contexts.

## 14.4 set -o pipefail

```bash
set -o pipefail
```

Makes a pipeline return a failing status when a command in the pipeline fails, rather than only considering the final command's status.

## 14.5 Common Script Header

```bash
#!/usr/bin/env bash

set -euo pipefail
```

This is a useful starting point for many scripts, but individual commands may still require explicit error handling.

## 14.6 Debugging a Bash Script

Syntax check:

```bash
bash -n script.sh
```

Trace execution:

```bash
bash -x script.sh
```

These commands help identify syntax and execution problems.

---

# 🪟 15. PowerShell Scripting

Windows developers can automate tasks using PowerShell.

PowerShell is more than a command shell; it is also a scripting language.

## 15.1 Basic Script

Create:

```text
hello.ps1
```

Contents:

```powershell
Write-Output "Hello Developer"
```

Execute:

```powershell
.\hello.ps1
```

Depending on system policy, script execution may require appropriate configuration.

Do not weaken system execution policy unnecessarily.

## 15.2 Variables

```powershell
$name = "Developer"

Write-Output $name
```

## 15.3 Conditions

```powershell
$age = 20

if ($age -ge 18) {
    Write-Output "Eligible"
}
else {
    Write-Output "Not eligible"
}
```

## 15.4 Loops

```powershell
for ($i = 1; $i -le 5; $i++) {
    Write-Output $i
}
```

## 15.5 Functions

```powershell
function Greet {
    param(
        [string]$Name
    )

    Write-Output "Hello, $Name"
}

Greet -Name "Developer"
```

## 15.6 Error Handling

PowerShell supports:

```powershell
try {
    Get-Item "missing-file.txt" -ErrorAction Stop
}
catch {
    Write-Output "An error occurred"
}
```

`try` and `catch` are useful for handling terminating errors.

PowerShell commands have their own error behavior, so use `-ErrorAction Stop` where necessary when you want a non-terminating error to enter the catch block.

---

# 🔄 16. Development Automation

Automation means using scripts or tools to execute repetitive operations with minimal manual intervention.

Consider a C++ project.

A developer repeatedly executes:

```bash
cmake -S . -B build
cmake --build build
ctest --test-dir build
```

This can be automated.

## 16.1 Create a Build Script

File:

```text
build.sh
```

Contents:

```bash
#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

BUILD_DIR="$PROJECT_DIR/build"

echo "Configuring project..."

cmake -S "$PROJECT_DIR" -B "$BUILD_DIR"

echo "Building project..."

cmake --build "$BUILD_DIR" --parallel

echo "Build completed successfully."
```

Make executable:

```bash
chmod +x build.sh
```

Execute:

```bash
./build.sh
```

## 16.2 What Does This Script Do?

- Uses a Bash interpreter.
- Enables stricter error handling.
- Locates the project directory.
- Defines a build directory.
- Configures the CMake project.
- Compiles the project.
- Reports success.

Notice the use of quoted variables.

Quoting helps prevent problems caused by spaces and special characters in paths.

---

# 🧪 17. Automated Testing Script

We can extend automation to include tests.

Create:

```text
test.sh
```

```bash
#!/usr/bin/env bash

set -euo pipefail

BUILD_DIR="build"

echo "Building project..."

cmake --build "$BUILD_DIR" --parallel

echo "Running tests..."

ctest --test-dir "$BUILD_DIR" --output-on-failure

echo "All test commands completed successfully."
```

Execute:

```bash
chmod +x test.sh
./test.sh
```

If a required command fails, the script should stop instead of incorrectly reporting complete success.

## 17.1 Why Automate Testing?

Automation helps:

- Reduce repetitive work.
- Catch regressions.
- Standardize verification.
- Improve development speed.
- Make CI workflows easier.

---

# 📦 18. Project Setup Automation

Imagine a new developer joins your team.

They need:

1. A project directory.
2. A build directory.
3. Dependencies.
4. Configuration.
5. Documentation.

A setup script can perform repeatable initialization tasks.

Example:

```bash
#!/usr/bin/env bash

set -euo pipefail

PROJECT_NAME="developer-lab"

mkdir -p "$PROJECT_NAME"

cd "$PROJECT_NAME"

mkdir -p src include tests docs

touch README.md
touch CMakeLists.txt
touch .gitignore

echo "Project structure created."
```

This script creates a basic project structure.

### Important

Setup automation should be safe to rerun whenever possible.

For example, `mkdir -p` does not fail merely because a directory already exists.

A good setup script should avoid overwriting user data without explicit permission.

---

# 🛠️ 19. Toolchain Validation Script

Before building a project, verify that required tools exist.

Example:

```bash
#!/usr/bin/env bash

set -euo pipefail

required_tools=(
    git
    cmake
    ninja
    g++
)

for tool in "${required_tools[@]}"; do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "[OK] $tool found"
    else
        echo "[MISSING] $tool not found"
        exit 1
    fi
done

echo "Toolchain validation completed."
```

## 19.1 Why Is This Useful?

Imagine a build system requires:

- Git.
- CMake.
- Ninja.
- GCC.

Without validation, a build may fail halfway through execution.

A preflight check identifies missing tools earlier.

## 19.2 Engineering Principle

Fail early with a useful error message.

This makes automation easier to debug.

---

# 🌍 20. Environment Variables in CI/CD

Environment variables are frequently used in continuous integration and deployment systems.

CI/CD platforms execute automated workflows.

Common configuration values include:

```text
BUILD_TYPE=Release
PYTHON_VERSION=3.12
NODE_ENV=production
```

Sensitive values may be supplied through protected CI secrets.

## 20.1 Example GitHub Actions Workflow

```yaml
name: C++ Build

on:
  push:
  pull_request:

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Install build tools
        run: |
          sudo apt-get update
          sudo apt-get install -y cmake g++

      - name: Configure
        run: cmake -S . -B build

      - name: Build
        run: cmake --build build --parallel

      - name: Test
        run: ctest --test-dir build --output-on-failure
```

This is an illustrative workflow. In a production repository, action versions, permissions, dependency installation and runner configuration should be reviewed and maintained.

## 20.2 Why Environment Variables Matter in CI?

They help configure:

- Build modes.
- Tool versions.
- Deployment targets.
- Application settings.
- Test environments.
- Authentication credentials.

## 20.3 Important Security Rule

Never print secrets into CI logs.

Use the platform's secret-management mechanism and restrict access to workflows that need credentials.

---

# 📱 21. Environment Variables in Android Development

Android development uses several environment-related configuration values.

## 21.1 JAVA_HOME

Points to a Java Development Kit installation.

Example on Linux:

```bash
export JAVA_HOME="/usr/lib/jvm/java-21-openjdk"
```

The actual location depends on your installed JDK.

## 21.2 ANDROID_HOME

Commonly used to identify the Android SDK directory.

Example:

```bash
export ANDROID_HOME="$HOME/Android/Sdk"
```

## 21.3 Add Android Tools to PATH

Bash:

```bash
export PATH="$ANDROID_HOME/platform-tools:$PATH"
```

Fish:

```fish
set -gx ANDROID_HOME "$HOME/Android/Sdk"
fish_add_path "$ANDROID_HOME/platform-tools"
```

## 21.4 Verify ADB

```bash
adb version
```

If the command is unavailable, investigate:

- Android platform-tools installation.
- PATH configuration.
- Shell startup configuration.
- Executable permissions.

## 21.5 Android Build Environment

A native Android development environment may require:

- JDK.
- Android SDK.
- Android Build Tools.
- Platform Tools.
- Gradle.
- Android NDK, when native code is involved.

The exact requirements depend on the project.

---

# 🏗️ 22. Automation Best Practices

Automation is powerful, but poorly written scripts can create serious problems.

## 22.1 Make Scripts Idempotent

An operation is idempotent when repeating it produces the same intended state.

For example:

```bash
mkdir -p build
```

is generally safe to execute repeatedly.

A script that deletes and recreates a directory containing user data is not automatically safe.

## 22.2 Validate Inputs

Bad:

```bash
rm -rf "$TARGET"
```

This is dangerous if `TARGET` is empty or incorrect.

Better:

```bash
if [[ -z "${TARGET:-}" ]]; then
    echo "TARGET is not configured"
    exit 1
fi
```

For destructive operations, also validate that the target is within an expected directory and request confirmation when appropriate.

## 22.3 Quote Variables

Prefer:

```bash
cp "$SOURCE" "$DESTINATION"
```

Avoid:

```bash
cp $SOURCE $DESTINATION
```

Quoting protects paths containing spaces and prevents unintended word splitting and glob expansion.

## 22.4 Provide Useful Logging

Example:

```bash
echo "[INFO] Starting build"
echo "[ERROR] Build failed"
echo "[SUCCESS] Build completed"
```

Logs help developers understand what happened.

## 22.5 Separate Responsibilities

Instead of writing one enormous script, divide operations into functions.

Example:

```bash
check_tools() {
    echo "Checking tools..."
}

configure_project() {
    echo "Configuring project..."
}

build_project() {
    echo "Building project..."
}

run_tests() {
    echo "Running tests..."
}
```

This makes scripts easier to maintain.

## 22.6 Avoid Unnecessary Root Privileges

Do not execute an entire development script with `sudo` just because one operation needs elevated privileges.

Use the minimum required permissions.

---

# 🏢 23. Hypothetical Industry Reality Check

## Scenario: Android Build Works in One Terminal but Fails in Another

**Context:** A developer maintains an Android project on Linux.

The project builds successfully in one terminal but fails in another.

The error is:

```text
JAVA_HOME is not set and no 'java' command could be found.
```

The developer assumes that Gradle is broken. 😟

## 🔍 Step 1 — Reproduce the Problem

The developer runs:

```bash
./gradlew build
```

The build fails in the second terminal.

## 🧠 Step 2 — Inspect the Environment

Check:

```bash
echo "$JAVA_HOME"
```

Check:

```bash
command -v java
```

In the failing shell, Java cannot be located.

## 🔬 Step 3 — Compare Shell Configurations

The developer discovers:

- One terminal loads the correct environment configuration.
- The other starts with a different shell initialization path.
- `JAVA_HOME` is missing from the second environment.

## ⚙️ Step 4 — Correct Configuration

The developer adds the appropriate JDK configuration to the correct shell startup file.

For Fish, an example is:

```fish
set -gx JAVA_HOME "/usr/lib/jvm/java-21-openjdk"
fish_add_path "$JAVA_HOME/bin"
```

The path must match the actual installed JDK.

## 🧪 Step 5 — Verify

```fish
echo $JAVA_HOME
```

```fish
java --version
```

```fish
./gradlew --version
```

Then:

```fish
./gradlew build
```

## 📊 Step 6 — Test Across Terminals

The developer checks:

- Existing terminal.
- New terminal.
- Integrated editor terminal.
- CI environment.

The goal is to ensure that the project has a documented and reproducible JDK configuration.

## ⚖️ Step 7 — Engineering Trade-offs

| Approach | Benefit | Limitation |
|---|---|---|
| Shell configuration | Convenient for local development | Shell-specific |
| Project-specific environment manager | Better version isolation | Additional setup |
| CI toolchain configuration | Reproducible automated builds | Requires maintenance |
| Containerized environment | More consistent tooling | Additional resource usage |

## 🚀 Career Connection

This type of problem is common in:

- Android development.
- Linux systems programming.
- Java development.
- CI/CD pipelines.
- Cross-platform builds.
- Open-source repositories.

**Engineering lesson:** When a command works in one environment but fails in another, compare the environments before modifying application code.

---

# 🧪 24. Practical Lab — Build a Developer Automation Toolkit

Now create a small automation toolkit.

## Step 1 — Create Project

```bash
mkdir developer-automation-lab
cd developer-automation-lab
```

## Step 2 — Create Structure

```text
developer-automation-lab/
├── scripts/
│   ├── check-tools.sh
│   ├── build.sh
│   └── test.sh
├── src/
│   └── main.cpp
├── CMakeLists.txt
├── README.md
└── .gitignore
```

## Step 3 — Create main.cpp

```cpp
#include <iostream>

int main() {
    std::cout << "Automation Lab Started\n";
    return 0;
}
```

## Step 4 — Create CMakeLists.txt

```cmake
cmake_minimum_required(VERSION 3.20)

project(AutomationLab LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_executable(app src/main.cpp)
```

## Step 5 — Create check-tools.sh

```bash
#!/usr/bin/env bash

set -euo pipefail

tools=(cmake g++)

for tool in "${tools[@]}"; do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "[OK] $tool available"
    else
        echo "[ERROR] $tool missing"
        exit 1
    fi
done
```

## Step 6 — Create build.sh

```bash
#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

BUILD_DIR="$PROJECT_DIR/build"

echo "[INFO] Configuring project"

cmake -S "$PROJECT_DIR" -B "$BUILD_DIR"

echo "[INFO] Building project"

cmake --build "$BUILD_DIR" --parallel

echo "[SUCCESS] Build completed"
```

## Step 7 — Create test.sh

```bash
#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

BUILD_DIR="$PROJECT_DIR/build"

if [[ ! -d "$BUILD_DIR" ]]; then
    echo "[ERROR] Build directory does not exist"
    echo "Run build.sh first"
    exit 1
fi

echo "[INFO] Running application"

"$BUILD_DIR/app"

echo "[SUCCESS] Execution completed"
```

This example runs the executable; it is not a replacement for a formal automated test suite.

## Step 8 — Make Scripts Executable

```bash
chmod +x scripts/*.sh
```

## Step 9 — Run Tool Validation

```bash
./scripts/check-tools.sh
```

## Step 10 — Build

```bash
./scripts/build.sh
```

## Step 11 — Execute

```bash
./scripts/test.sh
```

Expected:

```text
[INFO] Running application
Automation Lab Started
[SUCCESS] Execution completed
```

## Step 12 — Test Failure Handling

Temporarily rename the compiler executable or use an environment where it is unavailable.

Execute:

```bash
./scripts/check-tools.sh
```

Observe how the script reports the missing tool.

Restore your environment afterward.

### Lab Completion Criteria

You should be able to:

- Create shell variables.
- Export environment variables.
- Configure PATH.
- Write Bash scripts.
- Use conditions and loops.
- Create reusable functions.
- Handle errors.
- Automate project builds.
- Validate toolchains.
- Execute scripts from a terminal.

---

# 📝 25. AKTU Examination Preparation

## Important Short Questions

**Q1. Define an environment variable.**

An environment variable is a named value maintained by an operating system or execution environment and made available to processes.

**Q2. What is PATH?**

PATH is an environment variable containing directories searched by the shell when locating executable commands.

**Q3. Differentiate shell variables and environment variables.**

Shell variables are available within the shell, whereas exported environment variables are inherited by child processes.

**Q4. What is a shell configuration file?**

A shell configuration file contains settings, environment variables, aliases and commands used to initialize a shell.

**Q5. What is a shell script?**

A shell script is a file containing commands executed by a shell.

**Q6. What is a shebang?**

A shebang is a special first line in an executable script that identifies its intended interpreter.

**Q7. What is an exit code?**

An exit code is a numeric status returned by a command or process to indicate its execution result.

**Q8. What is automation?**

Automation is the use of tools or scripts to execute repetitive tasks with minimal manual intervention.

**Q9. What is CI/CD?**

CI/CD refers to practices and automation used for continuous integration and continuous delivery or deployment.

**Q10. Why should secrets not be hardcoded?**

Hardcoded secrets can be accidentally exposed through source repositories, logs or application distribution.

## Important Long-Answer Questions

1. Explain environment variables and their uses.
2. Differentiate shell variables and environment variables.
3. Explain PATH and executable discovery.
4. Discuss environment variable configuration in Linux.
5. Explain environment variables in Windows PowerShell.
6. Describe Bash and Fish configuration files.
7. Explain shell scripting with examples.
8. Discuss conditional statements and loops in Bash.
9. Explain functions and positional parameters in shell scripting.
10. Describe exit codes and error handling.
11. Explain development automation.
12. Discuss the use of environment variables in CI/CD.
13. Explain secure configuration management.
14. Describe Android development environment configuration.

## Interview Questions

1. What happens when you export a variable?
2. How does a child process inherit environment variables?
3. Why does changing PATH affect command execution?
4. What is the difference between `~/.bashrc` and `~/.profile`?
5. Why does Fish use different variable syntax from Bash?
6. What is the purpose of `set -euo pipefail`?
7. Why should shell variables be quoted?
8. How do you detect whether a command is installed?
9. How would you debug a missing JAVA_HOME error?
10. What makes an automation script safe to rerun?
11. Are environment variables a complete secrets-management solution?
12. How do CI systems use environment variables?

---

# 🧩 26. Engineering Challenges

## Challenge 1 — Environment Configuration

Create environment variables for:

- Project directory.
- Preferred editor.
- Java installation.
- Android SDK.
- Development mode.

Verify that child processes can access exported values.

## Challenge 2 — PATH Debugging

Create a temporary executable in a custom directory.

Add the directory to PATH.

Verify that the shell can execute it without specifying its full path.

Then remove the directory from PATH and observe the behavior.

## Challenge 3 — Bash Automation

Create a script that:

1. Checks required tools.
2. Creates a build directory.
3. Configures a CMake project.
4. Builds the application.
5. Executes tests.

## Challenge 4 — PowerShell Automation

Create a PowerShell script that:

- Checks Git installation.
- Checks Python installation.
- Displays their versions.
- Reports missing tools.
- Returns a suitable non-zero exit code when required tools are missing.

## Challenge 5 — Secure Configuration

Create a Python application that reads configuration from environment variables.

Requirements:

- Do not hardcode credentials.
- Provide default non-sensitive values where appropriate.
- Validate required variables.
- Do not print secret values.
- Add `.env` to `.gitignore`.
- Create `.env.example` with placeholders.

## Challenge 6 — Cross-Platform Automation

Create equivalent scripts:

```text
scripts/
├── build.sh
└── build.ps1
```

Both should configure and build the same CMake project.

Test them on Linux and Windows.

Document any platform-specific differences.

---

# 🎯 27. Interactive Knowledge Check

Try answering without checking the chapter. 😄

### Challenge 1 🧠

What is an environment variable?

A. A source-code comment.  
B. A named value available to processes.  
C. A compiler error.  
D. A Git branch.

### Challenge 2 🔍

Which variable helps a shell locate executable commands?

A. `HOME`  
B. `PATH`  
C. `PWD`  
D. `LANG`

### Challenge 3 ⚙️

Which Bash command exports a variable?

A. `export`  
B. `remove`  
C. `compile`  
D. `debug`

### Challenge 4 🐧

Which file commonly stores interactive Fish configuration?

A. `~/.bashrc`  
B. `~/.config/fish/config.fish`  
C. `CMakeLists.txt`  
D. `package.json`

### Challenge 5 🪟

How do you access an environment variable in PowerShell?

A. `$NAME`  
B. `$env:NAME`  
C. `@NAME`  
D. `#NAME`

### Challenge 6 📜

What does a shebang identify?

A. Script interpreter.  
B. Git repository.  
C. Compiler version.  
D. Database.

### Challenge 7 🔄

What is the conventional exit code for success?

A. 1  
B. 2  
C. 0  
D. 255

### Challenge 8 🔐

Why should secrets not be committed to Git?

A. They increase indentation.  
B. They may expose credentials.  
C. They prevent formatting.  
D. They disable the terminal.

### Challenge 9 🚀

What is the purpose of automation?

A. Increase repetitive manual work.  
B. Execute repetitive tasks consistently.  
C. Remove all testing.  
D. Replace source code with documentation.

### Challenge 10 🏗️

Which Android-related tool is commonly made accessible through PATH?

A. ADB.  
B. Notepad.  
C. GitHub.  
D. Markdown.

---

# 📚 28. Important Terminology

| Term | Meaning |
|---|---|
| Environment Variable | Named configuration value available to processes |
| Shell Variable | Variable maintained by the current shell |
| Export | Making a variable available to child processes |
| PATH | Executable search path |
| HOME | User home directory |
| JAVA_HOME | Java installation directory |
| ANDROID_HOME | Common Android SDK location variable |
| Shell Configuration | Settings used to initialize a shell |
| Bash | Unix shell and scripting language |
| Fish | User-friendly command-line shell |
| PowerShell | Cross-platform command shell and scripting language |
| Shebang | Script interpreter declaration |
| Exit Code | Command execution status |
| Positional Parameter | Script argument accessed by position |
| Function | Reusable block of script logic |
| Automation | Execution of tasks with reduced manual effort |
| Idempotency | Repeating an operation without changing its intended result |
| CI | Continuous Integration |
| CD | Continuous Delivery or Deployment |
| Secret Management | Secure handling of credentials and sensitive values |
| Toolchain Validation | Checking the availability of required development tools |

---

# 🛤️ 29. Career Connection — Android & Systems Engineering

### 🐧 Linux Systems Engineering

Environment variables, shell initialization and scripting are fundamental to Linux administration and development.

You will use these concepts when configuring:

- Compilers.
- Build tools.
- Debuggers.
- System utilities.
- Development environments.

### ⚙️ C/C++ Development

Automated scripts can configure toolchains, build native applications and execute test suites.

### 📱 Android Engineering

Android development depends on correctly configured SDK, JDK, Gradle and platform tools.

Understanding environment configuration helps diagnose build failures.

### 🏗️ AOSP Development

Large Android source builds require a carefully configured environment.

Automation is useful for:

- Environment checks.
- Build preparation.
- Testing.
- Artifact management.
- Reproducible workflows.

### 🌍 Open-Source Contributions

Professional repositories frequently provide setup and test scripts.

Understanding scripting helps you investigate these scripts and contribute improvements.

### 🎓 GSoC Preparation

Open-source projects value contributors who can independently configure a development environment, run tests and automate repetitive tasks.

---

# 🏁 30. Chapter Completion Checklist

Before moving forward, verify that you can:

- [ ] Define environment variables.
- [ ] Differentiate shell and environment variables.
- [ ] Understand process inheritance.
- [ ] Create and remove environment variables.
- [ ] Understand PATH.
- [ ] Configure PATH on Linux.
- [ ] Configure environment variables on Windows.
- [ ] Understand Bash configuration files.
- [ ] Understand Fish configuration.
- [ ] Configure Java and Android SDK variables.
- [ ] Understand `.env` files.
- [ ] Protect sensitive configuration.
- [ ] Write basic Bash scripts.
- [ ] Use conditional statements.
- [ ] Use loops.
- [ ] Create reusable functions.
- [ ] Understand positional parameters.
- [ ] Handle exit codes.
- [ ] Debug shell scripts.
- [ ] Write basic PowerShell scripts.
- [ ] Automate project builds.
- [ ] Automate testing.
- [ ] Validate toolchains.
- [ ] Understand CI/CD automation.
- [ ] Build cross-platform automation scripts.

---

# 🎓 Final Engineering Takeaway

A beginner executes commands manually.

A developing engineer writes scripts to automate repetitive commands.

An advanced engineer creates reliable, reusable and secure automation systems that help an entire development team work consistently.

Remember:

```text
           Developer
               |
               v
       Environment Setup
               |
               v
       Environment Variables
               |
               v
        Shell Configuration
               |
               v
         Automation Scripts
               |
       +-------+-------+
       |       |       |
       v       v       v
      Build   Test   Validate
       |       |       |
       +-------+-------+
               |
               v
        Verified Software
               |
               v
        Reproducible Workflow
```

**The goal is not to memorize commands. The goal is to understand how processes receive configuration, how shells initialize environments and how automation turns repeated manual work into reliable engineering workflows.** ⚙️🐧🚀
