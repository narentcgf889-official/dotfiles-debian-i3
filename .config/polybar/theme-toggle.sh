#!/usr/bin/env bash

STATE_FILE="$HOME/.config/polybar/.theme_state"
ALACRITTY_CONF="$HOME/.config/alacritty/alacritty.toml"
POLYBAR_CONF="$HOME/.config/polybar/config.ini"
I3_CONF="$HOME/.config/i3/config"

mkdir -p "$HOME/.config/gtk-3.0" "$HOME/.config/gtk-4.0"

CURRENT=$(cat "$STATE_FILE" 2>/dev/null || echo "dark")

if [ "$1" == "toggle" ]; then
    if [ "$CURRENT" == "dark" ]; then
        CURRENT="light"
    else
        CURRENT="dark"
    fi
    echo "$CURRENT" > "$STATE_FILE"

    if [ "$CURRENT" == "light" ]; then
        # MODE TERANG
        sed -i 's/opacity = .*/opacity = 0.78/' "$ALACRITTY_CONF"
        sed -i '/\[colors.primary\]/,/\[colors/ s/background = .*/background = "#eef2ff"/' "$ALACRITTY_CONF"
        sed -i '/\[colors.primary\]/,/\[colors/ s/foreground = .*/foreground = "#1e1b4b"/' "$ALACRITTY_CONF"

        sed -i 's/background     = .*/background     = #D9eef2ff/' "$POLYBAR_CONF"
        sed -i 's/background-alt = .*/background-alt = #c7d2fe/' "$POLYBAR_CONF"
        sed -i 's/foreground     = .*/foreground     = #1e1b4b/' "$POLYBAR_CONF"

        sed -i 's/#a855f7ff/#38bdf8ff/g' "$I3_CONF"
        killall -q xborders
        ~/.local/share/xborder/xborders --border-radius 14 --border-width 3 --border-rgba "#38bdf8ff" &

        gsettings set org.gnome.desktop.interface color-scheme 'prefer-light'
        gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita'
        printf "[Settings]\ngtk-application-prefer-dark-theme=0\ngtk-theme-name=Adwaita\n" > "$HOME/.config/gtk-3.0/settings.ini"
        printf "[Settings]\ngtk-application-prefer-dark-theme=0\n" > "$HOME/.config/gtk-4.0/settings.ini"
    else
        # MODE GELAP
        sed -i 's/opacity = .*/opacity = 0.78/' "$ALACRITTY_CONF"
        sed -i '/\[colors.primary\]/,/\[colors/ s/background = .*/background = "#0f0d1e"/' "$ALACRITTY_CONF"
        sed -i '/\[colors.primary\]/,/\[colors/ s/foreground = .*/foreground = "#e4e8ff"/' "$ALACRITTY_CONF"

        sed -i 's/background     = .*/background     = #CC0f0d1e/' "$POLYBAR_CONF"
        sed -i 's/background-alt = .*/background-alt = #252047/' "$POLYBAR_CONF"
        sed -i 's/foreground     = .*/foreground     = #e4e8ff/' "$POLYBAR_CONF"

        sed -i 's/#38bdf8ff/#a855f7ff/g' "$I3_CONF"
        killall -q xborders
        ~/.local/share/xborder/xborders --border-radius 14 --border-width 3 --border-rgba "#a855f7ff" &

        gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
        gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark'
        printf "[Settings]\ngtk-application-prefer-dark-theme=1\ngtk-theme-name=Adwaita-dark\n" > "$HOME/.config/gtk-3.0/settings.ini"
        printf "[Settings]\ngtk-application-prefer-dark-theme=1\n" > "$HOME/.config/gtk-4.0/settings.ini"
    fi

    ~/.config/polybar/launch.sh &
    exit 0
fi

if [ "$CURRENT" == "light" ]; then
    echo ""
else
    echo ""
fi
