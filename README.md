# Debian 13 + i3wm Liquid Glass Dotfiles

Konfigurasi desktop **i3wm** dengan tema **Liquid Glass (Blue - Violet - Sky Blue - Pink)**, dilengkapi tombol pengalih mode Gelap/Terang instan.

## Fitur Utama
* **Window Manager:** `i3wm` + `autotiling` + `xborder` (border melengkung tanpa butuh GPU GLX) + `picom` (`xrender`).
* **Terminal & Prompt:** `Alacritty` (*Smoked Glass*) + `Starship` + `Iosevka Nerd Font`.
* **Status Bar:** `Polybar` kapsul melayang dengan tombol *Dark/Light Mode Toggle* dan menu daya.
* **Launcher & Powermenu:** `Rofi` (`adi1090x/rofi` `type-7` & `powermenu type-2`).
* **Notifikasi & Screenshot:** `Dunst` + `Flameshot`.
* **Lockscreen:** `i3lock-color` + `xss-lock` (auto-lock otomatis).

## Cara Install di Debian Baru
```bash
git clone https://github.com/narentcgf889-official/dotfiles-debian-i3 ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```
