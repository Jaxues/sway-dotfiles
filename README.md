# sway-dotfiles
New dotfiles for my sway/wayland desktop

# Installation
1. Clone dotfiles from github into .dotfiles directory
2. Cd into directory and run "stow */"
3. Install all packages

## Setting up Zsh
1. Ensure Zsh and git are installed
2. In terminal run "sudo chsh -s $(which zsh)"
3. Open new terminal window. Plugins should install automatically and have plugins enabled

## Keyd Config
1. Ensure that keyd is installed
2. Copy keyd config into /etc/keyd/default.conf
3. Run "sudo systemctl enable --now keyd" to set default keyd behavior on startup.


