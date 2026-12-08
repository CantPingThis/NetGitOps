# 0007 — Observe d'abord, enforce par PR

- Statut : Proposé
- Date : 2026-12-02

## Contexte

La valeur principale (conformité visible, drift détecté) s'obtient en lecture seule. Le risque et les discussions d'organisation viennent avec l'écriture.

## Décision

Chaque fonctionnalité, sur chaque infra, démarre en mode `observe` : écarts signalés, rien de poussé. Le passage en `enforce` est une PR sur le dépôt d'intention, par fonctionnalité et par infra.

## Alternatives

- **Enforce d'emblée** : démo plus spectaculaire, mais un incident au début tuerait le projet.

## Conséquences

- Le mode est une donnée de l'intention, visible et relue comme le reste.
- Des plafonds bornent chaque passage (nombre d'équipements, nombre de suppressions par équipement).
- Une cible peut être suspendue en urgence, avec une raison et une date de fin.
