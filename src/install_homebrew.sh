#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew &>/dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    brew_bin="/opt/homebrew/bin/brew"
    if [[ ! -x "$brew_bin" ]]; then
        brew_bin="/usr/local/bin/brew"
    fi

    shellenv_line="eval \"\$(${brew_bin} shellenv)\""
    if ! grep -Fqs "$shellenv_line" "$HOME/.zprofile"; then
        printf '%s\n' "$shellenv_line" >>"$HOME/.zprofile"
    fi
    eval "$("$brew_bin" shellenv)"
fi
