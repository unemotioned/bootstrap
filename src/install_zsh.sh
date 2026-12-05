#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    oh-my-zsh-git
    zsh
    zsh-autosuggestions
    zsh-fast-syntax-highlighting
    zsh-theme-powerlevel10k
)

yay -S --noconfirm --needed "${pkgs[@]}"

# `$ which zsh` returns "/usr/sbin/zsh" which does not work with `chsh`
zsh="/usr/bin/zsh"
if [[ "$SHELL" != "$zsh" ]]; then
    clear -x
    chsh -s "$zsh"
fi
