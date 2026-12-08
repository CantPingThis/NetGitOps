# 0008 — Inventaire YAML dans le dépôt d'intention, rattaché à l'arbre

- Statut : Proposé
- Date : 2026-12-02

## Contexte

Le moteur doit savoir quels équipements existent, sur quelle plateforme et à quel nœud de l'arbre ils se rattachent. Le MVP ne doit dépendre d'aucun système externe.

## Décision

L'inventaire est un fichier `devices.yaml` posé dans le nœud de l'arbre auquel les équipements appartiennent : nom, plateforme, adresse, rôle.

## Alternatives

- **NetBox, Nautobot, Infrahub** : meilleure source de vérité à terme, mais une dépendance et une intégration de plus pour le MVP.
- **L'outil interne de découverte réseau** : candidat naturel pour alimenter l'inventaire plus tard.

## Conséquences

- L'inventaire est une donnée réelle : il vit dans le dépôt d'intention, jamais dans le moteur.
- Le chargement de l'inventaire passe par une interface, pour brancher une autre source sans toucher au moteur.
