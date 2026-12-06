#!/bin/sh
# ~/.config/sway/status.sh  (needs: chmod +x)
# Prints: BAT0 87%- | vol 40% | Tue 27 Oct 19:52   (+ charging, - discharging, = full/idle)
while true; do
  bat=""
  for b in /sys/class/power_supply/BAT*; do
    [ -r "$b/capacity" ] || continue
    s=$(cat "$b/status")
    c=$(cat "$b/capacity")
    case "$s" in
      Charging) i="+" ;;
      Discharging) i="-" ;;
      *) i="=" ;;
    esac
    bat="$bat $(basename "$b") ${c}%${i}"
  done
  vol=$(pactl get-sink-volume @DEFAULT_SINK@ 2>/dev/null | grep -o '[0-9]*%' | head -1)
  echo "${bat# } | vol ${vol:-?} | $(date '+%a %d %b %H:%M')"
  sleep 5
done
