#!/bin/bash
# Mini Project 01: Timestamped Directory Backup
# Usage: ./04-backup.sh <source_dir> [destination_dir]

source_dir="$1"
dest_root="${2:-./backups}"

if [ -z "$source_dir" ]; then
    echo "Usage: $0 <source_dir> [destination_dir]"
    exit 1
fi

if [ ! -d "$source_dir" ]; then
    echo "Error: Directory '$source_dir' does not exist."
    exit 1
fi

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
dir_name=$(basename "$source_dir")
backup_path="$dest_root/${dir_name}_${timestamp}"

mkdir -p "$dest_root"
cp -r "$source_dir" "$backup_path"

echo "Backup completed successfully: $backup_path"
