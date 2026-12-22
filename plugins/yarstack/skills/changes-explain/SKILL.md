---
name: changes-explain
description: Explain a pull request, commit range, branch, or local diff from a system-design perspective. Use for practical understanding of changed behavior, boundaries, flow, ownership, operations, risks, and verification rather than defect review.
---

# Explain Changes

Explain what one code change does to the system. Stay read-only, and redact secrets.

1. Compare against the merge base, not the current tip of the base branch. For local work, include staged, unstaged, and untracked files.
2. Read the full changed files and the surrounding code, not only the diff.
3. Group the edits by changed behavior, not by file. For each group, explain the old and new behavior, who owns it, how data and control flow, and the effect on users, developers, and operations. Cover failure handling, compatibility, rollout, and tests where they change.
4. Keep apart what the code shows, what the author says was intended, and what you infer.

Start with a short summary, then explain each group, and end with the remaining risks and the limits of the evidence. Leave out syntax trivia. Use `code-review` for defects and `rollout-readiness-review` for a readiness judgment.
