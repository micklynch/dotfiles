# Yazi shell wrapper: launch yazi with `y`, and on quit (q) cd the shell
# into the directory yazi was in. Use Q to quit without changing directory.
# Source from ~/.zshrc:  source ~/.dotfiles/yazi/yazi.zsh
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}
