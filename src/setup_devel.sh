#!/usr/bin/env bash
set -euo pipefail

pkgs=(
    bun
    clang-format
    cmake
    go
    python3
    make
    maven
    node
    openjdk@25
    pnpm
    ruff
    shfmt
    stylua
    yarn
    zig
    zls
)

brew install "${pkgs[@]}"
