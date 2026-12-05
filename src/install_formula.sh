#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    bash
    bat
    btop
    chafa
    cmatrix
    curl
    eza
    fastfetch
    fd
    fzf
    gh
    git
    git-delta
    htop
    lazygit
    mole
    mpv
    neovim
    onefetch
    opencode
    ripgrep
    stow
    tmux
    tree
    tree-sitter-cli
    wget
    yazi
    zoxide
    zsh-autosuggestions
    zsh-fast-syntax-highlighting
)

brew install --formula "${pkgs[@]}"
