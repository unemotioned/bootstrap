# Bootstrap

BASH scripts for setting up [Arch Linux](https://archlinux.org/) and
[Hyprland](https://hypr.land/) automatically for my taste.

**My workflow**: `Arch` + `Hyprland` + `Foot` + `Tmux` + `Neovim`

## Reference

- [You installed Omarchy, Now What? - typecraft](https://www.youtube.com/watch?v=d23jFJmcaMI)

## Table of Contents

- [Prerequisite](#prerequisite)
- [Run](#run)
  - [Faster](#faster)
- [Limitations](#limitations)
- [Packages](#packages)
  - [Core/Extra](#coreextra)
  - [AUR](#aur)
  - [Manual](#manual)

---

## Prerequisite

```sh
sudo pacman -Syu git hyprland noto-fonts-cjk kitty
```

---

## Run

```sh
mkdir -p ~/dev
git clone https://github.com/unemotioned/bootstrap.git ~/dev/bootstrap
cd ~/dev/bootstrap
git checkout -b dev
./master
```

### Faster

Maybe faster since everything is in single file :p

```sh
./faster
```

---

## Limitations

- **TMUX** plugins must be installed manually
- **Vim** plugins must be installed manually
- **Neovim** must be closed manually after installing plugins
- **Fcitx5** configuration must be done manually

---

## Packages

- `--noconfirm`: skip confirmation prompts
- `--needed`: skip if already up-to-date

### Core/Extra

Packages that can be installed with `pacman`.

<details>
  <summary><b>Expand</b></summary>

- base-devel
- bat
- bluetui
- bluez
- bolt
- btop
- dhcpcd
- discord
- eza
- fastfetch
- fcitx5-configtool
- fcitx5-hangul
- fcitx5-im
- firefox
- foot
- fprintd
- fzf
- git-delta
- github-cli
- gnome-clocks
- go
- go-md2man
- hypridle
- hyprlock
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprshot
- hyprshutdown
- impala
- jdk25-openjdk
- keyd
- lazygit
- linux-headers
- lsof
- ly
- man-db
- man-pages
- maven
- mpv
- nautilus
- neovim
- node
- nodejs
- noto-fonts-cjk
- noto-fonts-emoji
- noto-fonts-extra
- npm
- ntfs-3g
- opencode
- os-prober
- pacman-contrib
- pavucontrol
- pipewire-audio
- pnpm
- power-profiles-daemon
- python-gobject
- reflector
- rustup
- satty
- shellcheck
- shfmt
- sof-firmware
- stow
- tmux
- ttf-iosevka-nerd
- ttf-jetbrains-mono-nerd
- unzip
- vim
- waybar
- wl-clipboard
- wofi
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xdg-desktop-portal-hyprland
- xdg-user-dirs
- yarn
- yazi(dependencies: ffmpeg 7zip jq poppler fd ripgrep fzf zoxide resvg imagemagick)
- zoxide
- zsh
- zsh-autosuggestions
- zsh-history-substring-search

[Back to Core/Extra Header](#coreextra)

</details>

### AUR

Packages that can only be installed from `AUR` repository.

- adobe-source-han-sans-kr-fonts
- adobe-source-han-serif-kr-fonts
- bun
- catppuccin-gtk-theme-mocha
- fish
- localsend-bin
- oh-my-zsh-git
- starship
- ttf-d2coding-nerd
- ttf-google-sans-flex-variable
- vscodium-bin
- wlogout
- zsh-fast-syntax-highlighting
- zsh-theme-powerlevel10k

### Manual

- brillo
- tpm
- vim-plug
- yay
