#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm --needed opencode

kitty sh -c "opencode auth login" &
disown
