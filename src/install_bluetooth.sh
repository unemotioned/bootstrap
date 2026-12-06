#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    bluez
    bluez-utils
    bluetui
)

yay -S --noconfirm --needed "${pkgs[@]}"

sudo systemctl enable bluetooth.service
