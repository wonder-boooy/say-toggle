#!/bin/bash
# Toggle say-toggle config on or off
CONFIG_FILE="$HOME/.claude/say-config.json"

mkdir -p "$(dirname "$CONFIG_FILE")"

case "$1" in
  on)
    echo '{"enabled": true}' > "$CONFIG_FILE"
    echo "say-toggle: ON"
    ;;
  off)
    echo '{"enabled": false}' > "$CONFIG_FILE"
    echo "say-toggle: OFF"
    ;;
  status)
    if [ -f "$CONFIG_FILE" ]; then
      cat "$CONFIG_FILE"
    else
      echo '{"enabled": false}'
    fi
    ;;
  *)
    echo "Usage: toggle.sh [on|off|status]"
    exit 1
    ;;
esac
