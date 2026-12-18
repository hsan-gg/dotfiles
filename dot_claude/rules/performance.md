# Performance: models and context (Pro plan)

- Default model is `opusplan`: Opus in plan mode, Sonnet otherwise. Enter plan mode for architecture and tricky debugging; switch with `/model` only when Sonnet is clearly struggling.
- Protect the context window: read only the parts of files you need and avoid dumping huge outputs.
- Plugins and MCPs that only one project needs are enabled at local scope in that project, not globally. Keep the global set small.
- Use `/compact` at natural breakpoints (after finishing a feature), not mid-task; `/clear` when switching to unrelated work.
- Run long-lived processes (dev servers, watchers, long test suites) in the background, not blocking the session.
