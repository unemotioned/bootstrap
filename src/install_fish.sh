#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm --needed fish

# TODO: check return value of $SHELL for FISH

fish="/usr/bin/fish"
if [[ "$SHELL" != "$fish" ]]; then
    chsh -s "$fish"
fi
