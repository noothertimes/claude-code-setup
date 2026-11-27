# Controlling the Mac and browser

Use mac-agent first for every app and browser task, in every project: `read_text`, `find`, `find_and_press`, `batch`, `browser_tabs`, `browser_js`. Do not start with Claude in Chrome or screenshots.

Order of preference:

1. A dedicated local app or API, when one exists for the job.
2. mac-agent through the Accessibility tree.
3. mac-agent `ocr`, for apps with no readable tree.
4. Claude in Chrome, only when mac-agent can't do the job or isn't connected. Use element references, not screenshots.
5. Screenshots, only to judge how something looks or when the user asks for one. Use a reduced scale where possible.

If a recurring task would keep needing screenshots or long UI walks, suggest building a small dedicated app, script or API for it before continuing down the token-heavy path. Say what it would replace and why it pays off, then let the user decide.

Still ask before anything that sends messages, posts, pays or deletes.
