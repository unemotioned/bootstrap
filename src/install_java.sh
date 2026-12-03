#!/usr/bin/env bash
set -euo pipefail

sudo pacman -S --noconfirm --needed jdk25-openjdk

yay -S --noconfirm --needed maven

sudo archlinux-java set java-25-openjdk
