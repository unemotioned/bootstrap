#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"

mpd_dir="$HOME/.config/mpd"

pkgs=(
    mpd
    mpc
    rmpc
    cava
)

yay -S --noconfirm --needed "${pkgs[@]}"

mkdir -p "$mpd_dir" "$HOME/Music/Playlists" "$HOME/.local/share/mpd/database"
cp "$master_dir/assets/mpd/mpd.conf" "$mpd_dir"

systemctl --user enable mpd.socket
