#!/usr/bin/env bash
set -euo pipefail

# standardize directories
xdg-user-dirs-update

dirs=(
    .config
    .config/fastfetch
    .config/foot
    .config/hypr
    .config/kitty
    .config/nvim
    .config/waybar
    .dotfiles
    .local
    .local/scripts
    Documents
    Downloads
    Pictures
    Pictures/Screenshots
    Pictures/Wallpapers
    dev
    playground
    playground/tistory
    repo
    zmk
)

for dir in "${dirs[@]}"; do
    path="$HOME/$dir"

    if [ -d "$path" ]; then
        zoxide add "$path"
        echo "Added '$path' to zoxide."
    else
        echo "'$path' does not exists."
    fi
done
