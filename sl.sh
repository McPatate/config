#! /bin/bash

mkdir -p ~/.config
mkdir -p ~/.config/Code/User
mkdir -p ~/.config/k9s/skins

export CONFIG_HOME=$HOME/Documents/config

# Platform independant
ln -s $CONFIG_HOME/alacritty ~/.config/alacritty
ln -s $CONFIG_HOME/bat ~/.config/bat
ln -s $CONFIG_HOME/gpg-agent.conf ~/.gnupg/gpg-agent.conf
ln -s $CONFIG_HOME/lazygit ~/.config/lazygit
ln -s $CONFIG_HOME/lsd $HOME/.config/lsd
ln -s $CONFIG_HOME/nvim ~/.config/nvim
ln -s $CONFIG_HOME/starship/starship.toml ~/.config/starship.toml
ln -s $CONFIG_HOME/tmux.conf ~/.tmux.conf
ln -s $CONFIG_HOME/zsh/.zshrc ~/.zshrc

# Mac
rm ~/Library/Application\ Support/Code/User/settings.json
rm ~/Library/Application\ Support/Code/User/keybindings.json
ln -s $CONFIG_HOME/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json
ln -s $CONFIG_HOME/vscode/keybindings.json ~/Library/Application\ Support/Code/User/keybindings.json
# defaults write -g KeyRepeat -int 1
# defaults write -g InitialKeyRepeat -int 10
ln -s $CONFIG_HOME/git/.gitconfig-mac $HOME/.gitconfig
ln -s $CONFIG_HOME/k9s/config.yaml ~/Library/Application\ Support/k9s/config.yaml
ln -s $CONFIG_HOME/k9s/mocha.yaml ~/Library/Application\ Support/k9s/skins/mocha.yaml
ln -s $CONFIG_HOME/k9s/latte.yaml ~/Library/Application\ Support/k9s/skins/latte.yaml
ln -s $CONFIG_HOME/lazygit/config.yml $HOME/Library/Application\ Support/lazygit/config.yml

# Linux
# ln -s $CONFIG_HOME/lazygit/config.yml $HOME/.config/lazygit/config.yml
# ln -s $CONFIG_HOME/k9s/config.yaml $HOME/.config/k9s/config.yaml
# ln -s $CONFIG_HOME/k9s/mocha.yml $HOME/.config/k9s/skins/mocha.yml
# ln -s $CONFIG_HOME/k9s/latte.yml $HOME/.config/k9s/skins/latte.yml
# rm $CONFIG_HOME/.config/Code/User/keybindings.json
# rm $CONFIG_HOME/.config/Code/User/settings.json
# ln -s $CONFIG_HOME/vscode/keybindings.json $HOME/.config/Code/User/keybindings.json
# ln -s $CONFIG_HOME/vscode/settings.json $HOME/.config/Code/User/settings.json
# ln -s $CONFIG_HOME/git/.gitconfig-linux $HOME/.gitconfig

# Linux - switch light and dark
# sudo ln -s $CONFIG_HOME/systemd $HOME/.config/systemd
# loginctl enable-linger $USER
# the script's dependencies are installed by uv (see the service's ExecStart)
# systemctl --user enable switch_light_dark.service
# systemctl --user start switch_light_dark.service
