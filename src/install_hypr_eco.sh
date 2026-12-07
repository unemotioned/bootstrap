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
    inotify-tools # for reloading waybar
)

yay -S --noconfirm --needed "${pkgs[@]}"

systemctl --user enable --now hyprpolkitagent.service
