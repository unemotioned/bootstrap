#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm --needed ly

ly=/etc/ly/config.ini
if grep -q '^clear_password = false' "$ly"; then
    sudo sed -i 's/^clear_password = false/clear_password = true/' "$ly"
fi

tty=2
sudo systemctl enable "ly@tty${tty}.service"
sudo systemctl disable "getty@tty${tty}.service"
