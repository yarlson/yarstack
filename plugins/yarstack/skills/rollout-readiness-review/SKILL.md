---
name: rollout-readiness-review
description: Review cross-cutting operational readiness after implementation and before deployment. Use when a concrete change may alter runtime prerequisites, failure visibility, deployment order, rollback, recovery, or production failure modes.
---

# Rollout Readiness Review

Decide from repository evidence whether a change can be deployed, observed, and rolled back safely. Do not deploy, run migrations, or change external systems, and do not claim readiness from live evidence that you do not have.

## Workflow

1. Identify what changes at runtime: configuration, permissions, startup and shutdown, background work, and migrations.
2. Check the mixed-version window. Old and new versions run side by side during a deploy, so each must work with the data, messages, and configuration that the other writes.
3. Check that the previous version can run against the state that the new version leaves. If it cannot, rollback is not available, and the result must say so.
4. Determine how an operator sees success and failure through existing signals.
5. Define the smallest safe deployment order, the rollback conditions, and the recovery path.

Use `infra-review`, `security-review`, `dependency-review`, `docs-review`, or `code-review` for risks that belong to them.

## Result

Report the prerequisites, deployment order, success and failure signals, rollback and recovery, blocking findings, and remaining risk. Mark an answer inconclusive when the evidence is missing.
