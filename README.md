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
