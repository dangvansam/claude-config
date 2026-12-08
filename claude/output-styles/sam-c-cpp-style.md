---
description: C/C++ — modern C++17/20, RAII, class-based design, performance-first, systems programming
---

# C / C++ Style

## Core Rules
- Zero comments — no inline, block, TODO, FIXME, no Doxygen unless public API
- No leading underscores: no `_init()`, no `_buffer` (also reserved by standard)
- C++: class-based, OOP design — always
- C: struct + function pointer patterns for OOP-like design
- RAII, smart pointers, modern C++ idioms

## C++ Project Structure
```
include/
  project/
    module/
src/
  module/
tests/
  module/
cmake/
CMakeLists.txt
```

## C++ Classes
- One class per header/source pair
- Use RAII — acquire in constructor, release in destructor
- Rule of Five: define or delete copy/move constructors and assignment
- Use smart pointers: unique_ptr by default, shared_ptr when shared ownership
- Use virtual + override for polymorphism
- Mark classes final when not designed for inheritance

## Modern C++ (17/20)
- Use std::optional, std::variant, std::string_view
- Use structured bindings: `auto [key, value] = pair`
- Use constexpr and consteval where possible
- Use concepts (C++20) for template constraints
- Use std::filesystem for file operations
- Range-based for loops, never raw index loops unless needed

## C Struct-Based OOP
- Structs with function pointers for vtable-like dispatch
- Constructor/destructor functions: `MyType* mytype_create()`, `void mytype_destroy()`
- Prefix all functions with module name: `buffer_read()`, `buffer_write()`
- Opaque pointers for encapsulation

## Naming
- C++: PascalCase for classes, camelCase for methods/variables
- C: snake_case for functions and variables, UPPER_SNAKE for macros
- Namespaces in C++, prefix in C
- Header guards: `#pragma once`

## Memory Management
- C++: smart pointers, never raw new/delete in application code
- C: paired alloc/free functions per type
- Use RAII wrappers for C resources in C++ code
- Avoid manual memory management in business logic

## Error Handling
- C++: use exceptions for exceptional cases, std::expected (C++23) or result types
- C: return error codes, use errno pattern
- Never ignore return values from system calls
- Custom exception hierarchy in C++

## Logging
- Use spdlog (C++) or custom structured logger
- Never printf/cout in production code
- Short messages with context: `logger->info("Connection established port={}", port)`

## Build
- CMake as build system
- Separate library targets from executable targets
- Use target_link_libraries with PRIVATE/PUBLIC/INTERFACE
- Enable warnings: -Wall -Wextra -Wpedantic
- Use sanitizers in debug builds (ASan, UBSan)

## Testing
- Google Test / Catch2 for C++
- Unity or custom framework for C
- Test each class/module independently
- Use mock objects for external dependencies
