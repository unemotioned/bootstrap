#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm --needed fish

if [[ "$SHELL" != "/usr/bin/fish" ]]; then
    chsh -s "$(which fish)"
fi
