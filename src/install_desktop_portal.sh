#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$script_dir/utils/utils.sh"

# shellcheck disable=SC2034
install=(
    xdg-desktop-portal
    xdg-desktop-portal-gtk
    xdg-desktop-portal-hyprland
    xdg-user-dirs
)

install_pkgs install

systemctl --user enable xdg-desktop-portal xdg-desktop-portal-gtk xdg-desktop-portal-hyprland

# create standardized directories
xdg-user-dirs-update
