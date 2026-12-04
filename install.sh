#!/usr/bin/env bash
# Copy the skills into an OpenCode skills folder (default: ~/.config/opencode/skills). Never overwrites.
set -euo pipefail
DEST="${1:-$HOME/.config/opencode/skills}"
cd "$(dirname "$0")"
mkdir -p "$DEST"
for d in skills/*/; do
  n=$(basename "$d")
  if [ -e "$DEST/$n" ]; then echo "skip (exists): $n"; else cp -R "$d" "$DEST/$n"; echo "installed: $n"; fi
done
