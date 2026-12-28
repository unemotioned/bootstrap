#!/usr/bin/env bash
set -euo pipefail

function setup_qmk() {
    if [[ ! -d "$HOME/qmk_firmware" ]]; then
        gh repo clone qmk_firmware "$HOME/qmk_firmware" -- --recurse-submodule
    fi

    brew install --cask qmk-toolbox
}

while true; do
    read -rp 'Setup QMK? [y/n]: ' answer

    if [[ ${answer,,} == y ]]; then
        setup_qmk
        break
    elif [[ ${answer,,} == n ]]; then
        printf '%s\n' 'Skip setting up QMK ...'
        sleep 0.5
        break
    elif [[ -z ${answer} ]]; then
        printf '%s\n' 'Answer in y or n'
    fi
done
