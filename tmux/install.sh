#!/bin/bash

backup_and_copy .tmux.conf ~/.tmux.conf
backup_and_copy .tmux.conf.local ~/.tmux.conf.local

if [ ! -d ~/.tmux/plugins/tpm ]; then
  git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
fi

if [ ! -d ~/.tmux/plugins/tmux-powerline ]; then
  git clone https://github.com/erikw/tmux-powerline.git ~/.tmux/plugins/tmux-powerline
fi

# Ensure mytheme.sh is copied if it exists and the powerline dir exists
if [ -d ~/.tmux/plugins/tmux-powerline/themes/ ] && [ -f mytheme.sh ]; then
  cp mytheme.sh ~/.tmux/plugins/tmux-powerline/themes/
fi
