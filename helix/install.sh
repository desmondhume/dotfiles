#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$HERE/../lib.sh"

for f in config.toml languages.toml themes; do
  link "$HERE/$f" "$HOME/.config/helix/$f"
done
