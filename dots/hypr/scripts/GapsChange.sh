#!/usr/bin/env bash

# Ambil nilai gaps_out saat ini
current_gaps=$(hyprctl getoption general:gaps_out -j | jq -r '.custom' | awk '{print $1}')

# Logika perubahan dan penentuan pesan notifikasi
case "$current_gaps" in
    13)
        hyprctl keyword general:gaps_out 27
        msg="Gaps: Medium (27)"
        icon="view-fullscreen"
        ;;
    27)
        hyprctl keyword general:gaps_out 47
        msg="Gaps: Wide (47)"
        icon="view-restore"
        ;;
    47)
        hyprctl keyword general:gaps_out 81
        msg="Gaps: Wide Super (81)"
        icon="view-list"
        ;;
    81)
        hyprctl keyword general:gaps_out 13
        msg="Gaps: Compact (13)"
        icon="view-list"
        ;;
    *)
        hyprctl keyword general:gaps_out 13
        msg="Gaps: Reset to 13"
        icon="view-refresh"
        ;;
esac

# Kirim Notifikasi
# -a: Nama aplikasi yang mengirim
# -i: Icon (opsional, bisa dihapus jika tidak muncul)
# -r: ID pengganti agar notifikasi tidak menumpuk (sangat disarankan)
# notify-send -a "Hyprland" -i "$icon" -r 9999 "Layout Settings" "$msg"