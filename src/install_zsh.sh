#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$script_dir/utils/utils.sh"

# shellcheck disable=SC2034
install=(
    oh-my-zsh-git
    zsh
    zsh-autosuggestions
    zsh-fast-syntax-highlighting
    zsh-theme-powerlevel10k
)

install_pkgs install

# TODO: Check return value of $SHELL for ZSH

# `$ which zsh` returns "/usr/sbin/zsh" which does not work with `chsh`
zsh="/usr/bin/zsh"
if [[ "$SHELL" != "$zsh" ]]; then
    chsh -s "$zsh"
fi
