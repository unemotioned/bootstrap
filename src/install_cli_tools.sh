#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$script_dir/utils/utils.sh"

# shellcheck disable=SC2034
install=(
    bat
    eza
    fd
    fzf
    ripgrep
    zoxide
    htop
    btop
    chafa
    man-db
    man-pages
    tealdeer
    wikiman
)

install_pkgs install
