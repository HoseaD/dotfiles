#!/bin/bash

sketchybar --add item calendar right \
           --set calendar icon=􀧞 \
                          icon.font="SF Pro:Regular:15.0" \
                          update_freq=60 \
                          click_script="open -a Calendar" \
                          script="$PLUGIN_DIR/calendar.sh"
