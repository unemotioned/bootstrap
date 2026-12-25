# Bootstrap

BASH scripts for setting up [Arch Linux](https://archlinux.org/) and
[Hyprland](https://hypr.land/) automatically for my taste.

**My workflow**: `Arch` + `Hyprland` + `Foot` + `Tmux` + `Neovim`

## See also

- [You installed Omarchy, Now What? - typecraft](https://www.youtube.com/watch?v=d23jFJmcaMI)
- [Macstrap - Bootstrap for macOS](https://github.com/unemotioned/bootstrap/tree/macstrap)

## Table of contents

- [Prerequisite](#prerequisite)
- [Run](#run)
  - [Faster](#faster)
- [Limitations](#limitations)
- [Packages](#packages)
  - [Core/Extra](#coreextra)
  - [AUR](#aur)
  - [Build from source](#build-from-source)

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

- 7zip
- base-devel
- bat
- bluetui
- bluez
- bluez-utils
- bolt
- btop
- cava
- chafa
- clangd
- dhcpcd
- discord
- eza
- fastfetch
- fcitx5-configtool
- fcitx5-hangul
- fcitx5-im
- fd
- ffmpeg
- firefox
- foot
- fprintd
- fzf
- git-delta
- github-cli
- gnome-clocks
- go
- go-md2man
- htop
- hypridle
- hyprlock
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprshot
- hyprshutdown
- imagemagick
- impala
- inotify-tools
- iwd
- jdk25-openjdk
- jq
- keyd
- lazygit
- linux-headers
- lsof
- ly
- man-db
- man-pages
- maven
- mpc
- mpd
- mpv
- nautilus
- neovim
- nodejs
- noto-fonts-cjk
- noto-fonts-emoji
- noto-fonts-extra
- npm
- opencode
- os-prober
- pacman-contrib
- pavucontrol
- pipewire
- pipewire-audio
- pipewire-pulse
- pnpm
- poppler
- power-profiles-daemon
- python-gobject
- reflector
- resvg
- ripgrep
- rmpc
- satty
- sof-firmware
- stow
- tealdeer
- tmux
- tree-sitter-cli
- ttf-dejavu
- ttf-iosevka-nerd
- ttf-jetbrains-mono-nerd
- ttf-liberation
- ttf-nerd-fonts-symbols
- unzip
- vim
- waybar
- wget
- wikiman
- wireplumber
- wl-clipboard
- wofi
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xdg-desktop-portal-hyprland
- xdg-user-dirs
- yarn
- yazi
- zoxide
- zsh

[Back to Core/Extra Header](#coreextra)

</details>

### AUR

Packages that can only be installed from `AUR` repository.

- adobe-source-han-sans-kr-fonts
- adobe-source-han-serif-kr-fonts
- bun
- catppuccin-gtk-theme-mocha
- elephant-bluetooth
- elephant-calc
- elephant-clipboard
- elephant-symbols
- elephant-websearch
- fish
- localsend-bin
- starship
- toofan-bin
- ttf-d2coding-nerd
- ttf-google-sans-flex-variable
- vscodium-bin
- walker-bin
- wlogout

### Build from source

- brillo
- powerlevel10k
- tpm
- vim-plug
- yay
- zsh-autosuggeestion
- zsh-fast-syntax-highlighting
- zsh-history-substring-search
