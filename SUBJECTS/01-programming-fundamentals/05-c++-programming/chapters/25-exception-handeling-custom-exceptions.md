# 🚀 Chapter 25 — Exception Handling & Custom Exceptions

> **Engineering mindset:** A reliable program is not one that never encounters errors. It is one that handles failures predictably and protects the integrity of its state. 🧠

---

# 🎯 1. Chapter Mission — Aaj Kya Seekhne Wale Hain?

Pichhle chapters mein humne C++ programming ke important concepts cover kiye:

- Functions and Classes
- Constructors and Destructors
- Inheritance and Polymorphism
- Copying and Resource Management
- Templates and Generic Programming

Ab ek real-world problem dekhte hain.

Suppose tum ek ATM simulation develop kar rahe ho:

```cpp
double balance = 2000;
double withdrawal = 5000;

balance -= withdrawal;
```

Program execute ho jayega.

Lekin balance negative ho jayega:

```text
Balance: -3000
```

Technically code ne arithmetic perform kar di, lekin business rule violate ho gaya.

Yahan problem sirf syntax ki nahi hai. Problem hai **error detection and handling** ki.

### Aaj Ka Learning Target

Is chapter ke baad tum:

1. Error aur exception ka difference samajh paoge.
2. Exception handling ki need explain kar paoge.
3. `try`, `throw` aur `catch` use kar paoge.
4. Multiple catch blocks implement kar paoge.
5. Exception propagation understand kar paoge.
6. Standard C++ exceptions use kar paoge.
7. Custom exception classes design kar paoge.
8. Exception safety aur resource management ka connection samajh paoge.
9. Real applications mein predictable failure handling implement kar paoge.

---

# 🧩 PART A — UNDERSTANDING ERRORS

## 2. Programming Errors Kya Hote Hain?

Programming mein errors different stages par occur ho sakte hain.

Broadly, hum inhe kuch categories mein samajh sakte hain.

### A. Syntax Errors

Jab program C++ language ke grammar rules follow nahi karta.

Example:

```cpp
int main() {
    cout << "Hello"
    return 0;
}
```

Yahan statement ke end mein semicolon missing hai.

Compiler error report karega.

### B. Compilation Errors

Jab compiler program ko valid translation mein convert nahi kar pata.

Example:

```cpp
int main() {
    int number = "Hello";
}
```

Yahan incompatible types ka issue hai.

### C. Runtime Errors

Jab program execution ke dauran unexpected problem encounter karta hai.

Examples:

- File open nahi ho rahi.
- User input invalid hai.
- Required resource available nahi hai.
- Memory allocation fail ho gayi.

### D. Logical Errors

Jab program execute hota hai, lekin result incorrect hota hai.

Example:

```cpp
int length = 10;
int width = 5;

int area = length + width;
```

Program successfully compile aur execute ho sakta hai, lekin rectangle area ke liye multiplication required tha.

Correct:

```cpp
int area = length * width;
```

### Comparison Table

| Error Type | When It Occurs | Example |
|---|---|---|
| Syntax Error | Source code parsing | Missing semicolon |
| Compilation Error | Compilation | Invalid type operation |
| Runtime Error | Execution | File unavailable |
| Logical Error | Program produces incorrect result | Wrong formula |

**Important:** Har error exception nahi hota. Exception handling primarily exceptional runtime conditions ko communicate aur handle karne ka mechanism hai.

---

## 3. Exception Kya Hai?

Exception ek mechanism hai jiske through program normal execution flow se temporarily transfer karke exceptional condition communicate kar sakta hai.

Example:

```cpp
throw 10;
```

Yahan integer value `10` exception ke roop mein throw ki ja rahi hai.

Exception ko handle karne ke liye C++ provide karta hai:

- `try`
- `throw`
- `catch`

Ye teen keywords exception handling ki foundation hain.

### Real-Life Analogy

Imagine karo ek office mein normal workflow chal raha hai.

Employee ko ek problem milti hai jo uske current task se handle nahi ho sakti.

Woh problem appropriate authority tak forward karta hai.

Authority problem ko resolve karti hai ya further action leti hai.

C++ exception mechanism bhi kuch similar workflow follow karta hai:

```text
Exceptional Condition
        |
        v
      throw
        |
        v
   Exception Propagation
        |
        v
    Matching catch
        |
        v
   Error Handling
```

