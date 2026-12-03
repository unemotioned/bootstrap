#!/usr/bin/env bash
set -euo pipefail

function clone_repo() {
    local dest="$1"
    local repo="$2"
    local target="$dest/$repo"

    mkdir -p "$dest"

    if [[ ! -d "$target/.git" ]]; then
        gh repo clone "$NAME/$repo" "$target"
    fi

    if ! git -C "$target" show-ref --verify --quiet refs/heads/dev; then
        git -C "$target" checkout -b dev
    fi
}

dot_dir="$HOME/.dotfiles"
if [[ ! -d "$dot_dir/.git" ]]; then
    gh repo clone dotfiles "$dot_dir"
fi

if ! git -C "$dot_dir" show-ref --verify --quiet refs/heads/dev; then
    git -C "$dot_dir" checkout -b dev
fi

dev="$HOME/dev"
clone_repo "$dev" c-course
clone_repo "$dev" dsa
clone_repo "$dev" english-test
clone_repo "$dev" guessing-game.rs
clone_repo "$dev" my-website
clone_repo "$dev" student-grader
clone_repo "$dev" video-jumper

playground="$HOME/playground"
clone_repo "$playground" tistory

repo="$HOME/repo"
clone_repo "$repo" stealth.nvim
clone_repo "$repo" tmux-tokyo-night
clone_repo "$repo" tokyonight.nvim

zmk_dir="$HOME/zmk"
clone_repo "$zmk_dir" charybdis-zmk
clone_repo "$zmk_dir" corne-zmk
clone_repo "$zmk_dir" tempest-zmk

if [ ! -d "$HOME/qmk_firmware" ]; then
    gh repo clone qmk_firmware "$HOME/qmk_firmware"
fi
