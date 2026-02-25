#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

MEMORY=$(memory_pressure | grep "System-wide memory free percentage:" | awk '{print 100-$5}' | tr -d '%')

if [ "$MEMORY" -ge 80 ]; then
  COLOR="$ERROR"
elif [ "$MEMORY" -ge 60 ]; then
  COLOR="$WARNING"
else
  COLOR="$SUCCESS"
fi

sketchybar --set "$NAME" label="$(printf "%2d%%" "$MEMORY")" icon.color="$COLOR"
