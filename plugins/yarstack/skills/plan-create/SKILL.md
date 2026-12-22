---
name: plan-create
description: Create a final implementation-ready plan from a user brief, settled decisions, and repository evidence. Use when work needs ordered phases, concrete deliverables, dependencies, risks, and validation before coding.
---

# Plan Creation

Turn settled decisions into an implementation-ready plan. Do not implement it. Write a plan file only when authorized, in the repository's established format.

## Workflow

1. Read the brief and the code that it affects. Settle only the decisions that change the implementation path: use `system-design` for architecture decisions and `technical-spike` for version-specific facts. Ask the user about the rest, unless an autonomous delivery workflow called this skill; then follow that workflow's rule for open decisions.
2. Fix the scope: non-goals, compatibility, rollout order, risks, and blockers.
3. Divide the work into phases by real dependencies. Each phase leaves the build and tests passing and is small enough to review alone. A phase is one or more commits on the task's single branch and pull request. Plan separate pull requests only when the user asks or when one change must be deployed before the next can merge.
4. Give each phase a goal, deliverables, dependencies, and observable acceptance evidence. Name files and interfaces only where that removes ambiguity.
5. Challenge the design against the code before you finish:
   - **Root cause:** each fix acts where the defect starts. When an option only narrows the defect's window, with more retries, longer timeouts, or added guards, say so and offer the root-cause fix beside it.
   - **Callers:** read the callers of each changed unit up to the entry point and what they run after it returns. Check each new wait, retry, or detached context against every enclosing deadline and cancellation, and confirm that a later attempt can succeed.
   - **Reuse:** name the existing helper to extend before you plan a new one.
   - **Removed behavior:** for each guard, log, error path, or wait that the plan replaces, say where its behavior goes.
   - **Touched units:** fix known defects in the functions that the plan changes, or list them as non-goals.

Finish when no open decision changes the implementation path without being named as a blocker, and every phase has acceptance evidence.
