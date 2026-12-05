#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"

sudo pacman -S --noconfirm --needed stow

rm -rf ~/.config/hypr
rm -rf ~/.config/kitty
rm -rf ~/.local/share/applications

mkdir -p ~/.local/share/applications
mkdir -p ~/Pictures/Screenshots
mkdir -p ~/.vim

dot_dir="$HOME/.dotfiles"
if [[ ! -d "$dot_dir/.git" ]]; then
    gh repo clone dotfiles "$dot_dir"
fi

cd "$dot_dir"

if ! git -C "$dot_dir" show-ref --verify --quiet refs/heads/dev; then
    git -C "$dot_dir" checkout -b dev
fi

dots=(
    bat
    btop
    fastfetch
    foot
    git
    hypr
    icons
    kitty
    lazygit
    nvim
    satty
    sessionizer
    tmux
    wallpapers
    waybar
    wlogout
    wofi
    yazi
    zsh
)

# fish
# starship

stow --restow "${dots[@]}"

stow --restow --adopt applications
stow --restow --adopt vim

rm -rf ~/.cache/bat
bat cache --build

cd "$master_dir"
