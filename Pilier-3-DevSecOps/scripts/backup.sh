#!/bin/bash
# Sauvegarde complète EduTech (Pilier 4) : config + base PostgreSQL, chiffrée

PROJET="$HOME/Projet-reseau-final/Pilier-3-DevSecOps"
DEST="$PROJET/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
TMP="$DEST/tmp_$DATE"
ARCHIVE="$DEST/edutech_backup_$DATE.tar.gz"
PASSFILE="$HOME/.backup_passphrase"
RETENTION=7

mkdir -p "$TMP"

# 1. Dump de la base PostgreSQL
docker exec edutech-db pg_dump -U edutech_user edutech > "$TMP/edutech_db.sql"
if [ $? -ne 0 ] || [ ! -s "$TMP/edutech_db.sql" ]; then
    echo "[ERREUR] Échec du dump PostgreSQL"
    rm -rf "$TMP"
    exit 1
fi
echo "[OK] Dump PostgreSQL créé"

# 2. Archive : config + .env + dump
tar -czf "$ARCHIVE" -C "$PROJET" docker-compose.yml nginx app .env -C "$TMP" edutech_db.sql
if [ $? -ne 0 ]; then
    echo "[ERREUR] Échec de l'archive"
    rm -rf "$TMP"
    exit 1
fi
rm -rf "$TMP"

# 3. Chiffrement AES-256, puis suppression de l'archive en clair
openssl enc -aes-256-cbc -pbkdf2 -salt -in "$ARCHIVE" -out "$ARCHIVE.enc" -pass file:"$PASSFILE"
if [ $? -eq 0 ]; then
    rm "$ARCHIVE"
    echo "[OK] Sauvegarde chiffrée : $ARCHIVE.enc"
else
    echo "[ERREUR] Échec du chiffrement"
    exit 1
fi

# 4. Rotation : supprime les sauvegardes de plus de 7 jours
find "$DEST" -name "edutech_backup_*.enc" -mtime +$RETENTION -delete
echo "[OK] Anciennes sauvegardes (> $RETENTION jours) nettoyées"
