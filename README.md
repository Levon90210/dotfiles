# Arch dotfiles

An opaque graphite Alacritty terminal, native Zsh, a manually started Zellij
workspace, and a greenfield Neovim configuration. Each directory is an app's
native configuration. Machine-specific data and generated state belong outside
the repository.

## Requirements

- Alacritty 0.17, Zsh 5.9, Zellij 0.46 (for the keybinding preset), and Neovim
  0.12. Open the trial from the KDE Wayland session.
- Alacritty uses JetBrainsMono Nerd Font Mono at 12 pt. Use Fontconfig to
  check the installed family before changing it.
- Neovim uses Git to fetch its locked fzf-lua revision on first launch.
  Install `fzf` for the picker, `fd` for file discovery, and `ripgrep` for
  live project search and native `:grep`.
- `clangd` (Arch package `clang`) and `pyright-langserver` (Arch package
  `pyright`) enable native LSP for C/C++ and Python when on `PATH`.
  On Wayland, `wl-clipboard` supplies the provider for the explicit `+`
  register.

## Palette

| Role | Value |
| --- | --- |
| Canvas | `#101112` |
| Raised surface | `#1C1E20` |
| Selection | `#394447` |
| Text | `#E0E1DE` |
| Muted text | `#8A8F91` |
| Focus or information | `#8DCAC2` |
| Warning or search | `#E1BE81` |
| Error | `#E89E9A` |

Alacritty defines ANSI colors for terminal programs. Zsh uses those ANSI
colors directly. Zellij owns its bar and pane colors. Neovim owns editor
highlights, including the foreground of selections and search results.

## Isolated trial

Run from the repo root in Bash or Zsh. The shell and editor use temporary
configuration and state roots for this run. The existing Alacritty window,
Zsh history, and Neovim profile stay available.

```sh
repo=$(pwd -P)
trial=$(mktemp -d)
mkdir -p "$trial/zsh" "$trial/config/zellij" "$trial/project" "$trial/sockets"
ln -s -- "$repo/zsh/.zshrc" "$trial/zsh/.zshrc"
ln -s -- "$repo/nvim" "$trial/config/nvim-graphite-trial"
cp -- "$repo/zellij/config.kdl" "$trial/config/zellij/config.kdl"
printf 'return "old_name"\n' > "$trial/project/main.lua"
printf 'return "old_name"\n' > "$trial/project/helper.lua"

zsh -fn "$repo/zsh/.zshrc"
env XDG_CONFIG_HOME="$trial/config" XDG_DATA_HOME="$trial/data" \
  XDG_STATE_HOME="$trial/state" XDG_CACHE_HOME="$trial/cache" \
  NVIM_APPNAME=nvim-graphite-trial NVIM_LOG_FILE="$trial/nvim.log" \
  nvim --headless -i NONE \
  -c 'lua assert(vim.g.colors_name == "graphite"); assert(vim.fn.exists(":FzfLua") == 2)' \
  -c 'if v:errmsg != "" | cquit | endif' -c 'qa!'

alacritty --config-file "$repo/alacritty/alacritty.toml" \
  --working-directory "$trial/project" \
  -e env ZDOTDIR="$trial/zsh" ZELLIJ_SOCKET_DIR="$trial/sockets" \
  XDG_CONFIG_HOME="$trial/config" XDG_DATA_HOME="$trial/data" \
  XDG_STATE_HOME="$trial/state" XDG_CACHE_HOME="$trial/cache" \
  NVIM_APPNAME=nvim-graphite-trial NVIM_LOG_FILE="$trial/nvim.log" \
  zsh -i
```

In the trial window:

1. Check color and glyphs. Run `print -r -- "$TERM $COLORTERM"` to check the
   terminal type and true-color setting.
2. Enter a recognizable command, then use `Ctrl-R` to find it. Press Tab
   after a partial file path to check completion. Run `false` and check
   that the prompt shows its exit status.
