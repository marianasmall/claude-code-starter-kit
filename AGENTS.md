# AGENTS.md: claude-code-starter-kit

Read this first if you're an AI agent working in this repo (Claude Code, Perplexity Computer, Codex, or similar), then read `RELEASING.md`. Claude Code reaches this file through `.claude/CLAUDE.md`, which imports it. The pointer isn't at the root because `claude plugin validate --strict` rejects a root `CLAUDE.md` in a plugin.

## What this repo is
`kit@claude-code-starter-kit` is a **public** Claude Code plugin for knowledge workers. It packages hooks, slash commands, agents, skills, templates and primers taken from a real working setup with every personal detail removed.

## Setup
- You need Node 22 and Claude Code (`npm install -g @anthropic-ai/claude-code`), the same as CI.
- To install it the way a user does, follow the Quick start in `README.md` and `INSTALL.md`.

## Check your work (all three must pass)
CI runs these on every PR, every push to `main`, and every Monday, on Linux and macOS (`.github/workflows/check.yml`). None of them needs a login.
```
claude plugin validate --strict .
bash scripts/verify-hooks.sh
bash scripts/install-test.sh
```
Don't merge a PR while any of these is red. A secrets scan (gitleaks, rules in `.gitleaks.toml`) runs on your local commits. CI does not run it, so don't skip the local hook.

## Where things live
| Path | What's there |
|---|---|
| `.claude-plugin/` | `plugin.json` (version) and `marketplace.json` |
| `hooks/` | `hooks.json`, `scripts/` (wired hooks), `_optional/` (not wired) |
| `commands/`, `agents/`, `skills/` | Slash commands, specialist agents, skills (each skill has `evals/`) |
| `docs/` | Primers, architecture, automation recipes, handouts |
| `examples/` | Opt-in scripts and worked examples |
| `scripts/` | `verify-hooks.sh`, `install-test.sh` |
| `*.template` | Files users copy: `CLAUDE.md`, `MEMORY.md`, `settings.json` |
| `handoff.md` | Pickup note for the next session. Update it when you finish |
| `CHANGELOG.md` | What changed in each release |

## Rules
- **Anyone can read this repo.** Never add personal data, client or family names, real file paths, account IDs, email addresses or secrets. If you're unsure, leave it out and ask.
- **Changes go in a pull request.** Don't push to `main`. The repo has an outside collaborator, and CI only protects you if the change goes through a PR.
- **Follow `RELEASING.md` for user-facing changes:** bump the version in `.claude-plugin/plugin.json` and add a `CHANGELOG.md` entry. If a version doesn't change, users don't get the update.
- **Keep the counts in step.** When you add or remove a hook, command, agent, skill or recipe, update the numbers in README, INSTALL, getting-started and ARCHITECTURE in the same change.
- **Don't weaken safety without Mariana's yes.** That covers loosening the allow lists in `settings.json.template` and removing or softening a safety hook.
- **Edit files with the editor tools, not shell redirection or `sed`.** Edits made through the shell skip the hooks that back files up.

## Owner
Mariana Small (maintainer). Settings, collaborators and branch protection are her decisions. Propose changes to them; don't make them.