Yeh analogy sirf concept samjhane ke liye hai. Actual C++ exception handling language-defined stack unwinding and handler matching rules follow karti hai.

---

# ⚙️ PART B — TRY, THROW AND CATCH

## 4. `try` Block

`try` block mein hum woh code place karte hain jahan se exceptions throw ho sakti hain aur jinke liye appropriate handlers available hone chahiye.

Syntax:

```cpp
try {
    // Code that may throw an exception
}
```

Example:

```cpp
try {
    int age = -5;

    if (age < 0) {
        // Handle invalid age
    }
}
```

Abhi exception throw nahi ki gayi. Uske liye `throw` use karenge.

---

## 5. `throw` Keyword

`throw` keyword exception generate karta hai.

Syntax:

```cpp
throw expression;
```

Example:

```cpp
throw 100;
```

Ya:

```cpp
throw "Invalid input";
```

C++ exception mechanism different types ke objects ya values throw kar sakta hai.

Modern C++ applications mein standard exception classes ya custom exception classes use karna generally better practice hai.

### Example

```cpp
#include <iostream>

int main() {
    int age = -5;

    if (age < 0) {
        throw age;
    }

    std::cout << "Valid age\n";

    return 0;
}
```

Yahan `throw age` exception generate karta hai.

Lekin program mein matching `catch` handler nahi hai.

Is situation mein exception uncaught reh jayegi, aur normally `std::terminate()` invoke hoga.

Ab ise properly handle karte hain.

---

## 6. `catch` Block

`catch` block matching exception ko receive aur handle karta hai.

Syntax:

```cpp
try {
    // Potentially exceptional code
}
catch (type variable) {
    // Handle exception
}
```

### Complete Example

```cpp
#include <iostream>

int main() {
    try {
        int age = -5;

        if (age < 0) {
            throw age;
        }

        std::cout << "Valid age\n";
    }
    catch (int error) {
        std::cout << "Invalid age: "
                  << error << '\n';
    }

    std::cout << "Program continues\n";

    return 0;
}
```

### Output

```text
Invalid age: -5
Program continues
```

### Step-by-Step Execution

1. Program `try` block mein enter karta hai.
2. `age` ki value `-5` hoti hai.
3. Condition `age < 0` true hoti hai.
4. `throw age` exception generate karta hai.
5. Remaining statements in that `try` block skip ho jaati hain.
6. Matching `catch(int error)` execute hota hai.
7. Exception handle hone ke baad execution handler ke baad continue hoti hai.

**Important:** `throw` ke baad current `try` block ke remaining statements normally execute nahi hote.

Yahi exception handling ka core execution flow hai. 🔥

---

## 7. Multiple Catch Blocks

Kabhi-kabhi different types ki exceptions handle karni padti hain.

Example:

```cpp
#include <iostream>
#include <string>

int main() {
    try {
        int choice = 2;

        if (choice == 1) {
            throw 100;
        }
        else if (choice == 2) {
            throw std::string("File unavailable");
        }
        else {
            throw 3.14;
        }
    }
    catch (int error) {
        std::cout << "Integer exception: "
                  << error << '\n';
    }
    catch (const std::string& error) {
        std::cout << "String exception: "
                  << error << '\n';
    }
    catch (double error) {
        std::cout << "Double exception: "
                  << error << '\n';
    }

    return 0;
}
```

Output:

```text
String exception: File unavailable
```

### Why Multiple Catch Blocks?

Different errors ke liye different recovery strategies ho sakti hain.

Example:

| Exception | Possible Handling |
|---|---|
| Invalid input | Ask user again |
| File unavailable | Show file error |
| Network unavailable | Retry or report failure |
| Invalid account state | Reject transaction |

### Important Rule

Catch handlers ko carefully order karo.

Agar base-class exception handler pehle aa gaya, toh derived-class exceptions bhi us handler se match ho sakti hain.

Example:

```cpp
catch (const std::exception& e) {
    // General standard exception handler
}
```

Is handler ko usually specific derived exception handlers ke baad rakhna chahiye.

---

## 8. Catch-All Handler

Kabhi-kabhi tum unknown exception types ko bhi catch karna chahte ho.

C++ provide karta hai:

```cpp
catch (...) {
    // Catch unmatched exception types
}
```

Example:

