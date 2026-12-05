# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with Rex configuration in this repository.

## Rex Configuration Overview

Rex is a terminal app with sessions, tabs (windows) and panes (blocks), controlled with the `rex` CLI. Its config is a Lua file. This configuration ports the keybindings from `tmux/` and `herdr/` so all three tools share the `ctrl+space` prefix.

## Files

- `init.lua`: Main configuration, deployed to `~/.config/rex/init.lua`
- `README.md`: Human-facing setup instructions and keybinding tables

## Key Configuration Features

Bindings use `rex.bind(keys, action, opts)`. A prefix chord is written as `"ctrl+space>key"`.

- **Prefix passthrough**: `prefix ctrl+space` sends `ctrl+space` to the pane
- **Pane focus**: `prefix h/j/k/l`, `prefix left/right`, `alt+up/down`
- **Tabs**: `shift+left/right` and `alt+shift+h/l`
- **Sessions**: `prefix up/down`
- **Splits**: `prefix |` (right), `prefix -` (down)
- **Sidebar**: `prefix m`
- **Zoom**: `prefix z` toggles `pane.zoom` (Rex default `shift+cmd+enter` still works)

## Common Development Tasks

### Apply Configuration
```bash
mkdir -p ~/.config/rex
cp rex/init.lua ~/.config/rex/init.lua
# or symlink so edits stay in the repo
ln -sf "$(pwd)/rex/init.lua" ~/.config/rex/init.lua
```

### Rex documentation
Run `rex skill show` or `rex --help` for the CLI guide and available actions.

## Guidance for Claude Code

- Read `init.lua` before modifying it; keep the grouping comments that say which tool each binding came from.
- Keep the prefix and split bindings aligned with `tmux/tmux.conf` and `herdr/config.toml`.
- Only use action names that Rex supports; do not invent actions.
- Do not track `~/Library/Application Support/rex/`; it holds machine-specific runtime state.
- When changing bindings, update the tables in `README.md`, this file, and the Rex section of the root `CLAUDE.md`.
