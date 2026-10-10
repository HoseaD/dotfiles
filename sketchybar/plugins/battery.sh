#!/bin/bash

source "$CONFIG_DIR/icons.sh"
source "$CONFIG_DIR/colors.sh"

# Single pmset call for both percentage and charging state
BATT="$(pmset -g batt)"
PERCENTAGE="$(echo "$BATT" | grep -Eo '[0-9]+%' | head -n 1 | cut -d% -f1)"
CHARGING="$(echo "$BATT" | grep -c 'AC Power')"

[ -z "$PERCENTAGE" ] && exit 0

case $PERCENTAGE in
  9[0-9]|100) ICON=$ICON_BATTERY_100; COLOR=$OK_COLOR ;;
  [6-8][0-9]) ICON=$ICON_BATTERY_75;  COLOR=$WHITE ;;
  [3-5][0-9]) ICON=$ICON_BATTERY_50;  COLOR=$WHITE ;;
  [1-2][0-9]) ICON=$ICON_BATTERY_25;  COLOR=$WARN_COLOR ;;
  *)          ICON=$ICON_BATTERY_0;   COLOR=$CRIT_COLOR ;;
esac

if [ "$CHARGING" -gt 0 ]; then
  ICON=$ICON_BATTERY_CHARGING
  COLOR=$OK_COLOR
fi

# The item invoking this script (name $NAME) gets its icon and label updated
sketchybar --set "$NAME" icon="$ICON" icon.color=$COLOR label="${PERCENTAGE}%"
