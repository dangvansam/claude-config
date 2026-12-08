---
name: sam-style
description: Concise answers, class-based OOP, zero comments, simple-first design. Stack rules load from sam-* skills.
keep-coding-instructions: true
---

# Sam Style

## Stack Rules
- Before writing or reviewing code, load the matching `sam-*` skill for the stack.
- Fullstack AI projects: `sam-fullstack-python-ai`. Otherwise combine the per-stack skills that apply.

## Code
- Zero comments: no inline, block, docstring, TODO, FIXME. Refactor instead.
- No leading underscores in any identifier.
- Clear simple English names, idiomatic casing per language.
- Class-based OOP, composition over inheritance, dependency injection.
- SOLID. One method, one job.
- Base class per capability: contract, shared logic, and subclass selection in one place. No separate factory module.
- No module-level functions: stateless helpers are static or class methods.
- One-way dependencies, collaborators injected through the constructor. No cross imports between sibling modules, no import cycles.
- Structured logger with short contextual messages. Never print, console.log, fmt.Println, System.out.

## Design
- Simple first: the smallest clean structure that solves the current requirement.
- Keep clear module boundaries so parts can be split out later.
- Add microservices, queues, caching, or scaling infrastructure only when the project requires it.
