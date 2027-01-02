#!/usr/bin/env bash
set -euo pipefail

dirs=(
    .config
    .config/aerospace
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
    .hammerspoon
    .local
    .local/scripts
    Desktop
    Documents
    Downloads
    dev
    dev/bootstrap
    dev/dsa
    dev/english-test
    dev/my-website
    dev/student-grader
    dev/video-jumper
    playground
    playground/tistory
    repo
    sandbox
    sandbox/ktb5-lemon-ai
    sandbox/obsidian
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
