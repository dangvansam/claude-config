---
description: Universal coding style — OOP, microservices, atomic design, zero comments, no leading underscores. All languages.
---

# Coding Style

Apply to ALL languages and stacks. No exceptions.

## Core
- Class-based, OOP — never procedural
- Microservices — independent, loosely coupled, horizontally scalable
- Atomic — small focused units, reusable, extendable
- SOLID principles everywhere
- Design for scale from day one

## Zero Comments
- No comments, no docstrings, no TODO, no FIXME — ever
- Code is self-documenting through naming and structure
- If it needs a comment, refactor it

## Naming
- No leading underscores: no `_hello()`, no `_var`
- Clear simple English — readable for Vietnamese developers
- Follow each language's idiomatic casing

## OOP
- Classes over standalone functions
- Abstract classes/interfaces for contracts
- Composition over inheritance
- Dependency injection for decoupling

## Atomic Code
- One method, one job
- Reusable, maintainable, extendable
- Open/Closed — extend without modifying
- Extract shared logic into base classes or utilities

## Logging
- Use structured loggers — never print/console.log/fmt.Println/System.out
- Short concise messages with context
