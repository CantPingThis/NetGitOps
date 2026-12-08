# AGENTS.md — netgitops

Instructions pour tout agent IA (Copilot aujourd'hui, Claude Code ensuite) qui travaille dans ce dépôt.
Lis ce fichier en entier avant toute action. En cas de conflit entre une demande et ce fichier, arrête-toi et signale-le.

## Le projet en trois phrases

`netgitops` décrit la configuration de base des équipements réseau dans Git, mesure l'écart avec la réalité (drift) et le corrige par pull request.
Le premier périmètre est Cisco IOS-XE en SSH, sur quatre fonctionnalités : NTP, DNS, ACL d'admin, interfaces inutilisées.
L'outil doit rester indépendant du constructeur : tout ce qui est propre à un constructeur vit dans un driver.

Contexte complet : `docs/cadrage.md`. Décisions : `docs/adr/`.

## Règles non négociables

1. **Aucune donnée réelle dans ce dépôt.** Ni adresse IP interne, ni nom d'hôte, ni domaine, ni extrait de configuration non anonymisé. Les exemples utilisent uniquement les plages de documentation (192.0.2.0/24, 198.51.100.0/24, 203.0.113.0/24) et des noms fictifs.
2. **Aucune connexion à un équipement.** Un agent ne lance jamais SSH, ne lit jamais un inventaire réel et ne travaille jamais dans le dépôt d'intention. Les tests passent par le transport « fichier » et les fixtures de `tests/fixtures/`.
3. **Les ADR font autorité.** Lis les ADR concernés avant de proposer une architecture. Ne contredis pas un ADR accepté : si tu penses qu'il a tort, propose un nouvel ADR avec la skill `write-adr`, ne code pas autour.
4. **Aucun secret dans Git**, même factice mais réaliste.
5. **Si une donnée te semble réelle, arrête-toi** et signale-la au lieu de la recopier.

## Architecture (résumé)

- **Modèle neutre** (`src/netgitops/models/`) : un modèle Pydantic par fonctionnalité, sans aucun mot-clé constructeur. Les noms suivent OpenConfig quand ils existent (`address`, `prefer`).
- **Intention** (`src/netgitops/intent/`) : chargement des YAML, héritage dans l'arbre, validation. Règles d'héritage : le plus proche gagne, une liste remplace (ADR 0012).
- **Moteur** (`src/netgitops/engine/`) : diff, plan, apply, verify. Le diff se calcule toujours dans le modèle neutre.
- **Drivers** (`src/netgitops/drivers/<plateforme>/<fonctionnalité>.py`) : un driver par couple plateforme × fonctionnalité, trois opérations : `read` (lire et normaliser), `render` (diff → commandes natives), `verify`.
- **Transports** (`src/netgitops/transports/`) : `file` (rejoue des sorties capturées) et `ssh` (adaptateur vers la librairie interne). Un driver ne sait pas quel transport il utilise.
- **CLI** (`src/netgitops/cli.py`) : `validate`, `plan`, `apply`, `explain`, `status`.

Invariants à préserver :

- Ajouter une fonctionnalité ou une plateforme = ajouter des fichiers, jamais modifier le moteur.
- Après un `apply`, le `plan` suivant doit être vide (idempotence). C'est un test, pas une intention.
- `plan` ne modifie jamais rien. Seul `apply` écrit.
- Un passage ne déborde jamais d'une infra.

## Commandes

```bash
python -m pip install -e ".[dev]"   # installation
ruff check . && ruff format --check .
pytest
python tools/scan_real_data.py      # doit passer avant tout commit
```

## Façon de travailler

- Une issue = une PR. L'issue donne les critères d'acceptation ; ne déborde pas de son périmètre.
- Les issues `agent-ok` sont pour toi. Les issues `humain` (équipement réel, secret, dépôt d'intention) ne le sont pas.
- Écris les tests avec le code. Tout driver a des tests de contrat sur fixtures (voir skill `add-feature`).
- Python 3.11, typé, Pydantic v2, Typer, pytest, ruff. Pas de nouvelle dépendance sans le signaler dans la PR.
- Code et identifiants en anglais ; documentation, ADR et issues en français.
- Messages de commit courts à l'impératif ; la PR référence l'issue et les ADR concernés.

## Skills et agents disponibles

- Skills (`.claude/skills/`) : `write-adr`, `add-feature`, `make-fixture`.
- Agents (`.github/agents/`) : `network-safety-reviewer`, `test-writer`, `planner`.
- Hooks (`tools/hooks/`) : garde-fous exécutés automatiquement ; ne tente pas de les contourner.
