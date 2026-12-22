---
name: docs-review
description: Audit or update repository documentation against implemented behavior. Use for documentation that the current change made wrong, for README or general documentation quality, for current-state context under docs/context/, or to document one product journey; not for persuasive product claims, which belong to marketing-claims-review.
---

# Documentation Review

Make documentation match what the repository does. Report only, unless the task authorizes edits.

## Choose the scope

- **Current change:** find only the documentation that the change made wrong. Search all documentation for every identifier that the change adds, renames, or removes, including old names: commands, flags, configuration keys, endpoints, error messages, paths, and defaults. Do not widen this into a general review.
- **Document set:** judge the requested documents for accuracy, structure, and gaps for their audience.
- **`docs/context/`:** record implemented responsibilities, ownership, contracts, state, invariants, and flows that cross components. Leave out what a reader gets quickly from the code, and plans or history. Do not introduce this directory in a repository that has not adopted it unless the user asks.
- **Product journey:** follow one actor to one goal, and mark each step as implemented, specified only, or unknown, with a link to its evidence or the owner of the unknown.

## Workflow

1. Check each claim against the code, configuration, and tests. Run documented commands and examples when they are read-only or can run in a scratch directory. Say which claims you ran and which you only read.
2. Report each problem with the claim, the evidence, and the correction.
3. When edits are authorized, change only the documents in scope and keep their structure and voice. Correct generated documentation at its source. Link to the canonical document instead of copying it. Use `text-improve` on changed prose.
4. Ask before you remove, archive, or add documents. A new product or architecture decision belongs to the user: report it, and do not write it into a specification as fact.

Use `marketing-claims-review` for persuasive product claims.

## Result

Report the findings or edits with their evidence, or state that nothing is wrong and what you searched. List the facts that still need an owner.
