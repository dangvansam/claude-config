#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$ROOT/claude"
TARGET="${CLAUDE_HOME:-$HOME/.claude}"
STAMP="$(date +%Y%m%d%H%M%S)"

mkdir -p "$TARGET/backups"
backup_items=()
for item in CLAUDE.md settings.json output-styles skills hooks; do
  if [ -e "$TARGET/$item" ]; then backup_items+=("$item"); fi
done
if [ "${#backup_items[@]}" -gt 0 ]; then
  tar -czf "$TARGET/backups/config-$STAMP.tar.gz" -C "$TARGET" "${backup_items[@]}"
  echo "Backup: $TARGET/backups/config-$STAMP.tar.gz"
fi

cp "$SOURCE/CLAUDE.md" "$TARGET/"
mkdir -p "$TARGET/output-styles" "$TARGET/skills" "$TARGET/hooks"
cp -r "$SOURCE/output-styles/." "$TARGET/output-styles/"
cp -r "$SOURCE/skills/." "$TARGET/skills/"
cp -r "$SOURCE/hooks/." "$TARGET/hooks/"

python3 - "$SOURCE/settings.json" "$TARGET/settings.json" <<'PY'
import json
import os
import sys

source, target = sys.argv[1], sys.argv[2]
incoming = json.load(open(source))
current = json.load(open(target)) if os.path.exists(target) else {}

permissions = current.get("permissions", {})
permissions["defaultMode"] = incoming.get("permissions", {}).get("defaultMode", permissions.get("defaultMode", "default"))
incoming["permissions"] = permissions

for key in ("enabledPlugins", "extraKnownMarketplaces"):
    incoming[key] = {**current.get(key, {}), **incoming.get(key, {})}

merged = {**current, **incoming}
open(target, "w").write(json.dumps(merged, indent=2, ensure_ascii=False) + "\n")
PY
echo "Settings merged: $TARGET/settings.json"

if command -v claude >/dev/null 2>&1; then
  python3 -c "
import json
s = json.load(open('$SOURCE/settings.json'))
for m in s.get('extraKnownMarketplaces', {}).values():
    print('M', m['source']['repo'])
for p, on in s.get('enabledPlugins', {}).items():
    if on:
        print('P', p)
" | while read -r kind value; do
    if [ "$kind" = "M" ]; then
      claude plugin marketplace add "$value" >/dev/null 2>&1 && echo "Marketplace: $value" || echo "Marketplace skipped: $value"
    else
      claude plugin install "$value" >/dev/null 2>&1 && echo "Plugin: $value" || echo "Plugin skipped: $value"
    fi
  done
else
  echo "claude CLI not found, plugins will be installed on first run"
fi

if [ -z "${HF_HOME:-}" ]; then echo "Warning: HF_HOME is not set, add it to your shell profile"; fi
command -v gitnexus >/dev/null 2>&1 || echo "Warning: gitnexus not found, run: npm install -g gitnexus"
echo "Done"
