#!/bin/bash
# dar permisos de ejecucion
# chmod +x setup.sh

set -e

# Update
sudo apt update && sudo apt upgrade -y

# Essentials
sudo apt install -y \
  build-essential \
  curl \
  wget \
  unzip \
  zip \
  git \
  fzf \
  ripgrep \
  fd-find \
  xclip \
  wl-clipboard \
  jq \
  tree \
  htop \
  btop \
  zsh \
  tmux \
  gcc \
  make \
  cmake \
  python3 \
  python3-pip \
  python3-venv \
  openjdk-21-jdk

# fd
if ! command -v fd &>/dev/null; then
  sudo ln -s $(which fdfind) /usr/local/bin/fd
fi

# Node NVM
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

export NVM_DIR="$HOME/.nvm"
source "$NVM_DIR/nvm.sh"

nvm install --lts
nvm use --lts

# Neo vim provider npm
npm install -g neovim

# py provider
pip3 install --user pynvim

# lazy git
LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')

curl -Lo lazygit.tar.gz \
  "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"

tar xf lazygit.tar.gz lazygit

sudo install lazygit -D -t /usr/local/bin/
npm install -g tree-sitter-cli

# eza mejor que ls
sudo apt install -y gpg
sudo mkdir -p /etc/apt/keyrings
wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc | sudo gpg --dearmor -o /etc/apt/keyrings/gierens.gpg
echo "deb [signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de stable main" | sudo tee /etc/apt/sources.list.d/gierens.list
sudo chmod 644 /etc/apt/keyrings/gierens.gpg /etc/apt/sources.list.d/gierens.list
sudo apt update
sudo apt install -y eza

echo 'alias ls="eza --icons"' >>~/.zshrc
echo 'alias ll="eza -lah --icons"' >>~/.zshrc

# bat mejor que cat
sudo apt install -y bat

# zoxide navegacion mejor que cd
curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
echo 'export PATH="$HOME/.local/bin:$PATH"' >>~/.zshrc
echo 'eval "$(zoxide init zsh)"' >>~/.zshrc

# uso z proyecto

# Tmux plugin manager
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
tmux source-file ~/.tmux.conf || true
chmod +x ~/dotfiles/setup.sh

# Oh my zsh
RUNZSH=no CHSH=no sh -c \
  "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Power Level10k
git clone --depth=1 \
  https://github.com/romkatv/powerlevel10k.git \
  ~/powerlevel10k

echo 'source ~/powerlevel10k/powerlevel10k.zsh-theme' >>~/.zshrc

# Workspace
mkdir -p ~/projects
mkdir -p ~/workspace
mkdir -p ~/scripts

# symlinks
ln -sf ~/dotfiles/tmux/.tmux.conf ~/.tmux.conf
ln -sf ~/dotfiles/zsh/.zshrc ~/.zshrc
mkdir -p ~/.config
ln -sf ~/dotfiles/nvim ~/.config/nvim
