# Security

`/improve` is a prompt, not a program: it runs inside Claude Code with whatever permissions you've already given Claude Code. Its main safety promise is that nothing in your project changes before you approve the refined prompt.

## Reporting a problem

If you find a way for `/improve` to change files, run commands that write, or take outward-facing actions **before** you approve, treat it as a security issue.

Report it privately through [GitHub's private vulnerability reporting](https://github.com/faizm10/improve/security/advisories/new). Please don't open a public issue for it. Include the request you typed and what happened.

You'll get a reply as soon as possible, and fixes ship to everyone with auto-update on as soon as they merge.

Bugs in Claude Code itself belong with [Anthropic](https://github.com/anthropics/claude-code/issues).
