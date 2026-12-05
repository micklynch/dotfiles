# Rex

Rex is a terminal app with sessions, tabs and panes, controlled with the `rex` CLI. This directory holds my config. The keybindings are migrated from my tmux and Herdr setups, so the same muscle memory works in all three.

## Apply the config

```bash
mkdir -p ~/.config/rex
cp rex/init.lua ~/.config/rex/init.lua
# or symlink so edits stay in the repo
ln -sf "$(pwd)/rex/init.lua" ~/.config/rex/init.lua
```

Restart Rex to pick up changes.

## Keybindings (`init.lua`)

Prefix is `ctrl+space`, matching tmux and Herdr.

### From tmux

| Keys | Action |
|---|---|
| `prefix ctrl+space` | Send `ctrl+space` to the pane |
| `prefix h/j/k/l` | Focus pane left / down / up / right |
| `prefix left/right` | Focus pane left / right |
| `alt+up` / `alt+down` | Focus pane up / down |
| `alt+shift+h` / `alt+shift+l` | Previous / next tab |

### From Herdr

| Keys | Action |
|---|---|
| `shift+left` / `shift+right` | Previous / next tab |
| `prefix up` / `prefix down` | Previous / next session |
| `prefix \|` | Split right |
| `prefix -` | Split down |
| `prefix m` | Toggle sidebar |

### Other

| Keys | Action |
|---|---|
| `prefix z` | Zoom / unzoom the focused pane, like tmux (Rex default is `shift+cmd+enter`) |

## Not in this repo

`~/Library/Application Support/rex/` holds runtime state (server socket, host ID, SSH and terminal state). It is machine-specific and is not tracked.
