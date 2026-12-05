# Pilier 2 — Gestion centralisée des identités et stockage réseau

## Objectif

Centraliser les identités, sécuriser les authentifications et fournir des services de partage de fichiers et d'impression pour EduTech Campus.

## Services déployés

- **OpenLDAP** : annuaire centralisé du domaine edutech.local.
- **TLS** : sécurisation des communications LDAP.
- **SSSD et PAM** : authentification des utilisateurs Linux.
- **Samba** : partage de fichiers selon les groupes LDAP.
- **Quotas** : limitation de l'espace disque par groupe.
- **CUPS** : service d'impression IPP et intégration Samba.

## Organisation des fichiers

| Dossier | Contenu |
|---|---|
| LDAP | Structure DIT, groupes, utilisateurs et sécurité TLS |
| SSSD | Configuration de l'authentification Linux |
| Samba | Configuration des partages et imprimantes |
| Quotas | Commandes de configuration et rapport des quotas |
| CUPS | Configuration du serveur d'impression |

## Utilisateurs et quotas

| Groupe | Utilisateur | Quota maximal |
|---|---|---|
| Techniciens | tech01 | 3 Gio |
| Enseignants | prof01 | 2 Gio |
| Étudiants | etudiant01 | 1 Gio |

## Sécurité

- Communications LDAP chiffrées avec StartTLS.
- Permissions POSIX restrictives.
- Masquage des partages non autorisés.
- Samba accessible depuis le LAN sur le port 445.
- CUPS accessible localement et depuis le LAN sur le port 631.
- Aucune clé privée ni aucun mot de passe publié.

## Tests réalisés

- Authentification LDAP avec TLS.
- Connexion Linux avec PAM et SSSD.
- Autorisation et refus d'accès aux partages Samba.
- Activation des quotas disques.
- Transmission d'un travail d'impression via Samba vers CUPS.

## Limites

Les tests ont été effectués localement. Les mots de passe Samba sont gérés séparément de LDAP. Le dépassement effectif des quotas et le fichier PDF produit restent à vérifier.

Les mots de passe et les certificats nécessaires doivent être configurés lors du déploiement.
