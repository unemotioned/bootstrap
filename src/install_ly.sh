#!/usr/bin/env bash
set -euo pipefail

tty=2

sudo pacman -S --noconfirm --needed ly

ly=/etc/ly/config.ini
if grep -q '^clear_password = false' "$ly"; then
    sudo sed -i 's/^clear_password = false/clear_password = true/' "$ly"
fi

sudo systemctl enable "ly@tty${tty}.service"
# disable getty from tty2 which is where ly will run
sudo systemctl disable "getty@tty${tty}.service"
