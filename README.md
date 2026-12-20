# Arena 212 — Mise en situation

Dépôt indépendant du brief initial. Prérequis : Docker et Docker Compose v2.

## Démarrage

```sh
cp .env.example .env
docker compose up -d
docker compose logs -f mysql
```
Attendre la fin de l'initialisation et le démarrage final de MySQL, puis quitter les logs avec Ctrl+C.

```sh
docker compose exec mysql mysql -u root -p arena212_evaluation
```
Mot de passe local par défaut : `arena_eval_root` (ou celui choisi dans `.env`).

```sql
SHOW TABLES;
SELECT COUNT(*) FROM joueurs;
```
Les scripts schema.sql et seed.sql sont exécutés automatiquement au premier démarrage sur un volume vide. La base contient 6 jeux, 20 joueurs, 8 tournois et 42 inscriptions.

## Travail à réaliser

Écrire les requêtes dans `mise_en_situation.sql`, avec un commentaire avant chaque requête. Tester dans le terminal. Ne pas modifier les scripts de démarrage. Publier le travail sur votre propre dépôt GitHub, distinct du brief.

## Arrêt

```sh
docker compose down
```

## Réinitialisation (efface uniquement les données de cette évaluation)

```sh
docker compose down -v
docker compose up -d
```
Attention : toutes les modifications de la base d'évaluation seront perdues. Conserver les requêtes dans le fichier SQL.
