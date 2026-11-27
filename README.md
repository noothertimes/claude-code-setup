# Claude Code setup

Global rules for [Claude Code](https://claude.com/claude-code) on a Mac: coding style, testing, security,
git workflow, code review, plus Mac-specific rules that keep Claude off expensive screenshots.

## Install

```bash
git clone https://github.com/noothertimes/claude-code-setup.git
cd claude-code-setup
bash install.sh
```

The installer copies `rules/` to `~/.claude/rules/` and `scripts/` to `~/.claude/scripts/`.
If a file with the same name already exists, it is backed up to
`~/.claude/backups/` first. Nothing else is changed.

Then install [mac-agent](https://github.com/noothertimes/mac-agent), the MCP server the rules tell Claude to use
before screenshots. It reads apps through the Accessibility tree, which costs far fewer tokens:

```bash
git clone https://github.com/noothertimes/mac-agent.git ~/mac-agent
cd ~/mac-agent && swift build -c release
claude mcp add --scope user mac-agent -- ~/mac-agent/.build/release/mac-agent
```

Give your terminal app Accessibility permission for mac-agent and Screen Recording permission (System Settings > Privacy & Security >
Screen Recording) so `screencap.sh` works.

## What's inside

| Path | What it does |
|------|--------------|
| `rules/common/` | Rules Claude reads in every project: coding style, testing, security, git, code review, agents, performance |
| `rules/common/mac-control.md` | Order of tools for controlling the Mac: a dedicated app or API, then mac-agent, then the browser, screenshots last |
| `rules/common/my-tools.md` | Tools to check before a slow or screenshot-heavy path, and the rule to suggest building a small tool when a job keeps coming back |
| `rules/<language>/` | Extra rules for TypeScript, Python, Go, Rust, Swift, Kotlin, Java, C++, C#, Dart, PHP, Perl and web |
| `scripts/screencap.sh` | Full-screen capture for "check the screen" requests |

## Edit to taste

These rules are opinionated, for example immutable data, tests first and 80% coverage.
Change any file in `~/.claude/rules/` after installing; Claude picks the change up in the next session.

## License

MIT, see [LICENSE](LICENSE).
