#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    font-d2coding-nerd-font
    font-fira-code-nerd-font
    font-geist-mono-nerd-font
    font-hack-nerd-font
    font-input
    font-iosevka-nerd-font
    font-jetbrains-mono-nerd-font
    font-lilex-nerd-font
    font-meslo-lg-nerd-font
    font-monaspice-nerd-font
    font-roboto-mono-nerd-font
    font-symbols-only-nerd-font
    fontconfig
)

brew install --cask "${pkgs[@]}"

fc-cache -fv
