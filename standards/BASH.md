# Bash Standards

Lightweight defaults when editing shell scripts.

## Style & Safety
- Prefer `#!/usr/bin/env bash` and `set -euo pipefail`.
- Quote variable expansions unless word splitting/globbing is explicitly needed; use `$(...)` over backticks.
- Validate required inputs/args early; fail with clear messages.
- Never hardcode secrets; read from env vars or secure stores.
- Use `mktemp` + `trap` for temporary files/cleanup; avoid destructive commands unless explicitly required.

## Checks
- Required: `bash -n <script>` and test with representative inputs.
- If available: `shellcheck <script>` and `shfmt -w <script>`.
