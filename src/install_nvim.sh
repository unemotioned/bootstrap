#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$script_dir/utils/utils.sh"

# shellcheck disable=SC2034
install=(
    neovim
    lsof            # opencode.nvim
    tree-sitter-cli # nvim-treesitter
    unzip           # mason.nvim
)

install_pkgs install
