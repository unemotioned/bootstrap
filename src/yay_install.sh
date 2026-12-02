#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"

repo="$HOME/repo"
yay="$repo/yay"

sudo pacman -S --noconfirm --needed base-devel

mkdir -p "$repo"

if [[ -d "$yay" ]] && ! command -v yay &>/dev/null; then
    rm -rf "$yay"
fi

if [[ ! -d "$yay" ]]; then
    cd "$repo"
    git clone https://aur.archlinux.org/yay.git

    cd "$yay"
    makepkg -si --noconfirm

    cd "$master_dir"
fi

yay -Syu --noconfirm
