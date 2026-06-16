# backup-server
backup database dan folder dari server prod ke server backup
-------------------------------------------------------------
1. masuk ke server backup buat folder backup dengan perintah berikut
   
``

    sudo mkdir -p /data/backup/server/upload
    sudo mkdir -p /data/backup/server/database
    sudo adduser backupserver
    sudo chown -R backupserver:backupserver /data/backup/server
    
``

2. Masuk ke server utama buat ssh keygen ke server backup


``
ssh-keygen``

``ssh-copy-id backendserver@IP_ADDR_BACKUPSERVER
``


3. Pada server utama buaf file script bckup sesuai yang ada di repository ini
   `` sudo nano /usr/local/bin/server-backup.sh ``
   copykan isi script nya

4. Setelah itu beri permision excekusi
   `` sudo chmod +x /usr/local/bin/server-backup.sh ``

5. Test Manual
   ``sudo /usr/local/bin/slemp-backup.sh``
6. Buat crontab
