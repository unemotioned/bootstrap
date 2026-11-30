#!/usr/bin/env bash
set -euo pipefail

mapfile -t orphans < <(yay -Qdtq || true)
if [[ ${#orphans[@]} -gt 0 ]]; then
    yay -Rns --noconfirm "${orphans[@]}"
fi

yay -Scc --noconfirm
