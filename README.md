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

```bash
git clone https://github.com/friday-james/claude-ding.git
cd claude-ding
./install.sh
```

The install script checks dependencies, backs up your existing settings, and merges the hooks into `~/.claude/settings.json`.

Or manually copy the `"hooks"` block from `hooks.json` into `~/.claude/settings.json`.

## Customization

Swap out the sound files for any `.oga`, `.ogg`, or `.wav` file:

```
ls /usr/share/sounds/freedesktop/stereo/
```

Popular alternatives: `dialog-information.oga`, `message-new-instant.oga`, `alarm-clock-elapsed.oga`.
