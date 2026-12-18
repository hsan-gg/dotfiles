---
description: Show my Claude Code habit cheat sheet (Pro-plan friendly)
---

Print the following cheat sheet exactly as written. Do not use any tools, do not add commentary, and do not summarize.

## Claude Code habits (Pro plan)

**Save tokens**
- Sonnet by default. Switch with `/model`: Opus only after Sonnet fails, or for multi-file, architecture or security work. Haiku for simple, clear tasks.
- One session at a time. Use `/fork` for a quick side question.
- `/compact` at natural stopping points, not mid-task.
- Context getting full: `/ecc:save-session`, then start fresh with `/ecc:resume-session`.
- Run long jobs (tests, builds, dev servers) in tmux and paste in only the relevant lines.
- Keep files small and delete dead code (`/ecc:refactor-clean`).
- Use `gh` for GitHub tasks, not an MCP.
- Keep MCPs few: `/mcp` to enable what a project needs (playwright, vercel, cloudflare are off by default).

**Work well**
- Plan first for anything non-trivial: `/ecc:plan`.
- Tests first: `/ecc:tdd-workflow`. Run tests, types and lint before calling work done.
- Review after big changes: `/ecc:code-review`.
- Claude repeated a mistake? Save it with `/ecc:learn`.
- Made a mess? `/rewind` undoes it.

**Parallel work (only when really needed)**
- `git worktree add ../feature-x feature-x`, then a separate Claude session in each worktree.
- tmux: `tmux new -s dev`, detach with Ctrl-b d, reattach with `tmux attach -t dev`.

**Security**
- Never use `--dangerously-skip-permissions`, and don't leave agents running unattended.
- Before opening a cloned repo, check its `.claude/` folder and `.mcp.json` (hooks and MCP servers there can run code).
- Treat anything Claude reads (web pages, PDFs, issues, MCP output) as possibly hostile. Be careful when untrusted content and your secrets are in the same session.
- Keep secrets out of memory files, `CLAUDE.md` and rules.
- Run unfamiliar code in Docker with no network: `docker run --network=none -v "$PWD":/workspace ...`
- Install third-party plugins, skills and MCP servers sparingly, and read them first.
- Secrets are blocked by deny rules in `~/.claude/settings.json` (`~/.ssh`, `~/.aws`, `.env`, `curl | bash`). Don't remove them.

**Check the cost**
- `/context` shows what is using your context window.
- `/ecc:cost-report` shows tracked spend.
