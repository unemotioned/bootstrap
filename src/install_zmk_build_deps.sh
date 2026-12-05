#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    ccache
    cmake
    dtc
    gperf
    llvm
    ninja
    openocd
    python3
    qemu
    wget
)

brew install "${pkgs[@]}"

pip3 install west pyelftools
