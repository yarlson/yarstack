---
name: technical-spike
description: Resolve one correctness-blocking external or version-specific technical uncertainty through bounded investigation. Use when cheap local inspection cannot establish framework, library, tool, runtime, protocol, or platform behavior needed by the current task.
---

# Technical Spike

Answer one blocking technical question with evidence, and return the answer to the calling workflow.

1. State the exact question, the versions it applies to, the decision it blocks, and when to stop.
2. Check local evidence first: manifests, lockfiles, configuration, code, installed versions, and command help.
3. Then use primary sources: official documentation, specifications, upstream source, release notes, or a small reproduction outside the repository. Never put private code or customer data in a query.
4. Turn the evidence into its effect on the current task.

Ask before dependency changes, repository edits, or experiments with side effects. Do not research adjacent features.

Report the answer, the versions, the sources, what you observed and what you infer, the effect on the task, and any remaining uncertainty as a blocker or a named risk.
