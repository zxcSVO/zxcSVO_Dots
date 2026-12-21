#!/bin/bash

while IFS= read -r device; do
  info=$(upower -i "$device")
  model=$(echo "$info" | grep -E "^\s+model:" | sed 's/.*model:\s*//' | xargs)
  if [[ "$model" == *"Logitech PRO X 2 DEX"* ]]; then
    percent=$(echo "$info" | grep -E "^\s+percentage:" | grep -oP '\d+' | head -1)
    if [[ -n "$percent" ]]; then
      echo "󰍽 ${percent}%"
    fi
    exit 0
  fi
done < <(upower -e | grep -i "hidpp")

exit 0
