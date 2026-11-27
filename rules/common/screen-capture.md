# Screen Capture

## "Check the Screen" in Any Project

A full-screen capture utility is installed at `~/.claude/scripts/screencap.sh`,
independent of any single project. Use it whenever asked to check the screen,
look at the screen, or take a screenshot, regardless of which project is
active.

```bash
bash ~/.claude/scripts/screencap.sh
```

Writes to `~/.claude/cache/screencap.png` (overwritten each run, pass a path
as `$1` to write elsewhere instead) and prints the path written. Read that
path with the Read tool to view it.

## Requirements

- Screen Recording permission granted to the terminal app running Claude
  Code (System Settings → Privacy & Security → Screen Recording). Grant it
  once after installing. If capture silently returns a black/blank image,
  re-check this first; failures here are silent, not loud.
- No Python/Quartz dependency — plain `screencapture -x`, so it works from
  any project without a venv.
