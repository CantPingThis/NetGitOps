# 0002 — Push par GitHub Actions, drift par job planifié

- Statut : Proposé
- Date : 2026-12-02

## Contexte

L'idée de départ était un contrôleur résident qui tire l'état depuis Git, à la manière de Flux. Les runners GitHub Enterprise atteignent déjà la zone d'admin par bastion ou proxy, et le MVP doit être montrable vite.

## Décision

Trois workflows GitHub Actions : `pr` (validation puis plan en lecture seule), `apply` (au merge, après approbation), `drift` (planifié chaque jour, ouvre une issue par infra en écart). Pas de contrôleur résident dans le MVP.

## Alternatives

- **Contrôleur résident (pull)** : corrige le drift en continu, mais demande un service à héberger, superviser et faire accepter.
- **Flux sur Kubernetes** : n'a de sens que si une plateforme Kubernetes existe en zone d'admin.

## Conséquences

- Le drift est détecté au plus une fois par jour, pas corrigé automatiquement.
- Le moteur s'expose en commandes `plan` et `apply` sans état caché : une boucle de réconciliation pourra les appeler plus tard, sans changer les drivers.
- Les runners deviennent un composant critique : accès, secrets et journalisation sont à cadrer (ADR 0010).
