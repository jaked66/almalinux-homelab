#!/bin/bash
set -euo pipefail

DB="testdb"
DEST="$HOME/pg_backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
FILE="$DEST/${DB}_$DATE.sql"

mkdir -p "$DEST"
cd /tmp
sudo -u postgres pg_dump "$DB" > "$FILE"
echo "$(date '+%F %T') Dump luotu: $FILE"

# Poista yli 7 paivaa vanhat dumpit
find "$DEST" -name "${DB}_*.sql" -mtime +7 -delete
