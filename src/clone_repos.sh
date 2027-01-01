#!/usr/bin/env bash
set -euo pipefail

function clone_repo() {
    local dest="$1"
    local repo="$2"
    local target="$dest/$repo"

    mkdir -p "$dest"

    if [[ ! -d "$target/.git" ]]; then
        gh repo clone "$repo" "$target"
    fi

    if ! git -C "$target" show-ref --verify --quiet refs/heads/dev; then
        git -C "$target" checkout -b dev
    fi
}

dev="$HOME/dev"
clone_repo "$dev" dsa
clone_repo "$dev" english-test
clone_repo "$dev" my-website
clone_repo "$dev" student-grader
clone_repo "$dev" video-jumper

playground="$HOME/playground"
clone_repo "$playground" tistory

repo="$HOME/repo"
clone_repo "$repo" stealth.nvim
clone_repo "$repo" tmux-tokyo-night

sandbox="$HOME/sandbox"
clone_repo "$sandbox" ktb5-lemon-ai
clone_repo "$sandbox" obsidian

zmk_dir="$HOME/zmk"
clone_repo "$zmk_dir" charybdis-zmk
clone_repo "$zmk_dir" corne-zmk
clone_repo "$zmk_dir" tempest-zmk
