# Pilier 1 - Socle réseau, filtrage et sécurité périmétrique

## Segmentation et routage
- DMZ publique, LAN interne et réseau de gestion
- Adressage IP statique
- Passerelles Linux

## Sécurité périmétrique
- Pare-feu UFW ou nftables
- Politique du moindre privilège
- Fermeture des flux entrants par défaut

## Accès distant durci
- Bastion SSH
- Clés cryptographiques Ed25519
- Désactivation des mots de passe SSH
- Désactivation de l'accès root direct
- Fail2ban

## Services d'infrastructure
- DNS BIND9
- Domaine edutech.local
- Serveur DHCP
- Réservations statiques pour les serveurs
