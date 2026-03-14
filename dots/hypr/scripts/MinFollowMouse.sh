#!/usr/bin/env bash

# Ambil nilai saat ini menggunakan hyprctl
current=$(hyprctl getoption scrolling:follow_min_visible -j | jq '.float')

# Logika Toggle
if (( $(echo "$current == 0.33" | bc -l) )); then
    hyprctl keyword scrolling:follow_min_visible 0.03
    notify-send "Hyprland" "Follow Min Visible: 0.03"
else
    hyprctl keyword scrolling:follow_min_visible 0.33
    notify-send "Hyprland" "Follow Min Visible: 0.33"
fi
