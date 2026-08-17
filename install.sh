#!/bin/bash

cp -R .editorconfig ~/.editorconfig
cp git/.gitconfig ~/.gitconfig
cp .aliases ~/.aliases
cp .exports ~/.exports
cp .profile ~/.profile

# Neovim configuration installation
mkdir -p ~/.config/nvim
cp nvim/init.lua ~/.config/nvim/init.lua

for feature in tmux zsh; do
  pushd $feature
  ./install.sh
  popd
done
