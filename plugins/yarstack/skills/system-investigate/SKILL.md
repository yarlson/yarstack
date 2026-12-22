---
name: system-investigate
description: Investigate an underdefined product, codebase, architecture, integration, or operational question through read-only repository tracing, bounded runtime evidence, and current public research. Use when the user wants to validate suspected behavior, explain why it occurs, compare plausible designs for existing behavior, or recommend the smallest safe change before planning or implementation; not for designing a new system or feature, which belongs to system-design.
---

# System Investigation

Take one question to an evidence-backed verdict and a practical next step. Treat the prompt as a hypothesis.

Stay read-only: do not edit files, commit, push, install dependencies, or change live systems. If the question asks how to build something that does not exist yet, use `system-design` instead.

## Workflow

1. **Frame it.** State the question, the decision it informs, the working hypothesis, the strongest alternative, and what evidence would settle it.
2. **Trace the real path** from its entry point through validation, decisions, persistence, and external calls to the observable result. Find the source of truth, and check the retries, ordering, concurrency, cleanup, and error reporting that can affect the question. Read the tests, configuration, and history that define the contract. Do not survey unrelated code.
3. **Test the hypothesis** against the alternative with focused read-only checks. Use exact identifiers and server-side filters for remote data, not unbounded scans. Do not run untrusted code. A test of current behavior does not prove a proposed one.
4. **Use public sources** only for the technology facts that the question depends on, and prefer primary ones. Do not research competitors or general best practices, because they import requirements that the user did not state. Never put private data in a public search. Use `technical-spike` for a version-specific fact that needs deeper work.
5. **Recommend the smallest safe change**, if one is needed: the behavior to change, the units that own it, the evidence that would prove it, and what must stay the same. Do not expand it into a design or a plan.

Settle discoverable facts yourself. Ask one question only when the answer changes the required behavior, access is missing, or authoritative sources conflict.

Use one agent by default. Add a subagent only for an independent evidence track, in the `yarstack:reviewer` agent when the host provides it, with one question and a stopping condition. Use a lower-cost model for retrieval, keep ambiguous reasoning and synthesis here, and verify what subagents report.

## Result

Lead with the verdict: confirmed, refuted, partially supported, or inconclusive. Then give the current behavior, the decisive evidence with `file:line` links, the recommendation, its risks, and what remains uncertain. Keep observed behavior, documented intent, and inference apart.
