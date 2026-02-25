#!/bin/bash

AEROSPACE="/etc/profiles/per-user/yangt/bin/aerospace"

# space ID 取得
SID=$(echo "$NAME" | sed 's/space\.//')

# sketchybarでボタンを押したときに一瞬sketchybarがあるworkspaceに移動してから選択したworkspaceに移動する。その時に2回処理が走り、1回遷移した後の処理が2回目を上書きすることがある。
sleep 0.1
FOCUSED=$("$AEROSPACE" list-workspaces --focused 2>/dev/null || echo "1")

source "$HOME/.config/sketchybar/colors.sh"

# 1. モニターによる色
MAIN_WORKSPACES=$("$AEROSPACE" list-workspaces --monitor 1 2>/dev/null)
if echo "$MAIN_WORKSPACES" | grep -q "^${SID}$"; then
  MONITOR_COLOR=$ON_SURFACE
else
  MONITOR_COLOR=$COLOR2
fi

# 2. ウィンドウの有無による不透明度
WINDOWS=$("$AEROSPACE" list-windows --workspace "$SID" 2>/dev/null | wc -l | tr -d ' ')
if [ "$WINDOWS" -gt 0 ]; then
  ICON_COLOR=$MONITOR_COLOR
else
  ICON_COLOR=$(with_opacity "$MONITOR_COLOR" 50)
fi

# 3. 表示状態による枠（独立）: フォーカス中=太枠, 表示中=細枠, 非表示=枠なし
VISIBLE_WORKSPACES=$("$AEROSPACE" list-workspaces --monitor all --visible 2>/dev/null)
if [ "$SID" = "$FOCUSED" ]; then
  BORDER_WIDTH=2
  BORDER_COLOR=$MONITOR_COLOR
elif echo "$VISIBLE_WORKSPACES" | grep -q "^${SID}$"; then
  BORDER_WIDTH=1
  BORDER_COLOR=$MONITOR_COLOR
else
  BORDER_WIDTH=0
  BORDER_COLOR=$TRANSPARENT
fi

sketchybar --set "$NAME" \
  background.color=$TRANSPARENT \
  icon.color=$ICON_COLOR \
  background.border_color=$BORDER_COLOR \
  background.border_width=$BORDER_WIDTH
