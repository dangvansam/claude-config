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
- If `sam-style` is not active, still apply: no comments or docstrings, no leading underscores, class-based OOP with base classes, constructor injection, one-way imports, structured logging.

## Workspace Boundaries
Keep every artifact inside the repo root. Never write to `/tmp`, `$HOME`, or sibling directories. Only exception: model weights go to `$HF_HOME`.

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

## New Projects
- Load the `sam-project-setup` skill before creating a repo, service, or project `CLAUDE.md`.
- All Python code lives in `src/<package>/`. Root stays clean: no `.env.bak*`, `*_backup/`, stray scripts or docs.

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
