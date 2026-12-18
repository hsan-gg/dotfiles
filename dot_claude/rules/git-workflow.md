# Git workflow

- Only commit or push when asked. Never commit directly to main/master; create a branch first.
- Commit messages: Conventional Commits (`feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `chore:`), imperative mood, short subject, body explains why.
- Never add Claude co-author or "Generated with Claude" trailers to commits or PRs.
- One logical change per commit; don't mix refactors with behavior changes.
- PRs: concise summary, what changed and why, how it was tested.
- Never force-push to shared branches or rewrite published history without explicit approval.
- For parallel work, use `git worktree add ../<branch> <branch>` and a separate Claude session per worktree.
