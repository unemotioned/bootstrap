#!/usr/bin/env bash
set -euo pipefail

clear -x

printf '=======================================\n'
printf 'Installation and configuration complete\n'
printf '=======================================\n\n'

while true; do
    read -rp 'Reboot now? [Y/n]: ' answer

    case "${answer,,}" in
    "" | y)
        printf '\nRebooting now ...\n'
        sudo shutdown -r now
        ;;
    n)
        printf '\nReboot canceled\n'
        break
        ;;
    *)
        printf 'Answer in y or n\n'
        ;;
    esac
done
