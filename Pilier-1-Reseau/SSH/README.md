# Durcissement SSH

Configuration sécurisée du service OpenSSH sur le routeur EduTech Campus.

## Mesures de sécurité

- Authentification par clé Ed25519.
- Désactivation de l'authentification par mot de passe.
- Interdiction de la connexion directe à root.
- Désactivation de l'authentification interactive.

## Fichier de configuration

`00-edutech-hardening.conf`

Emplacement sur Ubuntu : `/etc/ssh/sshd_config.d/`

## Validation

- Connexion par clé réussie.
- Authentification par mot de passe refusée.
- Syntaxe de la configuration validée.

Le bastion SSH dédié au réseau MGMT reste à déployer.
