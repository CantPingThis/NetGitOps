# Hooks

La logique des garde-fous vit ici, dans des scripts indépendants de l'outil d'IA. Seule la déclaration change d'un outil à l'autre.

| Script | Moment | Effet |
| --- | --- | --- |
| `block_network.sh` | avant qu'un agent lance une commande shell | refuse `ssh`, `telnet`, `scp`, `netmiko`… |
| `scan_real_data.sh` | avant un commit, et après une modification par un agent | refuse toute donnée d'allure réelle |
| `post_edit_checks.sh` | après une modification par un agent | lance `ruff` et `pytest` |

Le quatrième garde-fou prévu (bloquer la lecture hors du dépôt) dépend des permissions de l'outil et se règle dans sa configuration, pas par un script.

## À faire au bureau

Les déclarations ne sont **pas** fournies : leur format dépend de la version de l'outil et doit être vérifié dans la documentation interne.

- **Copilot** : déclarer les scripts dans `.github/hooks/*.json`. Les hooks sont encore en préversion dans VS Code : tester avant de compter dessus.
- **Claude Code** (après migration) : déclarer les mêmes scripts dans `.claude/settings.json`.
- **Git, pour tout le monde** : `git config core.hooksPath tools/githooks` active le scan avant chaque commit, avec ou sans IA.

Chaque script lit la commande ou le contexte sur son entrée standard ou ses arguments, et sort avec un code non nul pour refuser. Adapter la lecture de l'entrée au format que l'outil envoie.

La CI rejoue le scan et les tests sur chaque PR : un hook peut être contourné sur un poste, pas la CI.
