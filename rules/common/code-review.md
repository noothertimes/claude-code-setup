# Code Review

Before calling code complete, check it yourself:

- Readable, well-named, functions under 50 lines, files under 800 lines, nesting under 4 levels.
- Errors handled explicitly, no debug statements, no hardcoded secrets.
- Tests exist for new behaviour and pass.

CRITICAL security or data-loss issues block a merge. HIGH bugs should be fixed first. MEDIUM and LOW are optional.

Use a security review for auth, payments, user data, database queries, file system access or external API calls. See [testing.md](testing.md) and [security.md](security.md).
