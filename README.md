# dotfiles

My personal configuration files.

## Contents

- `helix/` — [Helix](https://helix-editor.com) editor config (`config.toml`, `languages.toml`, `themes/`)
- `vim/` — Vim config (`.vimrc`)
- `fish/` — fish shell config (`config.fish`, `conf.d/mono.fish` monochrome theme)

## Install

```bash
git clone https://github.com/desmondhume/dotfiles.git ~/Dev/dotfiles
~/Dev/dotfiles/install.sh              # every tool
~/Dev/dotfiles/install.sh helix        # just the named ones
```

Each tool folder has its own `install.sh` that symlinks its files into place, backing up anything already there with a `.bak` suffix. The root `install.sh` runs them. Shared helpers live in `lib.sh`.

To add a tool, create `<tool>/` with its files and an `install.sh` that sources `../lib.sh` and calls `link <source> <destination>`.

Helix's `runtime/` directory (fetched grammars) is not tracked — rebuild it with `hx --grammar fetch && hx --grammar build`.
