#!/bin/bash
src="/home/user/documents"
dest="/backup"
backup_name="backup_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$dest/$backup_name" "$src"
echo "Backup of $src completed successfully at $dest/$backup_name"
