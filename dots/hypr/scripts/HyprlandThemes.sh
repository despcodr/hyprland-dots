#!/usr/bin/env bash

# --- Konfigurasi Direktori ---
# SESUAIKAN: ganti dengan path folder tempat kamu menyimpan folder-folder tema Hyprland
THEMES_DIR="$HOME/.config/hypr/themes"
CONFIGS_DIR="$HOME/.config/hypr/configs"
SCRIPTSDIR="$HOME/.config/hypr/scripts"
ROFI_CONFIG="$HOME/.config/rofi/config-rofi-search.rasi"

msg='Choose Hyprland Theme (Animations & Decorations):'

apply_theme() {
    local theme_name=$1
    local theme_path="$THEMES_DIR/$theme_name"

    # 1. Cari file UserAnimations.conf
    local anim_file=$(find "$theme_path" -maxdepth 1 -type f -name "UserAnimations.conf")

    # 2. Cari file UserDecorations.conf
    local deco_file=$(find "$theme_path" -maxdepth 1 -type f -name "UserDecorations.conf")

    # Eksekusi Copy (bukan Link) jika file ditemukan
    if [[ -n "$anim_file" ]]; then
        cp "$anim_file" "$CONFIGS_DIR/UserAnimations.conf"
        echo "UserAnimations copied: $anim_file"
    fi

    if [[ -n "$deco_file" ]]; then
        cp "$deco_file" "$CONFIGS_DIR/UserDecorations.conf"
        echo "UserDecorations copied: $deco_file"
    fi

    # Simpan nama tema yang aktif
    echo "$theme_name" > "$CONFIGS_DIR/.current_theme"

    # Refresh Hyprland
    "${SCRIPTSDIR}/Refresh.sh" &
}

main() {
    if [[ ! -d "$THEMES_DIR" ]]; then
        notify-send "Error" "Direktori $THEMES_DIR tidak ditemukan."
        exit 1
    fi

    # Ambil daftar folder (tema-tema)
    mapfile -t options < <(find "$THEMES_DIR" -maxdepth 1 -mindepth 1 -type d -exec basename {} \; | sort)

    if [[ ${#options[@]} -eq 0 ]]; then
        echo "Tidak ada folder tema ditemukan di $THEMES_DIR"
        exit 1
    fi

    # Tentukan row aktif di Rofi
    current_theme=""
    if [[ -f "$CONFIGS_DIR/.current_theme" ]]; then
        current_theme=$(cat "$CONFIGS_DIR/.current_theme")
    fi

    default_row=0
    MARKER="👉"
    for i in "${!options[@]}"; do
        if [[ "${options[i]}" == "$current_theme" ]]; then
            options[i]="$MARKER ${options[i]}"
            default_row=$i
            break
        fi
    done

    choice=$(printf '%s\n' "${options[@]}" | rofi -i -dmenu -config "$ROFI_CONFIG" -mesg "$msg" -selected-row "$default_row")

    [[ -z "$choice" ]] && exit 0

    choice=${choice#"$MARKER "}
    apply_theme "$choice"
}

if pgrep -x "rofi" >/dev/null; then
    pkill rofi
fi

main
