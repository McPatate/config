# Mc's configuration

[Pimp my *nix](https://luc-sydney-georges.medium.com/pimp-my-nix-2e74b229a080)

A reference for setting up a new machine. Written for macOS; Linux notes are at the end.

## Installation

```sh
# Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install packages - edit file to remove / add packages
# entries with a tap prefix (e.g. hashicorp/tap/terraform) are tapped automatically
xargs brew install < homebrew_leaves

# fzf key bindings and completion (creates ~/.fzf.zsh, sourced by .zshrc)
$(brew --prefix)/opt/fzf/install

# terminal and font
brew install --cask alacritty font-inconsolata-lgc-nerd-font

# create symbolic links for config ; edit CONFIG_HOME and the platform sections first
chmod +x sl.sh
./sl.sh

# vscode remove applepressandhold
defaults write com.microsoft.VSCode ApplePressAndHoldEnabled -bool false
```

## Neovim

Plain [lazy.nvim](https://github.com/folke/lazy.nvim) config, needs Neovim >= 0.12.

```sh
# first start clones lazy.nvim and installs the plugins
nvim

# or headless
nvim --headless "+Lazy! sync" +qa
```

- Mason installs the language servers, formatters and debuggers on first start (`:Mason` to check).
- Mason builds its Python tools (ruff, ty, debugpy) with `python3 -m venv`; on Debian/Ubuntu that needs the `python3-venv` package.
- Parsers are built by nvim-treesitter, which needs a C compiler; the `tree-sitter` CLI comes from Mason.
- `rust-analyzer` comes from Mason; the rest of the Rust toolchain from [rustup](https://rustup.rs).
- `lazygit`, `rg`, `fd` and `fzf` must be on the `PATH`.
- Local plugins are looked up in `dev.path` (see `nvim/lua/config/lazy.lua`).

## Linux specifics

Use the Linux section of `sl.sh` (and `git/.gitconfig-linux`) instead of the Mac one.

### Light / dark switch

`switch_light_dark.py` runs as a systemd user service; see the last lines of `sl.sh` to enable it.
Both expect this repo at `~/Documents/config`.

### kube-fzf

```sh
git clone https://github.com/thecasualcoder/kube-fzf.git ~/.kube-fzf
sudo ln -s ~/.kube-fzf/findpod /usr/local/bin/findpod
sudo ln -s ~/.kube-fzf/execpod /usr/local/bin/execpod
sudo ln -s ~/.kube-fzf/tailpod /usr/local/bin/tailpod
sudo ln -s ~/.kube-fzf/describepod /usr/local/bin/describepod
sudo ln -s ~/.kube-fzf/pfpod /usr/local/bin/pfpod
sudo ln -s ~/.kube-fzf/kube-fzf.sh /usr/local/bin/kube-fzf.sh
```
