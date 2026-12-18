# Coding style

- Follow the existing conventions of the repo first; these rules are the fallback.
- Prefer immutability: create new values instead of mutating shared state.
- Small, focused functions and files (aim for files under ~400 lines; split by feature/domain, not by type).
- Clear names over comments; comment the "why", not the "what".
- Handle errors explicitly; no silently swallowed exceptions or empty catch blocks.
- No dead code, commented-out code, or stray debug output (`console.log`, `print`) in finished work.
- Keep diffs minimal: don't reformat or refactor unrelated code in the same change.
