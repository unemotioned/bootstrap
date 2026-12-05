#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    bolt # audio out by thunderbolt
    pavucontrol
    pipewire-audio
    pipewire-pulse
    sof-firmware
    wireplumber
)

yay -S --noconfirm --needed "${pkgs[@]}"

systemctl --user enable pipewire pipewire-pulse wireplumber
