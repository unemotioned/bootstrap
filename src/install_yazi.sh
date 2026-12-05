#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    fd
    ffmpeg-full
    font-symbols-only-nerd-font
    fzf
    imagemagick-full
    jq
    poppler
    resvg
    ripgrep
    sevenzip
    yazi
    zoxide
)

brew install "${pkgs[@]}"

brew link ffmpeg-full imagemagick-full -f --overwrite
