#!/bin/bash

BACKUP_BASE="$HOME/.dotfiles_backup"

if [ ! -d "$BACKUP_BASE" ]; then
    echo "No backup directory found at $BACKUP_BASE."
    exit 1
fi

# Find the most recent backup directory
LATEST_BACKUP=$(ls -td "$BACKUP_BASE"/*/ 2>/dev/null | head -n 1)

if [ -z "$LATEST_BACKUP" ]; then
    echo "No backups found in $BACKUP_BASE."
    exit 1
fi

echo "Found most recent backup: $LATEST_BACKUP"
read -p "Are you sure you want to rollback to this backup? This will overwrite your current configuration. (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Rolling back..."

    # Use find to cleanly copy all backed-up files and directories (including hidden dotfiles)
    # back to their original locations in $HOME. The `cp -a` command ensures permissions
    # and directory structures are maintained.
    find "$LATEST_BACKUP" -mindepth 1 -maxdepth 1 -exec cp -a {} "$HOME/" \;

    echo "Rollback complete."
else
    echo "Rollback cancelled."
fi
