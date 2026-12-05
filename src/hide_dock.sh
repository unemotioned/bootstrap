#!/usr/bin/env bash
set -euo pipefail

defaults write com.apple.dock autohide-delay -int 0
defaults write com.apple.dock autohide-time-modifier -float 0.1
