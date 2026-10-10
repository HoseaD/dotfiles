#!/bin/bash

if [ "$SENDER" = "space_windows_change" ]; then
  space="$(echo "$INFO" | jq -r '.space')"
  apps="$(echo "$INFO" | jq -r '.apps | keys[]')"

  # Hand every app name to icon_map.sh in a single process (names are read on
  # stdin, one per line, so names containing spaces stay intact)
  if [ -n "$apps" ]; then
    icon_strip="$(printf '%s\n' "$apps" | "$CONFIG_DIR/plugins/icon_map.sh")"
  else
    icon_strip=" —"
  fi

  sketchybar --set "space.$space" label=" $icon_strip"
fi
