#!/usr/bin/env bash
# Run each tool's install script.
#   ./install.sh              # every folder that has an install.sh
#   ./install.sh helix vim    # only the named folders
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ $# -gt 0 ]; then
  tools=("$@")
else
  tools=()
  for script in "$DOTFILES"/*/install.sh; do
    tools+=("$(basename "$(dirname "$script")")")
  done
fi

for tool in "${tools[@]}"; do
  script="$DOTFILES/$tool/install.sh"
  if [ ! -f "$script" ]; then
    echo "No install script for '$tool'" >&2
    exit 1
  fi
  echo "==> $tool"
  bash "$script"
done
