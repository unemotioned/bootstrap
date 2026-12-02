#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"
asset_dir="$master_dir/assets"

if pacman -Qi network-manager-applet &>/dev/null; then
    sudo pacman -Rns --noconfirm network-manager-applet
fi

if pacman -Qi networkmanager &>/dev/null; then
    sudo pacman -Rns --noconfirm networkmanager
fi

sudo pacman -S --noconfirm --needed dhcpcd iwd impala

sudo systemctl enable --now iwd
sudo systemctl enable --now systemd-networkd
sudo systemctl enable --now systemd-resolved

# Point resolv.conf at systemd-resolved's stub so DNS keeps working with iwd
resolv_conf='/etc/resolv.conf'
stub_resolv='/run/systemd/resolve/stub-resolv.conf'
if [[ ! -L "$resolv_conf" ]] || [[ "$(readlink "$resolv_conf")" != "$stub_resolv" ]]; then
    sudo ln -sf "$stub_resolv" "$resolv_conf"
fi

# Enable DHCP configuration for faster connection
iwd_dir='/etc/iwd'
sudo mkdir -p "$iwd_dir"
sudo cp "$asset_dir/iwd/main.conf" "$iwd_dir"

# Prioritize wired connection over Wi-Fi
network_dir='/etc/systemd/network'
sudo mkdir -p "$network_dir"
sudo cp "$asset_dir/iwd/20-wired.network" "$network_dir"
