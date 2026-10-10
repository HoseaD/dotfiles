#!/bin/bash

sketchybar --add item memory right \
           --set memory update_freq=5 \
                         icon=􀫦 \
                         click_script="open -a 'Activity Monitor'" \
                         script="$PLUGIN_DIR/memory.sh"
