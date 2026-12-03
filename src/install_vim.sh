#!/usr/bin/env bash
set -euo pipefail

# install vim
sudo pacman -S --noconfirm --needed vim

# install vim-plug
curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# coc-sh dependencies
yay -S --noconfirm --needed shellcheck shfmt
