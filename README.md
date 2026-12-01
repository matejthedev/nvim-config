# nvim-config

My [NvChad](https://github.com/NvChad/NvChad) (v2.5) setup, based on the NvChad starter.
Runs in Ghostty, with herdr. Needs Neovim 0.11+ (uses `vim.lsp.config`).

## New machine

```sh
git clone git@github.com:matejthedev/nvim-config.git ~/.config/nvim
~/.config/nvim/bootstrap.sh
```

The script installs brew packages, Go tools (`goimports`, `gopls`, `staticcheck`),
Ghostty + Nerd Font, copies `extras/ghostty/config` and `extras/herdr/config.toml`
into place, then syncs plugins and installs Mason tools.

## Notes
- Format on save via conform (`stylua` for Lua, `goimports` for Go).
- gopls runs with `staticcheck` and extra analyses.
- Plugin versions are pinned in `lazy-lock.json`.

Credits: NvChad starter, LazyVim starter.
