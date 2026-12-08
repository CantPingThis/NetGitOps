# 0010 — Compte de service dédié, secrets hors Git

- Statut : Proposé
- Date : 2026-12-02

## Contexte

Un pipeline ne peut pas utiliser un compte personnel, et un compte capable d'écrire sur des milliers de switchs est une cible.

## Décision

Le moteur se connecte avec un compte de service dédié, au moindre privilège : lecture seule pour `pr` et `drift`, écriture limitée aux commandes des fonctionnalités gérées pour `apply`. Les secrets vivent hors Git, dans le coffre de l'entreprise ou les secrets GitHub Actions.

## Alternatives

- **Compte personnel de l'ingénieur** : acceptable en lab seulement, jamais dans un pipeline.

## Conséquences

- Deux comptes (lecture, écriture) valent mieux qu'un : le drift quotidien ne porte aucun droit d'écriture.
- L'autorisation de commandes côté serveur d'authentification borne les dégâts possibles d'un bug.
- Le compte en lecture seule est à demander avant le freeze du 15 décembre.
