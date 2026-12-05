-- Rex config migrated from tmux, Herdr and Ghostty.

-- tmux (~/.config/tmux/tmux.conf), prefix ctrl+space
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })
rex.bind("ctrl+space>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+space>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+space>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+space>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+space>left", "pane.focus", { direction = "left" })
rex.bind("ctrl+space>right", "pane.focus", { direction = "right" })
rex.bind("alt+up", "pane.focus", { direction = "up" })
rex.bind("alt+down", "pane.focus", { direction = "down" })
rex.bind("alt+shift+h", "client.tab.previous")
rex.bind("alt+shift+l", "client.tab.next")

-- Herdr (~/.config/herdr/config.toml), prefix ctrl+space
rex.bind("shift+left", "client.tab.previous")
rex.bind("shift+right", "client.tab.next")
rex.bind("ctrl+space>up", "session.previous")
rex.bind("ctrl+space>down", "session.next")
rex.bind("ctrl+space>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+space>-", "pane.split", { direction = "down" })
rex.bind("ctrl+space>m", "client.sidebar.toggle")

-- Pane zoom, prefix z like tmux (Rex default is shift+cmd+enter)
rex.bind("ctrl+space>z", "pane.zoom")
