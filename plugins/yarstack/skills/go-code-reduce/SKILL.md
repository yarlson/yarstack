---
name: go-code-reduce
description: Find and, when authorized, apply maintainable Go code reductions. Use when a user asks to reduce Go lines, boilerplate, duplication, or obsolete idioms without changing behavior; not for general implementation or style review.
---

# Reduce Go Code

Reduce the code that people maintain, not the line count. Stay read-only unless edits are authorized.

## Workflow

1. Read the module's Go version, the closest tests, the generated-file markers, and the consumers of any exported API. State the behavior that must not change, including error identity, nil versus empty values, ordering, serialization, cancellation, and cleanup.
2. Prefer reductions in this order:
   - delete dead, forwarding, or unnecessarily exported code;
   - replace hand-written mechanics with what the declared Go version and standard library provide;
   - shrink APIs, and define small interfaces at their consumers;
   - consolidate real copies that differ only by type;
   - generate code only from one authoritative source;
   - add a dependency only when it removes a whole subsystem.
3. Keep explicit code when the alternative adds indirection, reflection, hidden allocation, or a one-use helper.
4. Make one reduction at a time. Preview rewrites with `go fix -diff ./...`, which exits non-zero when it finds fixes, and apply only the ones you reviewed.
5. Run the tests and repository checks. Use `go test -race` where concurrency changed, rerun generators and check for a clean diff, and benchmark hot paths before and after with `-count=10`.

## Traps

- `slices`, `maps`, and iterators can change nilness, evaluation order, or partial-failure behavior.
- `%w` exposes the underlying error as part of the API. Use it only when that is intended.
- `sync.WaitGroup.Go` and `errgroup` fit only when their error, cancellation, and concurrency behavior matches the contract.
- Embedding can widen an exported API.
- Never edit generated output directly.

## Result

Report what was reduced, the evidence that behavior is unchanged, the checks, and rejected candidates. Count authored production, test, and generated code separately.
