#!/bin/sh
# Usage: run-editor.sh claude|codex DIR
# Runs the description editor in a separate CLI session that receives only references/editor.md and
# the files in DIR, and writes its reply to DIR/draft.md. When DIR/review.md exists, the editor revises
# the draft; the script keeps the previous draft as draft-N.md and renames the review to review-N.md.
# Exit status: 0 after a draft was written, 1 if the editor failed, 2 on bad input.
set -u

skill=$(cd "$(dirname "$0")/.." && pwd)

if [ $# -ne 2 ]; then
    echo "usage: $0 claude|codex DIR" >&2
    exit 2
fi
runtime=$1
case $runtime in
    claude|codex) ;;
    *) echo "$runtime: give claude or codex" >&2; exit 2 ;;
esac
run=$(cd "$2" 2>/dev/null && pwd -P) || { echo "$2: no such directory" >&2; exit 2; }
if [ ! -f "$run/brief.md" ]; then
    echo "$run/brief.md: no such file" >&2
    exit 2
fi
if [ -f "$run/review.md" ] && [ ! -f "$run/draft.md" ]; then
    echo "$run/review.md: there is no draft.md to revise" >&2
    exit 2
fi

# Both CLIs load instruction files from the directories above their working directory.
dir=$run
while :; do
    for name in AGENTS.md CLAUDE.md .git; do
        if [ -e "$dir/$name" ]; then
            echo "$dir/$name: DIR must be outside every repository and every directory with instruction files" >&2
            exit 2
        fi
    done
    [ "$dir" = / ] && break
    dir=$(dirname "$dir")
done

prompt="$(cat "$skill/references/editor.md")

The run directory is the current directory: $run"
out=$run/draft.new.md
log=$run/editor.log

cd "$run" || exit 2
if [ "$runtime" = claude ]; then
    claude -p "$prompt" --tools Read --setting-sources project --disable-slash-commands \
        --strict-mcp-config --no-session-persistence < /dev/null > "$out" 2> "$log"
else
    codex exec --ephemeral --skip-git-repo-check --ignore-user-config -s read-only \
        -C "$run" -o "$out" "$prompt" < /dev/null > /dev/null 2> "$log"
fi
status=$?
if [ $status -ne 0 ] || [ ! -s "$out" ]; then
    echo "error: the $runtime editor failed with exit status $status; see $log" >&2
    rm -f "$out"
    exit 1
fi

if [ -f "$run/review.md" ]; then
    n=1
    while [ -e "$run/review-$n.md" ]; do n=$((n + 1)); done
    mv "$run/draft.md" "$run/draft-$n.md"
    mv "$run/review.md" "$run/review-$n.md"
fi
mv "$out" "$run/draft.md"
echo "$run/draft.md"
