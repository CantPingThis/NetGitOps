# 0009 — Les agents IA travaillent sur données synthétiques uniquement

- Statut : Proposé
- Date : 2026-12-02

## Contexte

Le projet intègre les outils d'IA dès le départ (GitHub Copilot aujourd'hui, Claude Code après migration). La règle de sécurité est ferme : aucune configuration non anonymisée ne part vers un modèle.

## Décision

- Les agents construisent le moteur, dans le dépôt `netgitops`, sur fixtures synthétiques ou anonymisées.
- L'IA est exclue du dépôt d'intention.
- Les sorties de `plan` et de drift sont des données réelles : aucune IA dans l'exécution pendant le MVP.
- Un agent ne se connecte jamais à un équipement.

## Alternatives

- **IA partout avec anonymisation à la volée** : trop fragile pour une règle de sécurité.

## Conséquences

- Instructions, skills, agents et hooks ont une seule source, lisible par Copilot et par Claude Code : `AGENTS.md`, `.claude/skills/`, `.github/agents/`, `tools/hooks/`.
- Un contrôle automatique (`tools/scan_real_data.py`) refuse toute donnée d'allure réelle, en hook et en CI.
- Un agent de tri du drift, dans le produit, supposerait un modèle autorisé à voir les données réelles : c'est une décision de sécurité, à prendre par un nouvel ADR.
