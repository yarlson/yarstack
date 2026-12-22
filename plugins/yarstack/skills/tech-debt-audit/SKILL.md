---
name: tech-debt-audit
description: Audit a whole repository or subsystem for technical debt with at most four non-overlapping read-only subagents, lead verification, and interest-over-principal ranking, and produce an evidence-backed debt register. Use when the user wants to find, size, or prioritize existing debt across a codebase; not for reviewing one change, which belongs to code-review.
---

# Tech Debt Audit

Produce a verified, ranked debt register that a team can turn into work items. Stay read-only, and do not send repository data to external services.

## What counts

Technical debt is a construct that was expedient but makes future changes harder. **Principal** is the effort to remove it. **Interest** is the extra cost it adds to each change that touches it. Messy code that changes often ranks above ugly code that is stable.

Wrong behavior today is a bug, and an exploitable path is a security issue. List those separately, in one line each. A missing feature or a style preference is not debt unless you can show its cost.

## Workflow

1. **Build one shared inventory.** Record the modules, entry points, and check commands. Find the most-changed files of the last 12 months with `git log --since="12 months ago" --name-only --format= | sort | uniq -c | sort -rn`. Mark 10 to 15 hotspots with both high churn and high complexity. Note files in different modules that change together, disabled checks, and debt markers such as `TODO`. Keep it under about 1,500 tokens.
2. **Investigate four lanes**, split by debt type so that no two lanes do the same work:
   - code and design: duplication, dead code, competing patterns, and swallowed errors;
   - architecture and data: boundaries that routine changes cross, cycles, schema debt, and partial writes;
   - tests and delivery: risky untested code, flaky or skipped tests, and checks that do not gate;
   - dependencies, configuration, and knowledge: end-of-life versions, configuration sprawl, and documents or agent instructions that contradict the code.
3. **Verify.** Merge findings by root cause. Open the cited code for every high-interest finding and at least one in five of the others. Look for a mitigation elsewhere or a documented trade-off. Agreement between lanes is not evidence.
4. **Rank** by interest over principal, and raise debt that spreads through copying. Group the items:
   - `pay now`: high interest and small or medium principal;
   - `plan`: high interest and large principal, with the first safe step;
   - `contain`: spreading debt, with a guardrail such as a lint rule;
   - `accept`: low interest, with the reason.

## Subagent budget

Use at most four subagents, in one wave, and at most two for a repository under about 20,000 lines. Do not relaunch them or let them start others. Use `yarstack:reviewer` when the host provides it, and a lower-cost model. Without subagents, run the lanes yourself.

Give each lane the inventory, its debt types, and a cap of about 40 file reads and 15 findings. Lanes start from the hotspots, report a repeated pattern once with a count, and hand over what another lane owns. Keep verification and ranking here.

## Result

For each register entry, give the location, evidence, impact, interest (high, medium, or low), principal (S up to a day, M a week, L a month, XL more), and the smallest safe fix. Never invent money or hour totals.

Report a short summary with the first action, the hotspots, the ranked register, at most five guardrails, rejected and accepted items with reasons, and what was not covered. Recommendations do not authorize implementation.
