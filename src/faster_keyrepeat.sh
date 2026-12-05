#!/usr/bin/env bash
set -euo pipefail

# Set delay before repeat starts (lower = faster)
defaults write -g InitialKeyRepeat -int 10

# Set delay between each repeat (lower = faster)
defaults write -g KeyRepeat -int 1
