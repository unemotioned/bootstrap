#!/usr/bin/env bash
set -euo pipefail

# Copy kitty's config instead of stowing since I change it around a lot on macOS.

# TODO: Give this file execute privilege

mkdir -p "$HOME/.config/kitty"

if [[ -f "$HOME/.dotfiles/kitty/.config/kitty/kitty.conf" ]]; then
    cp -r "$HOME/.dotfiles/kitty/.config/kitty"  "$HOME/.config/kitty"
fi
