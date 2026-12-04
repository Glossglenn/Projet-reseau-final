# BIND9 — Serveur DNS

## Objectif

Fournir un service DNS sécurisé et autoritaire pour le domaine edutech.local.

## Configuration

- BIND9 9.18.39 sur Ubuntu Server.
- Zone directe edutech.local.
- Trois zones inverses : DMZ, LAN et MGMT.
- Redirecteurs DNS : 1.1.1.1 et 8.8.8.8.
- Validation DNSSEC.
- Restrictions d'accès par ACL.
- Filtrage UFW sur le port 53 TCP et UDP.
- Transferts de zones interdits.

## Fichiers de configuration

| Fichier | Description |
|---|---|
| named.conf.options | Options et sécurisation DNS |
| named.conf.local | Déclaration des zones |
| db.edutech.local | Zone directe |
| db.192.168.10 | Zone inverse DMZ |
| db.192.168.20 | Zone inverse LAN |
| db.192.168.30 | Zone inverse MGMT |

Emplacement des fichiers sur Ubuntu : /etc/bind/

## Tests réalisés

- Validation syntaxique des quatre zones.
- Résolution DNS externe réussie.
- Résolution DNS directe et inverse réussie.
- Vérification des règles UFW.
- Vérification des interfaces d'écoute.

Les tests depuis des machines clientes restent à réaliser.