```cpp
#include <iostream>

int main() {
    try {
        throw 3.14;
    }
    catch (int value) {
        std::cout << "Integer: " << value;
    }
    catch (...) {
        std::cout << "Unknown exception caught\n";
    }

    return 0;
}
```

Output:

```text
Unknown exception caught
```

### Catch-All Ka Use Kab Karein?

- Top-level error boundary.
- Logging unexpected failures.
- Cleanup and controlled shutdown.
- Unknown exception types ko preventively handle karna.

Lekin catch-all ke andar exception ko silently ignore mat karo.

Agar application ko error details chahiye, toh appropriate typed exceptions prefer karo.

---

# 🧠 PART C — EXCEPTION PROPAGATION

## 9. Exception Propagation Kya Hai?

Ab ek important concept samajhte hain.

Suppose ek function exception throw karta hai, lekin us function mein matching `catch` block nahi hai.

Kya hoga?

Exception caller function tak propagate ho sakti hai.

Is process ko **Exception Propagation** kehte hain.

### Example

```cpp
#include <iostream>

void withdraw() {
    throw 500;
}

void processTransaction() {
    withdraw();
}

int main() {
    try {
        processTransaction();
    }
    catch (int error) {
        std::cout << "Transaction error: "
                  << error << '\n';
    }

    return 0;
}
```

Output:

```text
Transaction error: 500
```

### Execution Flow

```text
main()
  |
  v
processTransaction()
  |
  v
withdraw()
  |
  v
throw 500
  |
  v
No matching handler in withdraw()
  |
  v
Propagate to processTransaction()
  |
  v
No matching handler
  |
  v
Propagate to main()
  |
  v
catch(int error)
```

### Important Understanding

Exception ko wahi handle karna zaroori nahi jahan woh originate hui thi.

Kabhi lower-level function error detect karta hai aur higher-level function decide karta hai ki recovery kaise karni hai.

Ye separation large applications mein useful hai.

---

## 10. Stack Unwinding

Ye chapter ka ek important C++ concept hai. 🎯

Jab exception throw hoti hai aur matching handler search kiya jata hai, toh stack unwinding ke process mein intervening automatic objects destroy kiye jaate hain.

### Example

```cpp
#include <iostream>

class Demo {
public:
    Demo() {
        std::cout << "Constructor called\n";
    }

    ~Demo() {
        std::cout << "Destructor called\n";
    }
};

void process() {
    Demo obj;

    std::cout << "Inside process\n";

    throw 100;
}

int main() {
    try {
        process();
    }
    catch (int error) {
        std::cout << "Caught: "
                  << error << '\n';
    }

    return 0;
}
```

### Output

```text
Constructor called
Inside process
Destructor called
Caught: 100
```

### Kya Hua?

1. `process()` execute hua.
2. `obj` construct hua.
3. Exception throw hui.
4. Function se stack unwinding start hui.
5. `obj` ka destructor call hua.
6. Exception caller tak propagate hui.
7. Matching catch block execute hua.

### Industry Importance

Stack unwinding RAII ke saath milkar resource safety mein help karta hai.

Agar tum file streams, smart pointers aur standard containers use kar rahe ho, toh exceptional paths par bhi unke destructors resources release karne mein help karte hain.

**Remember:** Exception handling aur RAII ek doosre ke strong companions hain. ❤️

---

# 🏗️ PART D — STANDARD EXCEPTIONS

## 11. Standard Exception Classes

C++ Standard Library common exceptional conditions ke liye predefined exception classes provide karti hai.

Most standard exception classes ka base class `std::exception` hota hai.

Header:

```cpp
#include <exception>
```

Common standard exceptions ke headers alag-alag ho sakte hain.

### Important Standard Exceptions

| Exception | Purpose |
|---|---|
| `std::exception` | Base class for standard exceptions |
| `std::runtime_error` | Runtime-related errors |
| `std::logic_error` | Logic-related errors |
| `std::invalid_argument` | Invalid argument |
| `std::out_of_range` | Value/index outside valid range |
| `std::length_error` | Exceeds permitted size |
| `std::bad_alloc` | Memory allocation failure |

### Example — `std::runtime_error`

```cpp
#include <iostream>
#include <stdexcept>

int main() {
    try {
        throw std::runtime_error(
            "Unable to process request"
        );
    }
    catch (const std::runtime_error& error) {
        std::cout << error.what() << '\n';
    }

    return 0;
}
```

