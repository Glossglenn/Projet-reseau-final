# Planification des sauvegardes (cron)

## Tâche planifiée
- Fréquence : tous les jours à 2h00
- Ligne crontab :
  `0 2 * * * /home/luka/Projet-reseau-final/Pilier-3-DevSecOps/scripts/backup.sh >> /home/luka/Projet-reseau-final/Pilier-3-DevSecOps/backups/backup.log 2>&1`

## Journalisation
Toute la sortie est écrite dans `backups/backup.log`.

## Vérification
- Voir la planification : `crontab -l | grep backup`
- Voir les derniers résultats : `tail -n 20 backups/backup.log`
- Lister les sauvegardes : `ls backups/`

## Rétention
Les archives chiffrées (`.tar.gz.enc`) de plus de 7 jours sont supprimées automatiquement par le script.
