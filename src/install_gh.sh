#!/usr/bin/env bash
set -euo pipefail

brew install gh

if ! gh auth status &>/dev/null; then
    clear -x
    gh auth login
fi

# Git to use GitHub-cli's token for HTTPS GitHub remotes
gh auth setup-git
