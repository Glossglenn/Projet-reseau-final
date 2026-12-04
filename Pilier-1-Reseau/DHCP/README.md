# DHCP — Attribution automatique des adresses IP

## Objectif

Distribuer automatiquement les paramètres réseau aux machines des trois segments EduTech Campus.

## Configuration

- ISC DHCP Server 4.4.1.
- Bail par défaut : 3600 secondes.
- Bail maximal : 86400 secondes.
- Domaine : edutech.local.
- Port UDP 67 autorisé sur les interfaces internes.
- Interface NAT exclue.

## Plan d'adressage

| Réseau | Plage DHCP | Passerelle et DNS |
|---|---|---|
| DMZ | 192.168.10.100 à 192.168.10.200 | 192.168.10.1 |
| LAN | 192.168.20.100 à 192.168.20.200 | 192.168.20.1 |
| MGMT | 192.168.30.100 à 192.168.30.200 | 192.168.30.1 |

## Fichiers

- dhcpd.conf : configuration des sous-réseaux et des paramètres DHCP. Emplacement : /etc/dhcp/
- isc-dhcp-server : configuration des interfaces d'écoute. Emplacement : /etc/default/

## Validation

- Syntaxe validée.
- Service actif et démarrage automatique activé.
- Trois interfaces d'écoute vérifiées.
- Règles UFW IPv4 vérifiées.

## Travaux restants

- Réservations DHCP avec les véritables adresses MAC des serveurs.
- Tests d'attribution des adresses IP depuis les machines clientes.
