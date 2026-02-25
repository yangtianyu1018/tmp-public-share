#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

read -r USER SYS <<< "$(top -l 1 -n 0 | grep "CPU usage" | awk '{printf "%d %d\n", $3, $5}')"
TOTAL=$((USER + SYS))

if [ "$TOTAL" -ge 80 ]; then
  COLOR="$ERROR"
elif [ "$TOTAL" -ge 50 ]; then
  COLOR="$WARNING"
else
  COLOR="$SUCCESS"
fi

sketchybar --set "$NAME" label="$(printf "%2d/%2d%%" "$USER" "$TOTAL")" icon.color="$COLOR"
