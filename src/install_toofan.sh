#!/usr/bin/env bash
set -euo pipefail

# Prevent execution if this script was only partially downloaded
{
    OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
    ARCH="$(uname -m)"
    [ "$ARCH" = "x86_64" ] && ARCH="amd64"
    [ "$ARCH" = "aarch64" ] && ARCH="arm64"

    if ! command -v curl >/dev/null 2>&1; then
        echo "Error: curl is required to install toofan."
        exit 1
    fi

    echo "Fetching latest toofan..."

    LATEST_URL=$(curl -Ls -o /dev/null -w %\{url_effective\} https://github.com/vyrx-dev/toofan/releases/latest)
    VERSION=${LATEST_URL##*/v}

    URL="https://github.com/vyrx-dev/toofan/releases/latest/download/toofan_${VERSION}_${OS}_${ARCH}.tar.gz"

    if ! curl -sfL "$URL" -o /tmp/toofan.tar.gz; then
        echo "Error: Release not found at $URL"
        exit 1
    fi

    tar -xzf /tmp/toofan.tar.gz -C /tmp toofan
    chmod +x /tmp/toofan

    INSTALL_DIR="$HOME/.local/bin"
    mkdir -p "$INSTALL_DIR"
    mv /tmp/toofan "$INSTALL_DIR/toofan"
    echo "Installed to $INSTALL_DIR/toofan"

    export PATH="$INSTALL_DIR:$PATH"
}
