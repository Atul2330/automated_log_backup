#!/bin/bash

echo "*******************************"
echo "*      Daily Log Backup       *"
echo "*******************************"

# Backup Dir
Backup_Dir=./log_backups

# Log Source Dir
Log_Dir=/var/log

# Current Date
Date=$(date +%Y-%m-%d_%H-%M)

# Retention period in date
Retention=7

# BackUp Log File
Backup_Log=$Backup_Dir/backup.log

# Create backup dir if not exist
mkdir -p $Backup_Dir

#BackUp filename
backup_File=$Backup_Dir/log_backup_$Date.tar.gz

#Create compressed backup
tar -czf "$backup_File" "$Log_Dir" 2>/dev/null

#Check backup status
if [ $? -eq 0 ]; then
    echo "[$Date] Backup successful: $backup_File" >> "$Backup_Log"
else
    echo "[$Date] Backup failed!" >> "$Backup_Log"
fi

# Delete old backups
find "$Backup_Dir" -name "*.tar.gz" -mtime +$Retention -exec rm -f {} \;

echo "Old backups cleaned."
