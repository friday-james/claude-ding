#!/bin/bash
set -e

SETTINGS="$HOME/.claude/settings.json"

# Check dependencies
missing=()
command -v paplay >/dev/null 2>&1 || missing+=("paplay (pulseaudio-utils)")
command -v notify-send >/dev/null 2>&1 || missing+=("notify-send (libnotify)")
command -v jq >/dev/null 2>&1 || missing+=("jq")

if [ ${#missing[@]} -gt 0 ]; then
  echo "Missing dependencies:"
  for dep in "${missing[@]}"; do
    echo "  - $dep"
  done
  echo ""
  echo "Install with: sudo apt install pulseaudio-utils libnotify-bin jq"
  exit 1
fi

# Check sound files exist
for sound in bell.oga complete.oga; do
  if [ ! -f "/usr/share/sounds/freedesktop/stereo/$sound" ]; then
    echo "Missing sound: /usr/share/sounds/freedesktop/stereo/$sound"
    echo "Install with: sudo apt install sound-theme-freedesktop"
    exit 1
  fi
done

# Create settings file if it doesn't exist
mkdir -p "$HOME/.claude"
if [ ! -f "$SETTINGS" ]; then
  echo '{}' > "$SETTINGS"
fi

# Back up existing settings
cp "$SETTINGS" "$SETTINGS.bak"
echo "Backed up settings to $SETTINGS.bak"

# Merge hooks into settings
HOOKS_JSON='{"hooks":{"Notification":[{"matcher":"","hooks":[{"type":"command","command":"notify-send -u normal '\''Claude Code'\'' \"$CLAUDE_NOTIFICATION_MESSAGE\""},{"type":"command","command":"paplay /usr/share/sounds/freedesktop/stereo/bell.oga","async":true}]}],"Stop":[{"hooks":[{"type":"command","command":"paplay /usr/share/sounds/freedesktop/stereo/complete.oga","async":true}]}]}}'

jq -s '.[0] * .[1]' "$SETTINGS" <(echo "$HOOKS_JSON") > /tmp/claude-ding-merged.json \
  && mv /tmp/claude-ding-merged.json "$SETTINGS"

echo "Installed claude-ding hooks into $SETTINGS"
echo ""
echo "  Stop         -> complete.oga (Claude finishes responding)"
echo "  Notification -> bell.oga     (Claude needs your attention)"
echo ""
echo "Restart Claude Code to activate."
