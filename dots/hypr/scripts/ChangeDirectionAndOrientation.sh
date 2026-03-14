#!/usr/bin/env bash

# Ambil data workspace aktif pakai parser jq
WS_DATA=$(hyprctl activeworkspace -j)
WS_ID=$(echo "$WS_DATA" | jq '.id')
CURRENT_LAYOUT=$(echo "$WS_DATA" | jq -r '.tiledLayout')

# File flag khusus untuk Scrolling (karena dia cuma punya 2 arah)
FLAG_SCROLL="/tmp/hypr_scroll_dir_$WS_ID"

# 1. Logika Jika Layout SCROLLING
if [ "$CURRENT_LAYOUT" == "scrolling" ]; then
    CURRENT=$(cat "$FLAG_SCROLL" 2>/dev/null || echo "right") # Default ke "right" kalau file gak ada
    
    if [ "$CURRENT" == "down" ]; then
        hyprctl keyword workspace "$WS_ID",layoutopt:direction:right
        echo "right" > "$FLAG_SCROLL"
        notify-send -t 1000 "Hyprland" "󰜯 WS $WS_ID: Scrolling RIGHT"
    else
        hyprctl keyword workspace "$WS_ID",layoutopt:direction:down
        echo "down" > "$FLAG_SCROLL"
        notify-send -t 1000 "Hyprland" "󰜮 WS $WS_ID: Scrolling DOWN"
    fi

# 2. Logika Jika Layout MASTER (Full Cycle)
elif [ "$CURRENT_LAYOUT" == "master" ]; then
    # Pake dispatcher orientationnext untuk cycle semua arah (clockwise)
    hyprctl dispatch layoutmsg orientationnext
    
    # Notifikasi simpel karena orientationnext otomatis ganti arah
    notify-send -t 1000 "Hyprland" "󰜳 WS $WS_ID: Master Orientation Cycled"

else
    notify-send -t 1000 "Hyprland" "󰅖 No Toggle for $CURRENT_LAYOUT"
fi