#!/usr/bin/env bash
set -euo pipefail

yay -S --noconfirm --needed zsh

# `$ which zsh` returns "/usr/sbin/zsh" which does not work with `chsh`
zsh="/usr/bin/zsh"
if [[ "$SHELL" != "$zsh" ]]; then
    clear -x
    chsh -s "$zsh"
fi
