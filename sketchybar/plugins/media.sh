#!/bin/bash

source "$CONFIG_DIR/icons.sh"
source "$CONFIG_DIR/colors.sh"

STATE="$(echo "$INFO" | jq -r '.state')"

if [ "$STATE" = "playing" ] || [ "$STATE" = "paused" ]; then
  MEDIA="$(echo "$INFO" | jq -r '.title + " - " + .artist')"

  if [ "$STATE" = "playing" ]; then
    sketchybar --set "$NAME" icon="$ICON_MEDIA_PLAY"  \
                           icon.color=$WHITE          \
                           label="$MEDIA"             \
                           label.color=$WHITE         \
                           drawing=on
  else
    sketchybar --set "$NAME" icon="$ICON_MEDIA_PAUSE" \
                           icon.color=$MUTED_COLOR    \
                           label="$MEDIA"             \
                           label.color=$MUTED_COLOR   \
                           drawing=on
  fi
else
  sketchybar --set "$NAME" drawing=off
fi
