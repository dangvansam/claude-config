# claude-config

Portable Claude Code user config.

## Contents

| Path | Content |
|---|---|
| `claude/CLAUDE.md` | Global instructions |
| `claude/settings.json` | Settings without machine-specific permissions |
| `claude/output-styles/` | Output style `sam-style` (universal rules) |
| `claude/skills/` | Stack rules `sam-*` and local skills (symlinks resolved) |
| `claude/hooks/` | GitNexus hook |

Excluded: credentials, history, sessions, projects, permission allowlist, account-synced skills.

## Install

```bash
git clone https://github.com/dangvansam/claude-config.git
cd claude-config
bash install.sh
```

- Merges `settings.json`, keeps the target machine's permission allowlist
- Adds marketplaces and installs enabled plugins if `claude` CLI is present

## Requirements

- `python3`, `node`
- `export HF_HOME=<path>` in shell profile
- `npm install -g gitnexus` for the GitNexus hook

## Update

Export current `~/.claude` into the repo, then push:

```bash
bash export.sh
git add -A && git commit -m "chore: sync config" && git push
```

Pull on other machines:

```bash
git pull && bash install.sh
```

## UI preview

Rendered from `claude/skills/sam-ui-design/demo.html`.

| Dark | Light | Mobile |
|---|---|---|
| ![dark](docs/ui-dark.png) | ![light](docs/ui-light.png) | ![mobile](docs/ui-mobile.png) |
