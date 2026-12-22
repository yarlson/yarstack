---
name: ci-review
description: Audit CI workflow design and effectiveness without modifying it. Use when triggers, jobs, commands, quality gates, caches, artifacts, matrices, permissions, release paths, or deployment automation may be stale, redundant, unsafe, or unjustified.
---

# CI Review

Show which CI components protect a real contract, and which are stale, redundant, unsafe, or ineffective. Do not edit workflows, rerun jobs, or change repository settings.

## Workflow

1. Map the triggers, jobs, commands, permissions, secrets, caches, artifacts, and release paths, and the checks that merging requires. Note which triggers run code from forks, and the secrets and permissions that code receives.
2. For each component, name its consumer and the contract it enforces. Use bounded run history, such as `gh run list --workflow <file> --limit 20`, to see whether a check actually runs, fails, or is skipped.
3. Look for path filters that skip required checks, ignored results such as `continue-on-error` or `|| true`, retries that hide flaky tests, duplicated logic, mismatched tool versions, excess permissions, third-party actions on a mutable tag, and caches or artifacts that nothing reads.
4. Recommend `simplify`, `merge`, `fix`, `remove`, or `owner decision` for each problem. Do not remove a safety gate on speculation or propose a broad rewrite.

Use `dependency-review` for tool provenance, `security-review` for exploit paths, `infra-review` for infrastructure, `rollout-readiness-review` for runtime readiness, and `code-review` for test sufficiency.

## Result

Order the findings by consequence. For each one, give the location, evidence, recommendation, the risk of the change, and how to verify it. State the limits of the evidence, or that nothing needs action.
