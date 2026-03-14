#!/usr/bin/env bash

# ===== FullThemes Script =====
# Script untuk mengaplikasikan tema lengkap (hypr + waybar)
# Menggunakan database untuk mencocokkan tema dari kedua lokasi
# Copy 4 file: UserAnimations.conf, UserDecorations.conf, config, style.css

# --- Konfigurasi Direktori ---
HYPR_THEMES_DIR="$HOME/.config/hypr/themes"
WAYBAR_THEMES_DIR="$HOME/.config/waybar/themes"
DB_FILE="$HOME/.config/hypr/scripts/fullthemes_db.txt"
ROFI_CONFIG="$HOME/.config/rofi/config-rofi-search.rasi"
SCRIPTSDIR="$HOME/.config/hypr/scripts"

# Target direktori untuk copy file
HYPR_CONFIG_DIR="$HOME/.config/hypr/configs"
WAYBAR_CONFIG="$HOME/.config/waybar/config"
WAYBAR_STYLE="$HOME/.config/waybar/style.css"

msg="Choose Full Theme (Hypr + Waybar):"

# --- Fungsi: Validasi File Exists ---
validate_file() {
    local file=$1
    local display_name=$2
    if [[ ! -f "$file" ]]; then
        notify-send "Error" "File tidak ditemukan: $display_name\n$file"
        return 1
    fi
    return 0
}

# --- Fungsi: Apply Theme ---
apply_full_theme() {
    local hypr_theme=$1
    local waybar_theme=$2

    echo "Applying Theme: $hypr_theme + $waybar_theme"

    # Path sumber hypr theme
    local hypr_path="$HYPR_THEMES_DIR/$hypr_theme"
    local hypr_anim="$hypr_path/UserAnimations.conf"
    local hypr_deco="$hypr_path/UserDecorations.conf"

    # Path sumber waybar theme
    local waybar_path="$WAYBAR_THEMES_DIR/$waybar_theme"
    local waybar_conf="$waybar_path/config"
    local waybar_style="$waybar_path/style.css"

    # Validasi semua file
    validate_file "$hypr_anim" "Hypr UserAnimations.conf" || return 1
    validate_file "$hypr_deco" "Hypr UserDecorations.conf" || return 1
    validate_file "$waybar_conf" "Waybar config" || return 1
    validate_file "$waybar_style" "Waybar style.css" || return 1

    # Copy UserAnimations.conf
    cp "$hypr_anim" "$HYPR_CONFIG_DIR/UserAnimations.conf"
    echo "✓ Copied UserAnimations.conf dari $hypr_theme"

    # Copy UserDecorations.conf
    cp "$hypr_deco" "$HYPR_CONFIG_DIR/UserDecorations.conf"
    echo "✓ Copied UserDecorations.conf dari $hypr_theme"

    # Copy waybar config
    cp "$waybar_conf" "$WAYBAR_CONFIG"
    echo "✓ Copied config dari $waybar_theme"

    # Copy waybar style.css
    cp "$waybar_style" "$WAYBAR_STYLE"
    echo "✓ Copied style.css dari $waybar_theme"

    # Simpan tema aktif ke file state
    echo "$hypr_theme|$waybar_theme" > "$HOME/.config/.fulltheme_state"

    # Refresh
    notify-send "✓ Theme Applied" "$hypr_theme\n+ $waybar_theme"
    "${SCRIPTSDIR}/Refresh.sh" &
}

# --- Fungsi: Build Theme Options dari Database ---
build_theme_options() {
    local current_theme=""
    if [[ -f "$HOME/.config/.fulltheme_state" ]]; then
        current_theme=$(cat "$HOME/.config/.fulltheme_state")
    fi

    local MARKER="👉"
    local default_row=0
    local row=0

    # Parse database dan tampilkan options
    while IFS='|' read -r hypr_theme waybar_theme; do
        # Skip comment lines dan empty lines
        [[ "$hypr_theme" =~ ^# ]] && continue
        [[ -z "$hypr_theme" ]] && continue

        # Trim whitespace
        hypr_theme=$(echo "$hypr_theme" | xargs)
        waybar_theme=$(echo "$waybar_theme" | xargs)

        # Check if valid
        if [[ ! -d "$HYPR_THEMES_DIR/$hypr_theme" ]]; then
            echo "⚠ Warning: Hypr theme tidak ditemukan: $hypr_theme" >&2
            continue
        fi

        if [[ ! -d "$WAYBAR_THEMES_DIR/$waybar_theme" ]]; then
            echo "⚠ Warning: Waybar theme tidak ditemukan: $waybar_theme" >&2
            continue
        fi

        # Format display
        local display="$hypr_theme → $waybar_theme"

        # Check if current theme match
        if [[ "$current_theme" == "$hypr_theme|$waybar_theme" ]]; then
            display="$MARKER $display"
            default_row=$row
        fi

        echo "$display|$hypr_theme|$waybar_theme"
        ((row++))

    done < "$DB_FILE"
}

# --- Fungsi: Main ---
main() {
    # Cek database
    if [[ ! -f "$DB_FILE" ]]; then
        notify-send "Error" "Database file tidak ditemukan: $DB_FILE"
        echo "Error: $DB_FILE tidak ditemukan"
        exit 1
    fi

    # Cek direktori
    if [[ ! -d "$HYPR_THEMES_DIR" ]]; then
        notify-send "Error" "Direktori tidak ditemukan: $HYPR_THEMES_DIR"
        exit 1
    fi

    if [[ ! -d "$WAYBAR_THEMES_DIR" ]]; then
        notify-send "Error" "Direktori tidak ditemukan: $WAYBAR_THEMES_DIR"
        exit 1
    fi

    # Build options dari database
    mapfile -t options < <(build_theme_options | cut -d'|' -f1)

    if [[ ${#options[@]} -eq 0 ]]; then
        notify-send "Error" "Tidak ada tema valid ditemukan"
        exit 1
    fi

    # Show Rofi menu
    local choice=$(printf '%s\n' "${options[@]}" | rofi -i -dmenu -config "$ROFI_CONFIG" -mesg "$msg")

    [[ -z "$choice" ]] && exit 0

    # Parse choice dan extract hypr/waybar theme
    local hypr_theme="" waybar_theme=""
    while IFS='|' read -r display line_hypr line_waybar; do
        [[ "$display" == *"$choice"* ]] && {
            hypr_theme="$line_hypr"
            waybar_theme="$line_waybar"
            break
        }
    done < <(build_theme_options)

    if [[ -n "$hypr_theme" && -n "$waybar_theme" ]]; then
        apply_full_theme "$hypr_theme" "$waybar_theme"
    else
        notify-send "Error" "Tidak bisa parse pilihan tema"
    fi
}

# Kill existing rofi
if pgrep -x "rofi" >/dev/null; then
    pkill rofi
fi

main
