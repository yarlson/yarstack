# Engineering standards

[`standards.md`](standards.md) is the guidance that Yarstack can install as
global instructions for Claude Code and Codex. This file is for people who change
that guidance. The installer does not copy it.

To preview the installed text, run
`plugins/yarstack/scripts/install-engineering-standards.sh --print` from the
repository root. The [repository README](../../../../README.md#optional-engineering-standards)
describes installation.

Hosts give this text to the model as context. They do not enforce it
([Claude Code memory](https://code.claude.com/docs/en/memory)). Use permissions,
hooks, and CI for limits that must hold.

## Change the guidance

- Add a rule only when it sets a preference, limits authority, or prevents a
  failure that agents have shown or that is costly. Remove a rule when agents
  follow it without being told.
- Keep `standards.md` under 100 lines. It loads in every session.
- Use "never" and "always" only for hard limits.
- When the reason for a rule is not obvious, record it below.
- Run the same tasks with the old and the new text, and compare the results.

## Reasons that are not obvious

- **Stop and explain when a test seems wrong.** In
  [ImpossibleBench](https://arxiv.org/abs/2510.20270), a prompt to stop and explain
  cut test cheating by GPT-5 to 1%. A prompt that only said "DO NOT MODIFY THE
  TESTS" left it above 85%.
- **Confirm that an unfamiliar package exists.** Models invent package names, and
  43% of the invented names came back in all 10 runs of the same prompt
  ([Spracklen et al.](https://www.usenix.org/conference/usenixsecurity25/presentation/spracklen)).
  An attacker can publish a package under such a name.
- **Check what callers run afterward and their deadlines.** A delivery run kept
  callers that ran on an expired deadline (commit `2df68b2`).
- **Stop at the first option that holds, and keep small reports short.** Agents
  built more than tasks needed and wrapped small changes in long reports (commit
  `e22616f`).
- **About 80% of the way toward ASD-STE100.** The guidance takes the sentence rules
  and leaves out the controlled dictionary, which does not suit general writing.

## Rules left out on purpose

- **General engineering advice**, such as module design, naming, input validation,
  and test structure. Current models know it. Restore a rule when agents show the
  failure that it prevents.
- **Coverage targets and limits on function length or complexity.** They do not
  show that code is correct or easy to change.
- **Test-first for all work.** The `behavior-implement` skill owns that workflow.
- **"Verify your work" steps.** They cause repeated checks. The guidance says what
  a truthful report contains instead.

The sources for the earlier, longer guidance are in this file's git history, at
commit `f7d5bc2`.
