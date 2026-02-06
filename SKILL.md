---
name: say-toggle
description: >
  Toggle text-to-speech reading of Claude's responses using macOS `say` command.
  Use when user says "/say-toggle on", "/say-toggle off", or asks to enable/disable
  voice reading of responses. IMPORTANT: When this skill is available, ALWAYS check
  ~/.claude/say-config.json at the start of every response. If {"enabled": true},
  after composing the full response, run say -r 250 with the response text via Bash
  to read the response aloud. Strip markdown formatting and code blocks before reading.
  Only read the conversational text, not code output or file contents.
---

# say-toggle

Toggle text-to-speech for Claude Code responses via macOS `say -r 250`.

## Toggle

Run the bundled script to switch state:

```bash
scripts/toggle.sh on   # enable
scripts/toggle.sh off  # disable
```

Config stored at `~/.claude/say-config.json`.

## Reading Responses Aloud

When enabled, for every response follow this order — **say first, then display**:

1. Compose the full response text internally
2. Strip markdown syntax, code blocks, and tool output — keep only conversational prose
3. Escape double quotes in the text with backslash
4. Append `[[slnc 300]]` at the end of the text to prevent the last characters from being cut off
5. For long responses, truncate to ~500 characters to avoid blocking
6. **First**: Run `say` via Bash **in the background** (using `run_in_background: true` on the Bash tool):
   ```
   say -r 250 "<cleaned text>"
   ```
7. **Then**: Output the response text to the user

By starting speech before displaying text, the audio and visual output arrive near-simultaneously, creating a more real-time experience.

All `say` calls use `run_in_background: true` so the turn completes immediately without waiting for speech to finish. This applies to both regular responses and `AskUserQuestion`.

## Handling `/say-toggle` Invocation

- `on`: Run `scripts/toggle.sh on`, confirm with `say -r 250 "読み上げを有効にしました"`
- `off`: Run `scripts/toggle.sh off`, confirm with `say -r 250 "読み上げを無効にしました"`, then stop reading
- No argument: Run `scripts/toggle.sh status` and report current state
