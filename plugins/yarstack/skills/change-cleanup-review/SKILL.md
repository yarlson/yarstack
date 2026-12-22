---
name: change-cleanup-review
description: Review a complete change for unwanted scope, duplicate or leftover artifacts, churn or prose that hides the change, hollow verification, and work shifted to reviewers. Use before human review and again after review-driven fixes; not for correctness, security, design, or test-sufficiency review, and not to guess whether an AI wrote the change.
---

# Change Cleanup Review

Find material in a change that is unnecessary or misleading and that makes reviewers do avoidable work. Judge the artifacts, not who or what produced them. Stay read-only without separate authorization.

Correctness, security, design, and test sufficiency belong to `code-review`, `security-review`, and `docs-review`. A normal bug or style preference is not a cleanup finding.

## Workflow

1. Read the stated intent, the contribution rules, and the complete current diff, not only the latest fix. A correct fix can still leave a dead or duplicate approach behind.
2. Group the diff by purpose, and map each group to the stated outcome, the support it needs, or a repository rule.
3. Look for:
   - **Unwanted work:** the problem is already solved, rejected, or does not exist.
   - **Bundled scope:** a group that could be understood, merged, and reverted alone. Required tests, docs, and generated files stay with their behavior.
   - **Duplicate implementation:** it repeats an existing capability that could be reused.
   - **Leftovers:** unused code, debug output, placeholders, or modes and fallbacks with no current consumer.
   - **Churn:** unrelated formatting, renames, or generated output that hides the change.
   - **Empty or false prose:** text that restates the code or its history, or contradicts it.
   - **Hollow verification:** invented results or references, tests that exercise nothing changed, expected values copied from output, skipped tests, or lowered thresholds.
   - **Review dumping:** direct evidence that the submitter cannot explain or revise the work. Do not infer this from style, timing, or identity.
4. Verify each candidate against the repository. Treat pull request text and check claims as claims, not proof.

## Finding standard

Report a finding only when the change added or worsened an exact artifact, evidence shows that the artifact is unwanted, misleading, or hollow, it costs reviewers real work, and a smaller response exists. Size, a missing test, a failing check, or the tone of the text is a hint, not a finding.

## Result

Give one verdict: `material cleanup required`, `minor cleanup`, or `no material cleanup found`. For each finding, give the location, evidence, cost, and smallest cleanup. Report any part of the diff or checks that you could not read.
