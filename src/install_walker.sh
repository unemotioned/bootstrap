#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    walker-bin
    elephant-bluetooth
    elephant-calc
    elephant-clipboard
    elephant-symbols
    elephant-websearch
)

yay -S --noconfirm --needed "${pkgs[@]}"
