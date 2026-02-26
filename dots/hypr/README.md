# Hyprland Configuration - Dependencies & Setup Guide

## 📦 Core Dependencies (REQUIRED)

These packages are **essential** for the configuration to work:

### Wayland Compositor & Core
- `hyprland` - Main window compositor
- `uwsm` - Universal Wayland Session Manager (used throughout all scripts)
- `xdg-desktop-portal-hyprland` - Portal for Hyprland-specific features
- `xdg-utils` - Desktop integration utilities
- `xdg-user-dirs` - User directory management

### Display & Wallpaper
- `swww` - Smooth Wayland wallpaper daemon
- `grim` - Screenshot utility for Wayland
- `grimblast` - Enhanced screenshot utility
- `slurp` - Region selection tool
- `hyprpicker` - Color picker for Hyprland

### Screen Lock & Idle
- `hyprlock` - Screen locker for Hyprland
- `hypridle` - Idle daemon for Hyprland

### Status Bar & Notifications
- `waybar` - Highly customizable Wayland bar
- `swaync` - Notification daemon (swaync-client used in scripts)

### Application Launcher & Menus
- `rofi` - Application launcher and menu framework (heavily used)

### Audio & Media
- `pipewire` - Modern audio server
- `pipewire-pulse` - PulseAudio compatibility
- `pipewire-alsa` - ALSA compatibility
- `wireplumber` - Session manager for PipeWire
- `pamixer` - PulseAudio mixer control
- `playerctl` - Media player controller
- `mpv` - Media player (used in YoutubeMPV.sh)
- `pw-play` - PipeWire audio player (for system sounds)

### System Utilities
- `jq` - JSON processor (used in multiple scripts)
- `bc` - Calculator (used in WallpaperSelect.sh)
- `sed` - Stream editor (used everywhere)
- `awk` - Text processing (used everywhere)
- `grep` - Pattern matching (used everywhere)
- `find` - File search (used everywhere)

### Clipboard
- `cliphist` - Clipboard history manager
- `wl-clipboard` (provides `wl-copy`) - Wayland clipboard utilities

### Terminal
- `kitty` - GPU-based terminal emulator (default terminal)

### File Management
- `ffmpeg` - Video/audio processing (for video wallpaper previews)
- `ffprobe` - Media file analyzer
- `imagemagick` (provides `magick`) - Image manipulation (for GIF previews)

### Network & Downloads
- `yt-dlp` - YouTube downloader (for YoutubeMPV.sh)
- `curl` or `wget` - Download utilities

### GTK & Qt Theming
- `nwg-look` - GTK theme configurator
- `nwg-displays` - Display configuration tool
- `xsettingsd` - X settings daemon for GTK apps
- `kvantum` - Qt theme engine

### Fonts
- `ttf-jetbrains-mono-nerd` - Nerd Font for icons
- `ttf-fantasque-nerd` or `ttf-fantasquesans-mono-nerd` - Used in YoutubeMPV.sh
- `noto-fonts-emoji` - Emoji support

### Polkit (Authentication)
- `polkit-gnome` OR `hyprpolkitagent` OR `polkit-kde-authentication-agent` - One of these required

---

## 🎨 Optional Dependencies (RECOMMENDED)

These enhance functionality but aren't strictly required:

### Enhanced Features
- `mpvpaper` - For video wallpapers (WallpaperSelect.sh)
- `swappy` - Screenshot annotation tool
- `matugen` - Material Design color generation (MatugenSwww.sh)
- `yad` - Dialog boxes (used in some scripts)

### Media & Entertainment
- `spotify-player` or `spotify-launcher` - Spotify integration (RofiBeats.sh)
- `qalculate-gtk` - Advanced calculator (RofiCalc.sh)
- `cava` - Audio visualizer

### System Monitoring
- `btop` - System monitor
- `nvtop` - GPU monitor (NVIDIA/AMD)
- `glances` - System monitor

### Network Management
- `networkmanager` - Network management
- `network-manager-applet` (provides `nm-applet`) - Network tray icon
- `bluez` - Bluetooth stack
- `bluez-utils` - Bluetooth utilities
- `blueman` - Bluetooth manager

---

## 📋 Complete Package List for Arch Linux

### Essential (MUST HAVE)
```
hyprland uwsm xdg-desktop-portal-hyprland xdg-utils xdg-user-dirs
swww grim grimblast slurp hyprpicker hyprlock hypridle
waybar swaync rofi
pipewire pipewire-pulse pipewire-alsa wireplumber pamixer playerctl mpv
jq bc sed gawk grep findutils coreutils
cliphist wl-clipboard
kitty
ffmpeg imagemagick
yt-dlp
nwg-look nwg-displays xsettingsd kvantum
ttf-jetbrains-mono-nerd noto-fonts-emoji
polkit-gnome
```

### Recommended (NICE TO HAVE)
```
mpvpaper swappy matugen yad
networkmanager network-manager-applet
bluez bluez-utils blueman
btop nvtop glances
```

---

## 🔧 Shell Requirements

Most scripts require:
- `bash` (preferred, default in scripts)
- Standard POSIX utilities: `cat`, `echo`, `sleep`, `kill`, `pkill`, `pidof`, `mkdir`, `cp`, `mv`, `rm`, `ln`, `chmod`

