#!/usr/bin/env bash
set -euo pipefail

log(){

echo "[$(date +%T)] $1"

}

source_dir="${1:-$HOME/devops-practice}"
backup_dir="$HOME/backups-learning"
timestamp="$(date +%Y%m%d-%H%M%S)"

if [ "${1:-}" = "-help" ]; then
	echo "Usage ./backup [folder-to-archieve]"
	exit 0

fi

if [ "$#" = 0 ] && [ ! -d "$source_dir" ]; then
	echo "Usage ./backup [folder-to-archieve]"
	exit 1
fi

if [ ! -d "$source_dir" ]; then
        echo "source dir not found"
        exit 1
fi


mkdir -p "$backup_dir"

archieve="$backup_dir/backup-$timestamp.tar.gz"
log "Backing up $source_dir"
tar -czf "$archieve" "$source_dir"
log "Done $archieve"

find "$backup_dir" -name "*.tar.gz" -mtime +7 -delete
count=0
for file in "$backup_dir"/*.tar.gz; do
        size=$(du -h "$file" | cut -f1)
	echo "$file" - "$size"
	countecho "Usage ./backup [folder-to-archieve]"+=1
done

echo "$count"
