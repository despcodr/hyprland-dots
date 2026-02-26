# Quick Installation Guide

## 1. Install Official Repository Packages

```bash
sudo pacman -S --needed hyprland uwsm xdg-desktop-portal-hyprland xdg-utils xdg-user-dirs \
  swww grim slurp hyprpicker hyprlock hypridle waybar rofi \
  pipewire pipewire-pulse pipewire-alsa wireplumber pamixer playerctl mpv \
  jq bc sed gawk grep findutils coreutils cliphist wl-clipboard kitty \
  ffmpeg imagemagick yt-dlp nwg-look nwg-displays xsettingsd kvantum \
  ttf-jetbrains-mono-nerd noto-fonts-emoji polkit-gnome libnotify \
  networkmanager network-manager-applet bluez bluez-utils blueman \
  base-devel git bash fish btop
```

## 2. Install AUR Helper (if not installed)

```bash
# Install paru
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si
cd ..
rm -rf paru
```

## 3. Install AUR Packages

```bash
paru -S --needed swaync grimblast-git mpvpaper matugen-bin swappy
```

## 4. Enable Services

```bash
# Enable PipeWire
systemctl --user enable --now pipewire pipewire-pulse wireplumber

# Enable Bluetooth (if using)
sudo systemctl enable --now bluetooth

# Enable NetworkManager (if using)
sudo systemctl enable --now NetworkManager
```

## 5. Copy Configuration

```bash
# Backup existing config (if any)
mv ~/.config/hypr ~/.config/hypr.backup

# Copy this config
cp -r /path/to/this/config ~/.config/hypr
```

## 6. Log Out and Select Hyprland

- Log out of current session
- Select "Hyprland" from display manager
- Log in

## 7. Verify Installation

```bash
# Check if all essential commands are available
command -v hyprctl && echo "✓ Hyprland OK" || echo "✗ Hyprland MISSING"
command -v waybar && echo "✓ Waybar OK" || echo "✗ Waybar MISSING"
command -v rofi && echo "✓ Rofi OK" || echo "✗ Rofi MISSING"
command -v swaync && echo "✓ SwayNC OK" || echo "✗ SwayNC MISSING"
command -v swww && echo "✓ SWWW OK" || echo "✗ SWWW MISSING"
command -v yt-dlp && echo "✓ yt-dlp OK" || echo "✗ yt-dlp MISSING"
```

## 8. Test Features

- Press `SUPER + D` to launch rofi
- Press `SUPER + Return` to open terminal
- Press `SUPER + W` to select wallpaper
- Press `SUPER + SHIFT + D` to test YouTube MPV downloader

## Troubleshooting

If something doesn't work:
1. Check README.md for detailed dependency info
2. Run the verification commands above
3. Check Hyprland logs: `cat /tmp/hypr/$(ls -t /tmp/hypr/ | head -n 1)/hyprland.log`
