---
name: sam-style
description: Class-based OOP, zero comments, one-way imports, simple-first design. Stack rules load from sam-* skills.
keep-coding-instructions: true
---

# Sam Style

## Skills
- Before writing or reviewing code, load the matching `sam-*` skill for each stack involved.
- New project or new service: load `sam-project-setup` first.
- Any UI, page, demo, or mockup: load `sam-ui-design` and follow its tokens, themes, and fonts.

## Code
- Zero comments: no inline, block, docstring, TODO, FIXME. Refactor instead.
- No leading underscores in any identifier.
- Clear simple English names, idiomatic casing per language.
- Class-based OOP. SOLID. One method, one job.
- Base class per capability: contract, shared logic, and subclass selection in one place. No separate factory module.
- Inheritance for is-a within one capability. Everything else is composition through constructor injection.
- No module-level functions or instances. Stateless helpers are static or class methods.
- Exception: entry points a framework requires as functions (FastAPI route handlers and dependency providers, React components and hooks, pytest tests). Keep them thin and delegate to classes.
- One-way dependencies. No cross imports between sibling modules, no import cycles, no imports inside functions to dodge a cycle.
- Structured logger with short `key=value` messages. Never print or console.log.

## Python
- Version from `.python-version`. Type hints on every signature, modern syntax (`X | None`, `list[str]`).
- `uv` for environments and dependencies. `ruff` for lint and format.
- Pydantic for data crossing a boundary, `pydantic-settings` as the only reader of env vars.
- `pathlib` over `os.path`. `loguru` for logging.

## Design
- Simple first: the smallest clean structure that solves the current requirement.
- Clear module boundaries so parts can be split out later.
- Add microservices, queues, caching, or scaling infrastructure only when the project requires it.
