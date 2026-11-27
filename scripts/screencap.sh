#!/bin/bash
# General-purpose full-screen capture, usable from any project (no per-project
# venv or Quartz dependency — just macOS's built-in screencapture).
#
# Requires Screen Recording permission granted to the terminal app running
# Claude Code (System Settings -> Privacy & Security -> Screen Recording).
# If this silently produces a black/blank
# image, re-check it first — failures here are silent, not loud.
set -euo pipefail

OUT="${1:-$HOME/.claude/cache/screencap.png}"
screencapture -x "$OUT"
echo "$OUT"
