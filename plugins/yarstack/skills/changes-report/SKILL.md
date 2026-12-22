---
name: changes-report
description: Report all repository changes that entered a target branch during one required date or period, grouped by product change and written as plain English for a broad audience. Use for daily, weekly, date-range, or relative-period change summaries rather than explaining one known diff.
---

# Report Changes for a Period

Produce one evidence-based account of what changed and why it matters, independent of commit and pull request boundaries.

## Period

Require a date or period, and ask for one if it is missing or unclear. Use the local timezone unless the user names another. Resolve the period to a start and an exclusive end:

- An explicit end date includes that whole day.
- Weeks start on Monday.
- A period that includes today ends now.

## Workflow

1. Fetch and read the remote-tracking branch, because the local branch can be behind. If you cannot fetch, report the age of the local branch as a limit.
2. List what entered the branch with `git log --first-parent --since=<start> --until=<end> --format='%H %cI %s' <branch>`. Find the state before the period with `git rev-list -1 --first-parent --before=<start> <branch>`, and read the net change from there. Committer time can be earlier than the time a commit entered the branch, so prefer the pull request merge time from `gh` when it is available.
3. Use pull requests and issues as evidence of intent, not proof of behavior. Use `changes-explain` to work out the effects.
4. Combine changes that serve one outcome, and split a pull request that serves several. Do not organize the report by commit, pull request, file, or author.
5. Explain why each change was made only when evidence supports it, and what it means for the reader.
6. Use `text-improve` on the draft, and keep the prose-only format below.

Keep the work read-only. Redact secrets and sensitive content. Report missing branches, unavailable pull request context, shallow history, or other coverage gaps as limits rather than silently claiming completeness.

## Required Format

Use exactly this order:

```text
# Changes for PERIOD

## Summary

One short paragraph that states the main product outcomes, target branch, resolved start and exclusive end, and timezone.

## Product changes

### Product change title

One or more connected paragraphs that explain the reason, changed behavior, practical effect, and material risk or limitation.

Repeat one level-three section for each distinct product change.

## Evidence limits

One short paragraph that states any limits on completeness or confidence. Say that no material evidence limits were found when none remain.
```

Write prose only. Do not use bullets, numbered lists, tables, checklists, commit inventories, pull request inventories, or file-by-file summaries. Keep the summary brief, cover every material product change once, and order product changes by reader impact rather than repository chronology.

Finish only when every in-period change maps to a product-change section or an explicit evidence limit.
