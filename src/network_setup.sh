#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"
asset_dir="$master_dir/assets"

if pacman -Qi network-manager-applet &>/dev/null; then
    sudo pacman -Rns network-manager-applet
fi

if pacman -Qi NetworkManager &>/dev/null; then
    sudo pacman -Rns networkmanager
fi

sudo pacman -S --noconfirm --needed dhcpcd iwd impala

sudo systemctl enable --now iwd
sudo systemctl enable --now systemd-networkd

# Enable DHCP configuration for faster connection
iwd_dir='/etc/iwd'
sudo mkdir -p "$iwd_dir"
sudo cp "$asset_dir/iwd/main.conf" "$iwd_dir"

# Prioritize wired connection over Wi-Fi
network_dir='/etc/systemd/network'
sudo mkdir -p "$network_dir"
sudo cp "$asset_dir/iwd/20-wired.network" "$network_dir"
