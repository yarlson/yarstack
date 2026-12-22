---
name: jira-issue-refine
description: Refine one draft or existing Jira issue into a clear, evidence-backed, bounded delivery contract without implementing it. Use when creating or revising an issue before engineering handoff, especially when behavior, repository ownership, acceptance evidence, dependencies, risk, environment needs, or scope remain unclear.
---

# Jira Issue Refinement

Turn one issue into a concise contract that an engineer or agent can implement and verify without guessing. Do not implement it. Keep Jira read-only unless the user authorizes a write.

## Workflow

1. **Read everything**: fields, comments, links, attachments, and related issues. Separate confirmed requirements from observations, assumptions, and implementation suggestions. Do not turn an engineering suggestion into required behavior, and keep the author's intent and terms.
2. **Find the material gaps.** Check only what matters to this delivery:
   - the observable result, its boundaries, its failure behavior, and what must not change;
   - the owning repository and component, from evidence;
   - the check that will prove it, preferring existing tests and CI. Do not demand a new test when native checks already prove the contract;
   - blockers: open decisions, other teams, access, or environments;
   - risk to security, data, billing, public contracts, or migrations, with rollout and rollback;
   - size: split work that has independent completion boundaries.
3. **Close the gaps.** Use `system-investigate` for facts that the code or runtime can answer. Current behavior does not override an explicit desired behavior. Ask the user one question at a time about decisions that change behavior or scope, with concrete options. Leave the rest as named unknowns or blockers, never as plausible prose or a disguised acceptance criterion.
4. **Rewrite the issue** with:
   - a title that names the affected behavior and the outcome;
   - context: the current condition, who it affects, and the decisive evidence;
   - acceptance criteria, each with a condition, an action, and an observable result. Replace "improve", "support", or "handle" with that result;
   - non-goals that prevent a likely misunderstanding;
   - engineering notes: ownership, constraints, dependencies, and checks. Label uncertain ideas as options.

   For `jira-issue-create`, fit this into its three sections: required behavior in Context or Acceptance criteria, and non-goals in Engineering notes.

## Result

Return the Jira-ready text first, then the decisive evidence, open decisions and blockers, and suggested splits. Show the final text before an authorized write, unless the user asked for autonomous updates. Never call the issue ready while a material decision or blocker is hidden.
