---
name: system-design
description: Design the smallest system or feature architecture that satisfies stated current requirements. Use when the user wants a proposed design, wants to settle open architecture decisions one question at a time, or asks for bold or unconventional alternatives; not for investigating existing behavior or planning phases.
---

# System Design

Produce the smallest design that satisfies today's stated requirements and name what would justify more. Every component, process, dependency, and abstraction is a cost that must buy a named requirement.

## Workflow

1. **Fix the constraints.** Name the actors, their main jobs, the outcomes that define success, the non-goals, and the load, team size, deadline, and platform. When a value is unknown, assume the smallest plausible one, write it down, and design for it.
2. **Read the current system.** In an existing codebase, find the owning module and its contract, and use `system-investigate` when its behavior is unclear.
3. **Start from the baseline:** one deployable process, the datastore already in use or the most ordinary one, synchronous calls, and no new infrastructure. For a feature, the baseline is a change inside the owning module.
4. **Add a component only when a named requirement fails without it.** Scalability, flexibility, future-proofing, and what larger organizations do are not reasons by themselves. An abstraction with one consumer is not justified.
5. **Spend effort on what is expensive to reverse,** such as the storage model, public contracts, and tenancy. Defer the rest, with the trigger that would make it relevant.
6. **Give each module one decision to own.** Do not split by layer or step when one ordinary change would then touch every piece.
7. **Walk each main job through the design.** Remove what the walk does not touch. Handle failure, retry, idempotency, migration, and security where the walk crosses a trust boundary, a state change, or an external system.
8. **Check the size** against what the team can build and operate in time. Cut scope, not quality. State the strongest simpler alternative and the requirement it fails; if it fails none, adopt it.

## Settle open decisions with the user

When a choice belongs to the user, find the facts yourself and ask only about the choice. Start with the decision that others depend on or that costs most to reverse. Ask one question at a time, with two or three concrete options, their tradeoffs, and a recommendation. Say so when an answer conflicts with a constraint or an earlier decision. Stop when no open decision changes the next step. If the user asked only to settle a decision, do this without a full design.

## Explore bold alternatives when asked

Describe the conventional approach as the baseline. Offer three to five alternatives that each reject a different assumption behind it, not only a different tool, and name how each one is most likely to fail. Say so if the baseline wins. Recommend one cheap experiment, and fix the results that would confirm and reject it before it runs.

## Handoffs

Use `technical-spike` for a blocking external fact and `plan-create` to turn the accepted design into phases. Do not implement, write a plan, or edit repository documents unless authorized.

## Result

For a full design, report the requirements and assumptions with values, non-goals, each component with the requirement it satisfies, the data flow for each main job, deferred concerns with triggers, the size estimate, the rejected simpler alternative, and open decisions. Finish when every component traces to a requirement and every excluded concern has a trigger.
