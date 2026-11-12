#!/usr/bin/env bash
# Symlink dotfiles from this repo into their expected locations.
# Existing files are backed up with a .bak suffix before linking.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ]; then
    rm "$dest"
  elif [ -e "$dest" ]; then
    echo "Backing up $dest -> $dest.bak"
    mv "$dest" "$dest.bak"
  fi
  ln -s "$src" "$dest"
  echo "Linked $dest -> $src"
}

# Helix
for f in config.toml languages.toml themes; do
  link "$DOTFILES/helix/$f" "$HOME/.config/helix/$f"
done
