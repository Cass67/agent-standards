# Python Standards

Lightweight defaults when editing Python.

## Style & Safety
- Follow existing repo style and PEP 8 (max 100 chars/line); prefer `pathlib`, context managers, f-strings, and small single-purpose functions.
- Add type hints where they clarify interfaces or are already used.
- No hardcoded secrets; validate untrusted input; avoid unsafe `eval`/`exec`/untrusted `pickle`.
- No empty `except`; catch specific exceptions.

## Checks
- Required: use active venv (`$VIRTUAL_ENV`); run `ruff` and relevant `pytest` / tests for touched code, plus typecheck/build if configured.
- Optional / before release (if installed): `vulture . --min-confidence 80`, `radon cc . -s -n B --exclude tests`, `bandit -r . -x tests`, `python -m pip_audit`.
