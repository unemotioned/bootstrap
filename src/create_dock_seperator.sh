#!/usr/bin/env bash
set -euo pipefail

clear -x
while true; do
    read -rp 'How many transparent separator in dock to create? ' count

    if [[ ${count} -eq 0 ]]; then
        break
    fi

    if [[ ${count} -gt 0 ]]; then
        for ((i = 0; i < count; i++)); do
            defaults write com.apple.dock persistent-apps -array-add '{"tile-type"="small-spacer-tile";}'
        done

        break
    else
        printf 'Enter 0 or bigger integer.\n'
    fi
done
