#!/usr/bin/env python3
"""Readability diagnostics for a Markdown PR description that Vale and markdownlint do not give.

Usage: text_metrics.py FILE.md

Reports paragraphs and bullets with many sentences, many inline-code spans or many
words, and lists nested deeper than one level. The limits are diagnostics, not
requirements. Exit status: 0 after a report, 2 on bad input.
"""

import re
import sys

MAX_SENTENCES_PER_PARAGRAPH = 4
MAX_CODE_SPANS_PER_BLOCK = 3
MAX_WORDS_PER_BULLET = 40
MAX_LIST_DEPTH = 2

BULLET = re.compile(r'^(\s*)(?:[-*+]|\d+[.)])\s+(.*)$')
FENCE = re.compile(r'^\s*(```|~~~)')
CODE_SPAN = re.compile(r'`[^`]+`')
SENTENCE_END = re.compile(r'[.!?](?:\s|$)')
WORD = re.compile(r'\b\w+\b')


def blocks(lines):
    in_fence, current = False, None
    for number, line in enumerate(lines, 1):
        if FENCE.match(line):
            in_fence = not in_fence
            if current:
                yield current
                current = None
            continue
        if in_fence:
            continue
        m = BULLET.match(line)
        if m:
            if current:
                yield current
            depth = len(m.group(1).expandtabs(4)) // 2 + 1
            current = {'kind': 'bullet', 'line': number, 'depth': depth, 'text': m.group(2)}
        elif not line.strip() or line.lstrip().startswith(('#', '|', '>')):
            if current:
                yield current
                current = None
        elif current:
            current['text'] += ' ' + line.strip()
        else:
            current = {'kind': 'paragraph', 'line': number, 'depth': 0, 'text': line.strip()}
    if current:
        yield current


def main():
    if len(sys.argv) != 2:
        print('usage: text_metrics.py FILE.md', file=sys.stderr)
        return 2
    try:
        with open(sys.argv[1], encoding='utf-8') as f:
            lines = f.read().splitlines()
    except OSError as e:
        print(f'{sys.argv[1]}: {e.strerror}', file=sys.stderr)
        return 2

    findings, words, spans, bullets, paragraphs = [], 0, 0, 0, 0
    for b in blocks(lines):
        text = b['text']
        n_spans = len(CODE_SPAN.findall(text))
        n_words = len(WORD.findall(CODE_SPAN.sub('x', text)))
        n_sentences = len(SENTENCE_END.findall(CODE_SPAN.sub('x', text))) or 1
        words += n_words
        spans += n_spans
        where = f"{sys.argv[1]}:{b['line']}"
        if b['kind'] == 'bullet':
            bullets += 1
            if b['depth'] > MAX_LIST_DEPTH:
                findings.append(f'{where}: list nested {b["depth"]} levels deep; a sentence can often replace the inner list')
            if n_words > MAX_WORDS_PER_BULLET:
                findings.append(f'{where}: bullet has {n_words} words (more than {MAX_WORDS_PER_BULLET})')
        else:
            paragraphs += 1
            if n_sentences > MAX_SENTENCES_PER_PARAGRAPH:
                findings.append(f'{where}: paragraph has {n_sentences} sentences (more than {MAX_SENTENCES_PER_PARAGRAPH})')
        if n_spans > MAX_CODE_SPANS_PER_BLOCK:
            findings.append(f'{where}: {n_spans} inline-code spans in one {b["kind"]} (more than {MAX_CODE_SPANS_PER_BLOCK}); keep the identifiers the reviewer needs')

    for f in findings:
        print(f)
    print(f'summary: {words} words, {paragraphs} paragraphs, {bullets} bullets, {spans} inline-code spans, {len(findings)} findings')
    return 0


if __name__ == '__main__':
    sys.exit(main())
