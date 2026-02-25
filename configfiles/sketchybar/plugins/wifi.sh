#!/bin/bash

source "$HOME/.config/sketchybar/colors.sh"

# ipconfig getsummary で SSID を取得
SSID=$(ipconfig getsummary en0 2>/dev/null | grep "^  SSID" | awk -F ' : ' '{print $2}')

if [ -z "$SSID" ]; then
  sketchybar --set "$NAME" icon.color=$ERROR label="Off"
else
  sketchybar --set "$NAME" icon.color=$PRIMARY label="$SSID"
fi
