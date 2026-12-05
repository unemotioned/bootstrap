#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    fcitx5-configtool
    fcitx5-hangul
    fcitx5-im
)

yay -S --noconfirm --needed "${pkgs[@]}"
