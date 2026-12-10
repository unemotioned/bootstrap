#!/usr/bin/env bash
set -euo pipefail

dirs=(
    .config
    .config/alacritty
    .config/fastfetch
    .config/ghostty
    .config/git
    .config/kitty
    .config/lazygit
    .config/nvim
    .config/rex
    .config/wezterm
    .config/yazi
    .dotfiles
    .local
    .local/scripts
    Desktop
    Documents
    Downloads
    dev
    dev/bootstrap
    dev/c-course
    dev/c-string
    dev/code-searcher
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
