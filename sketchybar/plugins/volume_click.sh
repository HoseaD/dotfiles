#!/bin/bash
# Click handler for the volume item: toggles output mute.

if [ "$(osascript -e 'output muted of (get volume settings)')" = "true" ]; then
  osascript -e 'set volume output muted false'
else
  osascript -e 'set volume output muted true'
fi
