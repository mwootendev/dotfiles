#!/bin/bash

# Create a backup directory with a timestamp
export BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "Backing up existing configurations to $BACKUP_DIR"

backup_file() {
    local target="$1"
    if [ -e "$target" ] || [ -L "$target" ]; then
        # Target could be a file or a directory
        # Find relative path from HOME
        local rel_path="${target#$HOME/}"
        if [ "$rel_path" != "$target" ]; then
            # Inside home directory
            local target_dir=$(dirname "$rel_path")
            if [ "$target_dir" = "." ]; then
                # Root of home dir
                cp -R "$target" "$BACKUP_DIR/"
            else
                mkdir -p "$BACKUP_DIR/$target_dir"
                cp -R "$target" "$BACKUP_DIR/$target_dir/"
            fi
        else
            # Outside home dir, just copy directly to backup root
            cp -R "$target" "$BACKUP_DIR/"
        fi
    fi
}
export -f backup_file

backup_and_copy() {
    local src="$1"
    local dest="$2"
    backup_file "$dest"
    if [ -d "$src" ]; then
        cp -R "$src" "$dest"
    else
        cp "$src" "$dest"
    fi
}
export -f backup_and_copy

# Specific backups for Vim to Neovim migration
backup_file "$HOME/.vim"
backup_file "$HOME/.vimrc"

backup_and_copy .editorconfig ~/.editorconfig
backup_and_copy git/.gitconfig ~/.gitconfig
backup_and_copy .aliases ~/.aliases
backup_and_copy .exports ~/.exports
backup_and_copy .profile ~/.profile

# Neovim configuration installation
mkdir -p ~/.config/nvim
backup_and_copy nvim/init.lua ~/.config/nvim/init.lua

for feature in tmux zsh; do
  pushd $feature
  ./install.sh
  popd
done

echo "Installation complete. If you need to revert, run ./rollback.sh"
