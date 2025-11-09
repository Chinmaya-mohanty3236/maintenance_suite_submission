#!/bin/bash
# Author: Chinmaya Kumar Mohanty
# Capstone Project - Assignment 5 (Linux)
# backup.sh - automated backup script
# Usage: ./backup.sh [source_directory] [destination_directory]
# Defaults: source=$HOME/Documents, destination=$HOME/backup

set -euo pipefail

SRC="${1:-$HOME/Documents}"
DEST="${2:-$HOME/backup}"
DATE="$(date +'%Y-%m-%d_%H-%M-%S')"
FILENAME="backup_${DATE}.tar.gz"

mkdir -p "$DEST"

echo "Backing up $SRC -> $DEST/$FILENAME"
# Use tar with gzip compression
tar --warning=no-file-changed -czf "$DEST/$FILENAME" -C "$(dirname "$SRC")" "$(basename "$SRC")"

echo "Backup completed: $DEST/$FILENAME"
