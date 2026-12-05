#!/usr/bin/env bash
set -euo pipefail

defaults write com.apple.screencapture disable-shadow -bool true
killall SystemUIServer
