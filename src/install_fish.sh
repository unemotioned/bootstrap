#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm --needed fish

chsh -s "$(which fish)"
