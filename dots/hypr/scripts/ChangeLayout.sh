#!/usr/bin/env bash
# /* ---- 💫 Modified for Master, Dwindle, and Scrolling 💫 ---- */

notif="$HOME/.config/swaync/images/ja.png"

# Ambil layout yang aktif saat ini
LAYOUT=$(hyprctl -j getoption general:layout | jq '.str' | sed 's/"//g')

case $LAYOUT in
"master")
    # Pindah dari Master ke Dwindle
    hyprctl keyword general:layout dwindle
    hyprctl keyword bind SUPER,O,togglesplit
    notify-send -e -u low -i "$notif" " Layout: Dwindle"
    ;;
"dwindle")
    # Pindah dari Dwindle ke Scrolling
    # Pastikan plugin sudah ter-load sebelumnya di hyprland.conf
    hyprctl keyword general:layout scrolling
    hyprctl keyword unbind SUPER,O
    notify-send -e -u low -i "$notif" " Layout: Scrolling"
    ;;
"scrolling")
    # Pindah dari Scrolling kembali ke Master
    hyprctl keyword general:layout master
    hyprctl keyword unbind SUPER,O
    notify-send -e -u low -i "$notif" " Layout: Master"
    ;;
*)
    # Fallback jika terjadi error, kembalikan ke dwindle
    hyprctl keyword general:layout dwindle
    ;;
esac