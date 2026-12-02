#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm --needed fish

fish="/usr/bin/fish"
if [[ "$SHELL" != "$fish" ]]; then
    chsh -s "$fish"
fi
