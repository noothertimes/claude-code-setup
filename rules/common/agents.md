# Agents

Specialist agents live in `~/.claude/agents/` (planner, code-reviewer, security-reviewer, tdd-guide, e2e-runner and others).

Each agent starts cold and is the expensive path, so use one only when the user asks for it or the work is large enough to justify it, such as a broad audit or independent parallel work. Do routine edits, small fixes and ordinary reviews directly.
