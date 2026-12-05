#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    1621263412 # AllMyBatteries
    6444685140 # CenterMouse
    6448461551 # Command X
    1502839586 # Hand Mirror
    869223134  # KakaoTalk
    425121147  # Timetable
    457622435  # Yoink
)

mas install "${pkgs[@]}"
