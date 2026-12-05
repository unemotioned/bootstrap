#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
master_dir="$(cd "${script_dir}/.." && pwd)"

chafa_dir="$master_dir/assets/chafa"

clear -x

printf '=======================================\n'
printf 'Installation and configuration complete\n'
printf '=======================================\n\n'

chafa "${chafa_dir}"/hehe_kitty.png

while true; do

    read -rp 'Reboot now? [Y/n]: ' answer

    case "${answer,,}" in
    "" | y)
        printf 'Rebooting now ...\n'
        sudo shutdown -r now
        ;;
    n)
        printf '\n'
        chafa "${chafa_dir}"/not_hehe_kitty.png
        printf '\nReboot canceled\n'
        break
        ;;
    *)
        printf 'Answer in YES or NO\n'
        ;;
    esac
done
