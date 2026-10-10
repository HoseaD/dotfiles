#!/bin/bash

source "$CONFIG_DIR/icons.sh"
source "$CONFIG_DIR/colors.sh"

# The volume_change event supplies the current volume in $INFO (may be a float).
if [ "$SENDER" = "volume_change" ]; then
  VOLUME="${INFO%%.*}"
  [ -z "$VOLUME" ] && VOLUME=0

  case $VOLUME in
    9[0-9]|100)    ICON=$ICON_VOLUME_100; COLOR=$WHITE ;;
    [5-8][0-9])    ICON=$ICON_VOLUME_66;  COLOR=$WHITE ;;
    [2-4][0-9])    ICON=$ICON_VOLUME_33;  COLOR=$WHITE ;;
    [1-9]|1[0-9])  ICON=$ICON_VOLUME_10;  COLOR=$WHITE ;;
    *)             ICON=$ICON_VOLUME_0;   COLOR=$MUTED_COLOR ;;
  esac

  sketchybar --set "$NAME" icon="$ICON" icon.color=$COLOR label="${VOLUME}%"
fi
