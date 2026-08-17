#!/bin/bash

# Install oh-my-zsh if not already installed
if [ ! -d ~/.oh-my-zsh ]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Set custom directory
ZSH_CUSTOM=${ZSH_CUSTOM:-~/.oh-my-zsh/custom}

# Install or update Powerlevel10k
if [ ! -d $ZSH_CUSTOM/themes/powerlevel10k ]; then
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git $ZSH_CUSTOM/themes/powerlevel10k
else
  git -C $ZSH_CUSTOM/themes/powerlevel10k pull
fi

# Install or update zsh-autosuggestions
if [ ! -d $ZSH_CUSTOM/plugins/zsh-autosuggestions ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions $ZSH_CUSTOM/plugins/zsh-autosuggestions
  chmod -R 755 $ZSH_CUSTOM/plugins/zsh-autosuggestions
else
  git -C $ZSH_CUSTOM/plugins/zsh-autosuggestions pull
fi

# Install zsh-syntax-highlighting (Great modern plugin addition)
if [ ! -d $ZSH_CUSTOM/plugins/zsh-syntax-highlighting ]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git $ZSH_CUSTOM/plugins/zsh-syntax-highlighting
else
  git -C $ZSH_CUSTOM/plugins/zsh-syntax-highlighting pull
fi

backup_and_copy .zshrc ~/.zshrc
backup_and_copy .p10k.zsh ~/.p10k.zsh
