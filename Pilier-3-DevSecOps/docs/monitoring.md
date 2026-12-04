# Guide de monitoring – Pilier 5 (EduTech)

## 1. Architecture
- **Node Exporter** : expose les métriques système de la VM (CPU, RAM, disque) sur le port 9100.
- **Prometheus** : collecte les métriques toutes les 15 secondes. Interface : `http://localhost:9090` (redirection VirtualBox).
- **Grafana** : affiche les métriques et gère les alertes. Interface : `http://localhost:3000`.

## 2. Démarrage de la stack
```bash
cd ~/Projet-reseau-final/Pilier-3-DevSecOps
docker compose up -d
docker compose ps
