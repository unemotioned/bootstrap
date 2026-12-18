#!/usr/bin/env bash
set -euo pipefail

# clangd: coc-clangd dependency
sudo pacman -S --noconfirm --needed vim clangd

# install vim-plug
curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
