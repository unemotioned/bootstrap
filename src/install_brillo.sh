#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"

repo="$HOME/repo"
brillo="$repo/brillo"

# install brillo dependency
sudo pacman -S --noconfirm --needed go-md2man

if [[ -d "$brillo" ]] && ! command -v brillo &>/dev/null; then
    rm -rf "$brillo"
fi

if [[ ! -d "$brillo" ]]; then
    mkdir -p "$repo"
    git clone https://gitlab.com/cameronnemo/brillo.git "$brillo"

    cd "$brillo"
    sudo make install.setgid

    cd "$master_dir"
fi

if pacman -Qi brightnessctl &>/dev/null; then
    sudo pacman -Rns --noconfirm brightnessctl
fi
