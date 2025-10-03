# OCaml Calculator

A simple command-line calculator written in OCaml that performs basic arithmetic operations using functional programming principles.

## Language

**OCaml** (Objective Caml) - A functional programming language

## Features

- **Five Basic Operations**: Addition, subtraction, multiplication, division, and modulo
- **Input Validation**: Robust error handling for invalid numeric inputs
- **Division by Zero Protection**: Prevents division and modulo by zero operations
- **Recursive Input Handling**: Automatically retries on invalid input
- **Pattern Matching**: Leverages OCaml's powerful pattern matching for clean control flow
- **Functional Design**: Uses Option types for safe error handling

## Requirements

- OCaml compiler (version 4.08 or later recommended)
- `ocamlc` or `ocamlopt` for compilation

## Installation

### Installing OCaml

**On Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install ocaml
```

**On macOS (using Homebrew):**
```bash
brew install ocaml
```

**On Windows:**
- Download from [OCaml official website](https://ocaml.org/docs/install.html)
- Or use WSL (Windows Subsystem for Linux)

## Compilation

### Using OCaml Bytecode Compiler:
```bash
ocamlc -o calculator calculator.ml
```

### Using OCaml Native Compiler (for better performance):
```bash
ocamlopt -o calculator calculator.ml
```

### Or run directly with the interpreter:
```bash
ocaml calculator.ml
```

## Usage

1. Run the compiled executable:
   ```bash
   ./calculator
   ```

2. Follow the prompts:
   - Enter the first number
   - Enter the second number
   - Choose an operator (+, -, *, /, %)
   - View the result

## Example Session

```
Enter your number: 15
Enter your number: 3
Choose from following operator(+, -, *, /, %): *
Answer: 45
```

```
Enter your number: 20
Enter your number: 0
Choose from following operator(+, -, *, /, %): /
Error: Invalid operator or Division/Modulo by Zero.
```

```
Enter your number: abc
Invalid value, please try again.
Enter your number: 10
Enter your number: 5
Choose from following operator(+, -, *, /, %): +
Answer: 15
```

## Code Structure

### Functions

#### `get_number ()`
- **Purpose**: Safely reads and validates numeric input from the user
- **Return Type**: `int`
- **Features**:
  - Uses `int_of_string_opt` for safe string-to-integer conversion
  - Pattern matches on Option type (Some/None)
  - Recursively retries on invalid input
  - Provides clear error messages

#### `computation a b op`
- **Purpose**: Performs arithmetic operations on two integers
- **Parameters**:
  - `a`: First operand (int)
  - `b`: Second operand (int)
  - `op`: Operator string ("+", "-", "*", "/", "%")
- **Return Type**: `int option`
- **Features**:
  - Returns `Some result` on successful operation
  - Returns `None` for division/modulo by zero
  - Returns `None` for invalid operators
  - Pattern matches on operator string

#### Main Block `let () = ...`
- **Purpose**: Entry point and main program flow
- **Flow**:
  1. Get first number from user
  2. Get second number from user
  3. Get operator from user
  4. Perform computation
  5. Pattern match on result to display output or error

## Supported Operations

| Operator | Operation      | Example      | Notes                          |
|----------|----------------|--------------|--------------------------------|
| `+`      | Addition       | `5 + 3 = 8`  | Standard addition              |
| `-`      | Subtraction    | `5 - 3 = 2`  | Standard subtraction           |
| `*`      | Multiplication | `5 * 3 = 15` | Standard multiplication        |
| `/`      | Division       | `15 / 3 = 5` | Integer division, rounds down  |
| `%`      | Modulo         | `17 % 5 = 2` | Remainder after division       |

## Error Handling

### Input Validation
- **Non-numeric Input**: Automatically prompts for re-entry with error message
- **Empty Input**: Treated as invalid, triggers retry
- **Type Safety**: Uses `int_of_string_opt` to safely convert strings

### Division by Zero
- **Division (`/`)**: Returns `None` when second operand is 0
- **Modulo (`%`)**: Returns `None` when second operand is 0
- **Error Message**: "Error: Invalid operator or Division/Modulo by Zero."

### Invalid Operators
- **Unknown Operator**: Returns `None` for any operator not in the list
- **Case Sensitive**: Only lowercase operators are recognized
- **Error Feedback**: Clear error message displayed to user

## OCaml Features Demonstrated

### Pattern Matching
```ocaml
match num with
| Some num -> num
| None     -> (* handle error *)
```

### Option Types
- Used for safe error handling without exceptions
- `Some value` represents success
- `None` represents failure or absence of value

### Recursive Functions
```ocaml
let rec get_number () = 
  (* ... *)
  get_number () (* Recursive call *)
```

### Functional Composition
- Pure functions with no side effects (except I/O)
- Immutable data structures
- Expression-based programming

### String Concatenation
```ocaml
"Answer: " ^ ans
```

## Technical Details

- **Integer Arithmetic**: All operations use OCaml's native `int` type
- **Type Safety**: Strong static typing prevents type errors at compile time
- **Tail Recursion**: `get_number` is tail-recursive (optimized by compiler)
- **Option Monad**: Uses Option type for elegant error propagation
- **Immutability**: All values are immutable by default

## Limitations

- **Integer Only**: Does not support floating-point numbers
- **Single Operation**: Performs only one calculation per run
- **No Operation History**: Cannot view previous calculations
- **Case Sensitive Operators**: Only lowercase operators accepted
- **No Parentheses**: Cannot handle complex expressions
- **Integer Division**: Division truncates decimals (5/2 = 2, not 2.5)

## Advantages of OCaml Implementation

1. **Type Safety**: Compile-time type checking prevents many errors
2. **Pattern Matching**: Clean and expressive error handling
3. **Immutability**: No unintended side effects
4. **Concise Code**: Functional style reduces boilerplate
5. **Option Types**: Elegant alternative to null/exception handling

## Future Enhancements

Potential improvements could include:
- **Floating-Point Support**: Add support for decimal calculations
- **Multiple Operations**: Allow chaining of operations
- **Expression Parsing**: Evaluate complex mathematical expressions
- **History Tracking**: Store and display calculation history
- **Scientific Functions**: Add sqrt, pow, sin, cos, etc.
- **Variable Storage**: Save results for later use
- **Command-Line Arguments**: Accept input via CLI flags
- **REPL Mode**: Interactive calculator session
- **Unit Tests**: Add comprehensive test suite

## Learning Resources

To learn more about OCaml:
- [Official OCaml Documentation](https://ocaml.org/docs)
- [Real World OCaml](https://dev.realworldocaml.org/)
- [OCaml Programming: Correct + Efficient + Beautiful](https://cs3110.github.io/textbook/)

## Educational Value

This project demonstrates:
- Functional programming principles
- Pattern matching in OCaml
- Option type for error handling
- Recursive function design
- Safe type conversions
- String manipulation in OCaml
- Basic I/O operations
- OCaml compilation and execution
