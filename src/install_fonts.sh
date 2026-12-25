#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    adobe-source-han-sans-kr-fonts
    adobe-source-han-serif-kr-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    noto-fonts-extra
    ttf-d2coding-nerd
    ttf-dejavu
    ttf-google-sans-flex-variable
    ttf-iosevka-nerd
    ttf-jetbrains-mono-nerd
    ttf-liberation
    ttf-nerd-fonts-symbols
)

yay -S --noconfirm --needed "${pkgs[@]}"

fc-cache -fv
