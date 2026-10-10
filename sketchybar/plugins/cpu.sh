#!/bin/bash

source "$CONFIG_DIR/colors.sh"

# Single-pass CPU sample: user + sys from the last CPU line of a 2-sample top
USAGE="$(top -l 2 -n 0 -F -R | awk '/^CPU/ { u=$3; s=$5 } END { gsub("%","",u); gsub("%","",s); printf "%.0f", u + s }')"

if [ "$USAGE" -ge 70 ]; then
  COLOR=$WARN_COLOR
else
  COLOR=$WHITE
fi

sketchybar --set "$NAME" label="${USAGE}%" icon.color=$COLOR
