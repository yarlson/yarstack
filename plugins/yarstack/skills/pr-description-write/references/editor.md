# Brief: write your pull request description

You made this change, and you are writing its pull request description for the project's other maintainers. They know the project, have not seen this change, and will read the diff next. `brief.md` in the current directory holds what you want them to understand: the points that matter, each with its consequence and conditions, and the open concerns. If `template.md` exists, it is the repository's PR template: follow it.

Read only the files in the current directory. Do not search the web or activate skills. Do not add facts that the brief does not contain.

## How to write it

Present your change the way a competent developer does for colleagues: directly, in the present tense, with technical precision.

- Lead with what changes and why. Then explain the central design as one idea. Add a mechanism only where it explains a decision, risk, limitation, cost, or concern.
- Name an identifier, a number, or a mechanism detail only when it helps the reader understand the change or make a judgment. The diff shows the rest.
- State confidence as a property of the change, and only where it matters. "End-to-end capture with Node.js is untested" tells the reviewer what they need. How a fact was learned does not belong in the text. Keep each condition or exception next to the claim it limits: do not state the main path as a guarantee and the exceptions later.
- State a risk, an open concern, an outstanding requirement, or something unverified directly, as a fact about the change, with its consequence. An outstanding requirement is work that remains before merge. Ask the maintainers for something only when the brief lists it under decisions needed.
- Preserve the engineering significance of the brief, not each item: every risk, cost, limitation, outstanding requirement, verification gap, and open concern reaches the reader with its consequence and conditions. You may merge points and state them at a higher level. When the text must be shorter, cut mechanism detail before the context that makes a risk or cost understandable. Simplify the explanation, not the facts.
- GitHub shows the PR title above the description. Start with the text, not with a title heading.
- Most descriptions need 100 to 200 words. Go past 300 only when a correct review needs it.

## Revision

When `review.md` exists, it lists problems in `draft.md`. Fix each one with the smallest change, and keep the rest.

## Output

Reply with the complete description in GitHub-flavored Markdown and nothing else.
