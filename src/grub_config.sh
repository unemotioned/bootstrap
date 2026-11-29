#!/usr/bin/env bash
set -euo pipefail

grub="/etc/default/grub"

declare -A options=(
    [GRUB_DEFAULT]=saved
    [GRUB_GFXMODE]=640x480
    [GRUB_DISABLE_LINUX_UUID]=true
    [GRUB_DISABLE_RECOVERY]=true
    [GRUB_SAVEDEFAULT]=true
    [GRUB_DISABLE_SUBMENU]=true
    [GRUB_DISABLE_OS_PROBER]=false
)

sudo pacman -S --noconfirm --needed os-prober ntfs-3g

sudo cp -a -- "$grub" "$grub.bak"

for key in "${!options[@]}"; do
    value="${options[$key]}"
    pattern="^[[:blank:]]*#?[[:blank:]]*${key}[[:blank:]]*="

    if sudo grep -Eq "$pattern" "$grub"; then
        sudo sed -Ei "s|${pattern}.*|${key}=${value}|" "$grub"
    else
        printf '%s=%s\n' "$key" "$value" | sudo tee -a "$grub" >/dev/null
    fi
done

grub_menu="/etc/grub.d"
menu_item="31_efi_bootnext"
if [[ -f "$grub_menu/$menu_item" ]]; then
    sudo chmod -x "$grub_menu/$menu_item"
fi

sudo grub-mkconfig -o /boot/grub/grub.cfg
