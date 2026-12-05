#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    hypridle
    hyprlock
    hyprpaper
    hyprpicker
    hyprpolkitagent
    hyprshot
    hyprshutdown
    satty # screenshot annotation tool
    waybar
    wl-clipboard
    wlogout
    wofi
)

yay -S --noconform --needed "${pkgs[@]}"

systemctl --user enable --now hyprpolkitagent.service
