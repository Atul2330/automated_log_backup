# Automated Daily System Log Backup

A Bash scripting project that automates daily backups of Linux system logs using cron jobs.  
The script compresses important log files, stores them in a backup directory with timestamps, removes old backups automatically, and maintains backup activity logs for monitoring and troubleshooting.

---

## Features

- Automated daily system log backup
- Compression using `tar` and `gzip`
- Timestamp-based backup filenames
- Automatic cleanup of old backups
- Backup activity logging
- Cron job scheduling support
- Lightweight and compatible with most Linux distributions

---

## Technologies Used

- Bash Scripting
- Linux Cron Jobs
- tar / gzip
- Linux File System & Log Management

---

## Project Structure

```bash
.
├── log_backup.sh
└── README.md
```

---

## How It Works

1. The script checks or creates the backup directory
2. Compresses the `/var/log` directory
3. Saves backup with current date and time
4. Logs backup activity into a log file
5. Deletes backups older than the retention period
6. Cron executes the script automatically every day

---

## Script Used

```bash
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
```

---

# Setup Instructions

## 1. Clone Repository

```bash
git clone https://github.com/Atul2330/automated_log_backup.git
cd automated_log_backup
```

---

## 2. Give Execute Permission

```bash
chmod +x log_backup.sh
```

---

## 3. Run Script Manually

```bash
./log_backup.sh
```

If permission issues occur while accessing `/var/log`, run:

```bash
sudo ./log_backup.sh
```

---

## 4. Configure Cron Job

Open crontab:

```bash
crontab -e
```

Add the following line to run the backup every day at 12:00 AM:

```bash
0 0 * * * /path/to/log_backup.sh
```

Example:

```bash
0 0 * * * /home/user/scripts/log_backup.sh
```

---

## Verify Cron Service

Check cron service status:

```bash
systemctl status cron
```

For RHEL/CentOS:

```bash
systemctl status crond
```

---

## Backup Storage Location

Backups are stored in:

```bash
./log_backups
```

---

## Example Backup Filename

```bash
log_backup_2026-05-21_12-00-00.tar.gz
```

---

## Skills Demonstrated

- Linux Administration
- Bash Scripting
- Cron Job Automation
- File Compression & Archiving
- System Log Management
- Backup Retention Handling

---

## Future Improvements

- Email notifications after backup
- Remote backup using `scp` or `rsync`
- Restore functionality
- Backup encryption using `gpg`
- Interactive menu-based interface

---
