#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    bat
    eza
    fd
    fzf
    ripgrep
    zoxide
    htop
    btop
    chafa
    man-db
    man-pages
    tealdeer
    wget
    wikiman
)

yay -S --noconfirm --needed "${pkgs[@]}"
