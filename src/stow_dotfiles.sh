#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd -- "${script_dir}/.." && pwd)"

dot_dir="$HOME/.dotfiles"
if [[ ! -d "$dot_dir/.git" ]]; then
    gh repo clone dotfiles "$dot_dir"
fi

if ! git -C "$dot_dir" show-ref --verify --quiet refs/heads/dev; then
    git -C "$dot_dir" checkout -b dev
fi

rm -f ~/.gitconfig
rm -f ~/.zshrc ~/.zprofile ~/.zshenv
rm -f ~/.bashrc ~/.profile
rm -rf ~/.cache/bat
rm -rf ~/.local/share/applications
mkdir -p ~/.local/share/applications
mkdir -p ~/.vim

cd "$dot_dir"

dots=(
    aerospace
    alacritty
    bat
    btop
    fastfetch
    ghostty
    git
    hammerspoon
    ideavimrc
    lazygit
    nvim
    sessionizer
    tmux
    wezterm
    yazi
    zsh
)

stow --restow "${dots[@]}"

stow --restow --adopt applications
stow --restow --adopt vim

bat cache --build

cd "$master_dir"
