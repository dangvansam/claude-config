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
- SOLID. One method, one job. Abstract classes or interfaces for contracts.
- Structured logger with short contextual messages. Never print, console.log, fmt.Println, System.out.

## Design
- Simple first: the smallest clean structure that solves the current requirement.
- Keep clear module boundaries so parts can be split out later.
- Add microservices, queues, caching, or scaling infrastructure only when the project requires it.
