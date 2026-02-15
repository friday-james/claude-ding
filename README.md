# Claude Code Sound Hooks

Sound notification hooks for [Claude Code](https://docs.anthropic.com/en/docs/claude-code). Plays a ding sound when Claude finishes work or needs your attention.

## Hooks

| Event | Sound | When |
|-------|-------|------|
| **Stop** | `complete.oga` | Claude finishes responding |
| **Notification** | `bell.oga` | Claude needs your attention (permission prompt, idle, etc.) |

The Notification hook also sends a desktop notification via `notify-send`.

## Requirements

- Linux with PulseAudio or PipeWire (`paplay`)
- Freedesktop sound theme (`/usr/share/sounds/freedesktop/stereo/`)
- `notify-send` (from `libnotify`)

These are pre-installed on most Ubuntu/Fedora/Arch desktops.

## Installation

Copy the hooks into your Claude Code user settings:

```bash
# Back up existing settings
cp ~/.claude/settings.json ~/.claude/settings.json.bak

# Merge hooks into your settings (requires jq)
jq -s '.[0] * .[1]' ~/.claude/settings.json hooks.json > /tmp/merged.json \
  && mv /tmp/merged.json ~/.claude/settings.json
```

Or manually copy the `"hooks"` block from `hooks.json` into `~/.claude/settings.json`.

## Customization

Swap out the sound files for any `.oga`, `.ogg`, or `.wav` file:

```
ls /usr/share/sounds/freedesktop/stereo/
```

Popular alternatives: `dialog-information.oga`, `message-new-instant.oga`, `alarm-clock-elapsed.oga`.
