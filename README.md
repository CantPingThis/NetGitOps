# netgitops

GitOps pour la configuration de base des équipements réseau : l'état voulu vit dans Git, l'écart est mesuré chaque jour, la correction passe par pull request.

> Statut : socle du projet. Ce dépôt contient le cadrage, les décisions (ADR), les instructions pour les agents IA et les garde-fous. Le moteur reste à écrire.

## Par où commencer

| Tu veux… | Lis |
| --- | --- |
| comprendre le projet | [`docs/cadrage.md`](docs/cadrage.md) |
| connaître une décision et sa raison | [`docs/adr/`](docs/adr/) |
| savoir quoi faire ensuite | [`docs/backlog.md`](docs/backlog.md) |
| faire travailler un agent IA | [`AGENTS.md`](AGENTS.md) |
| voir à quoi ressemble l'intention | [`examples/intent/`](examples/intent/) |

## Deux dépôts

- **`netgitops`** (celui-ci) : le moteur. Données synthétiques uniquement, IA autorisée.
- **`network-intent`** : l'intention réelle (adresses, inventaire). IA exclue. À créer à part.

## Mise en route sur GitHub Enterprise

```bash
git remote add origin <url-du-depot-interne>
git push -u origin main
GH_HOST=<hote-github-interne> tools/bootstrap_issues.sh   # labels, jalons, premières issues
```

Puis, dans l'ordre : relire `AGENTS.md`, déclarer les hooks (`tools/hooks/README.md`), adapter `.github/workflows/ci.yml` aux runners internes.

## Règle sur les données

Aucune donnée réelle dans ce dépôt. `tools/scan_real_data.py` refuse toute adresse IPv4 hors des plages de documentation ; la CI le rejoue sur chaque PR.
