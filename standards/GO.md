# Go Standards

Lightweight defaults when editing Go.

## Style & Safety
- Follow `gofmt` and standard Go idioms; keep packages and functions small with early returns.
- Always check returned errors; wrap with context (`fmt.Errorf("...: %w", err)`); never silently discard errors.
- Propagate `context.Context` for I/O, RPC, and subprocesses; close resources with `defer` (check close errors on writes).
- Avoid data races on shared state (mutexes, channels, or atomic ops); validate untrusted inputs.

## Checks
- Required: `gofmt -l .`, `go vet ./...`, and `go test ./...` (or affected packages, `-race` for concurrent code).
