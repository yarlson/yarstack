---
name: plan-deliver
description: Autonomously deliver an approved implementation plan to a ready GitHub pull request. Use when the user supplies a plan in the conversation or a file and authorizes implementation, commits, pushes, PR state changes, CI remediation, and resolution of requested automated review feedback; use jira-issue-deliver when the contract is a Jira issue.
---

# Plan Delivery

Take one approved plan to a ready, green, reviewed pull request. The plan is the behavior contract; do not re-plan it.

## Authority

Proceed only when the request authorizes edits, commits, pushes, PR creation and ready-state changes, CI fixes, review replies, and thread resolution. Never merge, deploy, release, force-push, rewrite published history, weaken checks, or change a Jira issue.

Work without the user where evidence can settle a question: choose the smallest reversible option, record the assumption, and continue. Ask only when missing authority, conflicting requirements, or an irreversible choice blocks progress. Never send private plan or repository data to public search.

## Workflow

1. **Load the contract.** Read the whole plan and list each observable requirement with the evidence that will prove it. Read the user-level and repository `AGENTS.md` and `CLAUDE.md` files in full now, and again immediately before the first edit, because long planning pushes them out of attention. They win over the plan; record each conflict.
2. **Isolate the work.** Use a new branch in a linked worktree, based on the remote's current default branch as the remote reports it, unless the user named a workspace or base. Resume existing work only when it clearly belongs to this plan. Leave the primary checkout and other branches and worktrees untouched. Keep the plan itself out of the branch and PR.
3. **Build each phase** with `phase-implement`, `phase-validate`, and `phase-review`, plus specialist reviews whose triggers apply. Use `plan-update` only when evidence proves the plan mechanics wrong.
4. **Review the whole change** with `code-review` on the complete diff. Phase reviews do not replace it. Give it the goal and the diff, not the plan's design decisions as facts, so that it can challenge the design. Fix verified in-scope findings, then run `change-cleanup-review` and the required repository checks.
5. **Publish** with `pr-draft`, and mark the PR ready when the pushed head is validated. Deliver one PR even when the plan splits phases into several, unless the user asked for separate PRs, and report that deviation.
6. **Close CI and review.** Fix failures from their logs. Use `coderabbit-triage` for CodeRabbit and the same approach for other requested reviewers. Each push makes earlier CI and review results stale. Stop after three fix cycles for the same failing check and report the diagnosis.

Use subagents only for independent, bounded work, and `yarstack:reviewer` for read-only reviews when the host provides it. Keep commits, pushes, and other remote changes in this agent.

## Done

Finish only when fresh remote evidence for the current PR head shows that:

- every in-scope requirement is implemented and has evidence;
- `code-review` covered the final diff, and each verified finding is fixed or has a recorded reason;
- the PR is ready, its head is the validated commit, and its title and body match the diff;
- required checks passed, or are neutral where repository rules allow it;
- each requested automated reviewer finished on this head, and every actionable thread is resolved.

Otherwise report the blocker, not completion. Report the PR URL and head, the evidence for each requirement, exclusions, assumptions, plan deviations, review dispositions, and remaining risks.
