# C / C++ Standards

Lightweight defaults when editing C or C++.

## Style & Safety
- Follow the repo's `.clang-format` / style; in C++, prefer RAII, smart pointers/containers (`std::unique_ptr`, `std::vector`, `std::span`) over raw owning `new`/`delete`.
- Check bounds, integer overflows, and null/error returns on all allocations, pointers, and system/API calls.
- Avoid undefined behavior (use-after-free, out-of-bounds, uninitialized reads, strict-aliasing violations).
- Keep GPU/HIP/CUDA kernel host-device error checks explicit.

## Checks
- Required: build cleanly with warnings enabled and run `ctest` / unit tests for touched targets.
- If configured: `clang-format --dry-run` / `clang-tidy`.
