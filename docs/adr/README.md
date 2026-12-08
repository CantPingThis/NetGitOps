# Architecture Decision Records

Un fichier par décision, `NNNN-titre.md`, en cinq rubriques : contexte, décision, alternatives, conséquences, statut.

- Statuts : `Proposé`, `Accepté`, `Ouvert` (pas encore tranché), `Remplacé par NNNN`.
- Un ADR accepté ne se modifie pas ; un nouvel ADR le remplace.
- Tout changement d'architecture commence par un ADR, proposé en PR (skill `write-adr`).
- Les ADR ci-dessous sont `Proposé` : ils sortent du cadrage et attendent une relecture d'équipe.

| ADR | Décision | Statut |
| --- | --- | --- |
| [0001](0001-moteur-maison.md) | Moteur léger maison plutôt qu'un outil existant | Proposé |
| [0002](0002-push-par-pipeline.md) | Push par GitHub Actions, drift par job planifié | Proposé |
| [0003](0003-propriete-par-fonctionnalite.md) | Git possède une fonctionnalité entière, par infra | Proposé |
| [0004](0004-modele-neutre.md) | Modèle neutre Pydantic, gelé après le deuxième driver | Proposé |
| [0005](0005-transport-ssh-et-fichier.md) | Transports SSH et fichier, interchangeables | Proposé |
| [0006](0006-deux-depots.md) | Deux dépôts : moteur et intention | Proposé |
| [0007](0007-observe-avant-enforce.md) | Observe d'abord, enforce par PR | Proposé |
| [0008](0008-inventaire-yaml.md) | Inventaire YAML rattaché à l'arbre | Proposé |
| [0009](0009-ia-et-donnees.md) | Agents sur données synthétiques uniquement | Proposé |
| [0010](0010-secrets-et-compte-de-service.md) | Compte de service dédié, secrets hors Git | Proposé |
| [0011](0011-changements-a-risque.md) | Retour arrière automatique pour les changements à risque | Ouvert |
| [0012](0012-hierarchie-et-heritage.md) | Arbre de profondeur libre, le plus proche gagne | Proposé |
