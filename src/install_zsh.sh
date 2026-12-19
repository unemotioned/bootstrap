#!/usr/bin/env bash
set -euo pipefail

yay -S --noconfirm --needed zsh

git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$HOME/.zsh/powerlevel10k"
git clone --depth=1 https://github.com/zdharma-continuum/fast-syntax-highlighting.git "$HOME/.zsh/fast-syntax-highlighting"
git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions "$HOME/.zsh/zsh-autosuggestions"
git clone --depth=1 https://github.com/zsh-users/zsh-history-substring-search "$HOME/.zsh/zsh-history-substring-search"

# `$ which zsh` returns "/usr/sbin/zsh" which does not work with `chsh`
zsh="/usr/bin/zsh"
if [[ "$SHELL" != "$zsh" ]]; then
    clear -x
    chsh -s "$zsh"
fi
