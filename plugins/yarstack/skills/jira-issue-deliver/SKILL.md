---
name: jira-issue-deliver
description: Autonomously deliver one Jira issue from intake to a ready GitHub pull request. Use only when the user authorizes implementation, commits, pushes, PR state changes, CI remediation, and resolution of requested automated review feedback.
---

# Jira Issue Delivery

Take one Jira issue to a ready, green, reviewed pull request. The issue is the behavior contract. `plan-deliver` owns the delivery; this skill turns the issue into its plan.

Load `plan-deliver` before you plan, and proceed only when the request authorizes everything that it needs. Never merge, deploy, or force-push. Jira stays read-only unless the user separately authorizes a change to it.

## Workflow

1. **Read the issue** through any authenticated Jira tool: its fields, comments, links, attachments, and the related issues that matter. Prefer structured fields when rendered text loses structure.
2. **Extract the contract.** List each observable requirement with its failure behavior and the evidence that will prove it. Keep requirements apart from context and suggestions, and do not promote engineering notes into product behavior.
3. **Plan** with `plan-create`, and map every requirement to a phase and a check. Use one phase unless real dependencies need more. Settle a design question that the issue leaves open with the smallest reversible option and record it as an assumption. Keep the plan in the conversation unless the user asked for a file.
4. **Deliver** with `plan-deliver`, using this plan as its approved plan. Look for existing branches and PRs linked to the issue before you start new work. Put the issue key in the branch name, and link the issue in the PR without copying sensitive content.

## Done

Finish when the `plan-deliver` completion conditions hold and every in-scope requirement in the issue, not only in the plan, has evidence. Report the issue and its delivered behavior with the `plan-deliver` result.
