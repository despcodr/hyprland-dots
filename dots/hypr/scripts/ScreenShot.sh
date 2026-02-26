#!/usr/bin/env bash
# /* ---- 💫 Optimized for Hyprshot 💫 ---- */

# Variables
time=$(date "+%d-%b_%H-%M-%S")
dir="$(xdg-user-dir PICTURES)/Screenshots"
# Kita biarkan Hyprshot menangani nama file agar lebih konsisten, 
# tapi jika ingin custom, kita set variabel di bawah:
file="Screenshot_${time}_${RANDOM}.png"

iDIR="$HOME/.config/swaync/icons"
iDoR="$HOME/.config/swaync/images"
sDIR="$HOME/.config/hypr/scripts"

# Pastikan folder ada
[[ ! -d "$dir" ]] && mkdir -p "$dir"

notify_cmd_base="notify-send -t 10000 -A action1=Open -A action2=Delete -h string:x-canonical-private-synchronous:shot-notify"
notify_cmd_shot="${notify_cmd_base} -i ${iDIR}/picture.png"
notify_cmd_NOT="notify-send -u low -i ${iDoR}/note.png"

# Fungsi Notifikasi & Aksi
notify_view() {
    local target_file="$1"
    if [[ -f "$target_file" ]]; then
        # Putar suara jika script-nya ada
        [[ -f "${sDIR}/Sounds.sh" ]] && "${sDIR}/Sounds.sh" --screenshot
        
        resp=$(timeout 10 ${notify_cmd_shot} "Screenshot Saved" "Location: ${target_file}")
        
        case "$resp" in
            action1) xdg-open "$target_file" & ;;
            action2) rm "$target_file" ;;
        esac
    else
        [[ -f "${sDIR}/Sounds.sh" ]] && "${sDIR}/Sounds.sh" --error
        ${notify_cmd_NOT} "Screenshot" "Action Cancelled or Failed"
    fi
}

# countdown() {
#     for sec in $(seq $1 -1 1); do
#         notify-send -h string:x-canonical-private-synchronous:shot-notify -t 1000 -i "$iDIR/timer.png" "Taking shot" "in: $sec secs"
#         sleep 1
#     done
# }

countdown() {
    for sec in $(seq $1 -1 1); do
        # Kita tambahkan ID unik agar notifikasi menimpa yang sebelumnya
        notify-send "Taking shot" "in: $sec secs" \
            -i "$iDIR/timer.png" \
            -h string:x-canonical-private-synchronous:shot-notify \
            -h int:value:$(( ($sec * 100) / $1 )) \
            -t 1100
        sleep 1
    done
    
    # Notifikasi terakhir untuk memberi tahu proses selesai
    notify-send "Taking shot" "Now!" \
        -i "$iDIR/timer.png" \
        -h string:x-canonical-private-synchronous:shot-notify \
        -t 1000
}

# --- TAKE SHOTS FUNCTIONS ---

# shotnow() {
#     # Ambil seluruh output/monitor dengan click monitor mana yang mau di screenshot
#     hyprshot -m output -o "$dir" -f "$file" --silent
#     notify_view "$dir/$file"
# }

shotnow() {
    # Tambahkan '-m active' supaya langsung jepret monitor yang ada kursornya
    hyprshot -m output -m active -o "$dir" -f "$file" --silent
    notify_view "$dir/$file"
}

shot5() {
    countdown '5'
    # Tambahkan -m active supaya langsung jepret monitor tempat kursor berada
    hyprshot -m output -m active -o "$dir" -f "$file" --silent
    notify_view "$dir/$file"
}

shot10() {
    countdown '10'
    # Sama juga di sini, biar otomatis
    hyprshot -m output -m active -o "$dir" -f "$file" --silent
    notify_view "$dir/$file"
}

shotwin() {
    # Mode window: klik pada jendela yang diinginkan
    # Kita gunakan -z agar lebih akurat jika jendela bergerak
    hyprshot -m window -z -o "$dir" -f "$file" --silent
    notify_view "$dir/$file"
}

shotarea() {
    # Mode region: pilih area dengan mouse + Freeze
    hyprshot -m region -z -o "$dir" -f "$file" --silent
    notify_view "$dir/$file"
}

shotactive() {
    # Langsung ambil jendela yang sedang fokus tanpa klik lagi
    # Hyprshot sangat pintar di sini dibanding manual hyprctl jq
    hyprshot -m window -m active -o "$dir" -f "$file" --silent
    notify_view "$dir/$file"
}

shotswappy() {
    # Ambil area, lalu kirim ke swappy tanpa simpan permanen dulu
    # Hyprshot mendukung output raw data yang bisa di-pipe
    hyprshot -m region -z --raw | swappy -f -
    # Notifikasi sederhana karena swappy punya alur simpan sendiri
    ${notify_cmd_shot} "Swappy" "Editor Opened"
}

# Main Logic
case "$1" in
    --now)    shotnow ;;
    --in5)    shot5 ;;
    --win)    shotwin ;;
    --area)   shotarea ;;
    --active) shotactive ;;
    --swappy) shotswappy ;;
    *)        echo "Options: --now --in5 --win --area --active --swappy" ;;
esac

exit 0