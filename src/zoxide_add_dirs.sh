#!/usr/bin/env bash
set -euo pipefail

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
    dev/bootstrap
    playground
    playground/tistory
    repo
    zmk
)

for dir in "${dirs[@]}"; do
    path="$HOME/$dir"

    if [[ -d "$path" ]]; then
        zoxide add "$path"
        printf '%s\n' "Added '$path' to zoxide."
    else
        printf '%s\n' "'$path' does not exists."
    fi
done
