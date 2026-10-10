#!/bin/bash

sketchybar --add item cpu right \
           --set cpu  update_freq=4 \
                      icon=􀧓     \
                      click_script="open -a 'Activity Monitor'" \
                      script="$PLUGIN_DIR/cpu.sh"
