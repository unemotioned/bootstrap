#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm --needed stow github-cli

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"

dot_dir="$HOME/.dotfiles"

if [ ! -d "$dot_dir" ]; then
    git clone https://github.com/unemotioned/dotfiles.git "$dot_dir"
fi

cd "$dot_dir"

rm -rf ~/.config/hypr
rm -rf ~/.config/kitty
rm -rf ~/.local/share/applications

mkdir -p ~/.local/share/applications
mkdir -p ~/Pictures/Screenshots
mkdir -p ~/.vim

rm -f .zshrc

stow --restow bat
stow --restow btop
stow --restow fastfetch
# stow --restow fish
stow --restow foot
stow --restow git
stow --restow hypr
stow --restow icons
stow --restow kitty
stow --restow lazygit
stow --restow nvim
stow --restow satty
stow --restow sessionizer
# stow --restow starship
stow --restow tmux
stow --restow wallpapers
stow --restow waybar
stow --restow wlogout
stow --restow wofi
stow --restow yazi
stow --restow zsh

stow --restow --adopt applications
stow --restow --adopt vim

rm -rf ~/.cache/bat
bat cache --build

cd "$master_dir"
