# Protection anti-intrusion — Fail2ban

## Objectif

Protéger le service SSH contre les tentatives répétées d'authentification infructueuses.

## Configuration

- Surveillance des journaux avec systemd.
- Intégration au pare-feu UFW.
- Maximum de 3 échecs en 10 minutes.
- Durée du bannissement : 1 heure.
- Démarrage automatique du service.

## Fichier de configuration

`sshd.local`

Emplacement sur Ubuntu : `/etc/fail2ban/jail.d/`

## Validation

- Configuration syntaxique validée.
- Service Fail2ban actif.
- Bannissement manuel réussi.
- Débannissement manuel réussi.
- Ajout et suppression de la règle UFW vérifiés.

La détection automatique des tentatives infructueuses reste à tester.
