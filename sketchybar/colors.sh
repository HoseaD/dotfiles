#!/bin/bash

export WHITE=0xffffffff

# -- Gray 2 Scheme (modernized: translucent bar + glass items) --
export BAR_COLOR=0x80101413          # translucent bar -> blur_radius actually shows
export SOLID_COLOR=0xff101314        # opaque dark, drawn on accent pills
export ITEM_BG_COLOR=0x28ffffff      # glass pill fill (16% white)
export ITEM_BORDER_COLOR=0x1affffff  # hairline pill border (12% white)
export ACCENT_COLOR=0xffffffff       # active/selected state (solid white pill)
export ON_ACCENT_COLOR=$SOLID_COLOR  # text/icon color drawn on top of ACCENT
export MUTED_COLOR=0xff8e8e93        # dimmed/inactive states
export WARN_COLOR=0xffffb340         # amber warning
export CRIT_COLOR=0xffff453a         # red critical
export OK_COLOR=0xff30d158           # green ok

# -- Teal Scheme --
# export BAR_COLOR=0xff001f30
# export ITEM_BG_COLOR=0xff003547
# export ACCENT_COLOR=0xff2cf9ed

# -- Gray Scheme --
# export BAR_COLOR=0xff101314
# export ITEM_BG_COLOR=0xff353c3f
# export ACCENT_COLOR=0xffffffff

# -- Gray 2 Scheme --
# export BAR_COLOR=0xff101314
# export ITEM_BG_COLOR=0xff353c3f
# export ACCENT_COLOR=0xffffffff

# -- Purple Scheme --
# export BAR_COLOR=0xff140c42
# export ITEM_BG_COLOR=0xff2b1c84
# export ACCENT_COLOR=0xffeb46f9

# -- Red Scheme ---
# export BAR_COLOR=0xff23090e
# export ITEM_BG_COLOR=0xff591221
# export ACCENT_COLOR=0xffff2453

# -- Blue Scheme ---
# export BAR_COLOR=0xff021254
# export ITEM_BG_COLOR=0xff093aa8
# export ACCENT_COLOR=0xff15bdf9

# -- Green Scheme --
# export BAR_COLOR=0xff003315
# export ITEM_BG_COLOR=0xff008c39
# export ACCENT_COLOR=0xff1dfca1

# -- Orange Scheme --
# export BAR_COLOR=0xff381c02
# export ITEM_BG_COLOR=0xff99440a
# export ACCENT_COLOR=0xfff97716

# -- Yellow Scheme --
# export BAR_COLOR=0xff2d2b02
# export ITEM_BG_COLOR=0xff8e7e0a
# export ACCENT_COLOR=0xfff7fc17

# -- My Scheme --
# export BAR_COLOR=0xfff5f9fc
# export ITEM_BG_COLOR=0xffe0eef5
# export ACCENT_COLOR=0xff0066cc
# export WHITE=0xff1a1a1a
