# say-toggle

A [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skill that reads responses aloud using macOS text-to-speech.

When enabled, Claude Code will speak every response using the `say` command before displaying it — giving you a hands-free, real-time conversational experience in your terminal.

## Demo

```
you> /say-toggle on
 ● say-toggle: ON
 🔊 "読み上げを有効にしました"

you> What's the weather like today?
 🔊 (speaks the response aloud)
 Claude: Here's what I found about today's weather...
```

## Requirements

- **macOS** (uses the built-in `say` command)
- **Claude Code** CLI

## Installation

Copy the skill into your Claude Code skills directory:

```bash
# Clone the repo
git clone https://github.com/wonder-boooy/say-toggle.git

# Copy to Claude Code skills directory
cp -r say-toggle ~/.claude/skills/say-toggle
```

Or manually create the directory:

```bash
mkdir -p ~/.claude/skills/say-toggle/scripts
# Then copy SKILL.md and scripts/toggle.sh into place
```

## Usage

Toggle speech on or off from within Claude Code:

```
/say-toggle on    # Enable text-to-speech
/say-toggle off   # Disable text-to-speech
/say-toggle       # Check current status
```

## How It Works

1. State is stored in `~/.claude/say-config.json` (`{"enabled": true}` or `{"enabled": false}`)
2. When enabled, Claude Code composes the full response, strips markdown/code blocks, and speaks only the conversational prose
3. Speech runs **in the background** (`say -r 250`) so it doesn't block the response from appearing
4. Audio and text arrive near-simultaneously for a real-time feel

### File Structure

```
say-toggle/
├── SKILL.md            # Skill definition and instructions for Claude Code
├── scripts/
│   └── toggle.sh       # Shell script to toggle config on/off/status
└── README.md
```

## Configuration

The config file is automatically managed at `~/.claude/say-config.json`:

```json
{"enabled": true}
```

You can also toggle it directly:

```bash
# Enable
bash ~/.claude/skills/say-toggle/scripts/toggle.sh on

# Disable
bash ~/.claude/skills/say-toggle/scripts/toggle.sh off

# Check status
bash ~/.claude/skills/say-toggle/scripts/toggle.sh status
```

## Speech Behavior

- **Rate**: 250 words per minute (`say -r 250`)
- **Content**: Only conversational prose is read — markdown syntax, code blocks, and tool output are stripped
- **Long responses**: Truncated to ~500 characters to avoid blocking
- **Silence padding**: A 300ms silence (`[[slnc 300]]`) is appended to prevent the last characters from being cut off

## License

MIT
