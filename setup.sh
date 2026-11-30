#!/usr/bin/env bash
# Sets up this Neovim config on a new machine. Safe to re-run.
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target="$HOME/.config/nvim"

# --- symlink ~/.config/nvim -> this repo -------------------------------------
if [ -L "$target" ] && [ "$(readlink "$target")" = "$repo_dir" ]; then
	echo "✓ $target already links to $repo_dir"
else
	if [ -e "$target" ] || [ -L "$target" ]; then
		backup="$target.bak.$(date +%Y%m%d%H%M%S)"
		mv "$target" "$backup"
		echo "• moved existing $target to $backup"
	fi
	mkdir -p "$(dirname "$target")"
	ln -s "$repo_dir" "$target"
	echo "✓ linked $target -> $repo_dir"
fi

# --- check dependencies -------------------------------------------------------
# command:brew-package
deps=(
	"nvim:neovim"
	"git:git"
	"rg:ripgrep"
	"tree-sitter:tree-sitter-cli"
	"stylua:stylua"
	"node:node"
)

missing=()
for dep in "${deps[@]}"; do
	cmd="${dep%%:*}"
	pkg="${dep##*:}"
	if command -v "$cmd" >/dev/null 2>&1; then
		echo "✓ $cmd"
	else
		echo "✗ $cmd not found"
		missing+=("$pkg")
	fi
done

# --- install plugins at the versions pinned in lazy-lock.json ----------------
if command -v nvim >/dev/null 2>&1; then
	echo "• restoring plugins from lazy-lock.json..."
	nvim --headless "+Lazy! restore" +qa
	echo "✓ plugins restored"
else
	echo "• skipping plugin install until nvim is installed"
fi

if [ ${#missing[@]} -gt 0 ]; then
	echo
	echo "Missing dependencies. Install with:"
	echo "  brew install ${missing[*]}"
	exit 1
fi

echo
echo "Done. See README.md for the remaining manual steps."
