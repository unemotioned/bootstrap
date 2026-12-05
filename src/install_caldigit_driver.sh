#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    caldigit-docking-utility
    caldigit-thunderbolt-charging
    caldigit-usb-hub-support-driver
)

brew install --cask "${pkgs[@]}"
