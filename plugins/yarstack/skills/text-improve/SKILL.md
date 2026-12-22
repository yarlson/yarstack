---
name: text-improve
description: Edit or rewrite human-readable technical prose for clarity while preserving meaning and precision. Use for comments, docstrings, documentation, commit or pull request text, issues, reports, runbooks, logs, errors, command help, and similar writing rather than factual, structural, or marketing review.
---

# Improve Text

Rewrite the text so that its intended reader understands it on the first pass, without losing meaning or precision.

- Return improved prose, not a review. Do not fact-check, answer the underlying question, or add ideas.
- Keep every fact unchanged: paths, commands, numbers, names, identifiers, quotations, protocol terms, and required wording. Flag a suspected error instead of changing it.
- Use plain, direct language: concrete subjects and actions, short sentences, active voice, and one meaning for each word. Remove filler, hedging, jargon, and repetition. Keep the domain terms that the reader needs.
- Simpler is not always shorter. Give a dense idea more room when it needs it.
- Flatten structure that carries no meaning. Keep structure that helps the reader scan.
- Keep the source language, and keep an intentional voice, including humor.
- Make the smallest useful edit. Return clear text unchanged.

If ambiguity prevents a safe rewrite, quote the passage and ask. Edit files, pull requests, or other external content only when the task authorizes that write. Use `docs-review` for factual accuracy and `marketing-claims-review` for product claims.

Return the revised text first. Explain changes only when asked, or when an ambiguity remains.
