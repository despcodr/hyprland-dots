#!/bin/bash

# Folder target (folder saat ini)
TARGET_DIR="$HOME/Sharkart/Despcodr Project/hyprland-dots/dots"

# Daftar folder yang mau disinkronisasi
folders=(
    "cava" "fastfetch" "gtk-3.0" "hypr" "kitty" 
    "matugen" "rofi" "swappy" "swaync" "waybar" "wlogout" "quickshell"
)

echo "🔄 Syncing configs from ~/.config to dots..."

for folder in "${folders[@]}"; do
    if [ -d "$HOME/.config/$folder" ]; then
        rsync -av --delete "$HOME/.config/$folder" "$TARGET_DIR/"
    else
        echo "⚠️  Skip: $folder tidak ditemukan di ~/.config"
    fi
done

echo "✅ Selesai! Sekarang tinggal: git add . && git commit"
