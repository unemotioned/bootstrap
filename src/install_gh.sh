#!/usr/bin/env bash
set -euo pipefail

brew install gh

if ! gh auth status &>/dev/null; then
    clear -x
    gh auth login
fi
