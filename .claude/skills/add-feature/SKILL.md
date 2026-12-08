---
name: add-feature
description: Ajoute une fonctionnalité gérée (NTP, DNS, ACL…) ou son driver pour une plateforme. À utiliser pour toute issue labellisée feature:* ou type:driver. Impose l'ordre modèle, fixtures, driver, tests de contrat.
---

# Ajouter une fonctionnalité ou un driver

Toujours dans cet ordre. Ne passe pas à l'étape suivante si la précédente n'a pas ses tests verts.

## 1. Cadrer

- Lis l'issue, puis les ADR 0003, 0004, 0005 et 0012.
- Écris dans la PR ce que la fonctionnalité **possède** (ADR 0003) et ce qu'elle ignore.
- Liste les options que le modèle ne couvrira pas : le driver devra les détecter et les signaler, jamais les supprimer en silence.

## 2. Modèle neutre — `src/netgitops/models/<feature>.py`

- Pydantic v2, aucun mot-clé constructeur, noms OpenConfig quand ils existent.
- Refuse ce qui est ambigu (doublons, valeurs vides) à la validation.
- Dis si l'ordre des éléments a un sens (ACL : oui ; serveurs NTP : non). Le diff en dépend.
- Tests unitaires : validation, égalité, diff entre deux instances.

## 3. Fixtures — `tests/fixtures/<plateforme>/<feature>/`

- Utilise la skill `make-fixture`. Jamais de sortie inventée de mémoire si une capture de lab existe.
- Au minimum : conforme, serveur en trop, serveur manquant, option non modélisée, sortie vide.
- Une variante par version de l'OS dont le format diffère.

## 4. Driver — `src/netgitops/drivers/<plateforme>/<feature>.py`

Trois opérations, sans effet de bord en dehors du transport reçu :

- `read(transport) -> Model` : lance les commandes de lecture, normalise.
- `render(diff) -> list[str]` : commandes natives, dans un ordre sûr (ajouter avant de retirer).
- `verify(transport, desired) -> Diff` : relit ; un diff vide signifie succès.

Déclare le niveau de risque de la fonctionnalité (ADR 0011).

## 5. Tests de contrat — `tests/contract/`

Pour chaque fixture, avec le transport `file` :

- `read` produit le modèle attendu ;
- `render(diff(désiré, observé))` produit exactement les commandes attendues ;
- appliquer ces commandes à l'état observé (simulation) puis recalculer le plan donne un diff vide.

## 6. Finir

- `ruff check .`, `pytest`, `python tools/scan_real_data.py`.
- Ajoute un exemple dans `examples/intent/` et une ligne dans la documentation.
- Demande une relecture à l'agent `network-safety-reviewer` avant la revue humaine.

Tu ne modifies pas `src/netgitops/engine/`. Si la fonctionnalité semble l'exiger, arrête-toi et propose un ADR.
