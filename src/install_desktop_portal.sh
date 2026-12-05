#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    xdg-desktop-portal
    xdg-desktop-portal-gtk
    xdg-desktop-portal-hyprland
    xdg-user-dirs
)

yay -S --noconfirm --needed "${pkgs[@]}"

systemctl --user enable xdg-desktop-portal xdg-desktop-portal-gtk xdg-desktop-portal-hyprland

# create standardized directories
xdg-user-dirs-update
