#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$script_dir/utils/utils.sh"

# shellcheck disable=SC2034
install=(
    neovim
    base-devel
    lsof            # opencode
    tree-sitter-cli # treesitter
    unzip           # mason
)

install_pkgs install
