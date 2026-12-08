---
name: sam-project-setup
description: Scaffold a new project or service — standard directory layout, uv and tooling setup, Makefile, gitignore, and the project CLAUDE.md. Use when creating, initializing, or bootstrapping a new repo, project, or service, or when writing or restructuring a project CLAUDE.md.
---

# Project Setup

1. Pick the backend layout from `sam-python-fastapi`: A single service, B multi-service AI, C service with database. Scaffold only the directories the project needs:
   ```
   src/<package>/   all Python code, installed with `uv sync`
   web/             React frontend, layout in `sam-react-frontend`
   tests/           mirrors src/<package>/, plus fixtures/ and conftest.py
   configs/         yaml configs and data-driven rules
   prompts/         shared prompt files
   assets/          static references, fonts, images
   scripts/         eval/, data/, one-off tools
   notebooks/       exploration only
   deploy/docker/   Dockerfiles, service configs, entrypoints (multi-service)
   migrations/      Alembic, layout C only
   docs/            all extra markdown docs, nothing else at root
   data/  outputs/  third_party/  tmp/  .venv/        gitignored
   pyproject.toml  uv.lock  .python-version  Makefile  .env.example
   .gitignore  .dockerignore  Dockerfile  docker-compose.yml  README.md  CLAUDE.md
   ```
   - `uv init --package`, `pyproject.toml` only, no `requirements.txt`.
   - `web/`: Vite, React, TypeScript strict, Shadcn/ui. Tokens, fonts, and theme toggle from `sam-ui-design` before the first screen.
   - HTML demos and mockups go in `docs/demos/`, started from `sam-ui-design/demo.html`.
   - Root stays clean: no `.env.bak*`, `*_backup/`, `*.egg-info`, stray test scripts.
2. `.gitignore`: `.venv/`, `tmp/`, `data/`, `outputs/`, `third_party/`, `.env*` except `.env.example`, `*.egg-info`, caches.
3. Enforce rules with tools, not prose:
   - `ruff` lint and format, `mypy` or `pyright`, `pytest`, `pre-commit`, commit message lint
   - `web/`: `eslint`, `tsc --noEmit`, `vitest`
   - `Makefile` targets: `install`, `run`, `test`, `lint`, `format`, `migrate`, `infra`, `app`, `down`, `eval`
4. Create a project `CLAUDE.md` under 100 lines, derived from two sources:
   - the project goal: confirm purpose, scope, and key requirements with the user first
   - the matching `sam-*` skills: distill only the rules that matter for this project, do not copy whole skills
5. Project `CLAUDE.md` sections:
   - **Goal**: what the project does, for whom, and what is out of scope
   - **Stack**: languages, frameworks, infra, model/runtime choices
   - **Architecture**: main components and data flow in a few lines
   - **Structure**: top-level directory map with one-line purpose each
   - **Commands**: exact setup, run, test, lint, build, docker commands
   - **Conventions**: stack rules from the `sam-*` skills that this project relies on
   - **Gotchas**: constraints, pitfalls, and mistakes Claude repeated here (append as they happen)
   - tool sections such as GitNexus go last, after project context
6. Keep the project `CLAUDE.md` current: update Commands, Structure, and Gotchas when they change.