---

## 🎯 Script-Specific Dependencies

### YoutubeMPV.sh
- `yt-dlp` - Download YouTube audio
- `mpv` - Play audio
- `rofi` - Menu selection
- `kitty` - Terminal display
- `ffprobe` - Extract audio metadata
- `notify-send` (from `libnotify`) - Notifications

### WallpaperSelect.sh
- `swww` or `mpvpaper` - Set wallpapers
- `hyprctl` - Hyprland IPC
- `jq` - JSON parsing
- `bc` - Math calculations
- `find` - File search
- `magick` (ImageMagick) - GIF preview generation
- `ffmpeg` - Video preview generation
- `rofi` - Menu selection
- `yad` - SDDM prompt dialog

### WaybarThemes.sh
- `rofi` - Theme selection menu
- `find` - Search theme directories
- `ln` - Symlink theme files
- `Refresh.sh` - Reload Waybar

### SwitchKeyboardLayout.sh
- `hyprctl` - Switch layouts
- `jq` - Parse device info
- `notify-send` - Notifications
- `grep`, `cut`, `tr` - Text processing

### Sounds.sh
- `pw-play` or `paplay` - Play system sounds
- `find` - Locate sound files
- `cat`, `grep`, `cut` - Parse theme configs

### ScreenShot.sh
- `grim` - Capture screenshots
- `grimblast` - Enhanced capture with `--freeze`
- `slurp` - Area selection
- `wl-copy` - Copy to clipboard
- `swappy` - Optional annotation
- `hyprctl` - Window info
- `jq` - Parse window data
- `notify-send` - Notifications
- `xdg-open` - Open files

### Refresh.sh / RefreshNoWaybar.sh
- `pkill` - Kill processes
- `pidof` - Check running processes
- `swaync-client` - Reload notifications
- `uwsm` - Restart services
- `waybar` - Status bar

### QuickSettings.sh
- `rofi` - Settings menu
- `notify-send` - Error notifications
- `nwg-displays` - Monitor config
- `nwg-look` - GTK settings
- Terminal (`$term`) and editor (`$edit`) from UserDefaults

### Polkit.sh
- One of: `polkit-gnome-authentication-agent-1`, `hyprpolkitagent`, `polkit-kde-authentication-agent-1`

### Kitty_themes.sh
- `rofi` - Theme selection
- `kitty` - Terminal to theme
- `find`, `sed`, `grep` - File operations
- `notify-send` - Notifications
- `kill` - Reload kitty

### KeyBinds.sh
- `rofi` - Display keybinds
- `grep`, `awk`, `sed`, `cut` - Parse config files
- `jq` - JSON operations (for parsing)

### ClipManager.sh
- `rofi` - Clipboard menu
- `cliphist` - Clipboard history
- `wl-copy` - Copy selected item

---

## 📦 Installation Commands

### Install ALL Essential Dependencies (Arch Linux):
```bash
sudo pacman -S --needed hyprland uwsm xdg-desktop-portal-hyprland xdg-utils xdg-user-dirs \
  swww grim slurp hyprpicker hyprlock hypridle waybar rofi \
  pipewire pipewire-pulse pipewire-alsa wireplumber pamixer playerctl mpv \
  jq bc sed gawk grep findutils coreutils cliphist wl-clipboard kitty \
  ffmpeg imagemagick yt-dlp nwg-look nwg-displays xsettingsd kvantum \
  ttf-jetbrains-mono-nerd noto-fonts-emoji polkit-gnome libnotify
```

### Install AUR Packages:
```bash
paru -S --needed swaync grimblast-git mpvpaper matugen-bin
```

### Install Recommended Packages:
```bash
sudo pacman -S --needed networkmanager network-manager-applet bluez bluez-utils blueman btop glances
```

---

## ⚠️ Common Issues

### 1. "Command not found" errors
- Install missing package from the dependency list above
- Check if the command is provided by an AUR package

### 2. Rofi doesn't show icons
- Install a Nerd Font: `ttf-jetbrains-mono-nerd`
- Install icon theme: `papirus-icon-theme`

### 3. Screenshots not working
- Install: `grim`, `slurp`, `grimblast` (AUR)
- For swappy: `paru -S swappy`

### 4. Video wallpapers not working
- Install: `mpvpaper` (AUR)
- Make sure `mpv` is installed

### 5. Audio not working
- Install complete PipeWire stack (see Essential Dependencies)
- Run: `systemctl --user enable --now pipewire pipewire-pulse wireplumber`

### 6. YouTube downloads failing
- Install: `yt-dlp`
- Update: `sudo pacman -S yt-dlp`

---

## 🚀 Quick Start

1. Install all essential dependencies
2. Copy this config to `~/.config/hypr/`
3. Log out and select Hyprland session
4. First login will initialize all scripts

---

## 📝 Notes

- This configuration uses `uwsm` to manage Wayland sessions
- All app launches use `uwsm app --` prefix for proper session management
- Scripts are designed for Arch Linux but should work on any systemd-based distro
- Some AUR packages required (swaync, grimblast, mpvpaper, matugen)

---

## 🔗 References

- [Hyprland Wiki](https://wiki.hyprland.org/)
- [JaKooLit's Hyprland Dots](https://github.com/JaKooLit/Hyprland-Dots)
