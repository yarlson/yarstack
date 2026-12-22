---
name: phase-commit
description: Create one local commit for a completed, validated, and reviewed unit of work. Use only when the user explicitly requests a commit without pushing or other delivery actions.
---

# Phase Commit

Create one local commit that contains only the requested, already validated and reviewed work.

- Leave unrelated changes untouched, including staged ones. Stop if the scope is ambiguous or includes sensitive or unexpectedly generated files.
- If the work mixes a behavior-preserving restructuring with a behavior change, offer two commits. Make one only if the user keeps one.
- Follow the repository's commit conventions. Without one, state the problem, the change, and why.
- Do not amend, push, create a branch, or bypass hooks or signing. If a hook only reformats the files, review the result, restage those files, and retry once. Stop on any other failure.

Report the commit hash and a one-line summary.
