#!/usr/bin/env bash
set -euo pipefail

file="$HOME/.hushlogin"

if [[ ! -f "$file" ]]; then
    touch "$file"
fi
