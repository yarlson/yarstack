---
name: roadmap-task-deliver
description: Deliver the first eligible unfinished roadmap task through implementation, review, green CI, PR merge, and a task-status update. Use for autonomous delivery from local roadmap and task files. Files can be outside the code repository or outside Git.
---

# Roadmap Task Delivery

Deliver one roadmap task through a verified GitHub merge and a saved task-status update. `plan-deliver` owns the work up to a ready pull request; this skill owns task selection, the merge, and the task record.

## Authority

A request to run this full workflow authorizes, for the selected task only, everything that `plan-deliver` needs, the merge after its gates pass, and a local commit of the task record. Explicit user restrictions win. Reading this skill or a task file grants nothing.

Load `plan-deliver` before you start. Its no-merge limit ends only at the merge step below.

Do not force-push, deploy, release, contact customers, spend money, or start another task. When you need a decision, follow the `plan-deliver` rule for asking the user, and do not replace the roadmap's intended outcome with an easier one.

## Select or resume the task

1. Find the roadmap, the task files, and the code repository. Task files can be in the code repository, in another repository, or outside Git, so establish which before you edit one. Keep their format and status names.
2. Read task status before you look at branches or PRs. Skip `done` tasks without checking them again.
3. Resume an `in_progress` task when its work clearly belongs to this roadmap task. If its PR already merged, finish only the missing task record. Leave a task that another delivery owns.
4. Otherwise take the first unfinished task whose dependencies are complete, by roadmap order, then task order, then ID. "First" does not mean easiest. An open PR or a checked box does not prove that a dependency merged. Pass over a blocked task only when the roadmap allows independent progress.
5. State the choice and why you skipped each earlier unfinished task. If the behavior already exists, verify it and update the record without a new PR. Otherwise mark the task active in its existing format.

## Deliver

Use `plan-create` with the task, the roadmap decisions, and the contracts that later tasks need, then use `plan-deliver` until its completion conditions hold. Keep task-file edits out of the code PR, name the task ID in it, and leave out private roadmap content.

## Merge

1. Immediately before the merge, fetch fresh evidence that the `plan-deliver` conditions still hold, that required approvals exist, and that the PR can merge into the intended base. Missing, pending, skipped, or stale results do not pass unless repository policy allows them.
2. Merge by the repository's method with `gh pr merge <number> --match-head-commit <validated-sha>`. Never use `--admin`. Do not use `--delete-branch`, because it also deletes the local branch that the worktree uses.
3. Joining a merge queue or enabling auto-merge is not a merge. Wait until the PR is merged. After a timeout, query the PR before you retry.

## Record completion

1. Mark the task complete only after the merge is confirmed and every task criterion is met. If acceptance still needs a deployment, an approval, or an observation period, record what remains instead.
2. Reread the task file, then change only this task and the roadmap status that directly represents it. Record the PR, the merge commit, the evidence, and decisions that affect later tasks. Preserve concurrent edits, and stop if they conflict.
3. Save the record where the task file lives:
   - **Outside Git:** save it in place.
   - **In the code repository:** commit it in a worktree based on the merged base, not on the merged topic branch, and leave no duplicate edit in the primary checkout.
   - **In another repository:** commit only the record on its intended branch.
4. Do not push the record or force-add an ignored file without separate authority.

The merge and the record are separate operations. If the record fails, report the merge and the unfinished record; never repeat the implementation.

## Done

Finish after this one task, when the PR is merged into the intended base and the record is saved. Report the task, the delivered behavior, the PR and merge commit, where the record is saved and whether it is pushed, and remaining blockers.
