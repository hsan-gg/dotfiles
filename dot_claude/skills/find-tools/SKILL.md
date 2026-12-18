---
name: find-tools
description: Find a skill, plugin or MCP server for the current task. Use when the user asks "is there a skill/plugin for X", or when the task needs a capability that no installed skill or tool covers.
---

# Find a skill, plugin or MCP

1. Check what is installed first: the skills list in context, `claude plugin list`, `claude mcp list`. If something covers the task, use it and stop.
2. Search, in this order:
   - Skills: `npx skills find <keywords>` (vercel-labs skills CLI; also `--owner <org>`).
   - Plugins: `claude plugin marketplace list`, then browse the marketplaces already added; `/plugin` shows Discover.
   - MCP servers: the official MCP registry and the vendor's own docs.
3. Vet each candidate before suggesting it:
   - `gh api repos/<owner>/<repo> --jq '[.stargazers_count,.pushed_at,.license.spdx_id]'`: prefer maintained (pushed in the last 3 months), licensed, starred.
   - Read its `SKILL.md` or plugin manifest. Flag anything that sends prompts or files to an external service, runs hooks on every prompt, or asks for secrets.
   - Prefer official owners (anthropics, vercel-labs, the tool's vendor) over unknown ones.
4. Report at most 3 options: name, source link, what it does, risk in one line, and the exact install command.
5. Never install it yourself. The user runs the install command. Never put secrets or project details in a search query.
