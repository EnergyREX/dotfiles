#!/usr/bin/env bash

# Script para menú de sistema similar a rofi, usando wofi

CACHE_DIR="$HOME/.local/share/wofi"
CACHE_FILE="$CACHE_DIR/exit.cache"

mkdir -p "$CACHE_DIR"
[[ -f "$CACHE_FILE" ]] && rm "$CACHE_FILE"

CHOICE=$(wofi --show dmenu --width=100 --height=110 --cache-file="$CACHE_FILE" --prompt="System" <<EOF
🔒 Lock
🚪 Logout
🔄 Reboot
⏻ Shutdown
EOF
)

[[ -z "$CHOICE" ]] && exit 0

case "$CHOICE" in
  "🔒 Lock")
    swaylock -f -c 000000
    ;;
  "🚪 Logout")
    swaynagmode -R -t red -m 'You are about to exit Sway. Proceed?' \
      -b '🚪 Logout' 'swaymsg exit' \
      -b '🔄 Reload' 'swaymsg reload'
    ;;
  "🔄 Reboot")
    swaynagmode -R -t red -m 'You are about to restart the machine. Proceed?' \
      -b '🔄 Reboot' 'systemctl reboot'
    ;;
  "⏻ Shutdown")
    swaynagmode -R -t red -m 'You are about to power off the machine. Proceed?' \
      -b '⏻ Shutdown' 'systemctl -i poweroff'
    ;;
  *)
    exit 0
    ;;
esac
