#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm --needed keyd

keyd_dir='/etc/keyd'
all="$keyd_dir/all.conf"
ball="$keyd_dir/ball.conf"
kb="$keyd_dir/kb.conf"

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"
asset_dir="$master_dir/assets"

sudo mkdir -p "$keyd_dir"

if [[ ! -f "$all" ]]; then
    sudo cp "$asset_dir/keyd/all.conf" "$keyd_dir"
fi

if [[ ! -f "$ball" ]]; then
    sudo cp "$asset_dir/keyd/ball.conf" "$keyd_dir"
fi

if [[ ! -f "$kb" ]]; then
    sudo cp "$asset_dir/keyd/kb.conf" "$keyd_dir"
fi

if ! systemctl is-active --quiet keyd; then
    sudo systemctl enable --now keyd
fi
