# Security

- Never hardcode secrets, tokens, or passwords. Read them from env vars or a secrets manager; keep `.env` out of git and provide `.env.example`.
- Validate and sanitize all external input (user input, request bodies, query params, file uploads, webhook payloads) at the boundary.
- Use parameterized queries; never build SQL/shell commands by string concatenation with untrusted data.
- Don't log secrets, tokens, or PII.
- Prefer well-maintained libraries for auth, crypto, and parsing over hand-rolled code.
- Before adding a dependency, check it is maintained and widely used; pin versions.
- Flag any code that handles auth, payments, or user data and suggest running `/security-review` before merging.
