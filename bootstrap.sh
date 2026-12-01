#!/usr/bin/env bash
# Bootstrap this NvChad setup (+ Ghostty and herdr configs) on a fresh macOS machine.
# Usage: git clone git@github.com:matejthedev/nvim-config.git ~/.config/nvim && ~/.config/nvim/bootstrap.sh
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh"; exit 1; }

echo "==> Brew packages"
brew install neovim ripgrep node go
brew install --cask ghostty font-jetbrains-mono-nerd-font

echo "==> Go tools (goimports is expected at ~/go/bin/goimports)"
go install golang.org/x/tools/cmd/goimports@latest
go install golang.org/x/tools/gopls@latest
go install honnef.co/go/tools/cmd/staticcheck@latest

echo "==> Ghostty config"
GHOSTTY_DIR="$HOME/Library/Application Support/com.mitchellh.ghostty"
mkdir -p "$GHOSTTY_DIR"
[ -f "$GHOSTTY_DIR/config" ] && cp "$GHOSTTY_DIR/config" "$GHOSTTY_DIR/config.bak"
cp "$DIR/extras/ghostty/config" "$GHOSTTY_DIR/config"

echo "==> herdr config (install herdr itself separately; binary lives in ~/.local/bin/herdr)"
mkdir -p "$HOME/.config/herdr"
[ -f "$HOME/.config/herdr/config.toml" ] || cp "$DIR/extras/herdr/config.toml" "$HOME/.config/herdr/config.toml"

echo "==> Neovim plugins + Mason tools"
nvim --headless "+Lazy! sync" +qa
nvim --headless "+MasonInstall gopls stylua css-lsp html-lsp lua-language-server rust-analyzer js-debug-adapter" +qa

echo "Done. Make sure ~/go/bin is on PATH if you want Go tools in the shell."
