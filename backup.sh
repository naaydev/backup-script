#!/usr/bin/env bash

SOURCE_DIR="/var/www/html"
BACKUP_DIR="/backups"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="backup_$DATE.tar.gz"

echo "Creating backup of $SOURCE_DIR..."

mkdir -p $BACKUP_DIR

tar -czf "$BACKUP_DIR/$BACKUP_NAME" -C $(dirname $SOURCE_DIR) $(basename $SOURCE_DIR)

if [ $? -eq 0 ]; then
    echo "✓ Backup created: $BACKUP_NAME"
    
    find $BACKUP_DIR -name "backup_*.tar.gz" -mtime +7 -delete
    echo "✓ Old backups cleaned (older than 7 days)"
    
    SIZE=$(du -h "$BACKUP_DIR/$BACKUP_NAME" | cut -f1)
    echo "Size: $SIZE"
else
    echo "✗ Backup failed!"
    exit 1
fi