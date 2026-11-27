#!/usr/bin/env bash
set -euo pipefail

kitty sh -c "curl -fsSL https://raw.githubusercontent.com/vyrx-dev/toofan/master/install.sh | sh" &
disown
