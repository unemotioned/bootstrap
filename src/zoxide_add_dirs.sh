#!/usr/bin/env bash
set -euo pipefail

dirs=(
    .config
    .config/fastfetch
    .config/foot
    .config/git
    .config/hypr
    .config/kitty
    .config/lazygit
    .config/nvim
    .config/satty
    .config/waybar
    .config/wlogout
    .config/wofi
    .config/yazi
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
    dev/c-course
    dev/c-string
    dev/dsa
    dev/english-test
    dev/guessing-game.rs
    dev/my-website
    dev/student-grader
    dev/video-jumper
    playground
    playground/tistory
    repo
    zmk
    zmk/charybdis-zmk
    zmk/corne-zmk
    zmk/tempest-zmk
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
