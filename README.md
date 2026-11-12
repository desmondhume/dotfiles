# dotfiles

My personal configuration files.

## Contents

- `helix/` — [Helix](https://helix-editor.com) editor config (`config.toml`, `languages.toml`, `themes/`)
- `.vimrc` — Vim config (not linked by `install.sh` yet)

## Install

```bash
git clone https://github.com/desmondhume/dotfiles.git ~/Dev/dotfiles
~/Dev/dotfiles/install.sh
```

`install.sh` symlinks each file into place (e.g. `~/.config/helix/config.toml`), backing up anything already there with a `.bak` suffix.

Helix's `runtime/` directory (fetched grammars) is not tracked — rebuild it with `hx --grammar fetch && hx --grammar build`.
