# Neovim configuration

## Scope and compatibility

- This repository contains a personal, daily-use Neovim configuration. Prioritize reliable startup, predictable editing behavior, and maintainability.
- Support Neovim 0.12 or later, maintaining compatibility with stable and nightly builds where practical. Avoid nightly-only APIs unless explicitly approved. Linux (Arch and Ubuntu), standalone terminal sessions, and Zellij are the supported environments. Other platforms are not required.
- Preserve language tooling for C, C++, Python, Lua, Rust, and Haskell. Verify affected languages and broaden coverage for changes to shared tooling.

## Architecture and conventions

- `init.lua` defines leaders and startup order. `lua/config/` contains editor-wide options, keymaps, bootstrap code, and autocommands. `lua/plugins/` contains feature-oriented lazy.nvim specifications.
- Keep plugin-specific behavior with the owning integration where practical. Use buffer-local, attachment-dependent callbacks for appropriate language-specific mappings. Consider plugin dependencies, startup order, lazy loading, and capability availability.
- Give new or changed mappings meaningful `desc` fields. Follow the surrounding Lua formatting style until a repository-wide standard is established; keep mass formatting separate from functional changes.

## Dependencies and provisioning

- Manage plugins through lazy.nvim and track resolved revisions in `lazy-lock.json`. Preserve unrelated pins; review spec and lockfile changes together. Use `:Lazy restore` in an isolated test profile when restoring pinned versions.
- Use Mason for supported language servers and formatters where appropriate, and system- or project-managed tools when preferable. Avoid duplicate installations and check executable resolution inside Neovim. Do not assume that a configured formatter is installed.
- Use `rg` for file searching and preserve intended search semantics. Do not reintroduce a hard dependency on `fd` without approval.
- Check the relevant pinned plugin documentation and actual Neovim version before changing APIs. Plugin pins alone do not pin the editor, parser binaries, language servers, or formatters.

## Behavioral contracts

Preserve these behaviors unless a task explicitly changes them or a conflict requires a user decision:

- Space is both leader and local leader. Enter inserts a newline rather than accepting completion; `<C-y>` accepts completion.
- Formatting is manual, not on save. Preserve `<leader>cf`, `gq` integration, and LSP formatting fallback where supported.
- Diagnostics use signs and underlines without virtual text. clangd obtains language standards from project compile commands rather than imposing a universal C/C++ standard.
- Grep is literal by default. Keep document and workspace symbol pickers distinct (`<leader>fs` and `<leader>fS`).
- Preserve system clipboard integration and established keybinding muscle memory. Check ownership across core mappings, plugins, terminals, and Zellij before changing bindings.
- Maintain standalone terminal and Zellij workflows. tmux is no longer a supported target; identify and remove obsolete tmux-specific integration as part of an explicitly scoped migration. Do not assume a plugin is unnecessary solely because it previously integrated with tmux.
- Colorschemes, visual implementations, and plugin choices are replaceable; preserve unrelated appearance and behavior rather than treating any current theme as a permanent requirement.

## Development and verification

- This configuration may be the user's live editor setup. Use isolated worktree or cloud profiles for runtime tests that may install plugins, parsers, servers, or write editor state. Verify that the selected checkout's configuration and lockfile are actually loaded. Do not alter the daily-use installation during tests.
- Use the configured Codex worktree actions or cloud smoke test when available. If unavailable, establish an isolated equivalent. Do not assume machine-specific executable paths or environment availability. Allow ordinary temporary, cache, and state writes; do not modify unrelated repository files or the daily-use profile.
- For Lua changes, check syntax; for repository changes, run `git diff --check`. For startup or plugin changes, run an isolated startup smoke test. For dependency changes, verify resolved plugin revisions against the intended lockfile.
- Select additional checks according to the affected subsystem:
  - Tree-sitter: cold and warm startup, missing-parser behavior, parser availability, and representative highlighting/indentation.
  - LSP: actual server attachment, relevant capabilities, and representative language/project fixtures (including compile commands for clangd when relevant).
  - Completion: real completion and acceptance behavior; check mapping ownership and signature help when affected.
  - Formatting: format representative buffers, verify formatter selection, and check missing-tool/error behavior.
  - Keymaps and terminal integration: verify effective mappings and relevant interactive standalone/Zellij behavior where available.
  - UI: verify startup and visually check affected behavior where practical.
- Startup tests do not establish full functional correctness; asynchronous installations may still be running. Disclose untested behavior and environment differences. Keep smoke-test expectations aligned with intentional configuration changes.

## Code Review Rules

- Prioritize first-run failures, compatibility regressions, plugin loading/order problems, unavailable dependencies, incorrect capability assumptions, keybinding conflicts, and changes to intentional editor behavior.
- Inspect effective runtime behavior and pinned upstream APIs where relevant, not just Lua syntax. Watch for asynchronous setup races, buffer-local mapping conflicts, and tests that accidentally exercise the everyday configuration instead of the reviewed checkout.
- Distinguish actual defects from aesthetic preferences and optional startup optimizations. Do not require unrelated plugin updates, formatting changes, or architectural rewrites.
