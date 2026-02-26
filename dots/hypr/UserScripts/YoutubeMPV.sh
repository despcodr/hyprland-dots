#!/usr/bin/env bash

# --- KONFIGURASI ---
BASE_DIR="$HOME/Music/Youtube-Opus"
ROFI_CONFIG="$HOME/.config/rofi/config-rofi-search.rasi"
INPUT_CONF="/tmp/mpv_music_keys.conf"
TEMP_PLAYLIST="/tmp/mpv_current_playlist.m3u"
LOG_FILE="$HOME/.cache/youtube-opus.log"

# Buat direktori dan file log jika belum ada
mkdir -p "$BASE_DIR"
touch "$LOG_FILE"

# Fungsi Logging
log_msg() {
    local type="$1"
    local msg="$2"
    echo "$(date '+%Y-%m-%d %H:%M:%S') [$type] $msg" >> "$LOG_FILE"
}

log_msg "INFO" "--- Script Dimulai ---"

# Konfigurasi MPV
echo "s playlist-shuffle" > "$INPUT_CONF"
MPV_OPTS="--no-video --input-conf=$INPUT_CONF --osd-level=3 --osd-bar"

# --- PILIH KATEGORI ---
cd "$BASE_DIR" || { log_msg "ERROR" "Gagal masuk ke BASE_DIR: $BASE_DIR"; exit 1; }
mapfile -t categories < <(ls -d */ 2>/dev/null | sed 's|/$||')
[[ ${#categories[@]} -eq 0 ]] && mkdir -p "Default" && categories=("Default")

selected_cat=$(printf '%s\n' "${categories[@]}" | rofi -dmenu -p "󰉋 Pilih Kategori:" -config "$ROFI_CONFIG")
[[ -z "$selected_cat" ]] && { log_msg "INFO" "User membatalkan pilihan kategori."; exit 0; }

TARGET_DIR="$BASE_DIR/$selected_cat"
mkdir -p "$TARGET_DIR"
log_msg "INFO" "Kategori dipilih: $selected_cat"

# --- MENU DALAM KATEGORI ---
DL_ACTION="󰚝  [CARI / DOWNLOAD BARU]"
mapfile -t local_files < <(ls "$TARGET_DIR" 2>/dev/null | grep -E '\.(opus|mp3|webm|m4a)$' | sort)

selection=$(printf '%s\n%s' "$DL_ACTION" "$(printf '%s\n' "${local_files[@]}")" | rofi -dmenu -i -p "󰎈 $selected_cat:" -config "$ROFI_CONFIG")
[[ -z "$selection" ]] && { log_msg "INFO" "User keluar dari menu kategori."; exit 0; }

# --- LOGIKA DOWNLOAD ATAU PLAY ---
if [[ "$selection" == "$DL_ACTION" ]]; then
    query=$(rofi -dmenu -p "󰍉 Judul atau Link YouTube:" -config "$ROFI_CONFIG")
    [[ -z "$query" ]] && exit 0

    log_msg "INFO" "Mencari/Download: $query"

    if [[ "$query" =~ ^https?:// ]] || [[ "$query" =~ (youtube\.com|youtu\.be) ]]; then
        url="$query"
        notify-send "󰗞 Memproses URL..." "Mengambil info video tunggal..."
        
        # Ambil judul dan tangkap error jika ada
        title=$(yt-dlp --get-title --no-warnings --no-playlist "$url" 2>>"$LOG_FILE" | head -n 1)
        if [[ -z "$title" ]]; then
            log_msg "ERROR" "Gagal mendapatkan judul dari URL: $url"
            title="Downloaded_Audio_$(date +%s)"
        fi
    else
        notify-send "󱎕 Mencari di YouTube..." "Melewati video Membership & Live..."
        log_msg "INFO" "Melakukan pencarian ytsearch10..."

        result_raw=$(yt-dlp "ytsearch10:$query" \
            --ignore-errors \
            --no-warnings \
            --no-playlist \
            --match-filter "!is_live & !was_live & duration < 1200 & availability = 'public'" \
            --get-filename -o "%(title)s | %(uploader)s | %(id)s" 2>>"$LOG_FILE")

        if [[ -z "$result_raw" ]]; then
            log_msg "ERROR" "Pencarian kosong atau semua video terfilter untuk query: $query"
            notify-send "󰅙 Error" "Tidak ditemukan video publik!"
            exit 1
        fi

        pick=$(echo "$result_raw" | rofi -dmenu -i -p "󰚝 Pilih Video:" -config "$ROFI_CONFIG")
        [[ -z "$pick" ]] && exit 0

        video_id=$(echo "$pick" | awk -F ' | ' '{print $NF}')
        url="https://www.youtube.com/watch?v=$video_id"
        title=$(echo "$pick" | rev | cut -d'|' -f2- | rev | sed 's/ *$//')
    fi

    clean_name=$(echo "$title" | sed 's/[【】\[\]()\/\\|:*?"<>]/ /g' | sed 's/  */ /g' | sed 's/^ *//;s/ *$//')
    target_file="${clean_name}.opus"
    target_path="$TARGET_DIR/$target_file"

    log_msg "INFO" "Mulai mendownload ke: $target_path"
    notify-send "󰗞 Downloading..." "$title"

    if yt-dlp -f "bestaudio" --extract-audio --audio-format opus \
        --no-warnings --no-playlist --quiet -o "$target_path" "$url" 2>>"$LOG_FILE"; then
        log_msg "INFO" "Download sukses: $target_file"
        notify-send "󰗞 Selesai" "$title"
        display_name="$title"
    else
        log_msg "ERROR" "yt-dlp gagal mendownload $url"
        notify-send "󰅙 Gagal Download" "Cek koneksi atau cek log di $LOG_FILE"
        exit 1
    fi
else
    # MODE PLAY LAGU LOKAL
    target_file="$selection"
    target_path="$TARGET_DIR/$target_file"
    log_msg "INFO" "Memutar file lokal: $target_file"
    
    display_name=$(ffprobe -v error -show_entries format_tags=title -of default=noprint_wrappers=1:nokey=1 "$target_path" 2>/dev/null)
    [[ -z "$display_name" ]] && display_name="${target_file%.*}"
fi

# --- PLAYLIST & MPV ---
echo "$target_path" > "$TEMP_PLAYLIST"
find "$TARGET_DIR" -maxdepth 1 -type f | grep -E '\.(opus|mp3|webm|m4a)$' | grep -vF "$target_file" >> "$TEMP_PLAYLIST"

pkill mpv 2>/dev/null && sleep 0.2

# Logging saat menjalankan MPV
log_msg "INFO" "Membuka terminal MPV untuk: $display_name"

cmd="clear; \
     echo -e '\e[1;35m󰎇 YouTube-MPV Player\e[0m \e[1;33m[$selected_cat]\e[0m'; \
     echo -e '\e[1;34m──────────────────────────────────────────────────\e[0m'; \
     echo -e '  󰐊 \e[1;32m[Space]\e[0m Play/Pause  󰓛 \e[1;31m[q]\e[0m Stop'; \
     echo -e '  󰝝 \e[1;33m[0/9]\e[0m Vol Up/Down  󰜱 \e[1;36m[<-/->]\e[0m Seek'; \
     echo -e '  󰒭 \e[1;35m[< / >]\e[0m Prev/Next   󰒝 \e[1;33m[s]\e[0m Shuffle'; \
     echo -e '\e[1;34m──────────────────────────────────────────────────\e[0m'; \
     echo -e '  Memutar: \e[1;37m$display_name\e[0m'; \
     echo ''; \
     mpv $MPV_OPTS --playlist='$TEMP_PLAYLIST' 2>>'$LOG_FILE'"

kitty --class "terminal-special" --title "MPV-Music" \
      -o "font_family=FantasqueSansM Nerd Font Mono Bold" \
      -o "initial_window_width=750" \
      -o "initial_window_height=350" \
      bash -c "$cmd" &

notify-send "󰎇 Memutar" "$display_name"