#!/bin/bash

set -euo pipefail

SRC="$HOME/testidata"
DEST="$HOME/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
FILE="$DEST/backup_$DATE.tar.gz"

mkdir -p "$DEST"
tar -czf "$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"
echo "$(date '+%F %T') Varmuuskopio luotu: $FILE"

find "$DEST" -name 'backup_*.tar.gz' -mtime +7 -delete
