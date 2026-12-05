#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    localsend-bin
    gnome-clocks
)

yay -S --noconfirm --needed "${pkgs[@]}"
