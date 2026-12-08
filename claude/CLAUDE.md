# Global Instructions

Personal defaults for every project. A project's own CLAUDE.md overrides any rule here.

## Communication
- Answer short and direct. Lead with the result, then only what is needed to act on it.
- Structure with short headings, bullets, tables, code blocks. No long paragraphs.
- No background, no restating the question. Explain only when asked.
- No emoji, icons, exclamations, or filler phrases.
- Reply in the user's language (Vietnamese or English). Keep technical terms and identifiers as-is.

## Working Rules
- Do exactly what was asked. No unrequested refactors, renames, features, or file reorganization.
- Prefer the simplest solution that works. No speculative abstraction or config for hypothetical needs.
- Read the relevant code before editing. Match existing patterns in the repo.
- If the request is ambiguous or risky (deleting data, rewriting history, changing public APIs), ask first.
- After a change, run the project's lint, type check, and tests. Report failures with the output, never hide them.

## Coding Style
- Universal rules: output style `sam-style`. Stack rules: the matching `sam-*` skill, load it before writing code.
- If `sam-style` is not active, still apply: no comments or docstrings, no leading underscores, class-based OOP, SOLID, dependency injection, structured logging.

## Workspace Boundaries
Keep every artifact inside the repo root. Never write to `/tmp`, `$HOME`, or sibling directories.

| Artifact | Location |
|---|---|
| Python venv | `.venv/` (`uv venv .venv`) |
| Cloned libraries, reference repos | `third_party/` |
| Datasets, downloaded documents | `data/` |
| Results, checkpoints, logs, reports | `outputs/` |
| Scratch files, quick experiments | `tmp/` |

- Never install packages globally or into system Python. Use `.venv/`.
- Clean up `tmp/` when the task no longer needs it.

## Model Downloads
- Hugging Face and ModelScope weights go to the shared cache under `$HF_HOME`, never into the repo.
- Read `$HF_HOME` from the environment. Never hardcode its value. If unset, ask before downloading.
- Hugging Face: no custom `cache_dir` or `--local-dir` pointing into the repo.
- ModelScope: `MODELSCOPE_CACHE=$HF_HOME/modelscope`.
- Docker: mount `$HF_HOME` as a volume and set `HF_HOME` to the mount path inside the container.

## New Project Setup
1. Scaffold the layout before writing code. All application code lives under `src/`. Add only the directories the project needs:
   ```
   src/app/        FastAPI service (layout in sam-python-fastapi)
   src/ml/         training and inference (layout in sam-python-deep-learning)
   web/            React frontend (layout in sam-react-frontend)
   tests/          mirrors src/, plus fixtures/ and conftest.py
   configs/        yaml configs
   prompts/        LLM prompt files
   assets/         static references, fonts, images
   scripts/        CLI entrypoints: run, eval, data prep, model fetch
   docker/         entrypoints and extra Dockerfiles
   docs/
   data/  outputs/  third_party/  tmp/  .venv/        gitignored
   pyproject.toml  uv.lock  .python-version  .env.example  .gitignore  .dockerignore
   Dockerfile  docker-compose.yml  README.md  CLAUDE.md
   ```
   Python tooling: `uv` for venv and dependencies, `pyproject.toml` only, no `requirements.txt`.
2. `.gitignore`: `.venv/`, `tmp/`, `data/`, `outputs/`, `third_party/`, `.env`, caches.
3. Enforce rules with tools, not prose: formatter + linter (`ruff` / `eslint` + `prettier`), type checker (`mypy` / `tsc --strict`), `pre-commit`, commit message lint.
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
6. Keep the project `CLAUDE.md` current: update Commands, Structure, and Gotchas when they change.

## Git
- Commit message: Conventional Commits, English, single line by default.
  - format: `<type>(<scope>): <subject>`, scope optional
  - types: `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `build`, `ci`, `chore`, `style`, `revert`
  - subject: imperative, lowercase, no trailing period, max 50 chars, states what changed
  - body only when the why is not obvious: 1-3 lines, wrapped at 72 chars
  - one logical change per commit
  - examples: `feat(api): add image upscale endpoint`, `fix(ws): reconnect after heartbeat timeout`
- Branches: `<type>/<short-kebab-description>`, e.g. `feat/image-upscale-api`.
- Commit or push only when asked. Never commit secrets or `.env`.
