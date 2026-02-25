#!/bin/bash

sketchybar --set "$NAME" label="$(LC_TIME=ja_JP.UTF-8 date '+%m/%d %a %H:%M')"
