# new-nvim-config

## Configuration decisions

### Editor options

- Insert-mode Tab and Backspace follow the buffer's `shiftwidth`. The
  configuration defaults to four spaces, and projects can set their own width
  through EditorConfig.
- Native diff uses word-level highlights and line matching for hunks of up to
  60 lines. Other diff settings follow Neovim's defaults.
- `display = "truncate"` places the truncation marker at the start of the
  final screen line.

### Appearance

- Graphite uses an opaque `#101112` editor background and muted diff
  colors. It loads before plugins so lualine can pick up the palette.
- Floating windows that inherit Neovim's border style use rounded corners.
- Snacks shows indent guides and the current scope without animation.
  Scrolling uses Neovim's native behavior.

### Keymaps

- `Space .` switches to the alternate buffer, including unnamed buffers.
  Use Neovim's built-in `[b` and `]b` to cycle through buffers.
- Visual `p` uses native `P` to replace the selection and preserve the
  paste register. Visual indent and block-move mappings apply only in
  Visual mode, leaving Select mode available for snippets.
- Use native `q` for macro recording and `q:`, `q/`, and `q?` for history.
- Use native `Ctrl-W h/j/k/l` to move between Neovim windows.

### Autocommands

- Check for external file changes on file-buffer entry, focus gain,
  terminal-mode exit, and terminal job completion.
- Python uses Neovim's built-in indentation and Tree-sitter highlighting.
- Tree-sitter starts highlighting when a parser is available. A file can still
  open while its parser is being installed.

### File navigation and search

- `Space f f` lists files with ripgrep, including hidden files and files
  reached through symlinks, subject to ignore rules. It excludes `.git`.
- `Space f g` searches literal text, including patterns that start with a
  dash. Each match includes its line and column.
- `-` opens the parent directory in Oil, and `Space o f` opens it in a
  floating window. Within Oil, `Space o r` refreshes the listing and
  `Ctrl-R` redoes an edit.

### LSP keymaps

- `gd`, `gri`, and `grr` open fzf-lua for definitions, implementations,
  and references. The picker loads when invoked.
- Use native `K` for hover, Insert-mode `Ctrl-S` for signature help, and
  `[d` and `]d` for diagnostic jumps. Insert-mode `Ctrl-K` is an extra
  signature-help shortcut, and `Space d` opens the diagnostic float.

### Completion

- `Tab` and `Shift-Tab` jump between snippet placeholders first and
  otherwise move the completion selection without changing buffer text.
- `Ctrl-Y` accepts a completion. Enter inserts a newline.

### Formatting

- Use `Space c f` to format a buffer or a characterwise or linewise
  selection. `gq` also uses Conform. Formatting runs on request and uses
  LSP formatting when no configured external formatter is available.

### Git diffs

- `Space h d` opens Neovim's native diff against the Git index through
  Gitsigns.
- Counts work with `[c` and `]c` in both ordinary buffers and native diffs.

### Startup and plugin loading

- Keep lazy.nvim and the current plugin pins. Register editor autocommands
  before loading plugins so they can handle early events.
- Keep Flatten eager for nested Neovim invocations. Which-key and
  nvim-surround load on `VeryLazy`.
- A failed lazy.nvim clone prints the error and exits immediately in headless
  startup.
