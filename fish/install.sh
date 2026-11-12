#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$HERE/../lib.sh"

for f in config.fish functions conf.d completions; do
  [ -e "$HERE/$f" ] && link "$HERE/$f" "$HOME/.config/fish/$f"
done
