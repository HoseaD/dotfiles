#!/bin/bash

BAR="$(sketchybar --query bar)"
HIDDEN="$(echo "$BAR" | jq -r '.hidden')"
HEIGHT="$(echo "$BAR" | jq -r '.height')"
OFFSET="$(echo "$BAR" | jq -r '.y_offset')"

# Symmetric side padding, shared with yabairc's window padding.
PAD="$(yabai -m config left_padding)"

# The spacing toggle (alt-g) state is read off the tiling itself: a managed
# window's left edge sits at the side padding when spacing is active, and at
# 0 when it is not.
LEFT="$(yabai -m query --windows --space | jq -r 'if length > 0 then (map(.frame.x)|min|floor) else 0 end')"
if [ "${LEFT:-0}" -gt 0 ]; then
    SPACING=on
else
    SPACING=off
fi

# The pill's bottom edge + 10px gap before tiled windows.
BAR_BOTTOM=$(( OFFSET + HEIGHT + 10 ))

if [ "$HIDDEN" = "off" ]; then
    # --- hiding the bar ---
    # external_bar steps aside, so the top edge goes back to plain padding:
    # the side padding size when spacing is active, flush when it is not.
    # global top_padding is only the source the spacing toggle reads when it
    # is switched on, so set it to match.
    sketchybar --bar hidden=on
    yabai -m config external_bar all:0:0
    yabai -m config top_padding "$PAD"
    if [ "$SPACING" = on ]; then
        yabai -m space --padding abs:${PAD}:${PAD}:${PAD}:${PAD}
    fi
else
    # --- showing the bar ---
    # The bar reservation owns the top edge, so the space's top padding must
    # be 0 -- otherwise the gap between windows and the bar grows as soon as
    # spacing is toggled on.
    sketchybar --bar hidden=off
    yabai -m config top_padding 0
    if [ "$SPACING" = on ]; then
        yabai -m space --padding abs:0:${PAD}:${PAD}:${PAD}
    fi
    yabai -m config external_bar all:"${BAR_BOTTOM}":0
fi
