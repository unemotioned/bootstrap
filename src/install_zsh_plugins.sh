#!/usr/bin/env bash
set -euo pipefail

[[ ! -d "$HOME/.zsh/powerlevel10k" ]] &&
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$HOME/.zsh/powerlevel10k"

[[ ! -d "$HOME/.zsh/zsh-autosuggestions" ]] &&
    git clone --depth=1 https://github.com/zdharma-continuum/fast-syntax-highlighting.git "$HOME/.zsh/fast-syntax-highlighting"

[[ ! -d "$HOME/.zsh/zsh-autosuggestions" ]] &&
    git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git "$HOME/.zsh/zsh-autosuggestions"
