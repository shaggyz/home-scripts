# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal dotfiles for macOS and GNU/Linux, deployed with GNU Stow. Each top-level directory is a
"package" whose contents mirror the layout of `$HOME` (e.g. `bash/.bash_profile` becomes
`~/.bash_profile`, `i3/.config/i3/config` becomes `~/.config/i3/config`). There is no build step —
this repo only holds configuration files and a handful of standalone shell scripts.

## Commands

Symlinking is done with `stow -t $HOME -v <package>` (unlink with `-D`, dry-run with `--no`), but
the `Makefile` wraps the common combinations:

```bash
make            # show available targets
make unix       # bash, nvim, tmux, wezterm, vim
make development # unix + neovide, intellij
make linux      # unix + dunst, i3, i3blocks, mycli, openbox, polybar, ranger, ttrv, urxvt, x11
make macos      # unix + nvim-macos (uses --adopt, see below)
make windows    # bash-wsl
```

There are no tests, linters, or CI — validate changes by running the relevant `stow` target and
checking the resulting symlinks/behavior, or by inspecting the config syntax (e.g. `nvim --headless`
for Lua changes, `bash -n` for shell scripts).

## Architecture notes

- **Package = stow unit.** Adding a new dotfile means either dropping it into an existing package
  at the path it should have under `$HOME`, or creating a new top-level directory for it and wiring
  it into the appropriate `Makefile` target.
- **`nvim-macos` is special.** Its `make` target uses `stow --adopt`, which pulls any pre-existing
  files at the target location *into* the stow package instead of overwriting them. In practice
  `nvim-macos/.local` fills up with machine-local runtime state (plugin installs, logs, shada,
  history) that must stay untracked — it's covered by `.gitignore`. The only files from that tree
  that are intentionally committed are the compiled Tree-sitter parsers under
  `nvim-macos/.local/share/nvim/plugged/nvim-treesitter/parser/*.so`; everything else there is
  noise and should not be `git add`-ed.
- **nvim config** (`nvim/.config/nvim/`) is the largest package: `init.lua` loads modules from
  `lua/` (`plugins.lua`, `plugconfig.lua`, `keybindings.lua`, `editor.lua`, `dap.lua`,
  `neovide.lua`), with colorschemes under `lua/syntax/` and `colors/`. Tree-sitter query overrides
  live in `nvim/.config/nvim/queries/<language>/`.
- **`bin/`** holds standalone scripts meant to go on `$PATH` (currently `md2pdf`, a
  pandoc/tectonic wrapper); treat it as a package like any other (symlinks `bin/foo` to
  `~/bin/foo` or similar, wire into the right `make` target if it should ship by platform).
