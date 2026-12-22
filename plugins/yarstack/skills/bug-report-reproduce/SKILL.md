---
name: bug-report-reproduce
description: Reproduce a user, customer, or support-reported problem with synthetic data, prove the cause with a temporary test, record a narrated click-through walkthrough of the symptom, and report what was and was not proven. Use when the user links a bug report, support thread, or ticket and asks to reproduce it, find the cause, or show a recording or walkthrough video; not for read-only questions without a report, which belong to system-investigate, or for planned feature work.
---

# Bug Report Reproduction

Turn one reported problem into a reproduction, a proven cause, and visual evidence that a teammate can review. Leave the repository as it was unless the user asks for a fix.

## Workflow

### 1. Read the report

Record the symptom in the reporter's words and in observable terms, the exact messages, the environment, and the input shape. If you cannot read the report, ask the user to paste it. Do not write to its source.

Record `git status --short` before you change anything. Cleanup restores this state.

### 2. Trace the symptom to its cause

Start from the most specific observable detail and follow the code to the decision that causes it, with `file:line` for each step. State the working hypothesis and the strongest alternative. The place where a problem shows is often not where it starts.

### 3. Build synthetic input

Match the structure, format, and size class of the reported input, and keep it in the scratch directory. Never copy customer data, files, or identifiers into the repository, tests, recordings, or reports.

### 4. Choose the environment

Use the environment that the report and repository indicate, and ask only when they do not settle it. When access is blocked, do not work around the block. Use the closest local harness and report the gap.

### 5. Prove the cause with a temporary test

Do this before any recording, because a recording shows the symptom but proves nothing. Test the narrowest unit that owns the behavior and assert the reported sequence of states. Then change only the suspected cause and show that the symptom goes away. Revert that change. If the symptom stays, the hypothesis is wrong: test the alternative.

### 6. Reproduce the symptom

Run the real feature in the repository's existing harness, with external replies stubbed at the boundary. Exaggerate the trigger only enough to make it visible. Use `ui-control` for graphical surfaces and `cli-control` for terminals.

### 7. Record a narrated walkthrough

Produce one MP4 that clicks through the reproduction while a voice explains each step. Require `ffmpeg` and `ffprobe`. Keep working files in the scratch directory, and write the final video to `~/Desktop/<symptom>-walkthrough.mp4` unless the user names a path. When `~/Desktop` does not exist, use the scratch directory.

When the symptom has no browser surface, or the repository has no browser automation that can record video, skip the recording. Say so, and give the test output and a terminal transcript as the evidence.

1. **Choose the voice.** Use `../explainer-video-create/scripts/narrate.py` from this skill's directory. Narrate in the user's language; `<code>` below is its ISO 639-1 code, such as `en`. Select the first available provider: `elevenlabs` when `narrate.py --provider elevenlabs --check-key --language <code>` passes, adding `--env-file <path>` when the key is in a `.env` file instead of the environment; then `say` on macOS or `espeak` with `espeak-ng`; then `silent`. If no key works, ask the user once whether to give a key, use the local voice, or make a silent video. Never print or copy a key.
2. **Write the beats.** Save `narration.json` as `{"Walkthrough": ["beat", ...]}`. Give each beat one user action or one visible state change, in 1 or 2 spoken sentences. A typical order: what the reporter sees, the action that triggers the problem, the symptom while it lasts, the resolution, and the cause from step 2 in plain words. Narrate only facts from the trace and the test. Keep file paths, hostnames, customer data, and identifiers that are hard to say out of the narration, because a text-to-speech service may receive it.
3. **Generate the audio first.** Run `narrate.py narration.json --provider <provider>` in the scratch directory. For `elevenlabs`, add `--language <code>` and any `--env-file` from step 1. It writes one clip per beat and `audio/durations.json`, which sets how long the recording holds each beat.
4. **Script the recording.** Write a temporary script with the repository's own browser automation that can record video. Open the reproduction so that the video shows only the affected feature. In the script:
   - record at the viewport size, so the video is not scaled;
   - inject `scripts/cursor.js` from this skill into every page, because headless recordings show no pointer;
   - take the start time when video recording starts;
   - for each beat, log its start in seconds, perform the action, wait for the beat's observable state, take a screenshot, then wait until the beat's clip ends plus a short pause;
   - move the pointer in small steps before each click, so the viewer can follow it;
   - hold the final state for about 1.5 seconds, write the beat starts to `beat-starts.json`, and close the browser context to save the video.
5. **Join audio and video.** Run `scripts/walkthrough.py mux <recording> audio beat-starts.json <output.mp4>`. It places each clip at its beat start and trims the video to the narrated span. It fails when beats overlap, the recording ends before the narration, or the audio and video lengths differ. Fix the script timing and record again when it fails.
6. **Inspect the result.** Run `scripts/walkthrough.py sheet <output.mp4> sheet.png` and view the sheet and the beat screenshots. Confirm that each beat's state appears in order, and that the video shows the pointer, no blank frames, no harness loading screens, no cut-off panels, and no customer data. Edit only the beats or timing that fail, and record again.

### 8. Clean up

Move the recording script to the scratch directory, and remove every temporary file and server that this workflow created. Confirm that `git status` matches the recorded state.

### 9. Fix only on request

Work in a separate git worktree. Use `behavior-implement` with a regression test that fails on the default branch. Use `pr-draft` only when the user also authorizes the commit, push, and pull request.

## Result

Report the cause with `file:line` references and how it produces the symptom, the evidence paths (video, contact sheet, screenshots, test output, `narration.json`, and recording script), what the reproduction proves and does not prove, the evidence that would settle each open question, and a draft reply that you have not posted.

Do not upload or share evidence unless the user asks.
