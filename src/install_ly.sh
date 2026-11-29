#!/usr/bin/env bash
set -euo pipefail

tty=2

sudo pacman -S --noconfirm --needed ly

sudo systemctl enable ly@tty"$tty".service
# disable getty from tty2 which is where ly will run
sudo systemctl disable getty@tty"$tty".service
