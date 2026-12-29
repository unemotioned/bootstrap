#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    font-d2coding-nerd-font
    font-iosevka-nerd-font
    font-jetbrains-mono-nerd-font
    font-symbols-only-nerd-font
    fontconfig
)

brew install --cask "${pkgs[@]}"

fc-cache -fv
