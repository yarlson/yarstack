---
name: cli-control
description: Verify terminal-hosted CLI or TUI behavior with repeatable local evidence. Use for output, prompts, interactive input, signals, hangs, resizing, startup, exit status, or terminal restoration; not for browser, desktop, or Electron interfaces, which belong to ui-control.
---

# CLI Control

Gather reproducible evidence from a terminal-hosted interface without changing production behavior.

## Workflow

1. Identify the command, the terminal conditions, and the behavior to prove.
2. Run ordinary output and exit-status checks directly. Use a pseudo-terminal for prompts, interactive input, signals, resizing, hangs, or restoration. Many programs behave differently when piped, so piped output does not prove terminal behavior.
3. Give every run a timeout, so that a hang becomes evidence instead of a stuck session.
4. Prefer an existing trusted harness. Otherwise use `tmux` as the pseudo-terminal:

   ```sh
   tmux new-session -d -s probe -x 120 -y 40
   tmux set-option -t probe remain-on-exit on
   tmux respawn-pane -k -t probe '<command>'
   tmux capture-pane -t probe -p          # read the screen
   tmux send-keys -t probe 'text' Enter   # type; C-c sends SIGINT
   tmux resize-window -t probe -x 80 -y 24
   tmux display -p -t probe '#{pane_dead} #{pane_dead_status}'   # exit status
   tmux kill-session -t probe
   ```

   Wait for a state by polling `capture-pane` for the expected text with a bounded number of attempts, not by fixed sleeps.
5. Drive one action at a time, and keep the smallest transcript that proves or disproves the behavior.
6. Remove only the sessions, processes, and files that this workflow created.

Do not change production code unless the parent task authorizes it; then use `behavior-implement`. Do not send credentials or destructive commands.

## Result

Report the command and conditions, the observed output and exit status, the evidence, and any blocker or limitation.
