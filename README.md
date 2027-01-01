# Macstrap

Bootstrap for macOS.

---

## Prerequisite

### Install homebrew

- [brew.sh](https://brew.sh/)

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

After installing, add homebrew to PATH.

```sh
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

### Install git

```sh
brew install git
```

---

## Run

```sh
git clone https://github.com/unemotioned/bootstrap.git

cd bootstrap

git fetch origin
git worktree add ../macstrap -b macstrap origin/macstrap

./master
```

And enjoy the ride.
