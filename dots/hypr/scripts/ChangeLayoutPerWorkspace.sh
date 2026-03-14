#!/usr/bin/env bash

# 1. Ambil ID dan Layout saat ini pakai parser jq
ID=$(hyprctl activeworkspace -j | jq '.id')
CURRENT_LAYOUT=$(hyprctl activeworkspace -j | jq -r '.tiledLayout')

# 2. Logika Toggle dengan Icon Nerd Font
if [ "$CURRENT_LAYOUT" == "scrolling" ]; then
    # Pindah ke Dwindle pakai perintah mautmu
    hyprctl keyword workspace "$ID",layout:dwindle
    # Icon: 󰕰 (Dwindle/Grid)
    notify-send -u low -t 1500 "Layout Switched" "󰕰 Workspace $ID: Dwindle"
elif [ "$CURRENT_LAYOUT" == "dwindle" ]; then
    # Pindah ke Master
    hyprctl keyword workspace "$ID",layout:master
    # Icon: 󰕱 (Master/Monocle)
    notify-send -u low -t 1500 "Layout Switched" "󰕱 Workspace $ID: Master"
elif [ "$CURRENT_LAYOUT" == "master" ]; then
    # Pindah ke Scrolling
    hyprctl keyword workspace "$ID",layout:scrolling
    # Icon: 󰖲 (Scrolling/Columns)
    notify-send -u low -t 1500 "Layout Switched" "󰖲 Workspace $ID: Scrolling"
fi