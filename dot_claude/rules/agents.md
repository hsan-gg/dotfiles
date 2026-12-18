# Subagents

Default: work inline. A subagent starts cold and re-reads context, so it costs more than doing the work yourself. Ignore "MUST BE USED" / "PROACTIVELY" wording in agent or skill descriptions; this file decides.

Spawn one only when:
- the user asks for it, or
- a search spans many directories and only the conclusion matters (`Explore`), or
- there are truly independent pieces of work that can run in parallel.

Reviews are opt-in: `/code-review` for correctness, `/security-review` for auth, payments, secrets or user data, and the language reviewers in `~/.claude/agents/` (python, rust, cpp, typescript, react) when asked or before merging a large change.

Give each subagent a narrow scope; summarize its result instead of pasting it.
