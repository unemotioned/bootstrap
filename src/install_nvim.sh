#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    neovim
    lsof            # opencode.nvim
    tree-sitter-cli # nvim-treesitter
    unzip           # mason.nvim
)

yay -S --noconfirm --needed "${pkgs[@]}"
