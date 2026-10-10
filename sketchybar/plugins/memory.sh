#!/usr/bin/env bash
# ram.sh -- used memory % via vm_stat (single awk pass; much faster than
# memory_pressure, which cost ~0.5s per invocation)

source "$CONFIG_DIR/colors.sh"

USED="$(vm_stat | awk -v total="$(sysctl -n hw.memsize)" '
  /page size of/                    { psize = $8 }
  /^Pages active:/                  { active = $NF }
  /^Pages wired down:/              { wired  = $NF }
  /^Pages occupied by compressor:/  { comp   = $NF }
  END { printf "%.0f", (active + wired + comp) * psize / total * 100 }
')"

sketchybar --set "$NAME" label="${USED}%"