Output:

```text
Unable to process request
```

### What Is `what()`?

`what()` exception ka explanatory message return karta hai as a null-terminated character string.

It is declared by `std::exception`.

---

## 12. Example — Invalid Argument

Suppose function ko positive number chahiye.

```cpp
#include <iostream>
#include <stdexcept>

double calculateSquareRootInput(double number) {
    if (number < 0) {
        throw std::invalid_argument(
            "Number must be non-negative"
        );
    }

    return number;
}

int main() {
    try {
        std::cout << calculateSquareRootInput(-10);
    }
    catch (const std::invalid_argument& error) {
        std::cout << error.what() << '\n';
    }

    return 0;
}
```

Output:

```text
Number must be non-negative
```

Yahan `std::invalid_argument` use karna meaningful hai because function ko invalid input provide kiya gaya.

---

## 13. Example — Out of Range

Suppose tum array access kar rahe ho.

`std::vector::at()` invalid index ke case mein `std::out_of_range` throw karta hai.

```cpp
#include <iostream>
#include <vector>

int main() {
    std::vector<int> numbers = {
        10, 20, 30
    };

    try {
        std::cout << numbers.at(10) << '\n';
    }
    catch (const std::out_of_range& error) {
        std::cout << error.what() << '\n';
    }

    return 0;
}
```

Yahan index `10` valid range mein nahi hai.

`std::vector::at()` bounds checking karta hai.

**Important difference:**

```cpp
numbers[10];
```

Out-of-range index par undefined behaviour ho sakta hai.

Whereas:

```cpp
numbers.at(10);
```

Out-of-range access par `std::out_of_range` throw karta hai.

---

# 🧩 PART E — CUSTOM EXCEPTIONS

## 14. Custom Exception Kya Hai?

Standard exceptions common error categories cover karti hain.

Lekin application-specific errors ke liye tum apni exception classes design kar sakte ho.

Example:

- Insufficient balance
- Invalid account ID
- Product not available
- Device connection failed
- Authentication rejected

Custom exceptions ka benefit hai ki error domain-specific aur meaningful ban sakta hai.

### First Custom Exception

```cpp
#include <iostream>
#include <exception>

class InvalidAgeException : public std::exception {
public:
    const char* what() const noexcept override {
        return "Age cannot be negative";
    }
};

int main() {
    try {
        int age = -5;

        if (age < 0) {
            throw InvalidAgeException();
        }
    }
    catch (const InvalidAgeException& error) {
        std::cout << error.what() << '\n';
    }

    return 0;
}
```

Output:

```text
Age cannot be negative
```

### Understanding the Design

```cpp
class InvalidAgeException : public std::exception
```

Custom exception standard exception hierarchy se inherit kar rahi hai.

```cpp
const char* what() const noexcept override
```

- `const char*`: Message return type.
- `what()`: Base exception function.
- `const`: Function object state modify nahi karta.
- `noexcept`: Function exception throw nahi karega.
- `override`: Base virtual function override ho raha hai.

---

## 15. Custom Exception With Additional Information

Kabhi-kabhi sirf message enough nahi hota.

Suppose account withdrawal fail hui. Humein requested amount aur available balance dono chahiye.

### Complete Program

```cpp
#include <iostream>
#include <stdexcept>
#include <string>

class InsufficientBalanceException
    : public std::runtime_error {

private:
    double requested;
    double available;

public:
    InsufficientBalanceException(
        double request,
        double balance
    )
        : std::runtime_error(
              "Insufficient account balance"
          ),
          requested(request),
          available(balance) {
    }

    double getRequested() const {
        return requested;
    }

    double getAvailable() const {
        return available;
    }
};

int main() {
    try {
        double balance = 2000;
        double withdrawal = 5000;

        if (withdrawal > balance) {
            throw InsufficientBalanceException(
                withdrawal,
                balance
            );
        }

        balance -= withdrawal;
    }
    catch (
        const InsufficientBalanceException& error
    ) {
        std::cout << error.what() << '\n';

        std::cout << "Requested: "
                  << error.getRequested() << '\n';

        std::cout << "Available: "
                  << error.getAvailable() << '\n';
    }

    return 0;
}
```

### Output