3. If Zellij is installed, start a uniquely named project session.

   ```zsh
   zellij --config-dir "$XDG_CONFIG_HOME/zellij" setup --check
   zellij --config-dir "$XDG_CONFIG_HOME/zellij" --session "graphite-trial-$$"
   ```

   Press Escape to dismiss the initial desktop integration offer. If you
   open the keybinding setup, keep Unlock First and save to the temporary
   config with `Ctrl-a`. Verify that editing keys reach the shell and editor. Try
   `Ctrl-g p n` for a pane, `Ctrl-g t n` for a tab, and `Ctrl-g o d`
   to detach. Use `zellij attach "graphite-trial-$$"` from the same outer
   shell to reattach. Compare the default preset in a separately named
   session with `options --keybinds-preset default`. Close the test panes
   and session when finished.
4. Run `nvim main.lua`. Use `/old_name` in the current buffer, `Space f`
   to fuzzy-find `helper.lua` with a preview, and `Space g` for live text
   search in the working directory. Use `:grep! old_name` to collect
   every match in quickfix. Open it with `:copen` and step through it
   with `:cnext` and `:cprev`. Apply a fixture-only change with
   `:cfdo %s/old_name/new_name/g | update`. Quickfix also works with
   build or test locations when their output can be parsed by Neovim.
   Inside Zellij, use `Space g` from Normal mode to open live grep.
   `Ctrl-g` belongs to Zellij in that session.
5. In Zsh, run `printf %s graphite-shell | wl-copy`. In Neovim, press
   `"+p` in Normal mode and check that `graphite-shell` appears. Replace
   it with `graphite-editor` on its own line and yank that line with
   `"+yy`. In Zsh, run `wl-paste` and check that it prints
   `graphite-editor`. Use a disposable buffer and skip this check if you
   want to retain the current desktop clipboard contents.
6. Repeat the shortcut checks inside Zellij. After running
   `print graphite-history` in Zsh, `Ctrl-R` should show Zsh's history
   search prompt and find that command. In Neovim, `Space f` should
   open a file list with a preview, and `Space g` should show live grep
   results as you type.

## Language tooling

Use `:checkhealth vim.lsp` to confirm the expected server attached. Try
`K` for hover, `Ctrl-]` for a definition through Neovim's tag mechanism,
`grr` for references, and `Ctrl-x Ctrl-o` for completion in Insert mode.

- **C/C++** — clangd reads project compile flags from
  `compile_commands.json`. A CMake project can produce one with
  `cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON`. For other
  build systems, use the project's compilation database.
- **Python** — Pyright uses project-level settings such as
  `pyrightconfig.json` or `[tool.pyright]` in `pyproject.toml`.
  Start the editor in the intended project environment.

## Deployment and rollback

After trial and cutover approval, place the repo at its permanent location
before creating links. Use one app at a time.

| Repo target | Destination |
| --- | --- |
| `alacritty/` | `${XDG_CONFIG_HOME:-$HOME/.config}/alacritty` |
| `zsh/.zshrc` | `$HOME/.zshrc` on this host |
| `zellij/` | `$HOME/.config/zellij` on this host |
| `nvim/` | `${XDG_CONFIG_HOME:-$HOME/.config}/nvim` |

For each app, pick an unused sibling backup path. Move any existing file,
directory, or symlink at the destination to that backup with `mv -T`.
This also preserves the existing Alacritty checkout and its Git history.
Link the absolute repo target with `ln -sT -- "$target" "$destination"`
and verify the app from a fresh launch. If link creation fails, restore
the backup before continuing.

Before switching Neovim, close its existing sessions and back up its
`nvim` subdirectories under the XDG data, state, and cache roots as well.
Their defaults are `~/.local/share`, `~/.local/state`, and `~/.cache`.
The first launch with the deployed config should create fresh runtime
directories.

To roll back, confirm with `readlink` that the destination points to the
expected repo target, remove that symlink with `unlink`, and move the
backup back if there was one. For Neovim, also move its newly created
runtime directories aside and restore the previous ones. Package updates
follow the separately approved Arch full-upgrade path.
