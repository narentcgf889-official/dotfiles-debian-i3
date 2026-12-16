#!/usr/bin/env bash
set -e

echo "=================================================="
echo "  INSTALLER DOTFILES DEBIAN 13 + I3 LIQUID GLASS  "
echo "=================================================="

echo "[1/7] Menginstal paket utama dari repositori Debian..."
sudo apt update
sudo apt install -y \
    i3 polybar picom rofi dunst flameshot feh \
    alacritty imagemagick xss-lock libnotify-bin \
    pavucontrol redshift fonts-font-awesome \
    fonts-jetbrains-mono fonts-noto-color-emoji \
    fonts-cantarell fonts-noto-core adwaita-icon-theme \
    gnome-themes-extra xdg-desktop-portal xdg-desktop-portal-gtk \
    python3-i3ipc python3-pip python3-cairo python3-gi \
    gir1.2-gtk-3.0 gir1.2-wnck-3.0 python3-requests \
    git curl wget unzip

echo "[2/7] Menginstal autotiling..."
pip install autotiling --break-system-packages

echo "[3/7] Menginstal xborder (Rounded Border Overlay)..."
mkdir -p ~/.local/share
rm -rf ~/.local/share/xborder
git clone --depth=1 https://github.com/deter0/xborder.git ~/.local/share/xborder
chmod +x ~/.local/share/xborder/xborders

echo "[4/7] Menginstal font & tema Rofi (adi1090x/rofi)..."
rm -rf /tmp/rofi-themes
git clone --depth=1 https://github.com/adi1090x/rofi.git /tmp/rofi-themes
cp -r /tmp/rofi-themes/fonts/* ~/.local/share/fonts/ 2>/dev/null || true
fc-cache -fv

echo "[5/7] Menginstal Starship Prompt..."
curl -sS https://starship.rs/install.sh | sh -s -- -y

echo "[6/7] Mengompilasi & menginstal i3lock-color..."
sudo apt install -y autoconf gcc make pkg-config libpam0g-dev libcairo2-dev \
    libfontconfig1-dev libxcb-composite0-dev libev-dev libx11-xcb-dev \
    libxcb-xkb-dev libxcb-xinerama0-dev libxcb-randr0-dev libxcb-image0-dev \
    libxcb-util0-dev libxcb-xrm-dev libxkbcommon-dev libxkbcommon-x11-dev \
    libjpeg-dev libgif-dev
rm -rf /tmp/i3lock-color
git clone --depth=1 https://github.com/Raymo111/i3lock-color.git /tmp/i3lock-color
(cd /tmp/i3lock-color && ./install-i3lock-color.sh)

echo "[7/7] Menyalin file konfigurasi..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p ~/.config
cp -r "$SCRIPT_DIR/.config/"* ~/.config/
cp "$SCRIPT_DIR/.bashrc" ~/.bashrc

chmod +x ~/.config/polybar/launch.sh
chmod +x ~/.config/polybar/theme-toggle.sh
chmod +x ~/.config/i3/lock.sh
chmod +x ~/.config/rofi/launchers/type-7/launcher.sh 2>/dev/null || true
chmod +x ~/.config/rofi/powermenu/type-2/powermenu.sh 2>/dev/null || true

WALLPAPER="$HOME/Gambar/Dinding Ketas/channel.jpg"
if [ -f "$WALLPAPER" ]; then
    convert "$WALLPAPER" -blur 0x10 -fill black -colorize 25% "$HOME/.config/i3/lockscreen-blur.png"
else
    echo "Catatan: Wallpaper '$WALLPAPER' belum ada. Letakkan gambar lalu jalankan convert manual untuk lockscreen."
fi

echo "=================================================="
echo "  INSTALASI SELESAI! Silakan logout & pilih i3.   "
echo "=================================================="
