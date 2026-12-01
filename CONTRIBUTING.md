# Contributing to /improve

Thanks for helping. Bug reports, ideas, and pull requests are all welcome.

## How the plugin is laid out

The whole plugin is one skill plus two manifests:

| File | What it is |
|---|---|
| `skills/improve/SKILL.md` | The `/improve` command: the instructions Claude follows |
| `.claude-plugin/plugin.json` | Plugin metadata |
| `.claude-plugin/marketplace.json` | Lets people install it with `/plugin marketplace add faizm10/improve` |

There's no build step and no dependencies. Most changes are edits to `SKILL.md`.

## Try your change locally

1. Fork and clone the repo.
2. Start Claude Code with your copy loaded:

   ```bash
   claude --plugin-dir /path/to/your/improve
   ```

   If you also have the published plugin installed, disable it first under `/plugin` so you don't get two `/improve` commands.
3. Open a real project and run `/improve` a few times. At minimum, try:
   - `/improve` on its own (should show examples)
   - a one-line task, like `/improve rename getUser to fetchUser` (the refined prompt should stay short)
   - a vague task, like `/improve make this better` (it should flag its guesses under **Check this**)
   - each approval option: **Approve & execute**, **Request changes**, **Execute original**, **Cancel**
4. Confirm nothing changes in the project before you approve.

After editing `SKILL.md`, run `/reload-plugins` or restart Claude Code to pick up the change.

## What makes a good change

- **Keep the guarantees in the README.** Read-only until approval, keeps the user's goal, shows its guesses first, scales to the task. A change that weakens one of these needs a strong reason in the PR.
- **Smaller is better.** The skill is loaded on every `/improve` call, so every line costs tokens. Prefer tightening a rule to adding a new one.
- **Plain language.** Short sentences, concrete examples, no jargon.
- **Show before and after.** For behavior changes, paste a rough request and what `/improve` replied, before and after your change.

## Pull requests

1. Branch from `main`.
2. Make your change and test it as above.
3. Add a line to the top of [CHANGELOG.md](CHANGELOG.md) under a new dated heading, written for users: what they'll notice, not how it was done.
4. Open a PR and fill in the template.

Every merge to `main` ships to everyone with auto-update on, so `main` must always work. That's why `main` is protected:

- Nobody pushes to `main` directly, including the maintainer. Every change goes through a PR.
- The **validate** check must pass. It checks the plugin manifests, the `SKILL.md` frontmatter, and that `CHANGELOG.md` was updated.
- Review comments must be resolved before merging.
- Force-pushing to `main` and deleting it are blocked.

## Reporting bugs

Open an [issue](https://github.com/faizm10/improve/issues/new/choose). Include what you typed, what Claude replied, and what you expected. Your Claude Code version (`claude --version`) helps too.

By contributing, you agree your work is released under the [MIT License](LICENSE) and that you'll follow the [Code of Conduct](CODE_OF_CONDUCT.md).
