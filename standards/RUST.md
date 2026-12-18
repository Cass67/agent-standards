# Rust Standards

Lightweight defaults when editing Rust.

## Style & Safety
- Follow `rustfmt` and idiomatic Rust (`Result`/`Option` propagation with `?`, small traits/functions).
- Avoid `.unwrap()` / `.expect()` in non-test code; return typed or contextual errors (`thiserror`/`anyhow` per repo).
- Avoid `unsafe` unless required; when used, document the exact safety invariants.
- Validate untrusted inputs and watch integer overflow/bounds on indexing.

## Checks
- Required: `cargo fmt --check`, `cargo clippy --all-targets -- -D warnings`, and `cargo test`.