```text
Insufficient account balance
Requested: 5000
Available: 2000
```

### Engineering Takeaway

Custom exceptions application-specific information carry kar sakti hain.

Large applications mein meaningful exception types debugging aur error handling ko more structured bana sakte hain.

---

# 🏦 PART F — COMPLETE PRACTICAL PROJECT

## 16. Mini Project: Banking Transaction Simulator

Ab tak tumne separate examples dekhe.

Ab sabko combine karte hain:

- Classes
- Encapsulation
- Functions
- Exceptions
- Custom exception classes
- Validation
- Error handling

### Requirements

Create a `BankAccount` class supporting:

1. Deposit.
2. Withdrawal.
3. Balance inquiry.
4. Invalid amount handling.
5. Insufficient balance handling.

### Complete Program

```cpp
#include <iostream>
#include <stdexcept>

class InvalidAmountException
    : public std::runtime_error {

public:
    InvalidAmountException()
        : std::runtime_error(
              "Transaction amount must be positive"
          ) {
    }
};

class InsufficientBalanceException
    : public std::runtime_error {

public:
    InsufficientBalanceException()
        : std::runtime_error(
              "Insufficient account balance"
          ) {
    }
};

class BankAccount {
private:
    double balance;

public:
    explicit BankAccount(double initialBalance)
        : balance(initialBalance) {

        if (initialBalance < 0) {
            throw InvalidAmountException();
        }
    }

    void deposit(double amount) {
        if (amount <= 0) {
            throw InvalidAmountException();
        }

        balance += amount;
    }

    void withdraw(double amount) {
        if (amount <= 0) {
            throw InvalidAmountException();
        }

        if (amount > balance) {
            throw InsufficientBalanceException();
        }

        balance -= amount;
    }

    double getBalance() const {
        return balance;
    }
};

int main() {
    try {
        BankAccount account(2000);

        account.deposit(1000);

        account.withdraw(500);

        std::cout << "Current balance: "
                  << account.getBalance() << '\n';

        account.withdraw(5000);
    }
    catch (
        const InsufficientBalanceException& error
    ) {
        std::cout << "Transaction failed: "
                  << error.what() << '\n';
    }
    catch (
        const InvalidAmountException& error
    ) {
        std::cout << "Invalid transaction: "
                  << error.what() << '\n';
    }
    catch (const std::exception& error) {
        std::cout << "Unexpected error: "
                  << error.what() << '\n';
    }

    return 0;
}
```

### Output

```text
Current balance: 2500
Transaction failed: Insufficient account balance
```

### Step-by-Step Execution

Initial balance:

```text
2000
```

Deposit:

```text
2000 + 1000 = 3000
```

Withdrawal:

```text
3000 - 500 = 2500
```

Next withdrawal:

```text
Requested: 5000
Available: 2500
```

Insufficient balance exception throw hoti hai.

Matching catch block transaction failure report karta hai.

### Important Design Observation

Withdrawal operation mein validation balance modification se pehle hoti hai.

Isliye insufficient balance condition par balance unchanged rehta hai.

Ye object invariant preserve karne ka ek basic example hai.

---

# 🏢 PART G — INDUSTRY REALITY CHECK

## 17. Hypothetical Engineering Scenario: File Processing Service

Imagine karo tum ek desktop application ya Android native component bana rahe ho jo configuration files read karta hai.

Application ko:

1. File locate karni hai.
2. File open karni hai.
3. Content read karna hai.
4. Data validate karna hai.
5. Configuration apply karni hai.

### Production-Style Problem

Suppose file available nahi hai.

Poor implementation:

```cpp
// Pseudocode
openFile();
readData();
applyConfiguration();
```

Application file-open failure ko ignore kar deti hai.

Result:

- Invalid configuration.
- Incorrect application state.
- Misleading output.
- Difficult debugging.

### Root Cause Analysis

Engineer ko investigate karna chahiye:

- File path correct hai?
- File exist karti hai?
- Permission available hai?
- File format valid hai?
- Read operation successfully complete hui?

### Improved Design

```cpp
#include <fstream>
#include <stdexcept>
#include <string>

std::string readConfiguration(
    const std::string& path
) {
    std::ifstream file(path);

    if (!file) {
        throw std::runtime_error(
            "Unable to open configuration file"
        );
    }

    std::string content;

    if (!std::getline(file, content)) {
        throw std::runtime_error(
            "Unable to read configuration"
        );
    }

    return content;
}
```

