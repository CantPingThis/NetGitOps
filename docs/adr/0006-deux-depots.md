# 0006 — Deux dépôts : moteur et intention

- Statut : Proposé
- Date : 2026-12-02

## Contexte

Aucune configuration non anonymisée ne doit être envoyée à un modèle d'IA. L'intention contient des adresses réelles ; le moteur est le terrain de travail des agents. GitHub Enterprise est interne et peut héberger les adresses réelles, mais cette règle peut changer.

## Décision

Deux dépôts sur GitHub Enterprise interne : `netgitops` (moteur, données synthétiques uniquement, IA autorisée) et `network-intent` (intention et inventaire réels, IA exclue, règles d'approbation propres).

## Alternatives

- **Un seul dépôt** : plus simple, mais les agents verraient les données réelles.

## Conséquences

- Le runner installe une version publiée du moteur ; les deux dépôts évoluent à leur rythme.
- **Repli si les adresses réelles devaient quitter Git** : le modèle accepte dès le départ une référence à la place d'une valeur (`ntp-primaire-emea`), résolue à l'exécution en zone d'admin depuis un coffre. Seule la couture est prévue ; le résolveur n'est écrit que si la règle change.
