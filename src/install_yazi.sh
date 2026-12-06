#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    yazi
    7zip
    jq
    poppler
    fd
    ripgrep
    fzf
    zoxide
    resvg
    imagemagick
)

yay -S --noconfirm --needed "${pkgs[@]}"