Caller:

```cpp
#include <iostream>

int main() {
    try {
        std::string config =
            readConfiguration("config.txt");

        std::cout << config << '\n';
    }
    catch (const std::exception& error) {
        std::cerr << "Configuration error: "
                  << error.what() << '\n';
    }

    return 0;
}
```

### Testing Strategy

| Test Case | Expected Behaviour |
|---|---|
| Existing valid file | Content returned |
| Missing file | Exception reported |
| Empty file | Defined empty-file behaviour |
| Invalid format | Validation failure |
| Permission denied | File error handled |

### Engineering Trade-Offs

Exception handling useful hai, lekin har situation mein exceptions use karna compulsory nahi.

For example:

- Exceptional failures ke liye exceptions suitable ho sakti hain.
- Frequently expected conditions ke liye explicit return values more appropriate ho sakti hain.
- Performance-critical code mein error-handling strategy carefully evaluate karni chahiye.

Modern C++ mein `std::optional` aur `std::expected` jaise types bhi value-based error handling provide karte hain. `std::expected` C++23 feature hai.

**Industry takeaway:** Error handling strategy application requirements, performance, recoverability aur API design ke according select hoti hai.

---

# 🛡️ PART H — EXCEPTION SAFETY

## 18. Exception Safety Kya Hai?

Exception safety ka matlab hai ki exception occur hone par program objects aur resources ki correctness maintain kare.

Sirf exception catch kar lena enough nahi.

Program ki state bhi valid rehni chahiye.

C++ mein commonly three exception safety guarantees discuss ki jaati hain.

### A. No-Throw Guarantee

Operation exception throw nahi karega.

Example:

```cpp
void cleanup() noexcept;
```

`noexcept` function declaration ka part hai.

Agar `noexcept` function se exception escape karti hai, toh `std::terminate()` call hota hai.

### B. Strong Exception Guarantee

Operation either successfully complete hota hai, ya failure par observable state unchanged rehti hai.

Conceptual example:

```text
Operation starts
       |
       v
Success? ---- Yes ----> Commit changes
       |
       No
       |
       v
Original state preserved
```

### C. Basic Exception Guarantee

Failure ke baad object valid state mein rehta hai, lekin uski value change ho sakti hai.

### Comparison

| Guarantee | Meaning |
|---|---|
| No-Throw | Operation does not let exceptions escape |
| Strong | Failure leaves observable state unchanged |
| Basic | Failure leaves object valid, but state may change |

### Practical Importance

Resource-managing classes mein exception safety especially important hoti hai.

RAII, smart pointers, standard containers aur carefully designed operations exception-safe programming mein help karte hain.

---

## 19. RAII And Exception Handling

Tumne Chapter 17 mein RAII study kiya tha.

Ab uska connection samjho.

Suppose manually resource allocate kiya:

```cpp
int* data = new int[100];
```

Ab beech mein exception throw ho gayi.

Agar cleanup manually handle nahi kiya, toh memory leak ho sakti hai.

Modern approach:

```cpp
#include <iostream>
#include <memory>
#include <stdexcept>

int main() {
    try {
        auto data =
            std::make_unique<int[]>(100);

        data[0] = 50;

        throw std::runtime_error(
            "Processing failed"
        );
    }
    catch (const std::exception& error) {
        std::cout << error.what() << '\n';
    }

    return 0;
}
```

Exception propagate hone par stack unwinding hoti hai.

`unique_ptr` destroy hota hai aur allocated memory release kar deta hai.

**Yahi RAII ki real power hai.** 🔥

---

# ⚠️ PART I — COMMON MISTAKES

## 20. Exception Handling Mistakes

### Mistake 1 — Catching Everything Without Understanding

```cpp
catch (...) {
    // Ignore
}
```

Problem: Error silently hide ho sakta hai.

Better: Appropriate exception types handle karo aur unexpected failures ko log/report karo.

### Mistake 2 — Catching Standard Exceptions By Value

Avoid:

```cpp
catch (std::exception error) {
}
```

Prefer:

```cpp
catch (const std::exception& error) {
}
```

Reference use karne se unnecessary copying aur polymorphic slicing avoid hoti hai.

### Mistake 3 — Throwing Raw Pointers

