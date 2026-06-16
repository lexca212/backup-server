#!/bin/bash

############################################
# BACKUP SLEMP - ZIP UPLOAD + GPG DATABASE
############################################

DATE=$(date +%F)
TIME=$(date +"%Y-%m-%d %H:%M:%S")
LOGFILE="/var/log/server-backup.log"

# === PATH SUMBER ===
UPLOAD_SRC="/var/www/html/webapps/upload"
DB_SRC="/home/server/backup/database"

# === WORKDIR LOKAL ===
WORKDIR="/home/server/backup/temp"
UPLOAD_ZIP="$WORKDIR/upload-$DATE.zip"

# === SERVER BACKUP ===
BACKUP_USER="backupserver"
BACKUP_HOST="192.168.0.217"
BACKUP_BASE="/data/backup/server"

UPLOAD_DEST="$BACKUP_USER@$BACKUP_HOST:$BACKUP_BASE/upload/"
DB_DEST="$BACKUP_USER@$BACKUP_HOST:$BACKUP_BASE/database/"

# === GPG PASSPHRASE ===
GPG_PASS="GANTI_PASSWORD_ENKRIPSI"

echo "===== BACKUP START: $TIME =====" >> $LOGFILE

mkdir -p $WORKDIR

# -----------------------------
# 1. ZIP FILE UPLOAD
# -----------------------------
echo "[INFO] Zipping upload files..." >> $LOGFILE
zip -rq $UPLOAD_ZIP $UPLOAD_SRC

# -----------------------------
# 2. ENKRIPSI DATABASE (.sql.gz)
# -----------------------------
echo "[INFO] Encrypting database backups..." >> $LOGFILE
for file in $DB_SRC/*.gz; do
    if [ -f "$file" ]; then
        gpg --batch --yes --passphrase "$GPG_PASS" -c "$file"
    fi
done

# -----------------------------
# 3. KIRIM ZIP UPLOAD
# -----------------------------
echo "[INFO] Sending upload zip..." >> $LOGFILE
rsync -az $UPLOAD_ZIP $UPLOAD_DEST >> $LOGFILE 2>&1

# -----------------------------
# 4. KIRIM DATABASE TERENKRIPSI
# -----------------------------
echo "[INFO] Sending encrypted database..." >> $LOGFILE
rsync -az $DB_SRC/*.gpg $DB_DEST >> $LOGFILE 2>&1

# -----------------------------
# 5. BERSIHKAN FILE TEMP
# -----------------------------
rm -f $UPLOAD_ZIP

echo "[SUCCESS] Backup selesai." >> $LOGFILE
echo "===== BACKUP END =====" >> $LOGFILE
