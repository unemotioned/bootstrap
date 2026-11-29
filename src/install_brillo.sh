#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"

repo="$HOME/repo"
bril="$repo/brillo"

if pacman -Qi brillo &>/dev/null; then
    exit 0
fi

# install brillo dependency
sudo pacman -S --noconfirm --needed go-md2man

if [ ! -d "$bril" ]; then
    mkdir -p "$repo"
    git clone https://gitlab.com/cameronnemo/brillo.git "$repo"
fi

cd "$bril"
sudo make install.setgid

if pacman -Qi brightnessctl &>/dev/null; then
    sudo pacman -Rns --noconfirm brightnessctl
fi

cd "$master_dir"
