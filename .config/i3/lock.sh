#!/usr/bin/env bash

# Palet warna (Format RRGGBBAA)
BG="0f0d1ecc"          # Dark Smoked Glass
RING="a855f7ff"        # Violet (Cincin utama)
INSIDE="0f0d1e99"      # Isi cincin transparan
KEY_HL="ff7eb6ff"      # Pink (Saat mengetik password)
BS_HL="38bdf8ff"       # Sky Blue (Saat tekan Backspace)
VERIFY="38bdf8ff"      # Sky Blue (Memverifikasi password)
WRONG="ff6b9dff"       # Pink Coral (Password salah)
TEXT="e4e8ffff"        # Putih kebiruan

i3lock --nofork \
  --image="$HOME/.config/i3/lockscreen-blur.png" --fill \
  --clock \
  --indicator \
  --time-str="%H:%M" \
  --date-str="%A, %d %b %Y" \
  --time-font="JetBrains Mono:style=Bold" \
  --date-font="JetBrains Mono" \
  --verif-font="JetBrains Mono" \
  --wrong-font="JetBrains Mono" \
  --time-size=44 \
  --date-size=16 \
  --radius=110 \
  --ring-width=7 \
  --inside-color=$INSIDE \
  --ring-color=$RING \
  --line-uses-inside \
  --keyhl-color=$KEY_HL \
  --bshl-color=$BS_HL \
  --separator-color=$BG \
  --insidever-color=$INSIDE \
  --ringver-color=$VERIFY \
  --insidewrong-color=$INSIDE \
  --ringwrong-color=$WRONG \
  --time-color=$TEXT \
  --date-color=$KEY_HL \
  --verif-color=$VERIFY \
  --wrong-color=$WRONG \
  --verif-text="Memeriksa..." \
  --wrong-text="Salah!" \
  --noinput-text="Kosong"
