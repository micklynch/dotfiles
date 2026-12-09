# Yazi

[Yazi](https://yazi-rs.github.io) is a fast terminal file manager written in Rust. This directory holds my setup.

## Install Yazi

```bash
brew install yazi
# optional preview helpers
brew install ffmpeg sevenzip jq poppler fd ripgrep fzf zoxide resvg imagemagick font-symbols-only-nerd-font
```

Verify with `yazi --version`.

## What's here

| File | Purpose |
|---|---|
| `yazi.zsh` | `y` shell wrapper: opens Yazi and `cd`s your shell to Yazi's directory on quit |
| `flavors/` | Placeholder for Yazi flavors (themes); deployed to `~/.config/yazi/flavors/` |

I run Yazi on its defaults, so there's no `yazi.toml`, `keymap.toml` or `theme.toml` yet. Add them here when you customize; Yazi reads them from `~/.config/yazi/`.

## Apply the config

```bash
# shell wrapper: add to ~/.zshrc
source ~/.dotfiles/yazi/yazi.zsh

# config directory (for flavors and any future toml files)
mkdir -p ~/.config/yazi
ln -sfn ~/.dotfiles/yazi/flavors ~/.config/yazi/flavors
```

## Usage

- `y`: launch Yazi; quitting with `q` changes the shell to the current Yazi directory
- `Q` inside Yazi: quit without changing directory