Avoid:

```cpp
throw new std::runtime_error("Error");
```

Isse unnecessary manual ownership complexity create hoti hai.

Prefer:

```cpp
throw std::runtime_error("Error");
```

### Mistake 4 — Returning From Catch Without Understanding State

Exception handler execute hona automatically guarantee nahi karta ki application state correct hai.

Always check object invariants and resource ownership.

### Mistake 5 — Using Exceptions For Ordinary Control Flow

Har `if` condition ke liye exception throw karna poor design ho sakta hai.

Expected conditions ko simple conditional logic ya result types se handle karna often better hai.

---

# 🧪 PART J — HANDS-ON CODING LAB

## 21. Level 1 — Foundation Problems

### Problem 1: Positive Number Validator

Create a function:

```cpp
void validateAge(int age);
```

Requirements:

- Negative age par exception throw karo.
- Valid age par normal execution continue karo.
- `catch` mein error display karo.

### Problem 2: Division Calculator

Create a division function.

Requirements:

- Denominator zero hone par exception throw karo.
- Valid division perform karo.
- Error handle karo.

### Problem 3: Multiple Exceptions

Different conditions ke liye:

- Integer exception.
- String exception.
- Double exception.

Use multiple catch blocks.

---

## 22. Level 2 — Application Problems

### Problem 4: Bank Account

Implement:

- Deposit.
- Withdrawal.
- Invalid amount exception.
- Insufficient balance exception.

### Problem 5: File Reader

Implement a function that:

- Opens a file.
- Reads content.
- Reports failure through exceptions.
- Handles empty files appropriately.

### Problem 6: Student Marks Validator

Create a class that accepts student marks.

Requirements:

- Marks must be between 0 and 100.
- Invalid marks should throw a custom exception.
- Error message should include the invalid value.

---

## 23. Level 3 — Engineering Challenge 🔥

### Challenge: Device Configuration Manager

Imagine karo tum ek native configuration component develop kar rahe ho.

Requirements:

1. Store device configuration.
2. Validate brightness between 0 and 100.
3. Validate volume between 0 and 100.
4. Throw custom exceptions for invalid values.
5. Prevent invalid configuration from replacing valid configuration.
6. Add a configuration loading function.
7. Handle file errors.
8. Test multiple failure scenarios.

### Testing Checklist

| Test | Expected Result |
|---|---|
| Brightness = 50 | Accepted |
| Brightness = -1 | Rejected |
| Brightness = 101 | Rejected |
| Volume = 0 | Accepted |
| Missing configuration file | Error handled |
| Invalid configuration | Existing valid state preserved |

**Bonus:** Design the configuration update to provide the strong exception guarantee.

---

# 📝 PART K — AKTU EXAM PREPARATION

## 24. Important Definitions

### Exception Handling

Exception handling is a C++ mechanism used to detect, communicate and handle exceptional runtime conditions using `try`, `throw` and `catch`.

### Exception Propagation

Exception propagation is the process through which an exception moves from the function where it is thrown toward an appropriate matching handler.

### Stack Unwinding

Stack unwinding is the process of destroying automatic objects in exited scopes while searching for a matching exception handler.

### Custom Exception

A custom exception is a user-defined exception type created to represent application-specific failure conditions.

### Exception Safety

Exception safety describes the guarantees an operation provides about program state and resource integrity when an exception occurs.

---

## 25. Important AKTU-Style Questions

### Short Answer Questions

1. What is exception handling?
2. Explain `try`, `throw` and `catch`.
3. What is exception propagation?
4. What is stack unwinding?
5. What is a catch-all handler?
6. What is a custom exception?
7. What is the purpose of `what()`?
8. What is `std::runtime_error`?
9. Explain `std::invalid_argument`.
10. What is the role of `noexcept`?

### Long Answer Questions

1. Explain exception handling in C++ with a suitable program.
2. Explain multiple catch blocks with an example.
3. Explain exception propagation and stack unwinding.
4. Explain standard exception classes.
5. Explain custom exception classes with a program.
6. Explain exception safety and its guarantees.
7. Explain the relationship between RAII and exception handling.

### Programming Questions

1. Write a program to handle division by zero.
2. Create a custom exception for invalid age.
3. Write a banking application using exception handling.
4. Demonstrate multiple catch blocks.
5. Implement a custom exception carrying additional information.

