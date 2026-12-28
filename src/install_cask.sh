#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    aldente
    alt-tab
    balenaetcher
    discord
    ghostty
    google-chrome
    hammerspoon
    karabiner-elements
    kitty
    launchos
    linearmouse
    localsend
    maccy
    macs-fan-control
    middle
    monitorcontrol
    raycast
    rectangle
    vscodium
    wezterm@nightly
    zed
)

brew install --cask "${pkgs[@]}"
