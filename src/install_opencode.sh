#!/usr/bin/env bash
set -euo pipefail

brew install opencode

clear -x
while true; do
    printf '=============================\n'
    read -rp 'Add opencode provider? [Y/n]: ' answer

    if [[ "${answer,,}" = y ]] || [[ -z "$answer" ]]; then
        opencode auth login
        break
    elif [[ "${answer,,}" = n ]]; then
        printf 'Skipping opencode setup ...\n'
        break
    else
        printf 'Answer in YES or NO\n'
    fi
done
