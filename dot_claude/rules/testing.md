# Testing

- Bug fixes start with a regression test that reproduces the bug.
- New non-trivial logic (branches, parsers, money, security, a new script or app) gets a small behavior test; trivial changes need none. No coverage targets.
- Run the relevant tests (and type-check/lint if the project has them) before calling work done. Report failures honestly with output.
- Don't weaken, skip, or delete tests to make them pass without saying so.
