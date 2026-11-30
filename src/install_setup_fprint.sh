#!/usr/bin/env bash
set -euo pipefail

if ! pacman -Qi fprintd &>/dev/null; then
    sudo pacman -S --noconfirm fprintd
fi

function register_this {
    clear -x

    while true; do

        finger=''
        while true; do
            printf 'Which finger to register?\n\n'

            printf 'a: left-little-finger\n'
            printf 's: left-ring-finger\n'
            printf 'd: left-middle-finger\n'
            printf 'f: left-index-finger\n'
            printf 'g: left-thumb\n\n'

            printf 'h: right-thumb\n'
            printf 'j: right-index-finger\n'
            printf 'k: right-middle-finger\n'
            printf 'l: right-ring-finger\n'
            printf ';: right-little-finger\n\n'
            read -rp 'Choose wisely: ' answer

            case "$answer" in
            a) finger='left-little-finger' ;;
            s) finger='left-ring-finger' ;;
            d) finger='left-middle-finger' ;;
            f) finger='left-index-finger' ;;
            g) finger='left-thumb' ;;
            h) finger='right-thumb' ;;
            j) finger='right-index-finger' ;;
            k) finger='right-middle-finger' ;;
            l) finger='right-ring-finger' ;;
            ';') finger='right-little-finger' ;;
            *)
                printf '%s\n' "Invalid selection: $answer"
                continue
                ;;
            esac
            break
        done

        printf '%s\n' "You've chosen: $finger"

        # register fingerprint
        sudo fprintd-enroll -f "$finger" "$USER"
        printf '\n'
        # check
        sudo fprintd-verify -f "$finger" "$USER" || true

        while true; do
            read -rp "Do you want to register another finger? [y/N]: " answer
            if [ "${answer,,}" = y ]; then
                break
            elif [ "${answer,,}" = n ] || [ -z "$answer" ]; then
                break 2
            else
                printf "It's a simple question.\n"
            fi
        done

    done
}

clear -x
while true; do
    # Breaking Bad Season 4
    read -rp 'Do you have to have your hands registered as lethal weapons? [Y/n]: ' answer

    if [[ "${answer,,}" = y ]] || [[ -z "$answer" ]]; then
        register_this
        break
    elif [[ "${answer,,}" = n ]]; then
        printf 'Skipping finger print registration...\n'
        break
    else
        printf 'Answer in YES or NO\n'
    fi
done
