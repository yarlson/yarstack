#!/bin/sh
# Usage: check.sh FILE.md
# Runs Vale and markdownlint-cli2 with the configuration bundled in this skill, then the text metrics.
# The findings are diagnostics. Exit status: 0 after the checks ran, 1 if a tool failed, 2 on bad input.
set -u
status=0

skill=$(cd "$(dirname "$0")/.." && pwd)

if [ $# -ne 1 ]; then
    echo "usage: $0 FILE.md" >&2
    exit 2
fi
file=$1
case $file in
    *.md) ;;
    *) echo "$file: give a .md file (Vale selects its rules by extension)" >&2; exit 2 ;;
esac
if [ ! -f "$file" ]; then
    echo "$file: no such file" >&2
    exit 2
fi

echo "== vale"
if command -v vale >/dev/null 2>&1; then
    vale --no-exit --config "$skill/assets/vale/.vale.ini" "$file" || { echo "error: vale failed"; status=1; }
else
    echo "skipped: vale is not installed"
fi

echo "== markdownlint-cli2"
if command -v markdownlint-cli2 >/dev/null 2>&1; then
    markdownlint-cli2 --config "$skill/assets/markdownlint/.markdownlint-cli2.jsonc" "$file"
    [ $? -le 1 ] || { echo "error: markdownlint-cli2 failed"; status=1; }
else
    echo "skipped: markdownlint-cli2 is not installed"
fi

echo "== text metrics"
python3 -I "$skill/scripts/text_metrics.py" "$file" || { echo "error: text metrics failed"; status=1; }
exit $status
