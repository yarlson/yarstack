---
name: behavior-implement
description: Implement one observable behavior or bug fix with red-green-refactor, or design and write tests for it. Use for product behavior changes and for test-only requests; for tooling or infrastructure, use it only when native checks such as linters, validators, dry runs, or plans cannot show the behavior.
---

# Test-Driven Implementation

Implement one coherent observable behavior, and prove it with a test that failed before the change and passes after it.

Use the native checks instead, such as linters, validators, dry runs, or plans, when they can prove a tooling or infrastructure change. If a test is impractical for product behavior, say why before you edit, and name the replacement evidence and the remaining risk.

## Workflow

1. Define the result, the side effects, and the state that must survive a failure. Read the closest patterns and the callers of the code you will change.
2. Choose the smallest mechanism: no change, existing code, the standard library or platform, an installed dependency, then new code. Never save lines on validation, data safety, security, accessibility, or an explicit requirement. If the contract needs much more scope than expected, ask instead of building an approximation.
3. Write one focused test and see it fail because the behavior is missing, not because of a setup or compile error.
4. Write the minimum code that passes it. Repeat for each further case, then refactor only what the new code needs.
5. Run the surrounding tests and the checks that the repository requires.

## Test standard

- Test at the lowest level that proves the behavior through a public boundary.
- Take expected values from the requirement, never from the code under test.
- Prefer real implementations, then fakes. Mock only what the system does not own.
- Control time, randomness, and ordering. Do not sleep or call the network.
- Add a boundary, failure, or cleanup case only where the behavior carries that risk. Use property tests for invariants, fuzzing for hostile input, and fault injection for ordering and recovery, with reproducible seeds.
- Never edit a test to make it pass. If a test seems wrong or the contract seems impossible, stop and explain why.

When the user asks only for tests, change no production code. Prove that each test can fail with a temporary break, and then restore the code.

## Result

Report the failing run, the passing run, the other checks, and what remains unverified.
