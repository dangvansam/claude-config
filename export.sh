#!/usr/bin/env bash
set -euo pipefail

SOURCE="${CLAUDE_HOME:-$HOME/.claude}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$ROOT/claude"

rm -rf "$TARGET"
mkdir -p "$TARGET"

cp "$SOURCE/CLAUDE.md" "$TARGET/"
cp -r "$SOURCE/output-styles" "$TARGET/"
cp -r "$SOURCE/hooks" "$TARGET/"

mkdir -p "$TARGET/skills"
for skill in "$SOURCE"/skills/*; do
  name="$(basename "$skill")"
  if [ "$name" = "synced" ]; then continue; fi
  cp -rL "$skill" "$TARGET/skills/$name"
done

sed -i -E 's#let cliPath = "[^"]*";#let cliPath = path.join(path.dirname(process.execPath), "..", "lib", "node_modules", "gitnexus", "dist", "cli", "index.js");#' \
  "$TARGET/hooks/gitnexus/gitnexus-hook.cjs"

python3 - "$SOURCE/settings.json" "$TARGET/settings.json" "$SOURCE" <<'PY'
import json
import sys

source, target, home = sys.argv[1], sys.argv[2], sys.argv[3]
settings = json.load(open(source))
settings["permissions"] = {"defaultMode": settings.get("permissions", {}).get("defaultMode", "default")}
raw = json.dumps(settings, indent=2, ensure_ascii=False).replace(home, "$HOME/.claude")
open(target, "w").write(raw + "\n")
PY

echo "Exported to $TARGET"
