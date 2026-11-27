#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$script_dir/utils/utils.sh"

# shellcheck disable=SC2034
install=(
    adobe-source-han-sans-kr-fonts
    adobe-source-han-serif-kr-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    noto-fonts-extra
    ttf-d2coding-nerd
    ttf-google-sans-flex-variable
    ttf-iosevka-nerd
    ttf-jetbrains-mono-nerd
)

install_pkgs install

fc-cache -fv
