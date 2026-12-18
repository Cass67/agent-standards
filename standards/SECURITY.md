# Application Security Standards

Read on demand when touching auth, sessions, crypto, network/SSRF, file/archive handling, parsing, or trust boundaries.

## Core Principles
- **Fail closed:** Deny by default on missing/invalid auth, permissions, or config. Never fall back to permissive modes silently.
- **Trust boundaries:** Validate and canonicalize all untrusted inputs (paths, URLs, headers, JSON/YAML, uploads) server-side. Never trust client-supplied IDs, roles, or prices without server-side authorization checks.
- **Least privilege:** Run services, containers, and DB roles with minimal permissions; avoid root/wildcard grants.

## Common Vulnerability Controls
- **Auth & Sessions:** Use constant-time comparison for tokens/HMACs; set `HttpOnly`, `Secure`, `SameSite` on session cookies; enforce token expiry and rotation; rate-limit auth/sensitive endpoints.
- **Injection:** Use parameterized queries/ORM bindings for SQL; pass argv arrays (`shell=False`) instead of shell strings; never `eval`/`exec` or deserialize untrusted data (`pickle`, unsafe `yaml.load`).
- **Path Traversal & Uploads:** Resolve `realpath`/canonical path and verify it stays inside the intended base directory before reading/writing or extracting archives (check zip-slip & symlinks).
- **SSRF & Network:** Validate/allowlist schemes (`https`/`http`) and block loopback/private/link-local/metadata IPs on user-supplied URLs; keep TLS verification enabled (`verify=True`).
- **XSS & CSRF:** Escape/sanitize untrusted HTML; avoid `dangerouslySetInnerHTML`/`innerHTML` with raw input; enforce CSRF protection on cookie-authenticated state-changing endpoints.
- **Crypto & Secrets:** Use CSPRNG (`secrets`/`crypto.randomBytes`) for tokens, never `random`/`Math.random`; use modern algorithms (AES-GCM, SHA-256+, Argon2/bcrypt for passwords); never log tokens, keys, or PII, and never leak stack traces/internals in API errors.
