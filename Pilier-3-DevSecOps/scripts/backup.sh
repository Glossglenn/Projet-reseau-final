#!/bin/bash
# Sauvegarde de la configuration EduTech (Pilier 3)

PROJET="$HOME/Projet-reseau-final/Pilier-3-DevSecOps"
DEST="$PROJET/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="$DEST/edutech_backup_$DATE.tar.gz"
RETENTION=7

mkdir -p "$DEST"

tar -czf "$ARCHIVE" -C "$PROJET" docker-compose.yml nginx app

if [ $? -eq 0 ]; then
    echo "[OK] Sauvegarde créée : $ARCHIVE"
else
    echo "[ERREUR] Échec de la sauvegarde"
    exit 1
fi

# Supprime les sauvegardes de plus de 7 jours
find "$DEST" -name "edutech_backup_*.tar.gz" -mtime +$RETENTION -delete
echo "[OK] Anciennes sauvegardes (> $RETENTION jours) nettoyées"
