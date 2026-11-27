#!/bin/bash
# Install these Claude Code rules and scripts into ~/.claude on this Mac.
# Existing files with the same names are backed up first, nothing else is touched.
#   bash install.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
CLAUDE="$HOME/.claude"
BACKUP="$CLAUDE/backups/claude-code-setup-$(date +%Y%m%d-%H%M%S)"

mkdir -p "$CLAUDE/rules" "$CLAUDE/scripts" "$CLAUDE/cache"

backup_if_exists() { # $1 = path relative to ~/.claude
  if [[ -e "$CLAUDE/$1" ]]; then
    mkdir -p "$BACKUP/$(dirname "$1")"
    cp -R "$CLAUDE/$1" "$BACKUP/$1"
  fi
}

while IFS= read -r -d '' file; do
  rel="${file#"$HERE"/}"
  backup_if_exists "$rel"
  mkdir -p "$CLAUDE/$(dirname "$rel")"
  cp "$file" "$CLAUDE/$rel"
done < <(find "$HERE/rules" "$HERE/scripts" -type f -print0)

chmod +x "$CLAUDE/scripts/"*.sh

echo "Installed rules into $CLAUDE/rules and scripts into $CLAUDE/scripts."
[[ -d "$BACKUP" ]] && echo "Previous versions of replaced files: $BACKUP"
echo "Next: grant Screen Recording to your terminal app (System Settings > Privacy & Security)."
