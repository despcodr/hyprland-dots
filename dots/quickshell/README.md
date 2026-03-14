# Despcodr Quickshell Bar

Bar dua-sisi untuk Hyprland berbasis **Quickshell** (QML/Qt6). Terinspirasi dari [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) dan [CaelestiaShelll](https://github.com/caelestiashell).

```
┌─────────────────────────────────────────────────────────────────┐
│  [A B C D E F]  │  14:35 │          [SysTray] [🔊75%] [🔔] [⏻]  │
└─────────────────────────────────────────────────────────────────┘
     Sisi Kiri                              Sisi Kanan
```

## Fitur

| Widget | Keterangan |
|--------|-----------|
| **Workspace** | Huruf A–J (bisa dikustom), highlight aktif, dot untuk yang terisi |
| **Jam & Tanggal** | Format 24h, tooltip tanggal lengkap |
| **SysTray** | Ikon aplikasi background, klik kanan menu |
| **Volume** | Ikon + persentase, scroll naik/turun, klik → slider popup, klik kanan mute |
| **Notifikasi** | Badge unread, popup kartu tiap notif masuk, dismiss dengan ✕ |
| **Power** | Menu: Kunci, Sleep, Logout, Reboot, Shutdown |

## Dependensi

```bash
# Arch Linux
sudo pacman -S quickshell qt6-wayland qt6-pipewire-integration

# AUR (jika belum ada di repo utama)
yay -S quickshell-git
```

> Quickshell butuh Qt 6.7+, Hyprland, dan Pipewire/PulseAudio.

## Instalasi

```bash
# Salin ke ~/.config/quickshell
cp -r dots/quickshell ~/.config/quickshell

# Jalankan manual untuk test
quickshell -p ~/.config/quickshell

# Tambahkan ke autostart Hyprland
# Di hypr/configs/Startup_Apps.conf:
# exec-once = quickshell -p ~/.config/quickshell
```

## Kustomisasi

### Ganti huruf workspace
Edit `bar/WorkspaceWidget.qml`:
```qml
property var workspaceLabels: ["α", "β", "γ", "δ", "ε", "ζ", "η", "θ", "ι", "κ"]
// atau simbol Nerd Font:
property var workspaceLabels: ["󰲠", "󰲢", "󰲤", "󰲦", "󰲨", "󰲪", "󰲬", "󰲮", "󰲰", "󰲲"]
```

### Ganti warna aksen
Di tiap file widget, cari `Qt.rgba(0.54, 0.38, 0.84, 0.90)` (ungu default) dan ganti sesuai selera.

### Format jam
Edit `services/DateTime.qml`:
```qml
// 12 jam dengan AM/PM
property string time: Qt.locale().toString(clock.date, "hh:mm AP")
// tampilkan detik
property string time: Qt.locale().toString(clock.date, "HH:mm:ss")
```

## Autostart di Hyprland

Tambahkan ke `~/.config/hypr/configs/Startup_Apps.conf`:
```ini
exec-once = quickshell -p ~/.config/quickshell
```