---

# 🎯 PART L — INTERVIEW & GATE CONCEPTS

## 26. Interview Questions

**Q1. What is the purpose of exception handling?**

To handle exceptional conditions and separate error handling from normal execution flow.

**Q2. What happens after a throw statement?**

The remaining statements in the current try block are skipped, and the runtime searches for a matching handler.

**Q3. What is stack unwinding?**

Automatic objects in exited scopes are destroyed while the exception propagates toward a matching handler.

**Q4. Can we use multiple catch blocks?**

Yes. Different exception types can have different handlers.

**Q5. What does `catch(...)` do?**

It catches exceptions that were not handled by earlier matching handlers.

**Q6. Why should standard exceptions generally be caught by const reference?**

To avoid unnecessary copying and object slicing.

**Q7. What is the difference between `throw;` and `throw expression;`?**

`throw expression;` throws a new exception object. A bare `throw;` rethrows the currently handled exception and is valid inside an active handler.

**Q8. What happens if no matching handler is found?**

The exception remains uncaught and `std::terminate()` is invoked.

**Q9. What is the purpose of `noexcept`?**

It specifies that an exception is not allowed to escape the function.

**Q10. How does RAII help exception safety?**

RAII-managed resources are released through destructors during normal scope exit and stack unwinding.

---

# 📌 27. Chapter Summary — What Must Stay in Your Mind?

| Concept | Key Takeaway |
|---|---|
| Exception | Represents an exceptional condition |
| `try` | Contains potentially exceptional operations |
| `throw` | Generates or rethrows an exception |
| `catch` | Handles a matching exception |
| Multiple Catch | Handles different exception types |
| Catch-All | Handles otherwise unmatched exception types |
| Propagation | Moves exception toward a handler |
| Stack Unwinding | Destroys automatic objects in exited scopes |
| Standard Exceptions | Library-provided error types |
| Custom Exceptions | Application-specific error types |
| RAII | Automatic resource management |
| Exception Safety | Preserves valid state and resource integrity |

---

# 🧠 28. Final Engineering Mindset

Yaar, aaj ka chapter tumhari programming thinking mein ek important improvement laata hai. ❤️

Pehle tum sochte the:

**"Mera program kaise chalega?"**

Ab tumhe ye bhi sochna hai:

- Agar input invalid hua toh?
- Agar file open nahi hui toh?
- Agar resource unavailable hua toh?
- Agar operation halfway fail ho gaya toh?
- Kya existing object state safe rahegi?
- Kya memory properly release hogi?
- Kya user ko meaningful error message milega?

Yehi difference hai code likhne aur reliable software engineer ki tarah sochne mein. 🚀

### Chapter Completion Checklist

- [ ] Error categories samajh li.
- [ ] `try`, `throw`, `catch` implement kiya.
- [ ] Multiple catch blocks use kiye.
- [ ] Catch-all handler samjha.
- [ ] Exception propagation samjhi.
- [ ] Stack unwinding practically observe ki.
- [ ] Standard exceptions use ki.
- [ ] Custom exception class banayi.
- [ ] Exception safety samjhi.
- [ ] RAII ka connection samjha.
- [ ] At least three coding problems solve kiye.

### 🏆 Final Challenge

Without looking at this chapter, build a small banking application that:

1. Creates an account.
2. Accepts deposits.
3. Supports withdrawals.
4. Rejects invalid amounts.
5. Rejects insufficient balance.
6. Uses custom exception classes.
7. Preserves account state after failed transactions.
8. Reports errors meaningfully.

Agar tum ye independently implement kar paate ho, toh tumne exception handling ka actual engineering purpose samajh liya hai! 💪🔥

---

## ⏭️ NEXT CHAPTER 26 — INTRODUCTION TO STL, CONTAINERS & ITERATORS

Ab hum C++ ke ek extremely useful ecosystem mein enter karne wale hain: **Standard Template Library (STL).**

Imagine karo tumhe ek dynamic list, stack, queue, searching algorithm aur sorting algorithm implement karna hai.

Kya har baar sab kuch zero se likhna padega?

STL tumhe reusable, standardised components provide karti hai.

Next chapter mein hum containers, iterators aur algorithms ki foundation build karenge.

Ab tumhara focus sirf language syntax nahi, balki efficient software development hoga. 😎💻
