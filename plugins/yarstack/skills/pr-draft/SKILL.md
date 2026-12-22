---
name: pr-draft
description: Publish confirmed local changes as a monitored GitHub draft pull request. Use only when the user authorizes branch creation, scoped staging, commit, push, draft PR creation, and CI follow-up.
---

# Draft PR

Publish finished, validated work as a draft pull request, and follow its CI.

## Workflow

1. **Isolate the scope.** Confirm the exact change and its validation evidence. Take the base branch from the remote's live default, such as `git ls-remote --symref <remote> HEAD`, unless the user names one. Preserve unrelated work, and stop if it cannot be separated or a path is sensitive.
2. **Prepare.** Create a short branch when needed and stage explicit paths. Run the required checks when existing evidence does not cover the staged content. Use `change-cleanup-review` on the staged change and the proposed PR text. Report material findings and stop, unless repair is authorized.
3. **Write the PR** to the repository's template and conventions, or with short `Problem`, `Change`, and `Tests` sections. Use `text-improve` on the title and body.
4. **Publish.** Commit, push, and check `gh pr view --json url,isDraft` first. Update an existing PR instead of opening a second one; otherwise use `gh pr create --draft`.
5. **Follow CI** for the pushed commit with `gh pr checks <number> --watch --fail-fast`, under the host's command timeout. Diagnose failures from the logs, use `behavior-implement` for behavior changes, and push only scoped fixes. Stop after three fix cycles for the same failing check.

Do not force-push, rewrite history, merge, mark the PR ready, or weaken tests or checks.

Report the PR URL, the commits, the final CI state, and any blockers.
