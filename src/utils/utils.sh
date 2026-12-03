#!/usr/bin/env bash
set -euo pipefail

function install_pkgs() {
    local -n pkgs="$1"

    yay -S --noconfirm --needed "${pkgs[@]}"
}
