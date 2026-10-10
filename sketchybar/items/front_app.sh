#!/bin/bash

sketchybar --add item front_app left \
           --set front_app       background.color=$ACCENT_COLOR \
                                 icon.color=$ON_ACCENT_COLOR      \
                                 icon.font="sketchybar-app-font:Regular:16.0" \
                                 label.color=$ON_ACCENT_COLOR    \
                                 label.font="SF Pro:Semibold:14.0" \
                                 script="$PLUGIN_DIR/front_app.sh"            \
           --subscribe front_app front_app_switched
